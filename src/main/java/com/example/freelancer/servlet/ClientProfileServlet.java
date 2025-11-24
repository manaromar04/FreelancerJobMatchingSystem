package com.example.freelancer.servlet;

import com.example.freelancer.entity.User;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "ClientProfileServlet", urlPatterns = {"/client/profile"})
public class ClientProfileServlet extends HttpServlet {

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

        if (userId == null || roleId == null || roleId != 2) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        EntityManager em = emf.createEntityManager();
        User user = em.find(User.class, userId);
        em.close();

        request.setAttribute("user", user);
        request.getRequestDispatcher("/WEB-INF/views/client-profile.jsp")
               .forward(request, response);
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

        String fullName = request.getParameter("fullName");

        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();
            User user = em.find(User.class, userId);
            user.setFullName(fullName);
            tx.commit();
        } catch (Exception ex) {
            if (tx.isActive()) tx.rollback();
            throw new ServletException(ex);
        } finally {
            em.close();
        }

        response.sendRedirect(request.getContextPath() + "/client/profile");
    }
}
