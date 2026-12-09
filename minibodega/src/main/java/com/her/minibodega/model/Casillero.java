package com.her.minibodega.model;

public class Casillero extends  UnidadAlmacenaje{
    private String tipoSeguridad;
    private boolean tieneCandadoIncluido; // ESte es uno nuevo creado por que en la guia especifica minimo 2 atributos 

    public Casillero(String id, String estado, double precioBaseMensual, int arrendatario, String tipoSeguridad,
            boolean tieneCandadoIncluido) {
        super(id, estado, precioBaseMensual, arrendatario);
        this.tipoSeguridad = tipoSeguridad;
        this.tieneCandadoIncluido = tieneCandadoIncluido;
    }
    public String getTipoSeguridad() {
        return tipoSeguridad;
    }
    public void setTipoSeguridad(String tipoSeguridad) {
        this.tipoSeguridad = tipoSeguridad;
    }
    public boolean isTieneCandadoIncluido() {
        return tieneCandadoIncluido;
    }
    public void setTieneCandadoIncluido(boolean tieneCandadoIncluido) {
        this.tieneCandadoIncluido = tieneCandadoIncluido;
    }

    
    
}