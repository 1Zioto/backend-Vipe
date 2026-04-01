module.exports = {
  apps: [
    {
      name: 'cloudflared',
      script: 'cloudflared',
      args: 'tunnel run --token eyJhIjoiZTBhYTJmMDk0ZDBiMTRhOTllZmRlOWEwMGEyNGRmNmYiLCJ0IjoiZmM4MmZmYjAtODFmOS00ZmRiLWJiZmMtMjRmNmUxZTdlN2E0IiwicyI6Ik1XVTFNMlZsTlRndE16WmpNUzAwWWpoa0xXSTRZVEl0WTJKbFpqYzFNR0kwWmpsaiJ9',
      interpreter: 'none',
      autorestart: true,
      watch: false
    }
  ]
}