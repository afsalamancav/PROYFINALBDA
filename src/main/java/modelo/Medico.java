package modelo;

public class Medico {
    private long cc;
    private String nombre;
    private String direccion;
    private String municipioResidencia;
    private String especialidad;
    private String numeroLicencia;
    private String tipoMedico;

    public Medico() {}

    public long getCc() { return cc; }
    public void setCc(long cc) { this.cc = cc; }
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public String getDireccion() { return direccion; }
    public void setDireccion(String direccion) { this.direccion = direccion; }
    public String getMunicipioResidencia() { return municipioResidencia; }
    public void setMunicipioResidencia(String m) { this.municipioResidencia = m; }
    public String getEspecialidad() { return especialidad; }
    public void setEspecialidad(String especialidad) { this.especialidad = especialidad; }
    public String getNumeroLicencia() { return numeroLicencia; }
    public void setNumeroLicencia(String numeroLicencia) { this.numeroLicencia = numeroLicencia; }
    public String getTipoMedico() { return tipoMedico; }
    public void setTipoMedico(String tipoMedico) { this.tipoMedico = tipoMedico; }
}
