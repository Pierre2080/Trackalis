const mysql = require('mysql2/promise')

const pool = mysql.createPool({
  host: 'localhost',
  port: 3306,
  user: 'root',
  password: '',
  database: 'trackalisdb',
  waitForConnections: true,
  connectionLimit: 10
})

const addConta = async (conta) => {
  const sql = "INSERT INTO conta (nome_usuario, email, senha_hash) VALUES (?, ?, ?)"
  const valores = [conta.nome, conta.email, conta.senha_hash]
  const [resultado] = await pool.execute(sql, valores)
  return resultado.insertId
}

module.exports = { addConta }