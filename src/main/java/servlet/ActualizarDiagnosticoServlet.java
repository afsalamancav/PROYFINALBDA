package servlet;

import DAO.DiagnosticoDAO;
import modelo.Diagnostico;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/actualizarDiagnostico")
public class ActualizarDiagnosticoServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        Diagnostico d = new Diagnostico();
        d.setIdDiag(Integer.parseInt(request.getParameter("idDiag")));
        d.setEnfermedad(request.getParameter("enfermedad").trim());
        d.setFecha(request.getParameter("fecha"));
        d.setCcMedico(Long.parseLong(request.getParameter("ccMedico")));
        d.setCcPaciente(Long.parseLong(request.getParameter("ccPaciente")));

        String resultado = new DiagnosticoDAO().actualizar(d);
        if ("OK".equals(resultado)) {
            response.sendRedirect("diagnosticos");
        } else {
            DiagnosticoDAO dao = new DiagnosticoDAO();
            request.setAttribute("medicos", dao.listarMedicos());
            request.setAttribute("pacientes", dao.listarPacientes());
            request.setAttribute("error", resultado);
            request.setAttribute("diagnostico", d);
            request.getRequestDispatcher("/views/diagnosticoEditar.jsp").forward(request, response);
        }
    }
}
