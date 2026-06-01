package modelo;

public class Vacacion {
    private int idVacaciones;
    private String fechaInicio;
    private String fechaFin;
    private String tipo;
    private long ccEmpleado;
    private String nombreEmpleado;
    private String tipoEmpleado;
    private String estadoActual; // EN CURSO / PENDIENTE / FINALIZADA (calculado)

    public Vacacion() {}

    public int getIdVacaciones() { return idVacaciones; }
    public void setIdVacaciones(int idVacaciones) { this.idVacaciones = idVacaciones; }
    public String getFechaInicio() { return fechaInicio; }
    public void setFechaInicio(String fechaInicio) { this.fechaInicio = fechaInicio; }
    public String getFechaFin() { return fechaFin; }
    public void setFechaFin(String fechaFin) { this.fechaFin = fechaFin; }
    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }
    public long getCcEmpleado() { return ccEmpleado; }
    public void setCcEmpleado(long ccEmpleado) { this.ccEmpleado = ccEmpleado; }
    public String getNombreEmpleado() { return nombreEmpleado; }
    public void setNombreEmpleado(String nombreEmpleado) { this.nombreEmpleado = nombreEmpleado; }
    public String getTipoEmpleado() { return tipoEmpleado; }
    public void setTipoEmpleado(String tipoEmpleado) { this.tipoEmpleado = tipoEmpleado; }
    public String getEstadoActual() { return estadoActual; }
    public void setEstadoActual(String estadoActual) { this.estadoActual = estadoActual; }
}
