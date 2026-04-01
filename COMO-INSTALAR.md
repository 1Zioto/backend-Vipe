# 🚀 Instalação do Backend — Windows AWS

## Passo 1 — Instalar Node.js (se não tiver)

1. Acesse: https://nodejs.org/en/download
2. Baixe a versão **LTS** para Windows (64-bit)
3. Instale com as opções padrão
4. Abra o CMD e teste: `node --version`

---

## Passo 2 — Copiar arquivos para o servidor

Copie esta pasta inteira para o servidor, por exemplo em:
```
C:\vipe-backend\
```

---

## Passo 3 — Liberar MySQL para conexões do backend

Como o backend roda no **mesmo servidor** que o MySQL,
a conexão já usa `127.0.0.1` — não precisa liberar firewall.

Mas rode o SQL abaixo para garantir as permissões do usuário:

1. Abra o MySQL Workbench ou CMD com MySQL
2. Execute o arquivo `liberar-mysql.sql`

---

## Passo 4 — Instalar e iniciar o backend

Abra o CMD **como Administrador** na pasta `C:\vipe-backend\` e rode:

```cmd
npm install
node server.js
```

Você verá:
```
✅ Usuário padrão criado: admin@vipe.com.br / vipe@2024
🚢  Vipe Transportes rodando em http://localhost:3000
```

---

## Passo 5 — Rodar como serviço permanente (recomendado)

Para o backend iniciar automaticamente com o Windows:

```cmd
instalar-pm2-servico.bat
```

Depois disso, mesmo reiniciando o servidor, o backend sobe sozinho.

---

## Passo 6 — Liberar porta 3000 no Windows Firewall

1. Abra **Windows Defender Firewall** → Regras de Entrada
2. Nova Regra → Porta → TCP → Porta específica: **3000**
3. Permitir conexão → Aplicar para todos os perfis
4. Nome: `Vipe Backend API`

---

## Passo 7 — Testar

No navegador ou Postman, acesse:
```
http://98.80.70.12:3000/health
```
Deve retornar: `{"status":"ok"}`

---

## Dados de acesso padrão

- **Email:** admin@vipe.com.br
- **Senha:** vipe@2024

