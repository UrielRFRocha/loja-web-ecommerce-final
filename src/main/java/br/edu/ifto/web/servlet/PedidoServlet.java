package br.edu.ifto.web.servlet;

import br.edu.ifto.web.dao.PedidoDAO;
import br.edu.ifto.web.model.ItemCarrinho;
import br.edu.ifto.web.model.Usuario;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/pedidos")
public class PedidoServlet extends HttpServlet {

    private final PedidoDAO pedidoDAO = new PedidoDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        Usuario usuario =
                (Usuario) session.getAttribute("usuarioLogado");

        int pedidoId;

        synchronized (session) {

            @SuppressWarnings("unchecked")
            Map<Integer, ItemCarrinho> carrinho =
                    (Map<Integer, ItemCarrinho>)
                            session.getAttribute("carrinho");

            if (carrinho == null || carrinho.isEmpty()) {

                response.sendRedirect(
                        request.getContextPath() + "/carrinho");

                return;
            }

            List<ItemCarrinho> itens =
                    new ArrayList<>(carrinho.values());

            try {

                pedidoId = pedidoDAO.salvarPedido(usuario, itens);

                session.removeAttribute("carrinho");

            } catch (SQLException | RuntimeException e) {

                getServletContext().log(
                        "Erro ao confirmar pedido.", e);

                request.setAttribute(
                        "erro",
                        "Nao foi possivel confirmar o pedido. "
                        + "Seu carrinho foi preservado.");

                response.setStatus(
                        HttpServletResponse.SC_INTERNAL_SERVER_ERROR);

                request.getRequestDispatcher("/checkout")
                        .forward(request, response);

                return;
            }
        }

        request.setAttribute("pedidoId", pedidoId);

        request.setAttribute("usuario", usuario);

        request.getRequestDispatcher(
                "/WEB-INF/views/confirmacao.jsp")
                .forward(request, response);
    }
}