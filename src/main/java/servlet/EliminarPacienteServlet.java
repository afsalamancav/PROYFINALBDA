package servlet;

import DAO.PacienteDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/eliminarPaciente")
public class EliminarPacienteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        long cc = Long.parseLong(request.getParameter("cc"));
        PacienteDAO dao = new PacienteDAO();
        String resultado = dao.eliminar(cc);
        if ("OK".equals(resultado)) {
            response.sendRedirect("pacientes");
        } else {
            request.setAttribute("pacientes", dao.listar());
            request.setAttribute("error", resultado);
            request.getRequestDispatcher("/views/pacientes.jsp").forward(request, response);
        }
    }
}
