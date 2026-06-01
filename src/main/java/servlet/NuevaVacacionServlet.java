package servlet;

import DAO.VacacionDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/nuevaVacacion")
public class NuevaVacacionServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("empleados", new VacacionDAO().listarEmpleados());
        request.getRequestDispatcher("/views/vacacionForm.jsp").forward(request, response);
    }
}
