package modelo;

public class Diagnostico {
    private int idDiag;
    private String enfermedad;
    private String fecha;
    private long ccMedico;
    private long ccPaciente;
    private String nombreMedico;
    private String nombrePaciente;

    public Diagnostico() {}

    public int getIdDiag() { return idDiag; }
    public void setIdDiag(int idDiag) { this.idDiag = idDiag; }
    public String getEnfermedad() { return enfermedad; }
    public void setEnfermedad(String enfermedad) { this.enfermedad = enfermedad; }
    public String getFecha() { return fecha; }
    public void setFecha(String fecha) { this.fecha = fecha; }
    public long getCcMedico() { return ccMedico; }
    public void setCcMedico(long ccMedico) { this.ccMedico = ccMedico; }
    public long getCcPaciente() { return ccPaciente; }
    public void setCcPaciente(long ccPaciente) { this.ccPaciente = ccPaciente; }
    public String getNombreMedico() { return nombreMedico; }
    public void setNombreMedico(String nombreMedico) { this.nombreMedico = nombreMedico; }
    public String getNombrePaciente() { return nombrePaciente; }
    public void setNombrePaciente(String nombrePaciente) { this.nombrePaciente = nombrePaciente; }
}
