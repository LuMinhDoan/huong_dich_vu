const fs = require('fs');
const {spawn} = require('child_process');
process.chdir(__dirname);
const db = require('./Frontend/node_modules/dotenv').parse(fs.readFileSync('Frontend/.env'));
if (!db.DB_PASSWORD || !db.DB_USER) throw Error('Check Frontend/.env');
const backend = spawn('cmd.exe',['/d','/c','mvn -Daether.syncContext.named.factory=rwlock-local -Daether.syncContext.named.nameMapper=static spring-boot:run'],{
  cwd:'Backend',stdio:['inherit','pipe','inherit'],env:{...process.env,SPRING_DATASOURCE_USERNAME:db.DB_USER,
  SPRING_DATASOURCE_PASSWORD:db.DB_PASSWORD,SPRING_JPA_HIBERNATE_DDL_AUTO:'none',
  SPRING_DATASOURCE_URL:'jdbc:mysql://' + db.DB_HOST + ':' + db.DB_PORT + '/' + db.DB_NAME}});
let front;
backend.on('exit',code=>{front?.kill();process.exitCode=code || 0});
let tail='';
backend.stdout.on('data',chunk=>{
  process.stdout.write(chunk);
  tail=(tail+chunk).slice(-4096);
  if(!front && tail.includes('Started Main in ')){
    front=spawn(process.execPath,['src/server.js'],{cwd:'Frontend',stdio:'inherit'});
  }
});

