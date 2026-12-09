package br.edu.ifto.web.dao;

import br.edu.ifto.web.model.Usuario;
import br.edu.ifto.web.model.ItemCarrinho;

import java.math.BigDecimal;
import java.math.RoundingMode;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import java.util.Collection;

public class PedidoDAO {

    private final ConnectionFactory connectionFactory =
            new ConnectionFactory();

    public int salvarPedido(Usuario usuario,
                            Collection<ItemCarrinho> itens)
            throws SQLException {

        if (usuario == null || itens == null || itens.isEmpty()) {
            throw new IllegalArgumentException(
                    "Usuario ou carrinho invalido.");
        }

        String sqlPedido = """
                INSERT INTO pedido (usuario_id, total)
                VALUES (?, ?)
                """;

        String sqlItem = """
                INSERT INTO pedido_item
                (pedido_id, produto_id, quantidade, preco_unitario)
                VALUES (?, ?, ?, ?)
                """;

        BigDecimal total = BigDecimal.ZERO;

        for (ItemCarrinho item : itens) {

            BigDecimal preco = BigDecimal
                    .valueOf(item.getProduto().getPreco())
                    .setScale(2, RoundingMode.HALF_UP);

            BigDecimal subtotal = preco.multiply(
                    BigDecimal.valueOf(item.getQuantidade()));

            total = total.add(subtotal);
        }

        try (Connection conexao =
                     connectionFactory.getConnection()) {

            conexao.setAutoCommit(false);

            try {

                int pedidoId;

                try (PreparedStatement stmtPedido =
                             conexao.prepareStatement(
                                     sqlPedido,
                                     Statement.RETURN_GENERATED_KEYS)) {

                    stmtPedido.setLong(1, usuario.getId());
                    stmtPedido.setBigDecimal(2, total);

                    stmtPedido.executeUpdate();

                    try (ResultSet rs =
                                 stmtPedido.getGeneratedKeys()) {

                        if (!rs.next()) {
                            throw new SQLException(
                                    "Nao foi possivel gerar o pedido.");
                        }

                        pedidoId = rs.getInt(1);
                    }
                }

                try (PreparedStatement stmtItem =
                             conexao.prepareStatement(sqlItem)) {

                    for (ItemCarrinho item : itens) {

                        BigDecimal preco = BigDecimal
                                .valueOf(item.getProduto().getPreco())
                                .setScale(2, RoundingMode.HALF_UP);

                        stmtItem.setInt(1, pedidoId);

                        stmtItem.setInt(
                                2, item.getProduto().getId());

                        stmtItem.setInt(
                                3, item.getQuantidade());

                        stmtItem.setBigDecimal(4, preco);

                        stmtItem.addBatch();
                    }

                    stmtItem.executeBatch();
                }

                conexao.commit();

                return pedidoId;

            } catch (SQLException | RuntimeException e) {

                try {
                    conexao.rollback();
                } catch (SQLException erroRollback) {
                    e.addSuppressed(erroRollback);
                }

                throw e;
            }
        }
    }
}