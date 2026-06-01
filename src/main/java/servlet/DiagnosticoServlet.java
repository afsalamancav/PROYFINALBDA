package servlet;

import DAO.DiagnosticoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/diagnosticos")
public class DiagnosticoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        DiagnosticoDAO dao = new DiagnosticoDAO();

        String filtro = request.getParameter("filtro");
        if (filtro == null) filtro = "TODOS";

        // "estadisticas" es el mapa enfermedad -> cantidad (para las tarjetas)
        // "diagnosticos" es la lista filtrada (para la tabla)
        request.setAttribute("diagnosticos",  dao.listarFiltro(filtro));
        request.setAttribute("estadisticas",  dao.conteoPorEnfermedad());
        request.setAttribute("filtroActual",  filtro);

        request.getRequestDispatcher("/views/diagnosticos.jsp")
               .forward(request, response);
    }
}