package modelo;

import java.math.BigDecimal;
import java.sql.Date;

public class Reserva {

    private int idUsuario;
    private String nombrePaquete;
    private Date fechaViaje;
    private int adultos;
    private int ninos;
    private String hotel;
    private boolean comidas;
    private boolean tourAdicional;
    private BigDecimal precioUnitario;
    private BigDecimal precioTotal;
    private int idReserva;
    private String estado;
    private java.sql.Timestamp fechaReserva;
    

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getNombrePaquete() {
        return nombrePaquete;
    }

    public void setNombrePaquete(String nombrePaquete) {
        this.nombrePaquete = nombrePaquete;
    }

    public Date getFechaViaje() {
        return fechaViaje;
    }

    public void setFechaViaje(Date fechaViaje) {
        this.fechaViaje = fechaViaje;
    }

    public int getAdultos() {
        return adultos;
    }

    public void setAdultos(int adultos) {
        this.adultos = adultos;
    }

    public int getNinos() {
        return ninos;
    }

    public void setNinos(int ninos) {
        this.ninos = ninos;
    }

    public String getHotel() {
        return hotel;
    }

    public void setHotel(String hotel) {
        this.hotel = hotel;
    }

    public boolean isComidas() {
        return comidas;
    }

    public void setComidas(boolean comidas) {
        this.comidas = comidas;
    }

    public boolean isTourAdicional() {
        return tourAdicional;
    }

    public void setTourAdicional(boolean tourAdicional) {
        this.tourAdicional = tourAdicional;
    }

    public BigDecimal getPrecioUnitario() {
        return precioUnitario;
    }

    public void setPrecioUnitario(BigDecimal precioUnitario) {
        this.precioUnitario = precioUnitario;
    }

    public BigDecimal getPrecioTotal() {
        return precioTotal;
    }

    public void setPrecioTotal(BigDecimal precioTotal) {
        this.precioTotal = precioTotal;
    }

    private String tipoTour;

    public String getTipoTour() {
        return tipoTour;
    }

    public void setTipoTour(String tipoTour) {
        this.tipoTour = tipoTour;
    }

    public int getIdReserva() {
        return idReserva;
    }

    public void setIdReserva(int idReserva) {
        this.idReserva = idReserva;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public java.sql.Timestamp getFechaReserva() {
        return fechaReserva;
    }

    public void setFechaReserva(java.sql.Timestamp fechaReserva) {
        this.fechaReserva = fechaReserva;
    }
}
