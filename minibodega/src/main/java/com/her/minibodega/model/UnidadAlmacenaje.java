package com.her.minibodega.model;

public class UnidadAlmacenaje {
    private String id;
    private String estado;
    private double precioBaseMensual;
    private int arrendatario;

    public UnidadAlmacenaje(String id, String estado, double precioBaseMensual, int arrendatario) {
        this.id = id;
        this.estado = estado;
        this.precioBaseMensual = precioBaseMensual;
        this.arrendatario = arrendatario;
    }
    public String getId() {
        return id;
    }
    public void setId(String id) {
        this.id = id;
    }
    public String getEstado() {
        return estado;
    }
    public void setEstado(String estado) {
        this.estado = estado;
    }
    public double getPrecioBaseMensual() {
        return precioBaseMensual;
    }
    public void setPrecioBaseMensual(double precioBaseMensual) {
        this.precioBaseMensual = precioBaseMensual;
    }
    public int getArrendatario() {
        return arrendatario;
    }
    public void setArrendatario(int arrendatario) {
        this.arrendatario = arrendatario;
    }

    
}
