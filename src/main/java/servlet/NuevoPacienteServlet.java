package servlet;

import DAO.PacienteDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/nuevoPaciente")
public class NuevoPacienteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("medicos", new PacienteDAO().listarMedicos());
        request.getRequestDispatcher("/views/pacienteForm.jsp").forward(request, response);
    }
}
