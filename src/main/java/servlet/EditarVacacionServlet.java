package servlet;

import DAO.VacacionDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/editarVacacion")
public class EditarVacacionServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        VacacionDAO dao = new VacacionDAO();
        request.setAttribute("vacacion", dao.buscar(id));
        request.setAttribute("empleados", dao.listarEmpleados());
        request.getRequestDispatcher("/views/vacacionEditar.jsp").forward(request, response);
    }
}
