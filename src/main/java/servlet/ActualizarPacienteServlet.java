package servlet;

import DAO.PacienteDAO;
import modelo.Paciente;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/actualizarPaciente")
public class ActualizarPacienteServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        PacienteDAO dao = new PacienteDAO();
        Paciente p = new Paciente();
        p.setCc(Long.parseLong(request.getParameter("cc").trim()));
        p.setNombre(request.getParameter("nombre").trim());
        p.setDireccion(request.getParameter("direccion").trim());
        p.setMunicipioResidencia(request.getParameter("municipio").trim());
        p.setCcMedico(Long.parseLong(request.getParameter("ccMedico").trim()));

        String resultado = dao.actualizar(p);
        if ("OK".equals(resultado)) {
            response.sendRedirect("pacientes");
        } else {
            request.setAttribute("error", resultado);
            request.setAttribute("paciente", p);
            request.setAttribute("medicos", dao.listarMedicos());
            request.getRequestDispatcher("/views/pacienteEditar.jsp").forward(request, response);
        }
    }
}
