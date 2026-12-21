
const http=require('http'),fs=require('fs'),path=require('path');
const PORT=process.env.PORT||3000, DATA=process.env.DATA_FILE||path.join(__dirname,'data','state.json');
const seed=JSON.parse(fs.readFileSync(path.join(__dirname,'data','seed.json'),'utf8'));
function load(){try{return JSON.parse(fs.readFileSync(DATA,'utf8'))}catch{return JSON.parse(JSON.stringify(seed.state))}}
function save(s){fs.mkdirSync(path.dirname(DATA),{recursive:true});fs.writeFileSync(DATA,JSON.stringify(s,null,2))}
let state=load();
const types={'.html':'text/html; charset=utf-8','.js':'text/javascript','.css':'text/css','.json':'application/json'};
http.createServer((req,res)=>{
 const u=new URL(req.url,'http://x');
 if(u.pathname==='/api/state'&&req.method==='GET'){res.writeHead(200,{'Content-Type':'application/json'});return res.end(JSON.stringify({content:seed.content,state}))}
 if(u.pathname==='/api/state'&&req.method==='POST'){let b='';req.on('data',c=>b+=c);req.on('end',()=>{try{state=JSON.parse(b);save(state);res.writeHead(200,{'Content-Type':'application/json'});res.end('{"ok":true}')}catch(e){res.writeHead(400);res.end('bad json')}});return}
 if(u.pathname==='/healthz'){res.writeHead(200);return res.end('ok')}
 let f=u.pathname==='/'?'index.html':u.pathname.slice(1);
 const fp=path.join(__dirname,'public',f);
 if(!fp.startsWith(path.join(__dirname,'public'))||!fs.existsSync(fp)){res.writeHead(404);return res.end('not found')}
 res.writeHead(200,{'Content-Type':types[path.extname(fp)]||'text/plain'});res.end(fs.readFileSync(fp));
}).listen(PORT,()=>console.log('listening on '+PORT));
