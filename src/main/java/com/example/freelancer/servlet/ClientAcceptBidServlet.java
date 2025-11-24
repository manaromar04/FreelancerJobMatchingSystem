package com.example.freelancer.servlet;

import com.example.freelancer.entity.Bid;
import com.example.freelancer.entity.Contract;
import com.example.freelancer.entity.Job;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet(name = "ClientAcceptBidServlet", urlPatterns = {"/client/accept-bid"})
public class ClientAcceptBidServlet extends HttpServlet {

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
            if (bid == null) {
                tx.rollback();
                response.sendRedirect(request.getContextPath() + "/client/jobs");
                return;
            }

            Job job = bid.getJob();
            if (!job.getClient().getId().equals(userId)) {
                tx.rollback();
                response.sendRedirect(request.getContextPath() + "/client/jobs");
                return;
            }

            // Update bid statuses on this job
            em.createQuery("UPDATE Bid b SET b.status = 'REJECTED' WHERE b.job.id = :jid")
                    .setParameter("jid", job.getId())
                    .executeUpdate();

            bid.setStatus("ACCEPTED");

            // Update job status
            job.setStatus("IN_PROGRESS");

            // Create contract
            Contract contract = new Contract();
            contract.setJob(job);
            contract.setFreelancer(bid.getFreelancer());
            contract.setStartDate(new Date(System.currentTimeMillis()));
            contract.setStatus("ACTIVE");

            em.persist(contract);

            tx.commit();

        } catch (IOException ex) {
            if (tx.isActive()) tx.rollback();
            throw new ServletException(ex);
        } finally {
            em.close();
        }

        response.sendRedirect(request.getContextPath()
                + "/client/job-bids?jobId=" + bidIdParam); // simple redirect back
    }
}
