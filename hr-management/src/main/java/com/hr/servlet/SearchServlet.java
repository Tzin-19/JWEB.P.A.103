package com.hr.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.hr.dao.PersonalDAO;
import com.hr.model.Personal;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {

    private final PersonalDAO personalDAO = new PersonalDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String firstName = req.getParameter("firstName");
        List<Personal> results;

        if (firstName != null && !firstName.trim().isEmpty()) {
            results = personalDAO.findByFirstName(firstName.trim());
        } else {
            results = personalDAO.findAll();
        }

        req.setAttribute("results", results);
        req.setAttribute("searchName", firstName);
        req.getRequestDispatcher("/jsp/search.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doGet(req, resp);
    }
}
