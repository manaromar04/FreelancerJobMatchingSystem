package com.example.freelancer.servlet;

import com.example.freelancer.entity.Job;
import com.example.freelancer.entity.User;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.util.List;

@WebServlet(name = "ClientJobsServlet", urlPatterns = {"/client/jobs"})
public class ClientJobsServlet extends HttpServlet {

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

        if (userId == null || roleId == null || roleId != 2) { // 2 = CLIENT
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        EntityManager em = emf.createEntityManager();
        List<Job> jobs = em.createQuery(
                        "SELECT j FROM Job j WHERE j.client.id = :cid ORDER BY j.createdAt DESC",
                        Job.class)
                .setParameter("cid", userId)
                .getResultList();
        em.close();

        request.setAttribute("jobs", jobs);
        request.getRequestDispatcher("/WEB-INF/views/client-jobs.jsp").forward(request, response);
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

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String budgetStr = request.getParameter("budget");
        String deadlineStr = request.getParameter("deadline");

        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();

            User client = em.find(User.class, userId);

            Job job = new Job();
            job.setClient(client);
            job.setTitle(title);
            job.setDescription(description);

            if (budgetStr != null && !budgetStr.isBlank()) {
                job.setBudget(new BigDecimal(budgetStr));
            }
            if (deadlineStr != null && !deadlineStr.isBlank()) {
                job.setDeadline(LocalDate.parse(deadlineStr)); // yyyy-MM-dd
            }

            job.setStatus("OPEN");
            job.setCreatedAt(new Timestamp(System.currentTimeMillis()));

            em.persist(job);
            tx.commit();

            // ✅ set flash message on the SAME session
            session.setAttribute("flashSuccess", "Job posted successfully!");

        } catch (Exception ex) {
            if (tx.isActive()) tx.rollback();
            throw new ServletException(ex);
        } finally {
            em.close();
        }

        // redirect back to jobs page
        response.sendRedirect(request.getContextPath() + "/client/jobs");
    }
}
