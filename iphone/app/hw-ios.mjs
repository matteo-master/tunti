// What Tunti knows about the machine, inside the iPhone app. The original file stays beside this one as hw-base.mjs.
import * as o from "./hw-base.mjs";
export * from "./hw-base.mjs";
let done = false;
export function hardware(again) {
  const h = o.hardware(again); if (done && !again) return h; done = true;
  Object.assign(h, { os: "ios", board: "phone", model: process.env.TUNTI_IOS_MODEL || "iPhone", system: process.env.TUNTI_IOS_SYSTEM || "iOS", screen: true, session: "ios" });
  Object.assign(h.bins, { "xdg-open": "xdg-open" }); Object.assign(h.can, { shell: false, openThings: true, see: false, mouse: false, phone: false, usbSerial: false, microphone: true });
  return h;
}
hardware();
export const hardwareNote = ({ workspace, link }) => { const h = hardware(); return "\n\nYOU RUN ON: " + h.model + ", " + h.system + ", INSIDE THE TUNTI APP FOR iPHONE. This is NOT a computer: no PowerShell, no bash, no Python, no git, no other programs, and nothing can be installed. "
  + "What works: Tunti's file tools (write, read, edit files), web search and pages, websites and games in HTML and JavaScript, run_js (JavaScript), pictures, connectors, and the person's other Tunti devices. Python or shell jobs: do them in JavaScript, or say they need Tunti on a computer. "
  + "ON THE PHONE ITSELF, run_shell accepts ONE simple command at a time: open <address> (any app that has one: https://..., tel:, sms:+39...&body=..., mailto:, maps://?q=..., whatsapp://send?text=..., instagram://user?username=..., spotify:search:..., youtube://..., App-prefs:), "
  + "open 'shortcuts://run-shortcut?name=NAME&input=text&text=TEXT' (runs a Shortcut the person already has: that is the way to lights, alarms, messages, focus modes), termux-battery-status, termux-torch on|off, termux-vibrate, termux-brightness 0-100, termux-notification -t title -c text, termux-toast text, termux-clipboard-set text, termux-tts-speak text. open_path and open_app with an address do the same. "
  + "Apple does not let any app tap, type or read the screen inside other apps: never claim you did it. Prepare the message or the page, open the right app with the text ready, and say that the person presses send. "
  + "iOS pauses Tunti shortly after the person leaves the app: for long jobs ask them to keep it open. "
  + "Your workspace is " + workspace + " (the person sees it in the iPhone's Files app: On My iPhone > Tunti); its files open in the app at " + link + "."; };
export function capabilityList(control, lang = "it") {
  const i = { it: 0, es: 2 }[lang] ?? 1, L = [
    [["File e progetti", "Files and projects", "Archivos y proyectos"], true], [["Ricerca e pagine web", "Web search and pages", "Búsqueda y páginas web"], true], [["Siti, giochi e codice web", "Websites, games and web code", "Webs, juegos y código web"], true],
    [["Aprire app, chiamate, messaggi pronti e Comandi rapidi", "Open apps, calls, ready messages and Shortcuts", "Abrir apps, llamadas, mensajes listos y Atajos"], true], [["Torcia, notifiche, appunti, voce", "Torch, notifications, clipboard, voice", "Linterna, notificaciones, portapapeles, voz"], true],
    [["Toccare e scrivere nelle altre app", "Tap and type in other apps", "Tocar y escribir en otras apps"], false, ["Apple non lo permette a nessuna app", "Apple does not allow it to any app", "Apple no lo permite a ninguna app"]], [["Programmi da computer (Python, terminale)", "Computer programs (Python, terminal)", "Programas de ordenador (Python, terminal)"], false, ["usa Tunti su un computer", "use Tunti on a computer", "usa Tunti en un ordenador"]]];
  return L.map(([w, on, why]) => ({ what: w[i], on, why: on ? "" : why[i] }));
}
