package com.example.freelancer.servlet;

import com.example.freelancer.entity.Bid;
import com.example.freelancer.entity.Job;
import com.example.freelancer.entity.User;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Timestamp;

@WebServlet(name = "BidServlet", urlPatterns = {"/bids"})
public class BidServlet extends HttpServlet {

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

        // Only freelancers can submit bids
        if (userId == null || roleId == null || roleId != 3) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String jobIdStr = request.getParameter("jobId");
        String amountStr = request.getParameter("bidAmount");
        String coverLetter = request.getParameter("coverLetter");

        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();

            int jobId = Integer.parseInt(jobIdStr);
            Job job = em.find(Job.class, jobId);
            User freelancer = em.find(User.class, userId);

            Bid bid = new Bid();
            bid.setJob(job);
            bid.setFreelancer(freelancer);

            if (amountStr != null && !amountStr.isBlank()) {
                bid.setBidAmount(new BigDecimal(amountStr));
            }

            bid.setCoverLetter(coverLetter);
            bid.setStatus("PENDING");
            bid.setCreatedAt(new Timestamp(System.currentTimeMillis()));

            em.persist(bid);

            tx.commit();

        } catch (Exception ex) {
            if (tx.isActive()) tx.rollback();
            throw new ServletException(ex);
        } finally {
            em.close();
        }

        // Flash success message
        HttpSession s = request.getSession();
        s.setAttribute("flashSuccess", "Your bid has been submitted!");

        // Redirect back to jobs browser
        response.sendRedirect(request.getContextPath() + "/jobs");
    }
}
