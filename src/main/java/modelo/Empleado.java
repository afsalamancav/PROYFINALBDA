package modelo;

public class Empleado {
    private long cc;
    private String nombre;
    private String tipo;

    public Empleado() {}

    public long getCc() { return cc; }
    public void setCc(long cc) { this.cc = cc; }
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }
}
