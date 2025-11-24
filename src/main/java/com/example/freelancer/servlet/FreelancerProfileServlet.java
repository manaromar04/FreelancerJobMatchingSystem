package com.example.freelancer.servlet;

import com.example.freelancer.entity.FreelancerProfile;
import com.example.freelancer.entity.User;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet(name = "FreelancerProfileServlet", urlPatterns = {"/freelancer/profile"})
public class FreelancerProfileServlet extends HttpServlet {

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
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        EntityManager em = emf.createEntityManager();

        FreelancerProfile profile = em.createQuery(
                        "SELECT p FROM FreelancerProfile p WHERE p.user.id = :uid",
                        FreelancerProfile.class)
                .setParameter("uid", userId)
                .getResultStream()
                .findFirst()
                .orElse(null);

        User user = em.find(User.class, userId);
        em.close();

        request.setAttribute("profile", profile);
        request.setAttribute("user", user);
        request.getRequestDispatcher("/WEB-INF/views/freelancer-profile.jsp")
               .forward(request, response);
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

        String fullName = request.getParameter("fullName");
        String skills = request.getParameter("skills");
        String bio = request.getParameter("bio");
        String hourly = request.getParameter("hourlyRate");

        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();

            User user = em.find(User.class, userId);
            user.setFullName(fullName);

            FreelancerProfile profile = em.createQuery(
                            "SELECT p FROM FreelancerProfile p WHERE p.user.id = :uid",
                            FreelancerProfile.class)
                    .setParameter("uid", userId)
                    .getResultStream()
                    .findFirst()
                    .orElse(null);

            if (profile == null) {
                profile = new FreelancerProfile();
                profile.setUser(user);
            }

            profile.setSkills(skills);
            profile.setBio(bio);

            if (hourly != null && !hourly.isBlank()) {
                profile.setHourlyRate(new BigDecimal(hourly));
            } else {
                profile.setHourlyRate(null);
            }

            em.persist(profile);
            tx.commit();

        } catch (Exception ex) {
            if (tx.isActive()) tx.rollback();
            throw new ServletException(ex);
        } finally {
            em.close();
        }

        response.sendRedirect(request.getContextPath() + "/freelancer/profile");
    }
}
