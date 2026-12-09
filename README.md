
# Loja Web — E-commerce Final

## Identificação

- Aluno: Uriel Ribeiro
- Instituição: Instituto Federal do Tocantins (IFTO)
- Disciplina: Programação para Web I
- Atividade: Projeto Final — Loja Web E-commerce

## Descrição do projeto

Este projeto apresenta a evolução da Loja Web desenvolvida durante a disciplina de Programação para Web I.

A aplicação permite realizar autenticação de usuários, consultar produtos armazenados no PostgreSQL, adicionar produtos ao carrinho de compras e finalizar pedidos.

O projeto utiliza HttpSession, Filters, Listeners, Servlets, JSP, JSTL e JDBC, mantendo a estrutura e o estilo visual da aplicação original.

## Tecnologias utilizadas

- Java 21
- Java EE 8
- Apache Tomcat 9
- Servlets
- JSP, EL e JSTL
- JDBC
- PostgreSQL 16
- Maven
- Docker e Docker Compose
- Git e GitHub
- GitHub Codespaces
- HTML, CSS e JavaScript

## Funcionalidades

- Login com usuários cadastrados no PostgreSQL.
- Validação de credenciais.
- Listagem de produtos do banco de dados.
- Carrinho de compras armazenado na HttpSession.
- Adição e remoção de produtos.
- Limpeza do carrinho.
- Proteção de rotas por filtro de autenticação.
- Configuração de codificação UTF-8.
- Contagem de sessões ativas.
- Registro da data e hora de inicialização da aplicação.
- Checkout com dados do cliente e resumo da compra.
- Registro de pedidos e itens no PostgreSQL.
- Transações JDBC com commit e rollback.
- Preservação do carrinho em caso de falha.
- Limpeza automática do carrinho após a confirmação.
- Logout com invalidação da sessão.

## Estrutura do banco de dados

O PostgreSQL possui quatro tabelas:

| Tabela | Campos |
|---|---|
| usuario | id, nome, email, senha, ativo |
| produto | id, nome, descricao, preco, ativo |
| pedido | id, usuario_id, data_hora, total |
| pedido_item | id, pedido_id, produto_id, quantidade, preco_unitario |

### Relacionamentos

- Um usuário pode possuir vários pedidos.
- Um pedido pode possuir vários itens.
- Cada item está relacionado a um produto.

As tabelas possuem chaves primárias e estrangeiras para garantir a integridade dos registros.

O arquivo `database/init.sql` realiza a criação das tabelas e o cadastro dos dados iniciais na primeira inicialização do banco.

## Camada DAO

- `ConnectionFactory`: responsável pela conexão com o PostgreSQL.
- `UsuarioDAO`: responsável pela autenticação dos usuários.
- `ProdutoDAO`: responsável pela consulta dos produtos.
- `PedidoDAO`: responsável pela gravação dos pedidos e seus itens.

As operações SQL são realizadas na camada DAO, sem consultas SQL nas páginas JSP.

## Gerenciamento de sessão

A aplicação utiliza os seguintes atributos da HttpSession:

- `usuarioLogado`: armazena o usuário autenticado.
- `carrinho`: armazena os produtos selecionados.

Após a confirmação bem-sucedida do pedido, o carrinho é removido da sessão.

O logout invalida a sessão do usuário.

## Filters

### EncodingFilter

Configura a codificação UTF-8 nas requisições e respostas.

### AutenticacaoFilter

Verifica a existência de uma sessão válida e do atributo `usuarioLogado`.

Usuários não autenticados são redirecionados para a página de login ao tentarem acessar recursos protegidos.

A ordem de execução configurada no `web.xml` é:

1. EncodingFilter.
2. AutenticacaoFilter, nas rotas protegidas.
3. Servlet correspondente.

## Listeners

### AplicacaoListener

- Registra a data e hora de inicialização da aplicação.
- Verifica a conexão com o PostgreSQL.
- Disponibiliza o atributo `inicioAplicacao` no ServletContext.

### SessaoListener

- Monitora a criação e a destruição das sessões.
- Mantém o atributo `sessoesAtivas` no ServletContext.

A página inicial apresenta a data de inicialização da aplicação e a quantidade de sessões ativas.

## Checkout e transação JDBC

O checkout apresenta os dados do usuário autenticado, os produtos selecionados, suas quantidades, preços, subtotais e o valor total da compra.

Ao confirmar o pedido:

1. O PedidoServlet recupera o usuário e o carrinho da sessão.
2. O PedidoDAO inicia uma transação JDBC.
3. O pedido é registrado na tabela pedido.
4. Os produtos são registrados na tabela pedido_item.
5. O commit confirma a transação.
6. O carrinho é removido da sessão.
7. A página de confirmação apresenta o número do pedido.

Caso ocorra uma falha durante a gravação, o rollback desfaz a transação, preservando a integridade do banco de dados e os produtos do carrinho.

## Endpoints

| Método | Endpoint | Descrição | Acesso |
|---|---|---|---|
| GET | / | Página inicial | Público |
| GET | /login | Formulário de login | Público |
| POST | /login | Autenticação | Público |
| POST | /logout | Encerramento da sessão | Logout |
| GET | /produtos | Listagem de produtos | Protegido |
| GET | /carrinho | Visualização do carrinho | Protegido |
| POST | /carrinho/itens | Adição de produto | Protegido |
| DELETE | /carrinho/itens?id={id} | Remoção de produto | Protegido |
| DELETE | /carrinho | Limpeza do carrinho | Protegido |
| GET | /checkout | Finalização da compra | Protegido |
| POST | /pedidos | Confirmação do pedido | Protegido |
| GET | /assets/* | Recursos estáticos | Público |

## Execução local

### Pré-requisitos

- Java 21.
- Maven.
- Docker com Docker Compose.

Na pasta principal do projeto, execute:

```bash
mvn clean package
docker compose up -d --build
```

Verifique os containers:

```bash
docker compose ps
```

Acesse a aplicação:

http://localhost:8090/loja-web-sessao/

O PostgreSQL e o Tomcat são iniciados pelo Docker Compose.

Não é necessário instalar o PostgreSQL manualmente.

## Execução no GitHub Codespaces

1. Abra o repositório do projeto no GitHub.
2. Clique em Code.
3. Selecione a opção Codespaces.
4. Clique em Create codespace on main.
5. Aguarde a inicialização do ambiente.
6. Verifique a disponibilidade do Java 21, Maven e Docker.
7. Abra o terminal do Codespaces.

Execute:

```bash
mvn clean package
docker compose up -d --build
```

Verifique os containers:

```bash
docker compose ps
```

Na aba Ports do Codespaces:

1. Localize ou encaminhe a porta 8090.
2. Altere a visibilidade da porta para Public.
3. Abra o endereço disponibilizado.
4. Acrescente `/loja-web-sessao/` ao final da URL.

Formato do endereço:

```text
https://NOME-DO-CODESPACE-8090.app.github.dev/loja-web-sessao/
```

O Codespace precisa permanecer em execução para que a aplicação esteja disponível.

## Usuários de teste

| Usuário | E-mail | Senha |
|---|---|---|
| Uriel Ribeiro | uriel@ifto.com | ifto |
| Aline Matos | aline@fasec.com | fasec |

As credenciais são destinadas exclusivamente ao ambiente acadêmico de demonstração.

## Como testar o checkout

1. Acesse a aplicação.
2. Realize o login com um usuário de teste.
3. Acesse a página de produtos.
4. Adicione um ou mais produtos ao carrinho.
5. Acesse o carrinho.
6. Clique em Finalizar compra.
7. Confira os dados do cliente e o resumo do pedido.
8. Clique em Confirmar pedido.
9. Verifique a mensagem de confirmação e o número do pedido.
10. Retorne ao carrinho e confirme que ele está vazio.

## Verificação dos registros no PostgreSQL

Para consultar os pedidos:

```bash
docker compose exec db psql -U postgres -d loja_web -c "SELECT * FROM pedido;"
```

Para consultar os itens:

```bash
docker compose exec db psql -U postgres -d loja_web -c "SELECT * FROM pedido_item;"
```

## Testes realizados localmente

- [x] Login com credenciais válidas.
- [x] Login com credenciais inválidas.
- [x] Listagem de produtos do PostgreSQL.
- [x] Redirecionamento de usuários não autenticados.
- [x] Proteção de requisições GET, POST e DELETE.
- [x] Adição de produtos ao carrinho.
- [x] Remoção de produtos do carrinho.
- [x] Apresentação dos dados no checkout.
- [x] Confirmação do pedido.
- [x] Gravação dos pedidos e itens no PostgreSQL.
- [x] Limpeza automática do carrinho.
- [x] Commit da transação JDBC.
- [x] Rollback em caso de falha simulada.
- [x] Preservação do carrinho após falha.
- [x] Contagem de sessões ativas.
- [x] Verificação da conexão na inicialização.
- [x] Acesso público aos arquivos CSS.
- [x] Logout e invalidação da sessão.

## Encerramento da aplicação

Para encerrar os containers:

```bash
docker compose down
```

Os dados do PostgreSQL são preservados no volume configurado no Docker Compose.

## Considerações finais

O projeto integra os conceitos estudados na disciplina de Programação para Web I, utilizando autenticação, gerenciamento de sessões, filtros, listeners, persistência de dados e transações JDBC.

A aplicação mantém o layout original da Loja Web e acrescenta os recursos necessários para a finalização de compras com integridade dos dados.
