package com.example.freelancer.servlet;

import com.example.freelancer.entity.Bid;
import com.example.freelancer.entity.Job;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminOverviewServlet", urlPatterns = {"/admin/overview"})
public class AdminOverviewServlet extends HttpServlet {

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
        Integer roleId = (Integer) session.getAttribute("roleId");

        if (roleId == null || roleId != 1) { // 1 = ADMIN
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        EntityManager em = emf.createEntityManager();

        Long userCount = em.createQuery("SELECT COUNT(u) FROM User u", Long.class).getSingleResult();
        Long jobCount = em.createQuery("SELECT COUNT(j) FROM Job j", Long.class).getSingleResult();
        Long bidCount = em.createQuery("SELECT COUNT(b) FROM Bid b", Long.class).getSingleResult();

        List<Job> recentJobs = em.createQuery(
                        "SELECT j FROM Job j ORDER BY j.createdAt DESC",
                        Job.class)
                .setMaxResults(5).getResultList();

        List<Bid> recentBids = em.createQuery(
                        "SELECT b FROM Bid b ORDER BY b.createdAt DESC",
                        Bid.class)
                .setMaxResults(5).getResultList();

        em.close();

        request.setAttribute("userCount", userCount);
        request.setAttribute("jobCount", jobCount);
        request.setAttribute("bidCount", bidCount);
        request.setAttribute("recentJobs", recentJobs);
        request.setAttribute("recentBids", recentBids);

        request.getRequestDispatcher("/WEB-INF/views/admin-overview.jsp").forward(request, response);
    }
}
