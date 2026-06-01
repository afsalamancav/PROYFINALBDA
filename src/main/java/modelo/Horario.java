package modelo;

public class Horario {
    private int idHorario;
    private String diaSemana;
    private String horaInicio;
    private String horaFin;
    private long ccMedico;
    private String nombreMedico;

    public Horario() {}

    public int getIdHorario() { return idHorario; }
    public void setIdHorario(int idHorario) { this.idHorario = idHorario; }
    public String getDiaSemana() { return diaSemana; }
    public void setDiaSemana(String diaSemana) { this.diaSemana = diaSemana; }
    public String getHoraInicio() { return horaInicio; }
    public void setHoraInicio(String horaInicio) { this.horaInicio = horaInicio; }
    public String getHoraFin() { return horaFin; }
    public void setHoraFin(String horaFin) { this.horaFin = horaFin; }
    public long getCcMedico() { return ccMedico; }
    public void setCcMedico(long ccMedico) { this.ccMedico = ccMedico; }
    public String getNombreMedico() { return nombreMedico; }
    public void setNombreMedico(String nombreMedico) { this.nombreMedico = nombreMedico; }
}
