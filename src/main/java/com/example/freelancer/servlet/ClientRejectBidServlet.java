package com.example.freelancer.servlet;

import com.example.freelancer.entity.Bid;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "ClientRejectBidServlet", urlPatterns = {"/client/reject-bid"})
public class ClientRejectBidServlet extends HttpServlet {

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

        if (userId == null || roleId == null || roleId != 2) { // must be CLIENT
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String bidIdParam = request.getParameter("bidId");
        if (bidIdParam == null) {
            response.sendRedirect(request.getContextPath() + "/client/jobs");
            return;
        }

        int bidId = Integer.parseInt(bidIdParam);

        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();

            Bid bid = em.find(Bid.class, bidId);
            if (bid == null || bid.getJob() == null ||
                !bid.getJob().getClient().getId().equals(userId)) {
                tx.rollback();
                response.sendRedirect(request.getContextPath() + "/client/jobs");
                return;
            }

            // Only allow rejecting pending bids
            if ("PENDING".equals(bid.getStatus())) {
                bid.setStatus("REJECTED");
            }

            tx.commit();

            session.setAttribute("flashSuccess", "Bid rejected.");

            response.sendRedirect(
                    request.getContextPath() +
                            "/client/job-bids?jobId=" + bid.getJob().getId());

        } finally {
            if (tx.isActive()) tx.rollback();
            em.close();
        }
    }
}
