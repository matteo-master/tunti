import UIKit
import Network
import AVFoundation
import UserNotifications
import AudioToolbox

/// Runs the real Tunti (Node.js) inside the app and does for it the few things an iPhone app may do.
final class Engine {
    static let shared = Engine()
    static let port = 20300
    let page = "http://127.0.0.1:\(Engine.port)"
    private let key = UUID().uuidString
    private var link: NWConnection?, buffer = Data(), started = false
    private let voice = AVSpeechSynthesizer()
    var log: URL { support.appendingPathComponent("motore.log") }
    private var support: URL {
        let u = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0].appendingPathComponent("Tunti")
        try? FileManager.default.createDirectory(at: u, withIntermediateDirectories: true); return u
    }
    static var lang: String { let l = String(Locale.preferredLanguages.first?.prefix(2) ?? "en"); return ["it", "es"].contains(l) ? l : "en" }
    static func t(_ it: String, _ en: String, _ es: String) -> String { lang == "it" ? it : lang == "es" ? es : en }

    /// The key of the chat page: made on this iPhone the first time.
    lazy var token: String = {
        if let k = UserDefaults.standard.string(forKey: "token") { return k }
        let k = (0..<16).map { _ in String(format: "%02x", UInt8.random(in: 0...255)) }.joined(); UserDefaults.standard.set(k, forKey: "token"); return k
    }()

    func start() {
        guard !started, let core = Bundle.main.resourceURL?.appendingPathComponent("motore") else { return }; started = true
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0], home = support.appendingPathComponent("casa")
        try? FileManager.default.createDirectory(at: home, withIntermediateDirectories: true)
        var u = utsname(); uname(&u); let model = withUnsafeBytes(of: &u.machine) { String(decoding: $0.prefix { $0 != 0 }, as: UTF8.self) }
        for (k, v) in ["HOME": home.path, "TMPDIR": NSTemporaryDirectory(), "TUNTI_WORKSPACE": docs.path, "TUNTI_TOKEN": token, "TUNTI_PORT": "\(Engine.port)", "TUNTI_LANG": Engine.lang, "PATH": "/nessuno",
                       "TUNTI_APP_KEY": key, "TUNTI_IOS_MODEL": "\(UIDevice.current.model) (\(model))", "TUNTI_IOS_SYSTEM": "\(UIDevice.current.systemName) \(UIDevice.current.systemVersion)"] { setenv(k, v, 1) }
        if let s = try? FileManager.default.attributesOfItem(atPath: log.path)[.size] as? Int, s > 1_000_000 { try? FileManager.default.removeItem(at: log) }
        freopen(log.path, "a", stdout); freopen(log.path, "a", stderr); setvbuf(stdout, nil, _IONBF, 0)
        let args = ["node", "--jitless", "--max-old-space-size=700", "--require", core.appendingPathComponent("avvio.cjs").path, core.appendingPathComponent("core/src/headless.mjs").path]
        let th = Thread {
            let size = args.reduce(0) { $0 + $1.utf8.count + 1 }, mem = UnsafeMutablePointer<CChar>.allocate(capacity: size) // Node wants its arguments one after the other in memory
            var argv: [UnsafeMutablePointer<CChar>?] = [], p = mem
            for a in args { strcpy(p, a); argv.append(p); p += a.utf8.count + 1 }
            argv.append(nil); node_start(Int32(args.count), &argv)
        }
        th.stackSize = 4 << 20; th.qualityOfService = .userInitiated; th.start(); connect()
    }

    func alive(_ done: @escaping (Bool) -> Void) {
        var r = URLRequest(url: URL(string: page + "/api/health")!, timeoutInterval: 3); r.setValue("tunti_web=" + token, forHTTPHeaderField: "cookie")
        URLSession.shared.dataTask(with: r) { d, _, _ in let ok = d.map { String(decoding: $0, as: UTF8.self).contains("\"app\":\"Tunti\"") } ?? false; DispatchQueue.main.async { done(ok) } }.resume()
    }

    // ---- what Tunti asks to the phone
    func connect() {
        link?.cancel(); buffer = Data()
        let c = NWConnection(host: "127.0.0.1", port: 20301, using: .tcp); link = c
        c.stateUpdateHandler = { [weak self] s in
            guard let self, self.link === c else { return }
            switch s {
            case .ready: c.send(content: Data((self.key + "\n").utf8), completion: .idempotent); self.read(c)
            case .failed, .waiting: c.cancel(); DispatchQueue.main.asyncAfter(deadline: .now() + 1) { if self.link === c { self.connect() } }
            default: break
            }
        }
        c.start(queue: .main)
    }
    private func read(_ c: NWConnection) {
        c.receive(minimumIncompleteLength: 1, maximumLength: 1 << 16) { [weak self] d, _, end, err in
            guard let self, self.link === c else { return }
            if let d { self.buffer.append(d) }
            while let i = self.buffer.firstIndex(of: 10) {
                let l = self.buffer[self.buffer.startIndex..<i]; self.buffer = Data(self.buffer[(i + 1)...])
                if let o = try? JSONSerialization.jsonObject(with: l) as? [String: Any], let id = o["id"], let a = o["args"] as? [String], !a.isEmpty {
                    self.run(a) { ok, out in if let r = try? JSONSerialization.data(withJSONObject: ["id": id, "ok": ok, "out": out]) { c.send(content: r + Data([10]), completion: .idempotent) } }
                }
            }
            if end || err != nil { c.cancel(); DispatchQueue.main.asyncAfter(deadline: .now() + 1) { if self.link === c { self.connect() } } } else { self.read(c) }
        }
    }
    private func run(_ a: [String], _ done: @escaping (Bool, String) -> Void) {
        let rest = a.dropFirst().joined(separator: " ")
        switch a[0] {
        case "open", "xdg-open", "termux-open", "termux-open-url":
            guard let w = a.dropFirst().first(where: { !$0.hasPrefix("--") }) else { return done(false, "what should I open?") }
            if w.hasPrefix("/") || w.hasPrefix("file:") {
                let f = w.hasPrefix("/") ? URL(fileURLWithPath: w) : URL(string: w)!; guard FileManager.default.fileExists(atPath: f.path), !f.path.contains("/.tunti") else { return done(false, "no such file: " + w) }
                NotificationCenter.default.post(name: .show, object: f); return done(true, "shown on the phone")
            }
            guard let u = URL(string: w) ?? w.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed).flatMap(URL.init), u.scheme != nil else { return done(false, "not an address: " + w) }
            guard UIApplication.shared.applicationState == .active else { return done(false, "Tunti is not on the screen: iOS opens other apps only from the app in use") }
            UIApplication.shared.open(u) { ok in done(ok, ok ? "opened" : "no app on this iPhone opens " + w) }
        case "termux-battery-status":
            UIDevice.current.isBatteryMonitoringEnabled = true; let s = UIDevice.current.batteryState
            done(true, "{\"percentage\": \(Int(UIDevice.current.batteryLevel * 100)), \"status\": \"\(s == .charging ? "CHARGING" : s == .full ? "FULL" : "DISCHARGING")\"}")
        case "termux-torch":
            guard let d = AVCaptureDevice.default(for: .video), d.hasTorch, (try? d.lockForConfiguration()) != nil else { return done(false, "this device has no torch") }
            d.torchMode = rest == "on" ? .on : .off; d.unlockForConfiguration(); done(true, "torch " + rest)
        case "termux-vibrate": AudioServicesPlaySystemSound(kSystemSoundID_Vibrate); done(true, "")
        case "termux-brightness": guard let n = Double(rest) else { return done(false, "a number from 0 to 100") }; UIScreen.main.brightness = CGFloat(max(0, min(n, 100)) / 100); done(true, "")
        case "termux-clipboard-set": UIPasteboard.general.string = rest; done(true, "copied")
        case "termux-tts-speak": let s = AVSpeechUtterance(string: rest); s.voice = AVSpeechSynthesisVoice(language: Locale.preferredLanguages.first); voice.speak(s); done(true, "")
        case "termux-notification", "termux-toast":
            var title = "Tunti", text = a[0] == "termux-toast" ? rest : ""; var i = 1
            while i + 1 < a.count { if ["-t", "--title"].contains(a[i]) { title = a[i + 1]; i += 1 } else if ["-c", "--content"].contains(a[i]) { text = a[i + 1]; i += 1 }; i += 1 }
            notify(title, text, done)
        default: done(false, a[0] + ": not available on iPhone")
        }
    }
    func notify(_ title: String, _ text: String, _ done: @escaping (Bool, String) -> Void = { _, _ in }) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { ok, _ in
            guard ok else { return done(false, "the person has not allowed notifications") }
            let c = UNMutableNotificationContent(); c.title = title; c.body = text; c.sound = .default
            UNUserNotificationCenter.current().add(UNNotificationRequest(identifier: UUID().uuidString, content: c, trigger: nil)) { e in done(e == nil, e?.localizedDescription ?? "sent") }
        }
    }
}
extension Notification.Name { static let show = Notification.Name("tunti.show") }
