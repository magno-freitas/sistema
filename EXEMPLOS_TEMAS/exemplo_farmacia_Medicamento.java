package com.exemplo.farmacia.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import java.time.LocalDate;

@Entity
@Table(name = "medicamentos")
public class Medicamento {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @NotBlank(message = "Nome é obrigatório")
    private String nome;
    
    private String principioAtivo;
    private String fabricante;
    private LocalDate dataValidade;
    private Double preco;
    
    @ManyToOne
    @JoinColumn(name = "tipo_medicamento_id")
    private TipoMedicamento tipo;
    
    private Integer quantidade;
    private Integer quantidadeMinima;
    private String lote;
    
    public Medicamento() {}
    
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    
    public String getPrincipioAtivo() { return principioAtivo; }
    public void setPrincipioAtivo(String principioAtivo) { this.principioAtivo = principioAtivo; }
    
    public String getFabricante() { return fabricante; }
    public void setFabricante(String fabricante) { this.fabricante = fabricante; }
    
    public LocalDate getDataValidade() { return dataValidade; }
    public void setDataValidade(LocalDate dataValidade) { this.dataValidade = dataValidade; }
    
    public Double getPreco() { return preco; }
    public void setPreco(Double preco) { this.preco = preco; }
    
    public TipoMedicamento getTipo() { return tipo; }
    public void setTipo(TipoMedicamento tipo) { this.tipo = tipo; }
    
    public Integer getQuantidade() { return quantidade; }
    public void setQuantidade(Integer quantidade) { this.quantidade = quantidade; }
    
    public Integer getQuantidadeMinima() { return quantidadeMinima; }
    public void setQuantidadeMinima(Integer quantidadeMinima) { this.quantidadeMinima = quantidadeMinima; }
    
    public String getLote() { return lote; }
    public void setLote(String lote) { this.lote = lote; }
    
    // Validação: medicamento vencido?
    public boolean estaVencido() {
        return dataValidade.isBefore(java.time.LocalDate.now());
    }
}
