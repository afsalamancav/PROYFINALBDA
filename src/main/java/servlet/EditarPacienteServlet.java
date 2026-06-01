package servlet;

import DAO.PacienteDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/editarPaciente")
public class EditarPacienteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        long cc = Long.parseLong(request.getParameter("cc"));
        PacienteDAO dao = new PacienteDAO();
        request.setAttribute("paciente", dao.buscar(cc));
        request.setAttribute("medicos", dao.listarMedicos());
        request.getRequestDispatcher("/views/pacienteEditar.jsp").forward(request, response);
    }
}
