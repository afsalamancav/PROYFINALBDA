package servlet;

import DAO.HorarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/nuevoHorario")
public class NuevoHorarioServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("medicos", new HorarioDAO().listarMedicos());
        request.getRequestDispatcher("/views/horarioForm.jsp").forward(request, response);
    }
}
