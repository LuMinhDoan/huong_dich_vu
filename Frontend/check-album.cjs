const fs=require('fs'),path=require('path'),assert=require('node:assert/strict');
const dir=path.join(__dirname,'src/public/studio/tour-album');
const gallery=fs.readFileSync(path.join(dir,'gallery.js'),'utf8');
const load=name=>JSON.parse(gallery.match(new RegExp('const '+name+' = (.*);'))[1]);
const albums=load('albums'),sources=load('sources');
const sql=fs.readFileSync(path.join(__dirname,'../Access/database_HDV.sql'),'utf8');
const ids=[...sql.matchAll(/INSERT INTO `tour` SET `id` = '([^']+)'/g)].map(m=>m[1]);
assert.deepEqual(ids.sort(),Object.keys(albums).sort());
for(const keys of Object.values(albums)){
  assert.ok(keys.length);
  for(const key of keys) assert.ok(sources[key],key);
}
const local=Object.values(sources).filter(url=>url.startsWith('/studio/tour-album/'));
for(const url of local){
  const data=fs.readFileSync(path.join(dir,path.basename(url)));
  assert.equal(data.readUInt16BE(0),0xffd8);
  assert.equal(data.readUInt16BE(data.length-2),0xffd9);
}
assert.doesNotMatch(sql,/INSERT INTO `(user|member|tour_order|user_tour_order)`/i);
console.log(ids.length,'tours,',local.length,'local JPEGs');
