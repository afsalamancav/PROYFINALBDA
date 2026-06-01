package DAO;

import config.ConexionBD;
import modelo.Paciente;
import modelo.Medico;
import java.sql.*;
import java.util.*;

public class PacienteDAO {

    public List<Paciente> listar() {
        List<Paciente> lista = new ArrayList<>();
        String sql = "SELECT p.cc, p.nombre, p.direccion, p.municipio_residencia, " +
                     "p.f_nacimiento, p.cc_medico, e.nombre AS nombre_medico " +
                     "FROM paciente p INNER JOIN medico m ON p.cc_medico = m.cc " +
                     "INNER JOIN empleado e ON m.cc = e.cc ORDER BY p.nombre";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Paciente p = new Paciente();
                p.setCc(rs.getLong("cc"));
                p.setNombre(rs.getString("nombre"));
                p.setDireccion(rs.getString("direccion"));
                p.setMunicipioResidencia(rs.getString("municipio_residencia"));
                p.setFechaNacimiento(rs.getDate("f_nacimiento"));
                p.setCcMedico(rs.getLong("cc_medico"));
                p.setNombreMedico(rs.getString("nombre_medico"));
                lista.add(p);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    public Paciente buscar(long cc) {
        Paciente p = new Paciente();
        String sql = "SELECT p.cc, p.nombre, p.direccion, p.municipio_residencia, " +
                     "p.f_nacimiento, p.cc_medico, e.nombre AS nombre_medico " +
                     "FROM paciente p INNER JOIN medico m ON p.cc_medico = m.cc " +
                     "INNER JOIN empleado e ON m.cc = e.cc WHERE p.cc = ?";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, cc);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                p.setCc(rs.getLong("cc"));
                p.setNombre(rs.getString("nombre"));
                p.setDireccion(rs.getString("direccion"));
                p.setMunicipioResidencia(rs.getString("municipio_residencia"));
                p.setFechaNacimiento(rs.getDate("f_nacimiento"));
                p.setCcMedico(rs.getLong("cc_medico"));
                p.setNombreMedico(rs.getString("nombre_medico"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return p;
    }

    public String agregar(Paciente p) {
        String sql = "INSERT INTO paciente (cc, nombre, direccion, municipio_residencia, f_nacimiento, cc_medico) VALUES (?,?,?,?,?,?)";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, p.getCc());
            ps.setString(2, p.getNombre());
            ps.setString(3, p.getDireccion());
            ps.setString(4, p.getMunicipioResidencia());
            ps.setDate(5, new java.sql.Date(p.getFechaNacimiento().getTime()));
            ps.setLong(6, p.getCcMedico());
            ps.executeUpdate();
            return "OK";
        } catch (SQLIntegrityConstraintViolationException e) {
            return "Error: La cédula " + p.getCc() + " ya está registrada.";
        } catch (Exception e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }

    public String actualizar(Paciente p) {
        String sql = "UPDATE paciente SET nombre=?, direccion=?, municipio_residencia=?, cc_medico=? WHERE cc=?";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getNombre());
            ps.setString(2, p.getDireccion());
            ps.setString(3, p.getMunicipioResidencia());
            ps.setLong(4, p.getCcMedico());
            ps.setLong(5, p.getCc());
            ps.executeUpdate();
            return "OK";
        } catch (Exception e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }

    public String eliminar(long cc) {
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement("DELETE FROM paciente WHERE cc=?")) {
            ps.setLong(1, cc);
            ps.executeUpdate();
            return "OK";
        } catch (Exception e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }

    public List<Medico> listarMedicos() {
        List<Medico> lista = new ArrayList<>();
        String sql = "SELECT e.cc, e.nombre FROM empleado e INNER JOIN medico m ON e.cc = m.cc ORDER BY e.nombre";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Medico m = new Medico();
                m.setCc(rs.getLong("cc"));
                m.setNombre(rs.getString("nombre"));
                lista.add(m);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }
}
