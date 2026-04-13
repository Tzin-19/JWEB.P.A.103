package com.hr.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.hr.dao.PersonalDAO;
import com.hr.model.Personal;

@WebServlet("/person")
public class PersonServlet extends HttpServlet {

    private final PersonalDAO personalDAO = new PersonalDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("edit".equals(action)) {
            Long id = Long.parseLong(req.getParameter("id"));
            Personal p = personalDAO.findById(id);
            req.setAttribute("person", p);
            req.getRequestDispatcher("/jsp/amend.jsp").forward(req, resp);
        } else {
            req.getRequestDispatcher("/jsp/person.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        if ("insert".equals(action)) {
            Personal p = buildPersonFromRequest(req);
            personalDAO.save(p);
            resp.sendRedirect(req.getContextPath() + "/search");

        } else if ("update".equals(action)) {
            Long id = Long.parseLong(req.getParameter("personalId"));
            Personal p = buildPersonFromRequest(req);
            p.setPersonalId(id);
            personalDAO.update(p);
            resp.sendRedirect(req.getContextPath() + "/search");

        } else if ("delete".equals(action)) {
            Long id = Long.parseLong(req.getParameter("personalId"));
            personalDAO.delete(id);
            resp.sendRedirect(req.getContextPath() + "/search");
        }
    }

    private Personal buildPersonFromRequest(HttpServletRequest req) {
        Personal p = new Personal();
        p.setFirstName(req.getParameter("firstName"));
        p.setLastName(req.getParameter("lastName"));
        p.setGender(req.getParameter("gender"));
        p.setMobile(req.getParameter("mobile"));
        p.setEmail(req.getParameter("email"));
        p.setYouAreIn(req.getParameter("youAreIn"));
        p.setDescription(req.getParameter("description"));

        // Hobbies: multiple checkboxes -> join with comma
        String[] hobbies = req.getParameterValues("hobbies");
        if (hobbies != null) {
            p.setHobbies(String.join(", ", hobbies));
        }
        return p;
    }
}
