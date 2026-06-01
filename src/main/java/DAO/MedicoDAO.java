package DAO;

import config.ConexionBD;
import modelo.Medico;
import java.sql.*;
import java.util.*;

public class MedicoDAO {

    public List<Medico> listar() {
        List<Medico> lista = new ArrayList<>();
        String sql = "SELECT e.cc, e.nombre, e.direccion, e.municipio_residencia, " +
                     "m.numero_licencia, m.especialidad, m.tipo_medico " +
                     "FROM empleado e INNER JOIN medico m ON e.cc = m.cc ORDER BY e.nombre";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Medico m = new Medico();
                m.setCc(rs.getLong("cc"));
                m.setNombre(rs.getString("nombre"));
                m.setDireccion(rs.getString("direccion"));
                m.setMunicipioResidencia(rs.getString("municipio_residencia"));
                m.setNumeroLicencia(rs.getString("numero_licencia"));
                m.setEspecialidad(rs.getString("especialidad"));
                m.setTipoMedico(rs.getString("tipo_medico"));
                lista.add(m);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    public Medico buscar(long cc) {
        Medico m = new Medico();
        String sql = "SELECT e.cc, e.nombre, e.direccion, e.municipio_residencia, " +
                     "m.numero_licencia, m.especialidad, m.tipo_medico " +
                     "FROM empleado e INNER JOIN medico m ON e.cc = m.cc WHERE e.cc = ?";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, cc);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                m.setCc(rs.getLong("cc"));
                m.setNombre(rs.getString("nombre"));
                m.setDireccion(rs.getString("direccion"));
                m.setMunicipioResidencia(rs.getString("municipio_residencia"));
                m.setNumeroLicencia(rs.getString("numero_licencia"));
                m.setEspecialidad(rs.getString("especialidad"));
                m.setTipoMedico(rs.getString("tipo_medico"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return m;
    }

    // IMPORTANTE: empleado requiere f_nacimiento; se usa fecha actual si no se provee
    public String agregar(Medico m, String fechaNacimiento) {
        Connection con = null;
        try {
            con = ConexionBD.getConexion();
            con.setAutoCommit(false);

            // Verificar licencia duplicada ANTES del insert (el trigger también lo valida)
            String checkLic = "SELECT COUNT(*) FROM medico WHERE numero_licencia = ?";
            PreparedStatement psCheck = con.prepareStatement(checkLic);
            psCheck.setString(1, m.getNumeroLicencia());
            ResultSet rsCheck = psCheck.executeQuery();
            rsCheck.next();
            if (rsCheck.getInt(1) > 0) {
                con.rollback();
                return "Error: El número de licencia '" + m.getNumeroLicencia() + "' ya existe.";
            }

            String sqlEmp = "INSERT INTO empleado (cc, nombre, direccion, municipio_residencia, f_nacimiento, tipo) VALUES (?,?,?,?,?,?)";
            PreparedStatement ps1 = con.prepareStatement(sqlEmp);
            ps1.setLong(1, m.getCc());
            ps1.setString(2, m.getNombre());
            ps1.setString(3, m.getDireccion());
            ps1.setString(4, m.getMunicipioResidencia());
            ps1.setString(5, (fechaNacimiento != null && !fechaNacimiento.isEmpty()) ? fechaNacimiento : "1990-01-01");
            ps1.setString(6, "MEDICO");
            ps1.executeUpdate();

            String sqlMed = "INSERT INTO medico (cc, numero_licencia, especialidad, tipo_medico) VALUES (?,?,?,?)";
            PreparedStatement ps2 = con.prepareStatement(sqlMed);
            ps2.setLong(1, m.getCc());
            ps2.setString(2, m.getNumeroLicencia());
            ps2.setString(3, m.getEspecialidad());
            ps2.setString(4, m.getTipoMedico());
            ps2.executeUpdate();

            con.commit();
            return "OK";
        } catch (SQLIntegrityConstraintViolationException e) {
            try { if (con != null) con.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
            return "Error: La cédula " + m.getCc() + " ya está registrada.";
        } catch (Exception e) {
            try { if (con != null) con.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }

    public String actualizar(Medico m) {
        Connection con = null;
        try {
            con = ConexionBD.getConexion();
            con.setAutoCommit(false);

            // Verificar que la licencia no pertenezca a OTRO médico
            String checkLic = "SELECT COUNT(*) FROM medico WHERE numero_licencia = ? AND cc != ?";
            PreparedStatement psCheck = con.prepareStatement(checkLic);
            psCheck.setString(1, m.getNumeroLicencia());
            psCheck.setLong(2, m.getCc());
            ResultSet rsCheck = psCheck.executeQuery();
            rsCheck.next();
            if (rsCheck.getInt(1) > 0) {
                con.rollback();
                return "Error: El número de licencia '" + m.getNumeroLicencia() + "' pertenece a otro médico.";
            }

            String sqlEmp = "UPDATE empleado SET nombre=?, direccion=?, municipio_residencia=? WHERE cc=?";
            PreparedStatement ps1 = con.prepareStatement(sqlEmp);
            ps1.setString(1, m.getNombre());
            ps1.setString(2, m.getDireccion());
            ps1.setString(3, m.getMunicipioResidencia());
            ps1.setLong(4, m.getCc());
            ps1.executeUpdate();

            String sqlMed = "UPDATE medico SET numero_licencia=?, especialidad=?, tipo_medico=? WHERE cc=?";
            PreparedStatement ps2 = con.prepareStatement(sqlMed);
            ps2.setString(1, m.getNumeroLicencia());
            ps2.setString(2, m.getEspecialidad());
            ps2.setString(3, m.getTipoMedico());
            ps2.setLong(4, m.getCc());
            ps2.executeUpdate();

            con.commit();
            return "OK";
        } catch (Exception e) {
            try { if (con != null) con.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }

    public String eliminar(long cc) {
        // ON DELETE CASCADE en medico->empleado y paciente->medico NO existe para paciente
        // Primero verificar si tiene pacientes asignados
        try (Connection con = ConexionBD.getConexion()) {
            PreparedStatement psCheck = con.prepareStatement("SELECT COUNT(*) FROM paciente WHERE cc_medico = ?");
            psCheck.setLong(1, cc);
            ResultSet rs = psCheck.executeQuery();
            rs.next();
            if (rs.getInt(1) > 0) {
                return "Error: No se puede eliminar. El médico tiene " + rs.getInt(1) + " paciente(s) asignado(s). Reasigne los pacientes primero.";
            }
        } catch (Exception e) { e.printStackTrace(); }

        Connection con = null;
        try {
            con = ConexionBD.getConexion();
            con.setAutoCommit(false);
            // medico tiene ON DELETE CASCADE desde empleado, así que borramos empleado
            // Pero primero borramos médico por si acaso
            PreparedStatement ps1 = con.prepareStatement("DELETE FROM medico WHERE cc=?");
            ps1.setLong(1, cc); ps1.executeUpdate();
            PreparedStatement ps2 = con.prepareStatement("DELETE FROM empleado WHERE cc=?");
            ps2.setLong(1, cc); ps2.executeUpdate();
            con.commit();
            return "OK";
        } catch (Exception e) {
            try { if (con != null) con.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }
}
