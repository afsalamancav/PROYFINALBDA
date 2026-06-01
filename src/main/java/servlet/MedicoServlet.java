package servlet;

import DAO.MedicoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/medicos")
public class MedicoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("medicos", new MedicoDAO().listar());
        request.getRequestDispatcher("/views/medicos.jsp").forward(request, response);
    }
}
