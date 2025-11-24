package com.example.freelancer.servlet;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import com.example.freelancer.entity.Bid;
import com.example.freelancer.entity.Contract;
import java.util.List;


@WebServlet(name = "DashboardServlet", urlPatterns = {"/dashboard"})
public class DashboardServlet extends HttpServlet {

    private EntityManagerFactory emf;

    @Override
    public void init() throws ServletException {
        emf = Persistence.createEntityManagerFactory("freelancerPU");
    }

    @Override
    public void destroy() {
        if (emf != null && emf.isOpen()) {
            emf.close();
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Integer userId = (Integer) session.getAttribute("userId");
        Integer roleId = (Integer) session.getAttribute("roleId");

        EntityManager em = emf.createEntityManager();

        try {
            if (roleId == 1) {
                // Admin stats
                Long userCount = em.createQuery("SELECT COUNT(u) FROM User u", Long.class).getSingleResult();
                Long jobCount = em.createQuery("SELECT COUNT(j) FROM Job j", Long.class).getSingleResult();
                Long bidCount = em.createQuery("SELECT COUNT(b) FROM Bid b", Long.class).getSingleResult();
                Long contractCount = em.createQuery("SELECT COUNT(c) FROM Contract c", Long.class).getSingleResult();

                request.setAttribute("userCount", userCount);
                request.setAttribute("jobCount", jobCount);
                request.setAttribute("bidCount", bidCount);
                request.setAttribute("contractCount", contractCount);

                request.getRequestDispatcher("/WEB-INF/views/admin-dashboard.jsp")
                        .forward(request, response);
                return;
            }

            if (roleId == 2) {
                // Client stats
                Long openJobs = em.createQuery(
                                "SELECT COUNT(j) FROM Job j WHERE j.client.id = :cid AND j.status = 'OPEN'",
                                Long.class)
                        .setParameter("cid", userId)
                        .getSingleResult();

                Long inProgressJobs = em.createQuery(
                                "SELECT COUNT(j) FROM Job j WHERE j.client.id = :cid AND j.status = 'IN_PROGRESS'",
                                Long.class)
                        .setParameter("cid", userId)
                        .getSingleResult();

                Long completedJobs = em.createQuery(
                                "SELECT COUNT(j) FROM Job j WHERE j.client.id = :cid AND j.status = 'COMPLETED'",
                                Long.class)
                        .setParameter("cid", userId)
                        .getSingleResult();

                Long clientContracts = em.createQuery(
                                "SELECT COUNT(c) FROM Contract c WHERE c.job.client.id = :cid",
                                Long.class)
                        .setParameter("cid", userId)
                        .getSingleResult();

                request.setAttribute("openJobs", openJobs);
                request.setAttribute("inProgressJobs", inProgressJobs);
                request.setAttribute("completedJobs", completedJobs);
                request.setAttribute("clientContracts", clientContracts);
                
                List<Bid> recentClientBids = em.createQuery(
                    "SELECT b FROM Bid b WHERE b.job.client.id = :cid ORDER BY b.createdAt DESC", Bid.class)
                        .setParameter("cid", userId)
                        .getResultList();

                request.setAttribute("recentClientBids", recentClientBids);


                request.getRequestDispatcher("/WEB-INF/views/client-dashboard.jsp")
                        .forward(request, response);
                return;
            }

            if (roleId == 3) {
                // Freelancer stats
                Long totalBids = em.createQuery(
                                "SELECT COUNT(b) FROM Bid b WHERE b.freelancer.id = :fid",
                                Long.class)
                        .setParameter("fid", userId)
                        .getSingleResult();

                Long acceptedBids = em.createQuery(
                                "SELECT COUNT(b) FROM Bid b WHERE b.freelancer.id = :fid AND b.status = 'ACCEPTED'",
                                Long.class)
                        .setParameter("fid", userId)
                        .getSingleResult();

                Long freelancerContracts = em.createQuery(
                                "SELECT COUNT(c) FROM Contract c WHERE c.freelancer.id = :fid",
                                Long.class)
                        .setParameter("fid", userId)
                        .getSingleResult();

                request.setAttribute("totalBids", totalBids);
                request.setAttribute("acceptedBids", acceptedBids);
                request.setAttribute("freelancerContracts", freelancerContracts);
                
                List<Contract> recentContracts = em.createQuery(
                        "SELECT c FROM Contract c WHERE c.freelancer.id = :fid ORDER BY c.startDate DESC",
                        Contract.class)
                        .setParameter("fid", userId)
                        .getResultList();

                request.setAttribute("recentContracts", recentContracts);


                request.getRequestDispatcher("/WEB-INF/views/freelancer-dashboard.jsp")
                        .forward(request, response);
                return;
            }

            // Fallback: unknown role → log out
            response.sendRedirect(request.getContextPath() + "/logout");

        } finally {
            if (em != null && em.isOpen()) {
                em.close();
            }
        }
    }
}
