package servlet;

import DAO.MedicoDAO;
import modelo.Medico;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/guardarMedico")
public class GuardarMedicoServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            Medico m = new Medico();
            m.setCc(Long.parseLong(request.getParameter("cc").trim()));
            m.setNombre(request.getParameter("nombre").trim());
            m.setDireccion(request.getParameter("direccion").trim());
            m.setMunicipioResidencia(request.getParameter("municipio").trim());
            m.setNumeroLicencia(request.getParameter("licencia").trim());
            m.setEspecialidad(request.getParameter("especialidad").trim());
            m.setTipoMedico(request.getParameter("tipo"));
            String fechaNac = request.getParameter("fechaNacimiento");

            String resultado = new MedicoDAO().agregar(m, fechaNac);
            if ("OK".equals(resultado)) {
                response.sendRedirect("medicos");
            } else {
                request.setAttribute("error", resultado);
                request.setAttribute("medico", m);
                request.getRequestDispatcher("/views/medicoForm.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Error: La cédula debe ser un número válido.");
            request.getRequestDispatcher("/views/medicoForm.jsp").forward(request, response);
        }
    }
}
