package servlet;

import DAO.PacienteDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/pacientes")
public class PacienteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("pacientes", new PacienteDAO().listar());
        request.getRequestDispatcher("/views/pacientes.jsp").forward(request, response);
    }
}
