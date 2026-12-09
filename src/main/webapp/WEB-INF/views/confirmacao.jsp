<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Loja Web - Pedido confirmado</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css?v=999">

    <style>

        .confirmacao-card {
            max-width: 700px;
            margin: 40px auto;
            padding: 40px 24px;
            text-align: center;
        }

        .confirmacao-icone {
            width: 80px;
            height: 80px;
            margin: 0 auto 24px;
            border-radius: 50%;
            background: #e8f5e9;
            color: #359830;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 42px;
            font-weight: bold;
        }

        .confirmacao-card h2 {
            color: #359830;
            margin-bottom: 16px;
        }

        .confirmacao-card p {
            margin-bottom: 12px;
        }

        .numero-pedido {
            background: #edf6ed;
            border-radius: 8px;
            padding: 20px;
            margin: 24px 0;
            font-size: 22px;
            font-weight: bold;
            color: #359830;
        }

        .confirmacao-acoes {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 28px;
        }

    
        .confirmacao-acoes .btn-primario,
        .confirmacao-acoes .btn-primario:visited {
            background-color: #359830 !important;
            color: #ffffff !important;
        }

        .confirmacao-acoes .btn-primario:hover,
        .confirmacao-acoes .btn-primario:focus {
            background-color: #287c25 !important;
            color: #ffffff !important;
        }
</style>

</head>

<body>

    <header class="topo">

        <div class="container topo-conteudo">

            <div>
                <h1>Loja Web</h1>
                <span>Equipamentos de informática</span>
            </div>

            <nav class="menu">

                <a href="${pageContext.request.contextPath}/">
                    Início
                </a>

                <a href="${pageContext.request.contextPath}/produtos">
                    Produtos
                </a>

                <a href="${pageContext.request.contextPath}/carrinho">
                    Carrinho
                </a>

            </nav>

            <div class="usuario-area">

                <span>
                    Olá,
                    <c:out value="${usuario.nome}" />!
                </span>

                <form action="${pageContext.request.contextPath}/logout"
                      method="post">

                    <button type="submit"
                            class="btn btn-secundario">
                        Sair
                    </button>

                </form>

            </div>

        </div>

    </header>

    <main class="container secao">

        <section class="card confirmacao-card">

            <div class="confirmacao-icone">
                &#10003;
            </div>

            <h2>Pedido confirmado com sucesso!</h2>

            <p>
                Obrigado pela sua compra,
                <strong>
                    <c:out value="${usuario.nome}" />
                </strong>!
            </p>

            <p>
                Seu pedido foi registrado com sucesso.
            </p>

            <div class="numero-pedido">

                Pedido nº
                <c:out value="${pedidoId}" />

            </div>

            <p>
                Seu carrinho foi esvaziado após a confirmação da compra.
            </p>

            <div class="confirmacao-acoes">

                <a href="${pageContext.request.contextPath}/"
                   class="btn btn-secundario">

                    Voltar ao início

                </a>

                <a href="${pageContext.request.contextPath}/produtos"
                   class="btn btn-primario">

                    Continuar comprando

                </a>

            </div>

        </section>

    </main>

    <footer>

        Programação para Web I

    </footer>

</body>

</html>