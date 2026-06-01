package DAO;

import config.ConexionBD;
import modelo.Horario;
import modelo.Medico;
import java.sql.*;
import java.util.*;

public class HorarioDAO {

    // Orden logico de los dias de la semana para mostrar la agenda
    private static final String ORDEN_DIA =
        "FIELD(h.dia_semana,'LUNES','MARTES','MIERCOLES','JUEVES','VIERNES','SABADO','DOMINGO')";

    private static final String SELECT_BASE =
        "SELECT h.id_horario, h.dia_semana, h.hora_inicio, h.hora_fin, h.cc_medico, " +
        "e.nombre AS nombre_medico " +
        "FROM horario h " +
        "INNER JOIN medico m ON h.cc_medico = m.cc " +
        "INNER JOIN empleado e ON m.cc = e.cc ";

    private Horario mapear(ResultSet rs) throws SQLException {
        Horario h = new Horario();
        h.setIdHorario(rs.getInt("id_horario"));
        h.setDiaSemana(rs.getString("dia_semana"));
        h.setHoraInicio(rs.getString("hora_inicio"));
        h.setHoraFin(rs.getString("hora_fin"));
        h.setCcMedico(rs.getLong("cc_medico"));
        h.setNombreMedico(rs.getString("nombre_medico"));
        return h;
    }

    public List<Horario> listar() {
        List<Horario> lista = new ArrayList<>();
        String sql = SELECT_BASE + "ORDER BY e.nombre, " + ORDEN_DIA + ", h.hora_inicio";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) lista.add(mapear(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    // Agenda de un solo medico
    public List<Horario> listarPorMedico(long ccMedico) {
        List<Horario> lista = new ArrayList<>();
        String sql = SELECT_BASE + "WHERE h.cc_medico = ? ORDER BY " + ORDEN_DIA + ", h.hora_inicio";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, ccMedico);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) lista.add(mapear(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    public Horario buscar(int idHorario) {
        Horario h = new Horario();
        String sql = SELECT_BASE + "WHERE h.id_horario = ?";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idHorario);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) h = mapear(rs);
        } catch (Exception e) { e.printStackTrace(); }
        return h;
    }

    public String agregar(Horario h) {
        if (h.getHoraInicio() != null && h.getHoraFin() != null
                && h.getHoraInicio().compareTo(h.getHoraFin()) >= 0) {
            return "Error: La hora de inicio debe ser menor a la hora de fin.";
        }
        String sql = "INSERT INTO horario (dia_semana, hora_inicio, hora_fin, cc_medico) VALUES (?,?,?,?)";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, h.getDiaSemana());
            ps.setString(2, h.getHoraInicio());
            ps.setString(3, h.getHoraFin());
            ps.setLong(4, h.getCcMedico());
            ps.executeUpdate();
            return "OK";
        } catch (Exception e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }

    public String actualizar(Horario h) {
        if (h.getHoraInicio() != null && h.getHoraFin() != null
                && h.getHoraInicio().compareTo(h.getHoraFin()) >= 0) {
            return "Error: La hora de inicio debe ser menor a la hora de fin.";
        }
        String sql = "UPDATE horario SET dia_semana=?, hora_inicio=?, hora_fin=?, cc_medico=? WHERE id_horario=?";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, h.getDiaSemana());
            ps.setString(2, h.getHoraInicio());
            ps.setString(3, h.getHoraFin());
            ps.setLong(4, h.getCcMedico());
            ps.setInt(5, h.getIdHorario());
            ps.executeUpdate();
            return "OK";
        } catch (Exception e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }

    public String eliminar(int idHorario) {
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement("DELETE FROM horario WHERE id_horario=?")) {
            ps.setInt(1, idHorario);
            ps.executeUpdate();
            return "OK";
        } catch (Exception e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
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
}
