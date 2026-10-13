# 🚀 Guia Prático: Como Subir o Projeto para o GitHub (`dev` ➔ `main`)

Este guia mostra o passo a passo exato do seu fluxo de trabalho com duas branches:
* **`dev` (Desenvolvimento):** Onde você programa, testa e salva o progresso do dia a dia.
* **`main` (Principal / Produção):** Onde fica apenas a versão pronta, testada e oficial do seu portfólio.

---

## 🔄 Visão Geral do Fluxo

```text
[1. Programar na branch dev]
        │
        ▼
[2. Salvar (commit) e subir a dev para o GitHub]
        │
        ▼
[3. Trocar para a branch main]
        │
        ▼
[4. Juntar (merge) o conteúdo da dev na main e subir para o GitHub]
        │
        ▼
[5. Voltar para a branch dev para continuar trabalhando]
```

---

## 🛠️ Etapa 1: Salvar e subir suas alterações na branch `dev`

Sempre que estiver desenvolvendo ou terminar uma tarefa, siga estes comandos:

### 1. Garantir que você está na branch `dev`
```bash
git checkout dev
```
* **O que faz:** Muda para a branch `dev` (se você já estiver nela, o Git apenas avisará `Already on 'dev'`).

### 2. Verificar quais arquivos foram alterados
```bash
git status
```
* **O que faz:** Mostra em vermelho os arquivos que você modificou, criou ou apagou.

### 3. Adicionar todos os arquivos para o pacote de envio
```bash
git add .
```
* **O que faz:** Prepara todas as alterações do projeto para serem salvas.

### 4. Salvar as alterações com uma mensagem descritiva (Commit)
```bash
git commit -m "feat: adiciona seção de projetos e atualiza dados"
```
* **O que faz:** Registra um ponto na história do projeto com a explicação do que foi feito.

### 5. Enviar a branch `dev` para o GitHub
```bash
git push origin dev
```
* **O que faz:** Sobe tudo o que você salvou na sua `dev` local para a branch `dev` lá no GitHub.

---

## 🏆 Etapa 2: Passar o que está pronto da `dev` para a `main`

Quando você terminar uma funcionalidade, testar com `npm run build` e quiser atualizar o projeto principal (`main`):

### 1. Trocar para a branch principal (`main`)
```bash
git checkout main
```
* **O que faz:** Sai da branch `dev` e entra na branch `main`.

### 2. Atualizar a `main` local (por segurança)
```bash
git pull origin main
```
* **O que faz:** Garante que a sua `main` do computador está sincronizada com a `main` do GitHub antes de juntar os arquivos.

### 3. Trazer tudo da `dev` para dentro da `main` (Merge)
```bash
git merge dev
```
* **O que faz:** Copia todas as atualizações prontas da branch `dev` para dentro da `main`.

### 4. Subir a `main` atualizada para o GitHub
```bash
git push origin main
```
* **O que faz:** Publica a versão oficial atualizada na branch principal do GitHub.

---

## 🔙 Etapa 3: Voltar para a `dev` (Importante!)

Logo após atualizar a `main`, **volte imediatamente para a `dev`** para não correr o risco de programar direto na `main` na próxima vez:

```bash
git checkout dev
```

---

## ⚡ Cola Rápida (Resumo para copiar e colar)

### 💻 No dia a dia (salvando na `dev`):
```bash
git checkout dev
git add .
git commit -m "sua mensagem aqui"
git push origin dev
```

### 🚀 Quando estiver pronto (levando da `dev` para a `main`):
```bash
git checkout main
git pull origin main
git merge dev
git push origin main
git checkout dev
```

---

## 💡 Dica: Padrão de nomes para o `git commit -m "..."`

Usar prefixos deixa seu histórico no GitHub muito mais organizado e profissional para recrutadores:

| Prefixo | Quando usar | Exemplo |
| :--- | :--- | :--- |
| **`feat:`** | Nova funcionalidade ou seção | `git commit -m "feat: cria componente de menu"` |
| **`fix:`** | Correção de algum erro/bug | `git commit -m "fix: corrige link quebrado no rodapé"` |
| **`style:`** | Ajustes visuais, cores e CSS | `git commit -m "style: ajusta responsividade dos cards"` |
| **`docs:`** | Alterações em arquivos `.md` | `git commit -m "docs: atualiza guia de estrutura"` |
| **`chore:`** | Atualização de pacotes/configuração | `git commit -m "chore: atualiza dependências do projeto"` |

