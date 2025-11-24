package com.example.freelancer.servlet;

import com.example.freelancer.entity.Contract;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet(name = "ClientContractCompleteServlet", urlPatterns = {"/client/contract-complete"})
public class ClientContractCompleteServlet extends HttpServlet {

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
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Integer userId = (Integer) session.getAttribute("userId");
        Integer roleId = (Integer) session.getAttribute("roleId");

        if (userId == null || roleId == null || roleId != 2) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String idParam = request.getParameter("contractId");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/client/contracts");
            return;
        }

        int contractId = Integer.parseInt(idParam);

        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();
            Contract contract = em.find(Contract.class, contractId);

            if (contract != null && contract.getJob().getClient().getId().equals(userId)) {
                contract.setStatus("COMPLETED");
                contract.setEndDate(new Date(System.currentTimeMillis()));
            }

            tx.commit();
        } catch (Exception ex) {
            if (tx.isActive()) tx.rollback();
            throw new ServletException(ex);
        } finally {
            em.close();
        }

        session.setAttribute("flashSuccess", "Contract marked as completed.");
        response.sendRedirect(request.getContextPath() + "/client/contracts");
    }
}
