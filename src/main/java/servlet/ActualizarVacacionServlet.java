package servlet;

import DAO.VacacionDAO;
import modelo.Vacacion;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/actualizarVacacion")
public class ActualizarVacacionServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        Vacacion v = new Vacacion();
        v.setIdVacaciones(Integer.parseInt(request.getParameter("idVacaciones")));
        v.setFechaInicio(request.getParameter("fechaInicio"));
        v.setFechaFin(request.getParameter("fechaFin"));
        v.setTipo(request.getParameter("tipo"));
        v.setCcEmpleado(Long.parseLong(request.getParameter("ccEmpleado")));

        String resultado = new VacacionDAO().actualizar(v);
        if ("OK".equals(resultado)) {
            response.sendRedirect("vacaciones");
        } else {
            request.setAttribute("empleados", new VacacionDAO().listarEmpleados());
            request.setAttribute("error", resultado);
            request.setAttribute("vacacion", v);
            request.getRequestDispatcher("/views/vacacionEditar.jsp").forward(request, response);
        }
    }
}
