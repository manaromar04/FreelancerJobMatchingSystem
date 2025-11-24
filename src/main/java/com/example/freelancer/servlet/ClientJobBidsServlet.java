package com.example.freelancer.servlet;

import com.example.freelancer.entity.Bid;
import com.example.freelancer.entity.Job;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ClientJobBidsServlet", urlPatterns = {"/client/job-bids"})
public class ClientJobBidsServlet extends HttpServlet {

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

        if (userId == null || roleId == null || roleId != 2) { // must be CLIENT
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        String jobIdParam = request.getParameter("jobId");
        if (jobIdParam == null) {
            response.sendRedirect(request.getContextPath() + "/client/jobs");
            return;
        }

        int jobId = Integer.parseInt(jobIdParam);

        EntityManager em = emf.createEntityManager();

        Job job = em.find(Job.class, jobId);
        if (job == null || !job.getClient().getId().equals(userId)) {
            em.close();
            response.sendRedirect(request.getContextPath() + "/client/jobs");
            return;
        }

        List<Bid> bids = em.createQuery(
                        "SELECT b FROM Bid b WHERE b.job.id = :jid ORDER BY b.createdAt DESC",
                        Bid.class)
                .setParameter("jid", jobId)
                .getResultList();

        em.close();

        request.setAttribute("job", job);
        request.setAttribute("bids", bids);
        request.getRequestDispatcher("/WEB-INF/views/client-job-bids.jsp")
               .forward(request, response);
    }
}
