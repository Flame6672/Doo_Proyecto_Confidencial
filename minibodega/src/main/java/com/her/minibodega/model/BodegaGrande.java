package com.her.minibodega.model;

public class BodegaGrande extends  UnidadAlmacenaje{

    double superficieM2;
    double alturaMetros;
    double capacidadMaximaKk;
    boolean accesoVehicular;


    public BodegaGrande(String id, String estado, double precioBaseMensual, int arrendatario, double superficieM2,
            double alturaMetros, double capacidadMaximaKk, boolean accesoVehicular) {
        super(id, estado, precioBaseMensual, arrendatario);
        this.superficieM2 = superficieM2;
        this.alturaMetros = alturaMetros;
        this.capacidadMaximaKk = capacidadMaximaKk;
        this.accesoVehicular = accesoVehicular;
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
    public void setCapacidadMaximaKk(double capacidadMaximaKk) {
        this.capacidadMaximaKk = capacidadMaximaKk;
    }
    public boolean isAccesoVehicular() {
        return accesoVehicular;
    }
    public void setAccesoVehicular(boolean accesoVehicular) {
        this.accesoVehicular = accesoVehicular;
    }

    
}
