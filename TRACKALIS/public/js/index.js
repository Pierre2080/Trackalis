(async()=>{
  const db=require("./db.js")
  console.log("Adicionar conta")
  const nom="miku frango"
  const email="mkfr@rodrifranguete.mk"
  const pass="12345678910"
  await db.addConta({nome:nom, email:email, senha_hash:pass})
})()