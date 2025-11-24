package com.example.freelancer.servlet;

import com.example.freelancer.entity.Job;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "JobBrowseServlet", urlPatterns = {"/jobs"})
public class JobBrowseServlet extends HttpServlet {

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

        if (userId == null || roleId == null || roleId != 3) { // 3 = FREELANCER
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        EntityManager em = emf.createEntityManager();
        List<Job> jobs = em.createQuery(
                        "SELECT j FROM Job j WHERE j.status = 'OPEN' ORDER BY j.createdAt DESC",
                        Job.class)
                .getResultList();
        em.close();

        request.setAttribute("jobs", jobs);
        request.getRequestDispatcher("/WEB-INF/views/jobs-browse.jsp").forward(request, response);
    }
}
