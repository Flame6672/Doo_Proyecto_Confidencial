package com.her.minibodega.model;

public class BodegaMediana extends UnidadAlmacenaje{

    double superficieM2;
    double alturaMetros;
    double capacidadMaximaKk;

    public BodegaMediana(String id, String estado, double precioBaseMensual, int arrendatario, double superficieM2,
            double alturaMetros, double capacidadMaxima) {
        super(id, estado, precioBaseMensual, arrendatario);
        this.superficieM2 = superficieM2;
        this.alturaMetros = alturaMetros;
        this.capacidadMaximaKk = capacidadMaxima;
    }
    public double getSuperficieM2() {
        return superficieM2;
    }
    public void setSuperficieM2(double superficieM2) {
        this.superficieM2 = superficieM2;
    }
    public double getAlturaMetros() {
        return alturaMetros;
    }
    public void setAlturaMetros(double alturaMetros) {
        this.alturaMetros = alturaMetros;
    }
    public double getCapacidadMaximaKk() {
        return capacidadMaximaKk;
    }
    public void setCapacidadMaximaKk(double capacidadMaxima) {
        this.capacidadMaximaKk = capacidadMaxima;
    }
    
    
}
