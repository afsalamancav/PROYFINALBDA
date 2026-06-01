package servlet;

import DAO.HorarioDAO;
import modelo.Horario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/guardarHorario")
public class GuardarHorarioServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            Horario h = new Horario();
            h.setDiaSemana(request.getParameter("diaSemana"));
            h.setHoraInicio(request.getParameter("horaInicio"));
            h.setHoraFin(request.getParameter("horaFin"));
            h.setCcMedico(Long.parseLong(request.getParameter("ccMedico")));

            String resultado = new HorarioDAO().agregar(h);
            if ("OK".equals(resultado)) {
                response.sendRedirect("horarios");
            } else {
                request.setAttribute("medicos", new HorarioDAO().listarMedicos());
                request.setAttribute("error", resultado);
                request.setAttribute("horario", h);
                request.getRequestDispatcher("/views/horarioForm.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("medicos", new HorarioDAO().listarMedicos());
            request.setAttribute("error", "Error: Debe seleccionar un médico válido.");
            request.getRequestDispatcher("/views/horarioForm.jsp").forward(request, response);
        }
    }
}
