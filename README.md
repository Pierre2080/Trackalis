<p align="center">
  <img src="../docs/logo.png" alt="Trackalis" width="360">
</p>

# Trackalis

Plataforma web para organizar, avaliar e acompanhar **filmes, séries, animes e jogos** num único sítio.

Projeto de Aptidão Profissional (PAP) — Curso Profissional TGPSI, 12.º ano, ano letivo 2026/2027.

- **Autor:** Pierre Serrato Teixeira
- **Professor orientador:** Jorge Silva

---

## O problema

Quem consome vários tipos de conteúdo (filmes, séries, animes e jogos) acaba por ter de saltar de site em site para organizar tudo o que vê e joga. O Trackalis resolve este problema ao reunir tudo numa única plataforma web.

## Funcionalidades

### Essenciais

- **Registo, login e gestão de perfil**
- **Pesquisa de conteúdos**
- **Bibliotecas (watchlists) pessoais:** controlar o que já viu, o que está a ver e o que quer ver
- **Notas e críticas:** avaliar títulos e consultar as opiniões de outros utilizadores
- **Estatísticas pessoais:** por exemplo, o número de filmes vistos ou de jogos jogados
- **Recomendações:** sugestões de títulos semelhantes, com base nos géneros que o utilizador consome

### Extras (se o tempo permitir)

- **Comunidades:** área de interação onde se partilham pequenos clipes de momentos divertidos
- **Ranking** entre utilizadores
- **Estatísticas mais detalhadas**
- **Secção de destaques:** o que está a ser mais visto e em alta na plataforma

## Tipos de utilizador

| Tipo | O que pode fazer |
|---|---|
| **Utilizador comum** | Criar conta e iniciar sessão, criar a sua biblioteca, pesquisar, dar notas, escrever críticas e interagir na comunidade |
| **Moderador** | Gerir comentários e conteúdos, banindo utilizadores ou comentários ofensivos (gestão de comunidade) |
| **Administrador** | Tudo o que o moderador faz, e ainda desbanir, adicionar conteúdos e alterar o site (gestão de comunidade, site e contas) |

## Tecnologias

| Tecnologia | Utilização | Estado |
|---|---|---|
| HTML, CSS e JavaScript | Interface do site | Em uso |
| Node.js | Servidor | Em uso |
| MySQL (pacote `mysql2`) | Base de dados relacional | Em uso |
| Express | Rotas e lógica da aplicação | Planeado |
| EJS | Páginas dinâmicas | Planeado |
| TMDB | Informação de filmes e séries | Planeado |
| RAWG | Informação de jogos | Planeado |
| AniList ou Jikan | Informação de animes | Planeado |

## Arquitetura

O sistema segue uma arquitetura cliente-servidor:

```
Navegador (site)  →  Servidor Node.js / Express  →  Base de dados MySQL
                                  ↓
                           APIs externas
```

O site nunca comunica diretamente com a base de dados: só o servidor o faz. O código ficará separado em camadas (rotas, controladores e ligação à base de dados).

## Modelo de dados

A base de dados **TrackalisDB** tem sete tabelas. O script de criação está em [`TRACKALIS/database/trackalisDB.sql`](TRACKALIS/database/trackalisDB.sql).

![Diagrama ER da TrackalisDB](../docs/diagrama_er.png)

| Tabela | Descrição |
|---|---|
| `conta` | Dados de acesso (palavra-passe guardada com hash) e tipo de utilizador (comum, moderador ou administrador) |
| `perfil` | Dados pessoais e públicos de cada conta (uma conta tem um perfil) |
| `conteudo` | Filmes, séries, animes e jogos, com o identificador na API externa de origem |
| `genero` | Géneros disponíveis |
| `conteudo_genero` | Ligação entre conteúdos e géneros (muitos para muitos) |
| `biblioteca` | Estado, nota e data de atualização de cada título na biblioteca de um utilizador |
| `critica` | Críticas escritas pelos utilizadores (uma por utilizador e conteúdo) |

## Protótipo de interface

Os wireframes estão em [`docs/wireframes.pdf`](../docs/wireframes.pdf) e incluem:

- **Ecrã principal:** pesquisa, destaques por categoria (filmes, séries, animes e jogos) e listas por categoria
- **Entrar** e **Registar**
- **Crítica sobre o conteúdo:** capa, título, género, ano, descrição e crítica

> Os wireframes são só o desenho do site, não o site final.

## Estrutura do projeto

```
Trackalis/
├── BACKEND/
│   └── package.json            dependências do servidor
├── TRACKALIS/
│   ├── database/
│   │   └── trackalisDB.sql     criação da base de dados
│   └── public/
│       ├── login.html          página de login (em desenvolvimento)
│       ├── dashboard.html      página principal (provisória)
│       └── js/
│           ├── db.js           ligação ao MySQL
│           └── index.js        teste da ligação à base de dados
├── docs/                       logótipo, diagrama ER e wireframes
└── README.md
```

## Como executar

**Requisitos:** Node.js, npm e MySQL instalados.

1. Clonar o repositório:
   ```bash
   git clone https://github.com/Pierre2080/Trackalis.git
   cd Trackalis
   ```
2. Criar a base de dados e as tabelas no MySQL (por exemplo, no MySQL Workbench):
   ```sql
   create database TrackalisDB;
   ```
   Depois, executar o script `TRACKALIS/database/trackalisDB.sql`.
3. Instalar as dependências:
   ```bash
   cd BACKEND
   npm install
   ```
4. Configurar o utilizador e a palavra-passe do MySQL em `TRACKALIS/public/js/db.js` (por defeito: `localhost`, porta `3306`, utilizador `root`).
5. Testar a ligação à base de dados (insere uma conta de teste):
   ```bash
   node TRACKALIS/public/js/index.js
   ```

> O servidor completo (Express) e as páginas dinâmicas ainda estão em desenvolvimento, por isso, por agora, só a ligação à base de dados pode ser testada.

## Estado do projeto

**1.ª fase (dezembro de 2026)**

- [x] Anteprojeto e repositório
- [x] Modelação e criação da base de dados
- [x] Ligação do Node.js ao MySQL
- [x] Wireframes (ecrã principal, entrar, registar e crítica)
- [ ] Registo e login (em curso)
- [ ] Design da interface
- [ ] Restantes funcionalidades (ver planeamento)

## Planeamento

| Período | Tarefas |
|---|---|
| Out – Dez 2026 | Anteprojeto, base de dados, ligação Node/MySQL, registo e login |
| Jan – Fev 2027 | Design da interface, gestão de perfil, APIs externas, biblioteca e listas |
| Mar – Abr 2027 | Avaliações e comentários, estatísticas, recomendações, extras |
| Abr – Mai 2027 | Testes, correções, relatório, apresentação |
| Meados de jun 2027 | Entrega da PAP |

## Licença

Projeto académico. Todos os direitos reservados ao autor.
