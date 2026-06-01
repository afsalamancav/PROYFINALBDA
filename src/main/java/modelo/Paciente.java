package modelo;

import java.util.Date;

public class Paciente {
    private long cc;
    private String nombre;
    private String direccion;
    private String municipioResidencia;
    private Date fechaNacimiento;
    private long ccMedico;
    private String nombreMedico;

    public Paciente() {}

    public long getCc() { return cc; }
    public void setCc(long cc) { this.cc = cc; }
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public String getDireccion() { return direccion; }
    public void setDireccion(String direccion) { this.direccion = direccion; }
    public String getMunicipioResidencia() { return municipioResidencia; }
    public void setMunicipioResidencia(String m) { this.municipioResidencia = m; }
    public Date getFechaNacimiento() { return fechaNacimiento; }
    public void setFechaNacimiento(Date fechaNacimiento) { this.fechaNacimiento = fechaNacimiento; }
    public long getCcMedico() { return ccMedico; }
    public void setCcMedico(long ccMedico) { this.ccMedico = ccMedico; }
    public String getNombreMedico() { return nombreMedico; }
    public void setNombreMedico(String nombreMedico) { this.nombreMedico = nombreMedico; }
}
