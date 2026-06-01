package servlet;

import DAO.MedicoDAO;
import modelo.Medico;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/actualizarMedico")
public class ActualizarMedicoServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        Medico m = new Medico();
        m.setCc(Long.parseLong(request.getParameter("cc").trim()));
        m.setNombre(request.getParameter("nombre").trim());
        m.setDireccion(request.getParameter("direccion").trim());
        m.setMunicipioResidencia(request.getParameter("municipio").trim());
        m.setNumeroLicencia(request.getParameter("licencia").trim());
        m.setEspecialidad(request.getParameter("especialidad").trim());
        m.setTipoMedico(request.getParameter("tipo"));

        String resultado = new MedicoDAO().actualizar(m);
        if ("OK".equals(resultado)) {
            response.sendRedirect("medicos");
        } else {
            request.setAttribute("error", resultado);
            request.setAttribute("medico", m);
            request.getRequestDispatcher("/views/medicoEditar.jsp").forward(request, response);
        }
    }
}
