package servlet;

import DAO.HorarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/horarios")
public class HorarioServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HorarioDAO dao = new HorarioDAO();
        String medico = request.getParameter("medico");
        if (medico != null && !medico.isEmpty()) {
            request.setAttribute("horarios", dao.listarPorMedico(Long.parseLong(medico)));
            request.setAttribute("filtroMedico", Long.parseLong(medico));
        } else {
            request.setAttribute("horarios", dao.listar());
        }
        request.setAttribute("medicos", dao.listarMedicos());
        request.getRequestDispatcher("/views/horarios.jsp").forward(request, response);
    }
}
