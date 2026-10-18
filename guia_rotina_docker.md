# 🐳 Guia Simples: Como Rodar e Manter o Projeto Padronizado (Docker + Limpeza + Git)

Com o **Docker** configurado, o seu projeto agora roda dentro de um container padronizado (com a versão exata do Node e das bibliotecas), garantindo que ele funcione exatamente igual em qualquer computador ou no Codespace, sem sujar o sistema!

---

## 📅 O que você terá que fazer SEMPRE (Rotina Diária)

### Passo 1: Ligar o projeto para programar (Modo Desenvolvimento)
Sempre que abrir o Codespace para trabalhar no portfólio, rode no terminal:

```bash
npm run docker:dev
```
*(Ou diretamente: `docker compose up`)*

* **O que acontece:** O Docker sobe o servidor na porta **5173** (`http://localhost:5173`).
* **Atualização Automática (Hot-Reload):** Tudo o que você editar e salvar na pasta `src/` atualiza na hora no navegador, sem precisar reiniciar nada!
* **Para desligar quando terminar:** Aperte `Ctrl + C` no terminal ou rode:
  ```bash
  npm run docker:down
  ```

---

### Passo 2: Se precisar instalar uma biblioteca nova
Como o projeto está padronizado no Docker, quando instalar um pacote novo (ex: `npm install nova-lib`), reconstrua o container rodando:

```bash
npm run docker:dev
```
*(Ele já tem a flag `--build`, então atualiza o container automaticamente).*

---

### Passo 3: Testar como ficará no ar (Modo Produção - Opcional)
Se quiser testar a versão final otimizada (como ela fica publicada com servidor **Nginx** na porta **8080**):

```bash
npm run docker:prod
```
* Para desligar depois do teste: `docker compose --profile prod down`

---

### Passo 4: Salvar e subir suas alterações para o GitHub
Depois de programar e testar, siga o fluxo padrão das suas branches (`dev` ➔ `main`):

```bash
# 1. Salvar na branch dev
git checkout dev
git add .
git commit -m "feat: descreva sua alteração aqui"
git push origin dev

# 2. Quando estiver tudo pronto para atualizar o portfólio principal (main)
git checkout main
git pull origin main
git merge dev
git push origin main

# 3. Voltar para a dev
git checkout dev
```

---

## 🧹 Como Fazer Limpeza Quando o Codespace Ficar Cheio

Sempre que notar o Codespace pesado ou quiser liberar espaço em disco rapidamente, basta rodar **um único comando** que já deixamos pronto no projeto:

```bash
npm run clean
```

### O que esse comando limpa sozinho?
1. Apaga a pasta temporária `dist/` de builds antigos;
2. Limpa o cache do `npm`;
3. Remove containers parados, redes não usadas e caches de imagem antigos do Docker (`docker system prune -f`).

### Limpeza Pesada (Caso precise liberar vários GBs extras)
Se algum dia precisar de uma faxina profunda no sistema do Codespace, copie e cole este comando no terminal:

```bash
npm run clean && rm -rf ~/.cache/* && docker system prune -af --volumes && df -h /
```
*(O final `df -h /` mostrará na tela exatamente quantos GB livres você tem!)*

---

## ⚡ Cola Rápida de Comandos

| O que você quer fazer | Comando |
| :--- | :--- |
| **Rodar o projeto (programar)** | `npm run docker:dev` |
| **Rodar em 2º plano (terminal livre)** | `npm run docker:up` |
| **Parar o Docker** | `npm run docker:down` |
| **Testar versão final (Produção)** | `npm run docker:prod` |
| **Limpar espaço do Codespace** | `npm run clean` |
| **Ver espaço livre no disco** | `df -h /` |

