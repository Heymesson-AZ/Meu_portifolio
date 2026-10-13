# 🚀 Guia Prático: Estrutura do Portfólio React (Orientado a Dados)

Este guia documenta a organização atual do projeto **Meu Portfólio**, explicando:
1. Como a estrutura de pastas está organizada e o papel de cada diretório.
2. Como funciona a pasta `src/data/` para um portfólio orientado a dados (`.json`).
3. Para que serve cada biblioteca instalada no `package.json` (com exemplos práticos).
4. Os comandos essenciais para desenvolver, verificar, atualizar e publicar o projeto.

---

## 🛠️ 1. Comandos de Instalação e Configuração

Caso precise recriar ou instalar o projeto em outro computador:

### Passo 1: Instalar todas as dependências do `package.json`
```bash
npm install
```
* **O que faz:** Baixa e instala na pasta `node_modules/` todas as bibliotecas e ferramentas listadas no `package.json`.

### Passo 2: Caso queira instalar manualmente o pacote completo de bibliotecas usadas no projeto
```bash
npm install axios bootstrap lucide-react prop-types react-awesome-reveal react-bootstrap react-dark-mode-toggle react-icons react-markdown react-router-dom react-social-icons styled-components typewriter-effect
```

### Passo 3: Iniciar o servidor de desenvolvimento
```bash
npm run dev
```
* **O que faz:** Inicia o servidor local do **Vite** (geralmente em `http://localhost:5173`) com atualização instantânea (*HMR*).

---

## 📂 2. Mapa das Pastas do Projeto

Abaixo está a árvore de diretórios oficial e organizada do portfólio:

```text
Meu_portifolio/
├── public/                              # Arquivos públicos estáticos (acessíveis direto por "/")
│   ├── favicon.svg
│   └── icons.svg
├── src/                                 # Código-fonte principal da aplicação React
│   ├── assets/                          # Imagens e mídias organizadas por categoria
│   │   ├── imagensProjetos/             # Prints e capas dos projetos
│   │   ├── imagensTecnologias/          # Logos das linguagens e ferramentas
│   │   └── perfil/                      # Fotos de perfil / avatar
│   ├── components/                      # Componentes visuais reutilizáveis em todo o site
│   │   ├── botaoModoEscuro/
│   │   │   ├── BotaoModoEscuro.jsx
│   │   │   └── botaoModoEscuro.module.css
│   │   ├── menu/
│   │   │   ├── Menu.jsx
│   │   │   └── Menu.module.css
│   │   └── rodape/
│   │       ├── Rodape.jsx
│   │       └── Rodape.module.css
│   ├── data/                            # Dados do portfólio em formato JSON (Data-Driven)
│   │   ├── educacao.json                # Formação acadêmica e cursos
│   │   ├── experiencia.json             # Histórico profissional e experiências
│   │   ├── habilidades.json             # Lista de tecnologias e categorias
│   │   ├── home.json                    # Nome, cargos (typewriter) e redes sociais
│   │   ├── projetos.json                # Lista de projetos com descrição, tags e links
│   │   ├── rotas.json                   # Links de navegação do Menu (Navbar)
│   │   └── sobreMim.json                # Texto de apresentação pessoal
│   ├── hooks/                           # Hooks customizados do React (sempre iniciam com "use")
│   │   └── useModoEscuro.js             # Lógica de estado do tema claro/escuro
│   ├── pages/                           # Páginas e seções principais do portfólio
│   │   ├── educacao/
│   │   ├── experiencia/
│   │   ├── habilidades/
│   │   ├── projetos/
│   │   └── sobreMim/
│   ├── styles/                          # Estilos globais e configurações de tema
│   ├── App.css                          # Estilos específicos do componente App
│   ├── App.jsx                          # Componente raiz que integra o layout e as rotas
│   ├── index.css                        # Estilos e resets globais da aplicação
│   └── main.jsx                         # Ponto de entrada que conecta o React ao index.html
├── .oxlintrc.json                       # Configuração do linter ultrarrápido Oxlint
├── estrutura_projeto.md                 # Este guia de referência da estrutura do projeto
├── subir_projeto.md                     # Guia passo a passo para subir o projeto no GitHub (dev -> main)
├── README.md                            # Documentação inicial do repositório
├── index.html                           # HTML base onde o React é montado
├── package.json                         # Lista de dependências, versões e scripts do projeto
└── vite.config.js                       # Configurações do empacotador Vite
```

---

## 🗂️ 3. Como usar a pasta `src/data/` (Portfólio Orientado a Dados)

Com a abordagem simples via `src/data/`, você não precisa mexer no código JSX toda vez que quiser adicionar um novo projeto, curso ou experiência — basta editar o arquivo `.json` correspondente!

### Exemplo prático de uso em uma página (`src/pages/projetos/Projetos.jsx`):

```jsx
import dadosProjetos from '../../data/projetos.json';

function Projetos() {
  return (
    <section>
      <h2>Meus Projetos</h2>
      {dadosProjetos.projetos.map((projeto) => (
        <article key={projeto.id}>
          <h3>{projeto.titulo}</h3>
          <p>{projeto.descricao}</p>
        </article>
      ))}
    </section>
  );
}

export default Projetos;
```

---

## 📚 4. Bibliotecas Instaladas: Para que serve cada uma?

Todas as bibliotecas abaixo já estão instaladas e atualizadas no `package.json`:

### 🧭 Navegação e Conexão com Dados

#### 1. `react-router-dom` (`^7.18.4`)
* **Para que serve:** Gerencia as rotas e navegação entre páginas (ex.: `/`, `/projetos`, `/sobre`) sem recarregar o navegador (*Single Page Application*).

#### 2. `axios` (`^1.20.0`)
* **Para que serve:** Faz requisições HTTP para APIs externas (por exemplo, buscar seus repositórios automaticamente da API do GitHub).

---

### 🎨 Estilização, Layout e Tema Escuro

#### 3. `bootstrap` (`^5.3.8`) + `react-bootstrap` (`^2.10.10`)
* **Para que serve:** Fornece sistema de Grid responsivo (`Container`, `Row`, `Col`) e componentes prontos (`Navbar`, `Card`, `Button`, `Modal`) adaptados para React.
* **Como importar o CSS do Bootstrap (ex.: no `main.jsx`):**
  ```jsx
  import 'bootstrap/dist/css/bootstrap.min.css';
  ```

#### 4. `styled-components` (`^6.6.0`)
* **Para que serve:** Permite criar componentes estilizados com CSS dentro do próprio JavaScript (*CSS-in-JS*) e facilita a troca dinâmica de cores usando `ThemeProvider` (ideal para o modo escuro).

#### 5. `react-dark-mode-toggle` (`^0.2.0`)
* **Para que serve:** Componente pronto de botão animado (sol/lua) para alternar entre modo claro e modo escuro.

---

### ✨ Ícones Visuais e Redes Sociais

#### 6. `lucide-react` (`^1.55.0`)
* **Para que serve:** Coleção moderna, leve e personalizável de ícones para interface.
* **Exemplo de uso:**
  ```jsx
  import { Code2, Mail, ExternalLink } from 'lucide-react';
  ```

#### 7. `react-icons` (`^5.7.0`)
* **Para que serve:** Reúne milhares de ícones de pacotes famosos (FontAwesome, Devicons, Simple Icons — ótimo para mostrar logos de linguagens como React, JS, Python, Node na seção de Habilidades).

#### 8. `react-social-icons` (`^6.27.0`)
* **Para que serve:** Renderiza automaticamente botões/ícones de redes sociais (GitHub, LinkedIn, Instagram, WhatsApp) apenas passando a URL do seu perfil.
* **Exemplo de uso:**
  ```jsx
  import { SocialIcon } from 'react-social-icons';

  <SocialIcon url="https://linkedin.com/in/seu-usuario" target="_blank" />
  ```

---

### 🎬 Animações e Conteúdo Dinâmico

#### 9. `react-awesome-reveal` (`^4.3.1`)
* **Para que serve:** Cria animações suaves (`Fade`, `Slide`, `Zoom`) quando os elementos aparecem na tela conforme o usuário rola a página.

#### 10. `typewriter-effect` (`^2.22.0`)
* **Para que serve:** Cria o efeito de texto sendo digitado automaticamente (muito usado no topo do portfólio para alternar frases definidas no `src/data/home.json`).

#### 11. `react-markdown` (`^10.1.0`)
* **Para que serve:** Converte textos escritos em Markdown (`.md`) para elementos HTML dentro do React.

#### 12. `prop-types` (`^15.8.1`)
* **Para que serve:** Documenta e valida os tipos das propriedades (`props`) recebidas pelos componentes React.

---

## ⚡ 5. Comandos do Dia a Dia

| Comando | Quando usar? |
| :--- | :--- |
| `npm run dev` | **Para programar:** Inicia o servidor local com recarregamento automático no navegador. |
| `npm run lint` | **Para verificar erros:** Roda o `oxlint` para encontrar variáveis não usadas ou problemas no código. |
| `npm run build` | **Para publicar:** Compila e otimiza o site gerando a pasta `dist/` pronta para deploy (Vercel, Netlify, GitHub Pages). |
| `npm run preview` | **Para testar a versão final:** Abre localmente o conteúdo compilado da pasta `dist/`. |
| `npm outdated` | **Para checar atualizações:** Verifica se alguma biblioteca possui versão mais nova disponível. |
| `npm update` | **Para atualizar pacotes:** Atualiza as bibliotecas instaladas dentro das faixas de versão do `package.json`. |
