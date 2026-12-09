package br.edu.ifto.web.listener;

import javax.servlet.ServletContext;
import javax.servlet.annotation.WebListener;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;

import java.util.concurrent.atomic.AtomicInteger;

@WebListener
public class SessaoListener implements HttpSessionListener {

    @Override
    public void sessionCreated(HttpSessionEvent event) {

        ServletContext context =
                event.getSession().getServletContext();

        AtomicInteger contador =
                (AtomicInteger) context.getAttribute("sessoesAtivas");

        if (contador != null) {

            int total = contador.incrementAndGet();

            context.log("Sessao criada. Sessoes ativas: " + total);
        }
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent event) {

        ServletContext context =
                event.getSession().getServletContext();

        AtomicInteger contador =
                (AtomicInteger) context.getAttribute("sessoesAtivas");

        if (contador != null) {

            int total = contador.decrementAndGet();

            context.log("Sessao encerrada. Sessoes ativas: " + total);
        }
    }
}