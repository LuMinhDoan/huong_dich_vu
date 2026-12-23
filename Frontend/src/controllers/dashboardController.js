const {sequelize,Sequelize}=require('../models');
const select=sql=>sequelize.query(sql,{type:Sequelize.QueryTypes.SELECT});
async function getDashBoard(req,res,next){
 try {
  const [rows,inventory,customers]=await Promise.all([
   select(`SELECT o.id, DATE_FORMAT(o.order_date,'%Y-%m-%d') AS day, HOUR(o.order_date) AS hour,
   o.tour_Id AS code, t.name AS title, t.destination AS place, u.id AS uid, u.name AS client,
   CAST(x.status AS SIGNED) AS status, o.total_price AS amount, o.total_member AS guests,
   p.name AS vehicle, (o.note='3TV-DEMO-20261222') AS sample
   FROM tour_order o JOIN user_tour_order x ON x.tour_order_Id=o.id
   JOIN tour t ON t.id=o.tour_Id JOIN user u ON u.id=x.user_Id
   LEFT JOIN transport p ON p.id=t.transport_id ORDER BY o.order_date`),
   select('SELECT t.id AS code,t.name AS title,k.name AS category FROM tour t LEFT JOIN tour_type k ON k.id=t.tour_type_id'),
   select('SELECT count(*) AS n FROM user WHERE role=0')
  ]);
  res.set('Cache-Control','private, no-store');
  return res.render('admin/dashboard.ejs',{data:{rows,inventory,totalAccountCustomer:customers[0].n}});
 }catch(error){next(error)}
}
module.exports={getDashBoard};
