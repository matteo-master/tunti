// A new Mac has python3, git, make and the compilers only in name: until Apple's command line tools are installed they do nothing
// but open a window. Tunti knows it before, works without them, and asks once only when they are really needed.
import { spawnSync } from "node:child_process"; import fs from "node:fs"; import path from "node:path";

const SHIMS = "python3|pip3|git|make|gmake|clang|clang\\+\\+|gcc|g\\+\\+|cc|c\\+\\+|cpp|swift|swiftc|ld|lldb|m4|svn|flex|bison";
let have = process.platform !== "darwin", at = 0;
export function appleToolsMissing() {
  if (have) return false;
  if (Date.now() - at > 5000) { at = Date.now(); have = spawnSync("/usr/bin/xcode-select", ["-p"], { timeout: 10000, stdio: "ignore" }).status === 0; }
  return !have;
}
const real = (n) => String(process.env.PATH || "").split(":").concat("/opt/homebrew/bin", "/usr/local/bin").some((d) => d && d !== "/usr/bin" && fs.existsSync(path.join(d, n)));
/** The name of the empty program a command would call, or "". */
export function appleShim(command) {
  const re = new RegExp("(?:^|[;&|(`\\n]|\\$\\()\\s*(?:(?:env|time|nohup|exec|command|then|do|else)\\s+|\\w+=\\S*\\s+)*(?:/usr/bin/)?(" + SHIMS + ")(?=[\\s;&|)]|$)", "g");
  for (const m of String(command || "").matchAll(re)) if (!real(m[1])) return m[1];
  return "";
}
export const APPLE_NOTE = "This Mac does not have Apple's command line tools: python3, pip3, git, make and the compilers do NOT work here. Work without them: run_js (Node.js) for calculations, data and files, draw_svg for pictures and icons. ";
export const appleRefusal = (name) => "Not run: " + name + " is only an empty name on this Mac, because Apple's command line tools are not installed. Do the job without it now, and do not ask the person: run_js (Node.js) for calculations, data and files, draw_svg for emotes, icons and drawings. "
  + "Only if the person wants a program in Python or a compiler, call install_deps {action:'install', name:'cpp', why:'<what it is needed for>'}: it asks once and opens Apple's own window.";
export function openAppleWindow() {
  spawnSync("/usr/bin/xcode-select", ["--install"], { timeout: 15000, stdio: "ignore" });
  throw new Error("Apple's window is open on the Mac now. Nothing else to do: answer in one or two sentences that in that window they press Install and wait some minutes, and that they write to you when it is finished. Stop there, try no other command");
}
