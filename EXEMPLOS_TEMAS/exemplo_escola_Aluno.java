package com.exemplo.escola.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import java.time.LocalDate;

@Entity
@Table(name = "alunos")
public class Aluno {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @NotBlank(message = "Nome é obrigatório")
    private String nome;
    
    private String matricula;
    private String cpf;
    private LocalDate dataNascimento;
    
    @ManyToOne
    @JoinColumn(name = "turma_id")
    private Turma turma;
    
    private Double mediaGeral;
    private String status; // Ativo, Inativo, Formado
    
    public Aluno() {}
    
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    
    public String getMatricula() { return matricula; }
    public void setMatricula(String matricula) { this.matricula = matricula; }
    
    public String getCpf() { return cpf; }
    public void setCpf(String cpf) { this.cpf = cpf; }
    
    public LocalDate getDataNascimento() { return dataNascimento; }
    public void setDataNascimento(LocalDate dataNascimento) { this.dataNascimento = dataNascimento; }
    
    public Turma getTurma() { return turma; }
    public void setTurma(Turma turma) { this.turma = turma; }
    
    public Double getMediaGeral() { return mediaGeral; }
    public void setMediaGeral(Double mediaGeral) { this.mediaGeral = mediaGeral; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
