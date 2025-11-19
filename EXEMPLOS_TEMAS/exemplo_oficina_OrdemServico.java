package com.exemplo.oficina.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import java.time.LocalDateTime;

@Entity
@Table(name = "ordens_servico")
public class OrdemServico {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    private String numeroOrdem;
    private LocalDateTime dataEntrada;
    private LocalDateTime dataSaida;
    
    @ManyToOne
    @JoinColumn(name = "veiculo_id")
    private Veiculo veiculo;
    
    @ManyToOne
    @JoinColumn(name = "tipo_servico_id")
    private TipoServico tipoServico;
    
    private String descricao;
    private Double valor;
    private String status; // Em Andamento, Concluído, Aguardando Peça
    
    public OrdemServico() {}
    
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    public String getNumeroOrdem() { return numeroOrdem; }
    public void setNumeroOrdem(String numeroOrdem) { this.numeroOrdem = numeroOrdem; }
    
    public LocalDateTime getDataEntrada() { return dataEntrada; }
    public void setDataEntrada(LocalDateTime dataEntrada) { this.dataEntrada = dataEntrada; }
    
    public LocalDateTime getDataSaida() { return dataSaida; }
    public void setDataSaida(LocalDateTime dataSaida) { this.dataSaida = dataSaida; }
    
    public Veiculo getVeiculo() { return veiculo; }
    public void setVeiculo(Veiculo veiculo) { this.veiculo = veiculo; }
    
    public TipoServico getTipoServico() { return tipoServico; }
    public void setTipoServico(TipoServico tipoServico) { this.tipoServico = tipoServico; }
    
    public String getDescricao() { return descricao; }
    public void setDescricao(String descricao) { this.descricao = descricao; }
    
    public Double getValor() { return valor; }
    public void setValor(Double valor) { this.valor = valor; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    // Validação: tempo em oficina
    public long getDiasEmOficina() {
        LocalDateTime saida = dataSaida != null ? dataSaida : LocalDateTime.now();
        return java.time.temporal.ChronoUnit.DAYS.between(dataEntrada, saida);
    }
}
