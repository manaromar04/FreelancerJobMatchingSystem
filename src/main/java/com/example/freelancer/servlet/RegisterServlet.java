package com.example.freelancer.servlet;

import com.example.freelancer.entity.User;
import com.example.freelancer.entity.FreelancerProfile;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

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
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String roleParam = request.getParameter("role"); // CLIENT or FREELANCER

        if (fullName == null || email == null || password == null || roleParam == null
                || fullName.isBlank() || email.isBlank() || password.isBlank() || roleParam.isBlank()) {
            request.setAttribute("error", "Please fill in all fields.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        int roleId;
        if ("CLIENT".equals(roleParam)) {
            roleId = 2; // must match roles table
        } else if ("FREELANCER".equals(roleParam)) {
            roleId = 3;
        } else {
            request.setAttribute("error", "Invalid role selected.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();

            // Check if email already exists
            Long count = em.createQuery(
                            "SELECT COUNT(u) FROM User u WHERE u.email = :email", Long.class)
                    .setParameter("email", email)
                    .getSingleResult();

            if (count > 0) {
                tx.rollback();
                request.setAttribute("error", "Email already registered. Please sign in.");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }

            User user = new User();
            user.setFullName(fullName);
            user.setEmail(email);
            user.setPassword(password); // for the course we keep it plain to avoid breaking old accounts
            user.setRoleId(roleId);

            em.persist(user);
            em.flush(); // ensures id is generated

            if (roleId == 3) {
                // create empty freelancer profile
                FreelancerProfile profile = new FreelancerProfile();
                profile.setUser(user);
                profile.setSkills("");
                profile.setBio("");
                profile.setHourlyRate(null);
                em.persist(profile);
            }

            tx.commit();

            request.setAttribute("success", "Account created successfully. You can now sign in.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);

        } catch (IOException | ServletException ex) {
            if (tx.isActive()) tx.rollback();
            throw new ServletException(ex);
        } finally {
            em.close();
        }
    }
}
