// the menu of the free models: node menu.mjs [id to choose]
import fs from "node:fs"; import os from "node:os"; const k=JSON.parse(fs.readFileSync(os.homedir()+"/.tunti/settings.json","utf8")).webServer.token,H={cookie:"tunti_web="+k,"content-type":"application/json"};
const U="http://127.0.0.1:20300/api/chat-model"; const r=process.argv[2]?await fetch(U,{method:"POST",headers:H,body:JSON.stringify({id:process.argv[2]})}):await fetch(U,{headers:H}); console.log(r.status,JSON.stringify(await r.json(),null,0).slice(0,3500));
