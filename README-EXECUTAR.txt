LOJA WEB - E-COMMERCE FINAL

Aluno: Uriel Ribeiro
Instituição: IFTO
Disciplina: Programação para Web I

==================================================
1. EXECUÇÃO LOCAL
==================================================

Abra a pasta do projeto no VS Code.
A pasta deve conter o arquivo pom.xml.

No terminal, execute:

mvn clean package

docker compose up -d --build

Aguarde a inicialização dos containers.

Acesse:

http://localhost:8090/loja-web-sessao/

==================================================
2. USUÁRIOS DE TESTE
==================================================

Usuário 1:
Nome: Uriel Ribeiro
E-mail: uriel@ifto.com
Senha: ifto

Usuário 2:
Nome: Aline Matos
E-mail: aline@fasec.com
Senha: fasec

==================================================
3. TESTANDO A APLICAÇÃO
==================================================

1. Acesse a página inicial.
2. Realize o login.
3. Acesse a página de produtos.
4. Adicione produtos ao carrinho.
5. Acesse o carrinho de compras.
6. Clique em Finalizar compra.
7. Confira os dados do cliente e os valores.
8. Clique em Confirmar pedido.
9. Verifique o número do pedido.
10. Retorne ao carrinho e confira se está vazio.
11. Clique em Sair.
12. Tente acessar a página de produtos sem login.

O sistema deverá redirecionar para a tela de login.

==================================================
4. BANCO DE DADOS
==================================================

PostgreSQL 16.

Tabelas:

- usuario
- produto
- pedido
- pedido_item

O banco é iniciado automaticamente pelo Docker
Compose, utilizando o arquivo database/init.sql
na primeira inicialização de um banco novo.

Não é necessário instalar o PostgreSQL manualmente.

Consultar pedidos:

docker compose exec db psql -U postgres -d loja_web -c "SELECT * FROM pedido;"

Consultar itens dos pedidos:

docker compose exec db psql -U postgres -d loja_web -c "SELECT * FROM pedido_item;"

==================================================
5. GITHUB CODESPACES
==================================================

1. Abra o repositório no GitHub.
2. Clique em Code.
3. Selecione Codespaces.
4. Crie um Codespace na branch main.
5. Aguarde a inicialização do ambiente.
6. Verifique se Java 21, Maven e Docker estão disponíveis.
7. Execute os comandos:

mvn clean package

docker compose up -d --build

8. Acesse a aba Ports.
9. Encaminhe a porta 8090.
10. Altere a visibilidade da porta para Public.
11. Abra a URL disponibilizada.
12. Acrescente /loja-web-sessao/ ao final da URL.

O Codespace deve permanecer em execução para
manter a aplicação disponível.

==================================================
6. RECURSOS IMPLEMENTADOS
==================================================

- Autenticação com PostgreSQL.
- ConnectionFactory e camada DAO.
- HttpSession.
- Carrinho de compras.
- EncodingFilter.
- AutenticacaoFilter.
- ServletContextListener.
- HttpSessionListener.
- Contagem de sessões ativas.
- Data e hora de inicialização.
- Checkout.
- Confirmação de pedidos.
- Transação JDBC com commit e rollback.
- Preservação do carrinho em caso de falha.
- Limpeza do carrinho após confirmação.
- Logout e invalidação da sessão.

==================================================
7. ENCERRAR A APLICAÇÃO
==================================================

docker compose down

Os dados do banco são preservados no volume Docker.

==================================================
ATENÇÃO
==================================================

A aplicação utiliza a porta 8090.

As instruções detalhadas estão no README.md.

As credenciais fornecidas são destinadas apenas
ao ambiente acadêmico de demonstração.