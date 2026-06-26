const cds = require('@sap/cds');
const { SELECT } = cds.ql;module.exports = cds.service.impl(async function () {
  const db = cds.db;
  const { Books } = this.entities;

 
this.on('READ', 'Books', async (req) => {
   console.log("Handler triggered ✅");
  const results = await cds.run(req.query);
    console.log("Data returned:", results);
  return results;
});
//before
this.before('CREATE', 'Books', async (req) => {
  console.log("Before Create Handler triggered");
  if(req.data.price < 0){
    req.error(400, "Price cannot be negative");
  }
  if(!req.data.title || !req.data.author){
    req.error(400, "Title and Author are required fields");
  }
  console.log("Before Create Handler completed");
});
// Create
this.on('CREATE','Books', async (req) => {
  let results = [];
  results = await db.run(
      INSERT.into(Books).entries(req.data
      )).then((resolve,reject)=>{
          if(resolve){
              console.log("Data inserted successfully ✅");
              return req.data;
          }else{
             return req.error(500, "Error inserting data ❌");
          }
      }).catch((err)=>{
          console.log("Error inserting data ❌", err);
          return req.error(500, "Error inserting data ❌");
      });
  console.log("Data created:", results);
  return results;
});

});