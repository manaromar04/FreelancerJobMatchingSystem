package com.example.freelancer.servlet;

import com.example.freelancer.entity.Bid;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet(name = "FreelancerBidEditServlet", urlPatterns = {"/freelancer/bid/edit"})
public class FreelancerBidEditServlet extends HttpServlet {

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
        Integer roleId = (Integer) session.getAttribute("roleId");

        if (userId == null || roleId == null || roleId != 3) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/freelancer/bids");
            return;
        }

        int bidId = Integer.parseInt(idParam);

        EntityManager em = emf.createEntityManager();
        try {
            Bid bid = em.find(Bid.class, bidId);
            if (bid == null ||
                !bid.getFreelancer().getId().equals(userId) ||
                !"PENDING".equals(bid.getStatus())) {

                response.sendRedirect(request.getContextPath() + "/freelancer/bids");
                return;
            }

            request.setAttribute("bid", bid);
            request.getRequestDispatcher("/WEB-INF/views/freelancer-bid-edit.jsp")
                   .forward(request, response);

        } finally {
            em.close();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Integer userId = (Integer) session.getAttribute("userId");
        Integer roleId = (Integer) session.getAttribute("roleId");

        if (userId == null || roleId == null || roleId != 3) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String idParam = request.getParameter("id");
        String amountStr = request.getParameter("bidAmount");
        String coverLetter = request.getParameter("coverLetter");

        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/freelancer/bids");
            return;
        }

        int bidId = Integer.parseInt(idParam);

        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();

            Bid bid = em.find(Bid.class, bidId);
            if (bid == null ||
                !bid.getFreelancer().getId().equals(userId) ||
                !"PENDING".equals(bid.getStatus())) {
                tx.rollback();
                response.sendRedirect(request.getContextPath() + "/freelancer/bids");
                return;
            }

            if (amountStr != null && !amountStr.isBlank()) {
                bid.setBidAmount(new BigDecimal(amountStr));
            }
            bid.setCoverLetter(coverLetter);

            tx.commit();

            session.setAttribute("flashSuccess", "Bid updated.");

            response.sendRedirect(request.getContextPath() + "/freelancer/bids");

        } finally {
            if (tx.isActive()) tx.rollback();
            em.close();
        }
    }
}
