package com.example.freelancer.servlet;

import com.example.freelancer.entity.Bid;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "FreelancerBidsServlet", urlPatterns = {"/freelancer/bids"})
public class FreelancerBidsServlet extends HttpServlet {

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

        if (userId == null || roleId == null || roleId != 3) { // must be FREELANCER
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        EntityManager em = emf.createEntityManager();

        List<Bid> bids = em.createQuery(
                        "SELECT b FROM Bid b WHERE b.freelancer.id = :fid ORDER BY b.createdAt DESC",
                        Bid.class)
                .setParameter("fid", userId)
                .getResultList();

        em.close();

        request.setAttribute("bids", bids);
        request.getRequestDispatcher("/WEB-INF/views/freelancer-bids.jsp")
               .forward(request, response);
    }
}
