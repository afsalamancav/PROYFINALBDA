package servlet;

import DAO.VacacionDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/vacaciones")
public class VacacionServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        VacacionDAO dao = new VacacionDAO();
        String filtro = request.getParameter("filtro");
        if (filtro == null) filtro = "TODAS";
        request.setAttribute("vacaciones", dao.listarFiltro(filtro));
        request.setAttribute("resumen", dao.resumen());
        request.setAttribute("filtro", filtro);
        request.getRequestDispatcher("/views/vacaciones.jsp").forward(request, response);
    }
}
