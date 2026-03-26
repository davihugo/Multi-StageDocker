const express = require('express')
const app = express()
const PORT = 3000

app.get('/api/hello', (req, res) => {
  res.json({
    message: 'Olá do backend!',
    info: 'Esta resposta veio do container "backend" (Node + Express).',
    passouPeloNginx: true,
  })
})

app.get('/api/time', (req, res) => {
  res.json({
    agora: new Date().toISOString(),
    info: 'nginx recebeu a requisição e encaminhou para cá via proxy_pass.',
  })
})

app.listen(PORT, () => {
  console.log(`Backend rodando na porta ${PORT}`)
  console.log('Rotas disponíveis: GET /api/hello  |  GET /api/time')
})
