package DAO;

import config.ConexionBD;
import modelo.Vacacion;
import modelo.Empleado;
import java.sql.*;
import java.util.*;

public class VacacionDAO {

    // El estado se calcula comparando las fechas con la fecha actual (CURDATE):
    //   EN CURSO    -> hoy esta entre inicio y fin  (empleado/medico en vacaciones AHORA)
    //   PENDIENTE   -> la fecha de inicio es futura (planificada / pendiente)
    //   FINALIZADA  -> ya termino
    private static final String SELECT_BASE =
        "SELECT v.id_vacaciones, v.fecha_inicio, v.fecha_fin, v.tipo, v.cc_empleado, " +
        "e.nombre AS nombre_empleado, e.tipo AS tipo_empleado, " +
        "CASE " +
        "  WHEN CURDATE() BETWEEN v.fecha_inicio AND v.fecha_fin THEN 'EN CURSO' " +
        "  WHEN v.fecha_inicio > CURDATE() THEN 'PENDIENTE' " +
        "  ELSE 'FINALIZADA' " +
        "END AS estado_actual " +
        "FROM vacaciones v " +
        "INNER JOIN empleado e ON v.cc_empleado = e.cc ";

    private Vacacion mapear(ResultSet rs) throws SQLException {
        Vacacion v = new Vacacion();
        v.setIdVacaciones(rs.getInt("id_vacaciones"));
        v.setFechaInicio(rs.getString("fecha_inicio"));
        v.setFechaFin(rs.getString("fecha_fin"));
        v.setTipo(rs.getString("tipo"));
        v.setCcEmpleado(rs.getLong("cc_empleado"));
        v.setNombreEmpleado(rs.getString("nombre_empleado"));
        v.setTipoEmpleado(rs.getString("tipo_empleado"));
        v.setEstadoActual(rs.getString("estado_actual"));
        return v;
    }

    public List<Vacacion> listar() {
        List<Vacacion> lista = new ArrayList<>();
        String sql = SELECT_BASE + "ORDER BY v.fecha_inicio DESC";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) lista.add(mapear(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    // Filtra por: EN_CURSO (en vacaciones hoy), PENDIENTE (futuras), FINALIZADA, MEDICO
    public List<Vacacion> listarFiltro(String filtro) {
        if (filtro == null || filtro.isEmpty() || "TODAS".equalsIgnoreCase(filtro)) {
            return listar();
        }
        String cond;
        switch (filtro) {
            case "EN_CURSO":
                cond = "WHERE CURDATE() BETWEEN v.fecha_inicio AND v.fecha_fin ";
                break;
            case "PENDIENTE":
                cond = "WHERE v.fecha_inicio > CURDATE() ";
                break;
            case "FINALIZADA":
                cond = "WHERE v.fecha_fin < CURDATE() ";
                break;
            case "MEDICO":
                cond = "WHERE e.tipo = 'MEDICO' ";
                break;
            default:
                cond = "";
        }
        List<Vacacion> lista = new ArrayList<>();
        String sql = SELECT_BASE + cond + "ORDER BY v.fecha_inicio DESC";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) lista.add(mapear(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    // Contadores para el tablero de resumen (en curso / pendientes / finalizadas)
    public Map<String,Integer> resumen() {
        Map<String,Integer> r = new LinkedHashMap<>();
        r.put("EN_CURSO", 0);
        r.put("PENDIENTE", 0);
        r.put("FINALIZADA", 0);
        String sql = "SELECT " +
            "SUM(CURDATE() BETWEEN fecha_inicio AND fecha_fin) AS en_curso, " +
            "SUM(fecha_inicio > CURDATE()) AS pendientes, " +
            "SUM(fecha_fin < CURDATE()) AS finalizadas " +
            "FROM vacaciones";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                r.put("EN_CURSO", rs.getInt("en_curso"));
                r.put("PENDIENTE", rs.getInt("pendientes"));
                r.put("FINALIZADA", rs.getInt("finalizadas"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return r;
    }

    public Vacacion buscar(int idVacaciones) {
        Vacacion v = new Vacacion();
        String sql = SELECT_BASE + "WHERE v.id_vacaciones = ?";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idVacaciones);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) v = mapear(rs);
        } catch (Exception e) { e.printStackTrace(); }
        return v;
    }

    public String agregar(Vacacion v) {
        if (v.getFechaInicio() != null && v.getFechaFin() != null
                && v.getFechaInicio().compareTo(v.getFechaFin()) > 0) {
            return "Error: La fecha de inicio no puede ser mayor a la fecha de fin.";
        }
        String sql = "INSERT INTO vacaciones (fecha_inicio, fecha_fin, tipo, cc_empleado) VALUES (?,?,?,?)";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, v.getFechaInicio());
            ps.setString(2, v.getFechaFin());
            ps.setString(3, v.getTipo());
            ps.setLong(4, v.getCcEmpleado());
            ps.executeUpdate();
            return "OK";
        } catch (SQLException e) {
            // El trigger trg_validar_vacaciones lanza error si hay solapamiento
            if (e.getMessage() != null && e.getMessage().contains("superpuestas")) {
                return "Error: El empleado ya tiene vacaciones que se cruzan con esas fechas.";
            }
            e.printStackTrace();
            return "Error: " + e.getMessage();
        } catch (Exception e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }

    public String actualizar(Vacacion v) {
        if (v.getFechaInicio() != null && v.getFechaFin() != null
                && v.getFechaInicio().compareTo(v.getFechaFin()) > 0) {
            return "Error: La fecha de inicio no puede ser mayor a la fecha de fin.";
        }
        String sql = "UPDATE vacaciones SET fecha_inicio=?, fecha_fin=?, tipo=?, cc_empleado=? WHERE id_vacaciones=?";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, v.getFechaInicio());
            ps.setString(2, v.getFechaFin());
            ps.setString(3, v.getTipo());
            ps.setLong(4, v.getCcEmpleado());
            ps.setInt(5, v.getIdVacaciones());
            ps.executeUpdate();
            return "OK";
        } catch (Exception e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }

    public String eliminar(int idVacaciones) {
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement("DELETE FROM vacaciones WHERE id_vacaciones=?")) {
            ps.setInt(1, idVacaciones);
            ps.executeUpdate();
            return "OK";
        } catch (Exception e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }

    // Todos los empleados (medicos, auxiliares, vigilantes, administrativos)
    public List<Empleado> listarEmpleados() {
        List<Empleado> lista = new ArrayList<>();
        String sql = "SELECT cc, nombre, tipo FROM empleado ORDER BY nombre";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Empleado e = new Empleado();
                e.setCc(rs.getLong("cc"));
                e.setNombre(rs.getString("nombre"));
                e.setTipo(rs.getString("tipo"));
                lista.add(e);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }
}
