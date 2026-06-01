package servlet;

import DAO.DiagnosticoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/nuevoDiagnostico")
public class NuevoDiagnosticoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        DiagnosticoDAO dao = new DiagnosticoDAO();
        request.setAttribute("medicos", dao.listarMedicos());
        request.setAttribute("pacientes", dao.listarPacientes());
        request.getRequestDispatcher("/views/diagnosticoForm.jsp").forward(request, response);
    }
}
