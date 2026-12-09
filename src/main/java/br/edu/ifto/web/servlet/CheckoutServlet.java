package br.edu.ifto.web.servlet;

import br.edu.ifto.web.model.ItemCarrinho;
import br.edu.ifto.web.model.Usuario;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        Usuario usuario =
                (Usuario) session.getAttribute("usuarioLogado");

        List<ItemCarrinho> itens = new ArrayList<>();

        synchronized (session) {

            @SuppressWarnings("unchecked")
            Map<Integer, ItemCarrinho> carrinho =
                    (Map<Integer, ItemCarrinho>)
                            session.getAttribute("carrinho");

            if (carrinho != null) {

                for (ItemCarrinho item : carrinho.values()) {

                    itens.add(new ItemCarrinho(
                            item.getProduto(),
                            item.getQuantidade()));
                }
            }
        }

        if (itens.isEmpty()) {

            response.sendRedirect(
                    request.getContextPath() + "/carrinho");

            return;
        }

        int quantidadeTotal = 0;

        BigDecimal valorTotal = BigDecimal.ZERO;

        for (ItemCarrinho item : itens) {

            quantidadeTotal += item.getQuantidade();

            BigDecimal preco = BigDecimal
                    .valueOf(item.getProduto().getPreco())
                    .setScale(2, RoundingMode.HALF_UP);

            BigDecimal subtotal = preco.multiply(
                    BigDecimal.valueOf(item.getQuantidade()));

            valorTotal = valorTotal.add(subtotal);
        }

        request.setAttribute("usuario", usuario);

        request.setAttribute("itens", itens);

        request.setAttribute("quantidadeTotal", quantidadeTotal);

        request.setAttribute("valorTotal", valorTotal);

        request.getRequestDispatcher(
                "/WEB-INF/views/checkout.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}