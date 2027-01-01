import UIKit
import WebKit
import QuickLook
import UserNotifications

@main final class AppDelegate: UIResponder, UIApplicationDelegate, UNUserNotificationCenterDelegate {
    var window: UIWindow?; private var rest = UIBackgroundTaskIdentifier.invalid
    func application(_ a: UIApplication, didFinishLaunchingWithOptions o: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        UNUserNotificationCenter.current().delegate = self; Engine.shared.start()
        window = UIWindow(frame: UIScreen.main.bounds); window!.overrideUserInterfaceStyle = .dark; window!.rootViewController = Chat(); window!.makeKeyAndVisible(); return true
    }
    /// iOS gives about half a minute to finish what was going on after the person leaves the app.
    func applicationDidEnterBackground(_ a: UIApplication) { rest = a.beginBackgroundTask { a.endBackgroundTask(self.rest); self.rest = .invalid } }
    func applicationWillEnterForeground(_ a: UIApplication) { if rest != .invalid { a.endBackgroundTask(rest); rest = .invalid }; (window?.rootViewController as? Chat)?.back() }
    func userNotificationCenter(_ c: UNUserNotificationCenter, willPresent n: UNNotification, withCompletionHandler h: @escaping (UNNotificationPresentationOptions) -> Void) { h([.banner, .sound]) }
}

/// The chat: Tunti's own page, served by the Tunti that runs inside this iPhone.
final class Chat: UIViewController, WKNavigationDelegate, WKUIDelegate, WKDownloadDelegate, QLPreviewControllerDataSource {
    private var web: WKWebView!, line = UILabel(), logo = UIImageView(), tries = 0, file: URL?, saved: [ObjectIdentifier: URL] = [:]
    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }
    private let dark = UIColor(red: 9 / 255, green: 12 / 255, blue: 24 / 255, alpha: 1)

    override func viewDidLoad() {
        super.viewDidLoad(); view.backgroundColor = dark
        let c = WKWebViewConfiguration(); c.allowsInlineMediaPlayback = true; c.mediaTypesRequiringUserActionForPlayback = []
        web = WKWebView(frame: .zero, configuration: c); web.navigationDelegate = self; web.uiDelegate = self; web.isOpaque = false; web.backgroundColor = dark; web.scrollView.backgroundColor = dark; web.allowsBackForwardNavigationGestures = true; web.isHidden = true
        web.scrollView.contentInsetAdjustmentBehavior = .never
        line.textColor = UIColor(white: 0.8, alpha: 1); line.numberOfLines = 0; line.textAlignment = .center; line.font = .preferredFont(forTextStyle: .body); line.text = Engine.t("Accendo Tunti…", "Starting Tunti…", "Encendiendo Tunti…")
        for v in [web!, line] as [UIView] { v.translatesAutoresizingMaskIntoConstraints = false; view.addSubview(v) }
        let g = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([web.topAnchor.constraint(equalTo: g.topAnchor), web.leadingAnchor.constraint(equalTo: g.leadingAnchor), web.trailingAnchor.constraint(equalTo: g.trailingAnchor), web.bottomAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor),
                                     line.centerYAnchor.constraint(equalTo: g.centerYAnchor), line.leadingAnchor.constraint(equalTo: g.leadingAnchor, constant: 28), line.trailingAnchor.constraint(equalTo: g.trailingAnchor, constant: -28)])
        NotificationCenter.default.addObserver(forName: .show, object: nil, queue: .main) { [weak self] n in if let f = n.object as? URL { self?.show(f) } }
        wait()
    }
    private func wait() {
        Engine.shared.alive { ok in
            if ok { self.tries = 0; self.open(); return }
            self.tries += 1; if self.tries == 60 { self.line.text = Engine.t("Tunti non si è acceso. Chiudi l'app dalle app recenti e riaprila.", "Tunti did not start. Close the app from the recent apps and open it again.", "Tunti no se ha encendido. Cierra la app desde las recientes y vuelve a abrirla.") }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { self.wait() }
        }
    }
    private func open() { web.load(URLRequest(url: URL(string: Engine.shared.page + "/?token=" + Engine.shared.token)!)) }
    /// After a pause the connection with the engine may have been closed by iOS.
    func back() { Engine.shared.connect(); Engine.shared.alive { ok in if ok && self.web.url == nil { self.open() } } }

    func webView(_ w: WKWebView, didFinish n: WKNavigation!) {
        web.isHidden = false; line.isHidden = true
        let s = Engine.t("Account e app", "Account and app", "Cuenta y app")
        w.evaluateJavaScript("(()=>{const d=document.getElementById('dot');if(!d||document.getElementById('tuntiapp'))return;const a=document.createElement('a');a.id='tuntiapp';a.className='ib';a.href='tunti-app://setup';a.setAttribute('aria-label','\(s)');a.style.cssText='display:inline-flex;align-items:center;justify-content:center;color:inherit';a.innerHTML='<svg class=\"i\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.8\" stroke-linecap=\"round\"><path d=\"M4 7h9M17 7h3M4 17h3M11 17h9\"/><circle cx=\"15\" cy=\"7\" r=\"2.2\"/><circle cx=\"9\" cy=\"17\" r=\"2.2\"/></svg>';d.before(a)})()")
        #if targetEnvironment(simulator)
        w.evaluateJavaScript("JSON.stringify({sicuro:isSecureContext,microfono:!!(navigator.mediaDevices&&navigator.mediaDevices.getUserMedia),titolo:document.title,voce:!!document.getElementById('mic')})") { r, _ in try? "\(r ?? "")".write(toFile: NSTemporaryDirectory() + "prova.json", atomically: true, encoding: .utf8) }
        #endif
        if !UserDefaults.standard.bool(forKey: "visto") { UserDefaults.standard.set(true, forKey: "visto"); Account.check { ok in if !ok { self.setup() } } }
    }
    private func setup() { let n = UINavigationController(rootViewController: Account()); n.overrideUserInterfaceStyle = .dark; present(n, animated: true) }
    func webView(_ w: WKWebView, didFailProvisionalNavigation n: WKNavigation!, withError e: Error) { if (e as NSError).code != 102 && (e as NSError).code != -999 { DispatchQueue.main.asyncAfter(deadline: .now() + 1) { self.wait() } } }
    func webViewWebContentProcessDidTerminate(_ w: WKWebView) { wait() }
    func webView(_ w: WKWebView, decidePolicyFor a: WKNavigationAction, decisionHandler h: @escaping (WKNavigationActionPolicy) -> Void) {
        guard let u = a.request.url else { return h(.cancel) }
        if u.scheme == "tunti-app" { if a.targetFrame?.isMainFrame ?? true { setup() }; return h(.cancel) }
        if a.shouldPerformDownload { return h(.download) }
        if u.absoluteString.hasPrefix(Engine.shared.page + "/") || ["about", "blob", "data"].contains(u.scheme ?? "") { return h(.allow) }
        if let f = a.targetFrame, !f.isMainFrame { return h(u.scheme == "https" ? .allow : .cancel) }
        UIApplication.shared.open(u); h(.cancel)
    }
    func webView(_ w: WKWebView, decidePolicyFor r: WKNavigationResponse, decisionHandler h: @escaping (WKNavigationResponsePolicy) -> Void) { h(r.canShowMIMEType ? .allow : .download) }
    func webView(_ w: WKWebView, createWebViewWith c: WKWebViewConfiguration, for a: WKNavigationAction, windowFeatures f: WKWindowFeatures) -> WKWebView? {
        if let u = a.request.url { if u.absoluteString.hasPrefix(Engine.shared.page + "/") { w.load(a.request) } else { UIApplication.shared.open(u) } }; return nil
    }
    func webView(_ w: WKWebView, requestMediaCapturePermissionFor o: WKSecurityOrigin, initiatedByFrame f: WKFrameInfo, type: WKMediaCaptureType, decisionHandler h: @escaping (WKPermissionDecision) -> Void) { h(o.host == "127.0.0.1" && f.isMainFrame ? .grant : .deny) }
    func webView(_ w: WKWebView, runJavaScriptAlertPanelWithMessage m: String, initiatedByFrame f: WKFrameInfo, completionHandler h: @escaping () -> Void) { let a = UIAlertController(title: nil, message: m, preferredStyle: .alert); a.addAction(UIAlertAction(title: "OK", style: .default) { _ in h() }); present(a, animated: true) }
    func webView(_ w: WKWebView, runJavaScriptConfirmPanelWithMessage m: String, initiatedByFrame f: WKFrameInfo, completionHandler h: @escaping (Bool) -> Void) { let a = UIAlertController(title: nil, message: m, preferredStyle: .alert); a.addAction(UIAlertAction(title: Engine.t("Annulla", "Cancel", "Cancelar"), style: .cancel) { _ in h(false) }); a.addAction(UIAlertAction(title: "OK", style: .default) { _ in h(true) }); present(a, animated: true) }

    // ---- files that Tunti makes: shown, and from there shared or saved
    func webView(_ w: WKWebView, navigationAction a: WKNavigationAction, didBecome d: WKDownload) { d.delegate = self }
    func webView(_ w: WKWebView, navigationResponse r: WKNavigationResponse, didBecome d: WKDownload) { d.delegate = self }
    func download(_ d: WKDownload, decideDestinationUsing r: URLResponse, suggestedFilename n: String, completionHandler h: @escaping (URL?) -> Void) {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString); try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true); let u = dir.appendingPathComponent(n); saved[ObjectIdentifier(d)] = u; h(u)
    }
    func downloadDidFinish(_ d: WKDownload) { if let u = saved.removeValue(forKey: ObjectIdentifier(d)) { show(u) } }
    private func show(_ f: URL) { file = f; let q = QLPreviewController(); q.dataSource = self; (presentedViewController ?? self).present(q, animated: true) }
    func numberOfPreviewItems(in c: QLPreviewController) -> Int { file == nil ? 0 : 1 }
    func previewController(_ c: QLPreviewController, previewItemAt i: Int) -> QLPreviewItem { file! as NSURL }
}

/// Connects Tunti to the person's account: a code to confirm on tunti.eu, or e-mail and password.
final class Account: UITableViewController {
    private var status = "", on = false, code = "", waiting = false, busy = false
    static func api(_ path: String, _ body: [String: String]? = nil, _ done: @escaping ([String: Any]?) -> Void) {
        var r = URLRequest(url: URL(string: Engine.shared.page + path)!, timeoutInterval: 30); r.setValue("tunti_web=" + Engine.shared.token, forHTTPHeaderField: "cookie")
        if let body { r.httpMethod = "POST"; r.setValue("application/json", forHTTPHeaderField: "content-type"); r.httpBody = try? JSONSerialization.data(withJSONObject: body) }
        URLSession.shared.dataTask(with: r) { d, _, _ in let o = d.flatMap { try? JSONSerialization.jsonObject(with: $0) as? [String: Any] }; DispatchQueue.main.async { done(o) } }.resume()
    }
    static func check(_ done: @escaping (Bool) -> Void) { api("/api/device/license") { done($0?["ok"] as? Bool ?? false) } }
    init() { super.init(style: .insetGrouped) }
    required init?(coder: NSCoder) { nil }
    override func viewDidLoad() {
        super.viewDidLoad(); title = "Tunti"; navigationItem.rightBarButtonItem = UIBarButtonItem(title: Engine.t("Vai alla chat", "Go to the chat", "Ir al chat"), style: .done, target: self, action: #selector(out)); refresh()
    }
    @objc private func out() { waiting = false; dismiss(animated: true) }
    private func say(_ s: String) { status = s; tableView.reloadData() }
    private func refresh(_ then: (([String: Any]?) -> Void)? = nil) {
        Account.api("/api/device/license") { s in self.on = s?["ok"] as? Bool ?? false
            self.say(self.on ? Engine.t("Collegato al tuo account.", "Connected to your account.", "Conectado a tu cuenta.") : s?["error"] as? String == "login" ? Engine.t("Collega Tunti al tuo account per attivare il tuo piano.", "Connect Tunti to your account to activate your plan.", "Conecta Tunti a tu cuenta para activar tu plan.") : Engine.t("Il piano non è attivo, o tunti.eu non risponde.", "The plan is not active, or tunti.eu does not answer.", "El plan no está activo, o tunti.eu no responde.")); then?(s) }
    }
    override func numberOfSections(in t: UITableView) -> Int { 2 }
    override func tableView(_ t: UITableView, numberOfRowsInSection s: Int) -> Int { s == 0 ? (on ? 1 : 3) : 1 }
    override func tableView(_ t: UITableView, titleForHeaderInSection s: Int) -> String? { s == 0 ? "Account" : Engine.t("Comandi rapidi", "Shortcuts", "Atajos") }
    override func tableView(_ t: UITableView, titleForFooterInSection s: Int) -> String? {
        s == 0 ? (code.isEmpty ? nil : Engine.t("Nella pagina che si è aperta controlla che il codice sia \(code) e conferma, poi torna qui.", "On the page that opened check that the code is \(code) and confirm, then come back here.", "En la página que se ha abierto comprueba que el código es \(code) y confirma, luego vuelve aquí."))
            : Engine.t("Apple non permette a nessuna app di toccare le altre app. Tunti può aprirle, preparare messaggi e chiamate, e avviare i tuoi Comandi rapidi: crea lì le azioni che vuoi e chiedile a Tunti per nome.", "Apple does not let any app touch the other apps. Tunti can open them, prepare messages and calls, and run your Shortcuts: create there the actions you want and ask Tunti for them by name.", "Apple no permite a ninguna app tocar las demás. Tunti puede abrirlas, preparar mensajes y llamadas, y lanzar tus Atajos: crea allí las acciones que quieras y pídeselas a Tunti por su nombre.")
    }
    override func tableView(_ t: UITableView, cellForRowAt i: IndexPath) -> UITableViewCell {
        let c = UITableViewCell(style: .default, reuseIdentifier: nil); c.textLabel?.numberOfLines = 0; c.tintColor = UIColor(red: 0.51, green: 0.96, blue: 0.23, alpha: 1)
        if i == [0, 0] { c.textLabel?.text = status; c.selectionStyle = .none; c.accessoryType = on ? .checkmark : .none } else { c.textLabel?.textColor = c.tintColor; c.textLabel?.text = i == [0, 1] ? Engine.t("Collega l'account", "Connect the account", "Conectar la cuenta") : i == [0, 2] ? Engine.t("Usa e-mail e password", "Use e-mail and password", "Usar correo y contraseña") : Engine.t("Apri Comandi rapidi", "Open Shortcuts", "Abrir Atajos") }
        return c
    }
    override func tableView(_ t: UITableView, didSelectRowAt i: IndexPath) {
        t.deselectRow(at: i, animated: true); if i == [1, 0] { UIApplication.shared.open(URL(string: "shortcuts://")!) } else if i == [0, 1] { pair() } else if i == [0, 2] { mail() }
    }
    private func pair() {
        guard !busy else { return }; busy = true
        Account.api("/api/device/account/link", [:]) { l in self.busy = false
            guard let s = l?["url"] as? String, let u = URL(string: s), u.scheme == "https" else { return self.say(Engine.t("tunti.eu non risponde. Controlla internet e riprova.", "tunti.eu does not answer. Check the internet and try again.", "tunti.eu no responde. Comprueba internet y vuelve a probar.")) }
            self.code = l?["code"] as? String ?? ""; self.tableView.reloadData(); UIApplication.shared.open(u); if !self.waiting { self.waiting = true; self.poll(300) } }
    }
    private func poll(_ n: Int) {
        guard waiting, n > 0 else { waiting = false; return }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { Account.api("/api/device/account/pair") { p in if p?["over"] as? Bool == true { self.waiting = false; self.code = ""; self.refresh { _ in if self.on { self.dismiss(animated: true) } } } else { self.poll(n - 1) } } }
    }
    private func mail() {
        let a = UIAlertController(title: "Account Tunti", message: nil, preferredStyle: .alert)
        a.addTextField { $0.placeholder = "E-mail"; $0.keyboardType = .emailAddress; $0.textContentType = .username; $0.autocapitalizationType = .none }; a.addTextField { $0.placeholder = "Password"; $0.isSecureTextEntry = true; $0.textContentType = .password }
        a.addAction(UIAlertAction(title: Engine.t("Annulla", "Cancel", "Cancelar"), style: .cancel)); a.addAction(UIAlertAction(title: Engine.t("Entra", "Sign in", "Entrar"), style: .default) { _ in
            Account.api("/api/device/account/password", ["email": a.textFields![0].text ?? "", "password": a.textFields![1].text ?? ""]) { r in if r?["ok"] as? Bool == true { self.refresh() } else { let e = r?["error"] as? String; self.say(e == "wrong" ? Engine.t("E-mail o password sbagliati.", "Wrong e-mail or password.", "Correo o contraseña incorrectos.") : e == "confirm" ? Engine.t("Prima conferma l'account con il link ricevuto via e-mail.", "First confirm your account with the link in the e-mail.", "Primero confirma tu cuenta con el enlace del correo.") : Engine.t("Non collegato. Riprova.", "Not connected. Try again.", "Sin conectar. Vuelve a probar.")) } } }); present(a, animated: true)
    }
}
