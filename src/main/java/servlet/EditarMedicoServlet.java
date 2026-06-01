package servlet;

import DAO.MedicoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/editarMedico")
public class EditarMedicoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        long cc = Long.parseLong(request.getParameter("cc"));
        request.setAttribute("medico", new MedicoDAO().buscar(cc));
        request.getRequestDispatcher("/views/medicoEditar.jsp").forward(request, response);
    }
}
