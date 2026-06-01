package DAO;

import config.ConexionBD;
import modelo.Diagnostico;
import modelo.Medico;
import modelo.Paciente;
import java.sql.*;
import java.util.*;

public class DiagnosticoDAO {

    private static final String SELECT_BASE =
        "SELECT d.id_diag, d.enfermedad, d.fecha, d.cc_medico, d.cc_paciente, " +
        "em.nombre AS nombre_medico, p.nombre AS nombre_paciente " +
        "FROM diagnostico d " +
        "INNER JOIN medico m ON d.cc_medico = m.cc " +
        "INNER JOIN empleado em ON m.cc = em.cc " +
        "INNER JOIN paciente p ON d.cc_paciente = p.cc ";

    private Diagnostico mapear(ResultSet rs) throws SQLException {
        Diagnostico d = new Diagnostico();
        d.setIdDiag(rs.getInt("id_diag"));
        d.setEnfermedad(rs.getString("enfermedad"));
        d.setFecha(rs.getString("fecha"));
        d.setCcMedico(rs.getLong("cc_medico"));
        d.setCcPaciente(rs.getLong("cc_paciente"));
        d.setNombreMedico(rs.getString("nombre_medico"));
        d.setNombrePaciente(rs.getString("nombre_paciente"));
        return d;
    }

    public List<Diagnostico> listar() {
        List<Diagnostico> lista = new ArrayList<>();
        String sql = SELECT_BASE + "ORDER BY d.fecha DESC";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) lista.add(mapear(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    public Diagnostico buscar(int idDiag) {
        Diagnostico d = new Diagnostico();
        String sql = SELECT_BASE + "WHERE d.id_diag = ?";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idDiag);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) d = mapear(rs);
        } catch (Exception e) { e.printStackTrace(); }
        return d;
    }

    public String agregar(Diagnostico d) {
        String sql = "INSERT INTO diagnostico (enfermedad, fecha, cc_medico, cc_paciente) VALUES (?,?,?,?)";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, d.getEnfermedad());
            ps.setString(2, d.getFecha());
            ps.setLong(3, d.getCcMedico());
            ps.setLong(4, d.getCcPaciente());
            ps.executeUpdate();
            return "OK";
        } catch (Exception e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }

    public String actualizar(Diagnostico d) {
        String sql = "UPDATE diagnostico SET enfermedad=?, fecha=?, cc_medico=?, cc_paciente=? WHERE id_diag=?";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, d.getEnfermedad());
            ps.setString(2, d.getFecha());
            ps.setLong(3, d.getCcMedico());
            ps.setLong(4, d.getCcPaciente());
            ps.setInt(5, d.getIdDiag());
            ps.executeUpdate();
            return "OK";
        } catch (Exception e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }

    public String eliminar(int idDiag) {
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement("DELETE FROM diagnostico WHERE id_diag=?")) {
            ps.setInt(1, idDiag);
            ps.executeUpdate();
            return "OK";
        } catch (Exception e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }

    // Estadistica: cantidad de diagnosticos por enfermedad (sp_estadistica_enfermedades)
    public Map<String,Integer> estadisticaEnfermedades() {
        Map<String,Integer> mapa = new LinkedHashMap<>();
        String sql = "SELECT enfermedad, COUNT(*) AS cantidad FROM diagnostico " +
                     "GROUP BY enfermedad ORDER BY cantidad DESC";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) mapa.put(rs.getString("enfermedad"), rs.getInt("cantidad"));
        } catch (Exception e) { e.printStackTrace(); }
        return mapa;
    }

    public List<Medico> listarMedicos() {
        List<Medico> lista = new ArrayList<>();
        String sql = "SELECT e.cc, e.nombre, m.especialidad FROM empleado e " +
                     "INNER JOIN medico m ON e.cc = m.cc ORDER BY e.nombre";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Medico m = new Medico();
                m.setCc(rs.getLong("cc"));
                m.setNombre(rs.getString("nombre"));
                m.setEspecialidad(rs.getString("especialidad"));
                lista.add(m);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    public List<Paciente> listarPacientes() {
        List<Paciente> lista = new ArrayList<>();
        String sql = "SELECT cc, nombre FROM paciente ORDER BY nombre";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Paciente p = new Paciente();
                p.setCc(rs.getLong("cc"));
                p.setNombre(rs.getString("nombre"));
                lista.add(p);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }
    
 // Resumen para las tarjetas superiores 
    public Map<String, Integer> resumen() {
        Map<String, Integer> r = new LinkedHashMap<>();
        r.put("RECIENTE", 0);
        r.put("ESTE_SEMESTRE", 0);
        r.put("ANTIGUO", 0);
        String sql =
            "SELECT " +
            "SUM(fecha >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)) AS recientes, " +
            "SUM(fecha >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH) " +
            "    AND fecha < DATE_SUB(CURDATE(), INTERVAL 30 DAY)) AS semestre, " +
            "SUM(fecha < DATE_SUB(CURDATE(), INTERVAL 6 MONTH)) AS antiguos " +
            "FROM diagnostico";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                r.put("RECIENTE",       rs.getInt("recientes"));
                r.put("ESTE_SEMESTRE",  rs.getInt("semestre"));
                r.put("ANTIGUO",        rs.getInt("antiguos"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return r;
    }

 // Conteo por enfermedad → alimenta las tarjetas del JSP
    public Map<String, Integer> conteoPorEnfermedad() {
        Map<String, Integer> mapa = new LinkedHashMap<>();
        String sql = "SELECT enfermedad, COUNT(*) AS cantidad " +
                     "FROM diagnostico GROUP BY enfermedad ORDER BY cantidad DESC";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next())
                mapa.put(rs.getString("enfermedad"), rs.getInt("cantidad"));
        } catch (Exception e) { e.printStackTrace(); }
        return mapa;
    }

    // Lista filtrada por enfermedad específica, o todos si filtro es TODOS/null
    public List<Diagnostico> listarFiltro(String filtro) {
        List<Diagnostico> lista = new ArrayList<>();
        boolean sinFiltro = (filtro == null || filtro.isEmpty() || filtro.equals("TODOS"));
        String sql = SELECT_BASE + (sinFiltro ? "" : "WHERE d.enfermedad = ? ")
                     + "ORDER BY d.fecha DESC";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            if (!sinFiltro) ps.setString(1, filtro);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) lista.add(mapear(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }
    
}
