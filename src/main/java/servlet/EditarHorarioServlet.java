package servlet;

import DAO.HorarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/editarHorario")
public class EditarHorarioServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        HorarioDAO dao = new HorarioDAO();
        request.setAttribute("horario", dao.buscar(id));
        request.setAttribute("medicos", dao.listarMedicos());
        request.getRequestDispatcher("/views/horarioEditar.jsp").forward(request, response);
    }
}
