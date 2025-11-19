package com.exemplo.biblioteca.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;

@Entity
@Table(name = "livros")
public class Livro {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @NotBlank(message = "Título é obrigatório")
    private String titulo;
    
    @NotBlank(message = "Autor é obrigatório")
    private String autor;
    
    private String isbn;
    
    @ManyToOne
    @JoinColumn(name = "genero_id")
    private Genero genero;
    
    private Integer copias; // Quantidade disponível
    private Integer copiasTotal; // Quantidade total
    
    public Livro() {}
    
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    public String getTitulo() { return titulo; }
    public void setTitulo(String titulo) { this.titulo = titulo; }
    
    public String getAutor() { return autor; }
    public void setAutor(String autor) { this.autor = autor; }
    
    public String getIsbn() { return isbn; }
    public void setIsbn(String isbn) { this.isbn = isbn; }
    
    public Genero getGenero() { return genero; }
    public void setGenero(Genero genero) { this.genero = genero; }
    
    public Integer getCopias() { return copias; }
    public void setCopias(Integer copias) { this.copias = copias; }
    
    public Integer getCopiasTotal() { return copiasTotal; }
    public void setCopiasTotal(Integer copiasTotal) { this.copiasTotal = copiasTotal; }
}
