package servlet;

import DAO.PacienteDAO;
import modelo.Paciente;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet("/guardarPaciente")
public class GuardarPacienteServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        PacienteDAO dao = new PacienteDAO();
        try {
            Paciente p = new Paciente();
            p.setCc(Long.parseLong(request.getParameter("cc").trim()));
            p.setNombre(request.getParameter("nombre").trim());
            p.setDireccion(request.getParameter("direccion").trim());
            p.setMunicipioResidencia(request.getParameter("municipio").trim());
            p.setFechaNacimiento(new SimpleDateFormat("yyyy-MM-dd").parse(request.getParameter("fechaNacimiento")));
            p.setCcMedico(Long.parseLong(request.getParameter("ccMedico").trim()));

            String resultado = dao.agregar(p);
            if ("OK".equals(resultado)) {
                response.sendRedirect("pacientes");
            } else {
                request.setAttribute("error", resultado);
                request.setAttribute("medicos", dao.listarMedicos());
                request.getRequestDispatcher("/views/pacienteForm.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
            request.setAttribute("medicos", dao.listarMedicos());
            request.getRequestDispatcher("/views/pacienteForm.jsp").forward(request, response);
        }
    }
}
