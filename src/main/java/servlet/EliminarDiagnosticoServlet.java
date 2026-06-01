package servlet;

import DAO.DiagnosticoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/eliminarDiagnostico")
public class EliminarDiagnosticoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        new DiagnosticoDAO().eliminar(id);
        response.sendRedirect("diagnosticos");
    }
}
