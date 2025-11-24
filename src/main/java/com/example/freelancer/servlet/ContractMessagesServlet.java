package com.example.freelancer.servlet;

import com.example.freelancer.entity.Contract;
import com.example.freelancer.entity.Message;
import com.example.freelancer.entity.User;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Timestamp;
import java.util.List;

@WebServlet(name = "ContractMessagesServlet", urlPatterns = {"/contract/messages"})
public class ContractMessagesServlet extends HttpServlet {

    private EntityManagerFactory emf;

    @Override
    public void init() throws ServletException {
        emf = Persistence.createEntityManagerFactory("freelancerPU");
    }

    @Override
    public void destroy() {
        if (emf != null && emf.isOpen()) emf.close();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        int contractId = Integer.parseInt(idParam);
        EntityManager em = emf.createEntityManager();

        Contract contract = em.find(Contract.class, contractId);

        if (contract == null ||
                (!contract.getJob().getClient().getId().equals(userId)
                        && !contract.getFreelancer().getId().equals(userId))) {
            em.close();
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        List<Message> messages = em.createQuery(
                        "SELECT m FROM Message m WHERE m.contract.id = :cid ORDER BY m.createdAt ASC",
                        Message.class)
                .setParameter("cid", contractId)
                .getResultList();

        em.close();

        request.setAttribute("contract", contract);
        request.setAttribute("messages", messages);
        request.getRequestDispatcher("/WEB-INF/views/contract-messages.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String idParam = request.getParameter("contractId");
        String content = request.getParameter("content");

        if (idParam == null || content == null || content.isBlank()) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        int contractId = Integer.parseInt(idParam);

        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();

            Contract contract = em.find(Contract.class, contractId);
            User sender = em.find(User.class, userId);

            if (contract == null ||
                    (!contract.getJob().getClient().getId().equals(userId)
                            && !contract.getFreelancer().getId().equals(userId))) {
                tx.rollback();
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }

            Message msg = new Message();
            msg.setContract(contract);
            msg.setSender(sender);
            msg.setContent(content.trim());
            msg.setCreatedAt(new Timestamp(System.currentTimeMillis()));

            em.persist(msg);
            tx.commit();

        } catch (Exception ex) {
            if (tx.isActive()) tx.rollback();
            throw new ServletException(ex);
        } finally {
            em.close();
        }

        response.sendRedirect(request.getContextPath() + "/contract/messages?id=" + contractId);
    }
}
