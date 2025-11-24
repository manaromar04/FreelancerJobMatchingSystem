package com.example.freelancer.servlet;

import com.example.freelancer.entity.Contract;

import javax.persistence.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "FreelancerContractsServlet", urlPatterns = {"/freelancer/contracts"})
public class FreelancerContractsServlet extends HttpServlet {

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
        List<Contract> contracts = em.createQuery(
                        "SELECT c FROM Contract c WHERE c.freelancer.id = :fid ORDER BY c.startDate DESC",
                        Contract.class)
                .setParameter("fid", userId)
                .getResultList();
        em.close();

        request.setAttribute("contracts", contracts);
        request.getRequestDispatcher("/WEB-INF/views/freelancer-contracts.jsp")
               .forward(request, response);
    }
}
