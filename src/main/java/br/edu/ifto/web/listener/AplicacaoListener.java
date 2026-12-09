package br.edu.ifto.web.listener;

import br.edu.ifto.web.dao.ConnectionFactory;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.concurrent.atomic.AtomicInteger;

@WebListener
public class AplicacaoListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent event) {

        ServletContext context = event.getServletContext();

        String inicioAplicacao = LocalDateTime.now()
                .format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss"));

        context.setAttribute("inicioAplicacao", inicioAplicacao);

        context.setAttribute("sessoesAtivas", new AtomicInteger(0));

        context.log("Aplicacao iniciada em: " + inicioAplicacao);

        ConnectionFactory connectionFactory = new ConnectionFactory();

        try (Connection conexao = connectionFactory.getConnection()) {

            if (conexao.isValid(5)) {
                context.log("Conexao com PostgreSQL realizada com sucesso.");
            } else {
                context.log("Conexao com PostgreSQL invalida.");
            }

        } catch (SQLException e) {

            context.log("Erro ao conectar com PostgreSQL.", e);

        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent event) {

        event.getServletContext().log("Aplicacao encerrada.");

    }
}