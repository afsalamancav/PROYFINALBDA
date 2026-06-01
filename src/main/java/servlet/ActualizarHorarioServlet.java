package servlet;

import DAO.HorarioDAO;
import modelo.Horario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/actualizarHorario")
public class ActualizarHorarioServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        Horario h = new Horario();
        h.setIdHorario(Integer.parseInt(request.getParameter("idHorario")));
        h.setDiaSemana(request.getParameter("diaSemana"));
        h.setHoraInicio(request.getParameter("horaInicio"));
        h.setHoraFin(request.getParameter("horaFin"));
        h.setCcMedico(Long.parseLong(request.getParameter("ccMedico")));

        String resultado = new HorarioDAO().actualizar(h);
        if ("OK".equals(resultado)) {
            response.sendRedirect("horarios");
        } else {
            request.setAttribute("medicos", new HorarioDAO().listarMedicos());
            request.setAttribute("error", resultado);
            request.setAttribute("horario", h);
            request.getRequestDispatcher("/views/horarioEditar.jsp").forward(request, response);
        }
    }
}
