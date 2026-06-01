package servlet;

import DAO.DiagnosticoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/editarDiagnostico")
public class EditarDiagnosticoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        DiagnosticoDAO dao = new DiagnosticoDAO();
        request.setAttribute("diagnostico", dao.buscar(id));
        request.setAttribute("medicos", dao.listarMedicos());
        request.setAttribute("pacientes", dao.listarPacientes());
        request.getRequestDispatcher("/views/diagnosticoEditar.jsp").forward(request, response);
    }
}
