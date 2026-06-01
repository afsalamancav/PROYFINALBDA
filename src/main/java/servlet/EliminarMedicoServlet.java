package servlet;

import DAO.MedicoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/eliminarMedico")
public class EliminarMedicoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        long cc = Long.parseLong(request.getParameter("cc"));
        String resultado = new MedicoDAO().eliminar(cc);
        if ("OK".equals(resultado)) {
            response.sendRedirect("medicos");
        } else {
            request.setAttribute("medicos", new MedicoDAO().listar());
            request.setAttribute("error", resultado);
            request.getRequestDispatcher("/views/medicos.jsp").forward(request, response);
        }
    }
}
