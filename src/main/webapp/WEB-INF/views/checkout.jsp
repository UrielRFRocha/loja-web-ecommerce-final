<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<fmt:setLocale value="pt_BR" />

<!DOCTYPE html>
<html lang="pt-br">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Loja Web - Checkout</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css?v=999">

    <style>

        .checkout-card {
            padding: 24px;
            margin-bottom: 20px;
        }

        .checkout-card h3 {
            margin-bottom: 16px;
        }

        .checkout-tabela {
            width: 100%;
            border-collapse: collapse;
        }

        .checkout-tabela th,
        .checkout-tabela td {
            padding: 14px 10px;
            text-align: left;
            border-bottom: 1px solid #e5e5e5;
        }

        .checkout-tabela th {
            background: #edf6ed;
        }

        .checkout-total {
            margin-top: 24px;
            text-align: right;
            font-size: 24px;
            font-weight: bold;
            color: #359830;
        }

        .checkout-acoes {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 24px;
        }

        .checkout-erro {
            padding: 16px;
            margin-bottom: 20px;
            border: 1px solid #dc3545;
            border-radius: 8px;
            background: #fff0f0;
            color: #a71d2a;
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

                <a class="ativo"
                   href="${pageContext.request.contextPath}/carrinho">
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

        <h2 class="titulo-pagina">
            Finalizar compra
        </h2>

        <p style="margin-bottom:24px;">
            Confira seus dados e os produtos antes de confirmar o pedido.
        </p>

        <c:if test="${not empty erro}">

            <div class="checkout-erro">
                <c:out value="${erro}" />
            </div>

        </c:if>

        <section class="card checkout-card">

            <h3>Dados do cliente</h3>

            <p>
                <strong>Nome:</strong>
                <c:out value="${usuario.nome}" />
            </p>

            <p>
                <strong>E-mail:</strong>
                <c:out value="${usuario.email}" />
            </p>

        </section>

        <section class="card checkout-card">

            <h3>Resumo do pedido</h3>

            <div style="overflow-x:auto;">

                <table class="checkout-tabela">

                    <thead>

                        <tr>
                            <th>Produto</th>
                            <th>Quantidade</th>
                            <th>Preço unitário</th>
                            <th>Subtotal</th>
                        </tr>

                    </thead>

                    <tbody>

                        <c:forEach var="item" items="${itens}">

                            <tr>

                                <td>
                                    <c:out value="${item.produto.nome}" />
                                </td>

                                <td>
                                    <c:out value="${item.quantidade}" />
                                </td>

                                <td>
                                    <fmt:formatNumber
                                        value="${item.produto.preco}"
                                        type="currency"
                                        currencySymbol="R$" />
                                </td>

                                <td>
                                    <fmt:formatNumber
                                        value="${item.subtotal}"
                                        type="currency"
                                        currencySymbol="R$" />
                                </td>

                            </tr>

                        </c:forEach>

                    </tbody>

                </table>

            </div>

            <p style="margin-top:20px;">

                <strong>Total de itens:</strong>

                <c:out value="${quantidadeTotal}" />

            </p>

            <div class="checkout-total">

                Total:

                <fmt:formatNumber
                    value="${valorTotal}"
                    type="currency"
                    currencySymbol="R$" />

            </div>

            <div class="checkout-acoes">

                <a href="${pageContext.request.contextPath}/carrinho"
                   class="btn btn-secundario">

                    Voltar ao carrinho

                </a>

                <form action="${pageContext.request.contextPath}/pedidos"
                      method="post">

                    <button type="submit"
                            class="btn btn-primario">

                        Confirmar pedido

                    </button>

                </form>

            </div>

        </section>

    </main>

    <footer>

        Programação para Web I

    </footer>

</body>

</html>