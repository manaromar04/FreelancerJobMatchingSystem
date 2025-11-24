package com.example.freelancer.servlet;

import com.example.freelancer.entity.Job;
import com.example.freelancer.entity.Bid;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "JobDetailsServlet", urlPatterns = {"/job/details"})
public class JobDetailsServlet extends HttpServlet {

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

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/jobs");
            return;
        }

        int jobId = Integer.parseInt(idParam);

        EntityManager em = emf.createEntityManager();
        Job job = em.find(Job.class, jobId);
        List<Bid> bids = em.createQuery(
                        "SELECT b FROM Bid b WHERE b.job.id = :jid ORDER BY b.createdAt DESC",
                        Bid.class)
                .setParameter("jid", jobId)
                .getResultList();
        em.close();

        if (job == null) {
            response.sendRedirect(request.getContextPath() + "/jobs");
            return;
        }

        request.setAttribute("job", job);
        request.setAttribute("bids", bids);
        request.getRequestDispatcher("/WEB-INF/views/job-details.jsp").forward(request, response);
    }
}
