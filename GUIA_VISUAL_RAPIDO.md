# 🎯 GUIA VISUAL RÁPIDO: Adaptação de Temas SAEP

## 📋 Tabela Comparativa Rápida

```
┌─────────────────┬──────────────┬──────────────┬────────────────────┐
│ TEMA            │ ENTIDADE     │ CATEGORIA    │ MOVIMENTAÇÃO       │
├─────────────────┼──────────────┼──────────────┼────────────────────┤
│ 📚 BIBLIOTECA   │ Livro        │ Gênero       │ Empréstimo/Dev.    │
│ 🏥 CLÍNICA      │ Paciente     │ Especialid.  │ Consulta           │
│ 🎓 ESCOLA       │ Aluno        │ Disciplina   │ Nota               │
│ 💊 FARMÁCIA     │ Medicamento  │ TipoMed      │ Entrada/Saída      │
│ 🍽️  RESTAURANTE  │ Prato        │ TipoPrato    │ Pedido             │
│ 🔧 OFICINA      │ Veículo      │ TipoServiço  │ OrdemServico       │
└─────────────────┴──────────────┴──────────────┴────────────────────┘
```

---

## 🔄 Fluxo de Adaptação (Passo a Passo)

```
        ┌─────────────────────────┐
        │   RECEBE TEMA NA PROVA  │
        └────────────┬────────────┘
                     │
        ┌────────────▼────────────┐
        │ 1. ENTENDER MAPEAMENTO  │ (5 min)
        │   Qual entidade?        │
        │   Qual categoria?       │
        │   Qual movimentação?    │
        └────────────┬────────────┘
                     │
        ┌────────────▼────────────┐
        │ 2. COPIAR PROJETO ATUAL │ (5 min)
        │   git clone / copy      │
        └────────────┬────────────┘
                     │
        ┌────────────▼────────────┐
        │ 3. RENOMEAR CLASSES     │ (15 min)
        │   Produto → [Entidade]  │
        │   Categoria → [Tipo]    │
        │   Movimentacao → [Mov]  │
        └────────────┬────────────┘
                     │
        ┌────────────▼────────────┐
        │ 4. ATUALIZAR MODELS     │ (15 min)
        │   Campos específicos     │
        │   Validações            │
        └────────────┬────────────┘
                     │
        ┌────────────▼────────────┐
        │ 5. ATUALIZAR BANCO      │ (10 min)
        │   Script SQL            │
        │   Dados de exemplo      │
        └────────────┬────────────┘
                     │
        ┌────────────▼────────────┐
        │ 6. ATUALIZAR TEMPLATES  │ (20 min)
        │   HTML Thymeleaf        │
        │   Labels e campos       │
        └────────────┬────────────┘
                     │
        ┌────────────▼────────────┐
        │ 7. TESTAR TUDO          │ (20 min)
        │   Login, CRUD, Mov.     │
        └────────────┬────────────┘
                     │
        ┌────────────▼────────────┐
        │ 8. DOCUMENTAR           │ (30 min)
        │   Requisitos            │
        │   DER, Infraestrutura   │
        └────────────┬────────────┘
                     │
        ┌────────────▼────────────┐
        │   ✅ PRONTO!            │
        │   ~2-3 horas total      │
        └─────────────────────────┘
```

---

## 📝 Checklist de Renomeação

### Models
```
✅ Produto.java              → [Entidade].java
✅ Categoria.java            → [Categoria do Tema].java
✅ MovimentacaoEstoque.java  → [Movimentacao do Tema].java
✅ Person.java               → (mantenha ou renomeie conforme tema)
✅ Usuario.java              → (mantenha)
```

### Controllers
```
✅ ProdutoController.java        → [Entidade]Controller.java
✅ CategoriaController.java      → [Categoria]Controller.java
✅ EstoqueController.java        → [Movimentacao]Controller.java
✅ LoginController.java          → (mantenha)
✅ DashboardController.java      → (mantenha)
```

### Services
```
✅ ProdutoService.java           → [Entidade]Service.java
✅ CategoriaService.java         → [Categoria]Service.java
✅ MovimentacaoEstoqueService.java → [Movimentacao]Service.java
✅ UsuarioService.java           → (mantenha)
✅ CustomUserDetailsService.java → (mantenha)
```

### Repositories
```
✅ ProdutoRepository.java        → [Entidade]Repository.java
✅ CategoriaRepository.java      → [Categoria]Repository.java
✅ MovimentacaoEstoqueRepository.java → [Movimentacao]Repository.java
✅ UsuarioRepository.java        → (mantenha)
```

### Templates
```
✅ templates/produtos/          → templates/[entidade]/
✅ templates/estoque/           → templates/[movimentacao]/
✅ templates/login.html         → (mantenha)
✅ templates/dashboard.html     → (mantenha)
```

---

## 🎮 Mapeamento de Funções

### Controller (CRUD)
```
GET  /[entidade]                    → Listar todos
GET  /[entidade]/{id}               → Buscar um
GET  /[entidade]/novo               → Form para criar
POST /[entidade]/salvar              → Salvar novo ou editar
GET  /[entidade]/{id}/editar        → Form para editar
GET  /[entidade]/{id}/deletar       → Deletar
```

### Service
```
listar()                → Retorna lista de entidades
buscarPorId(id)         → Busca uma entidade por ID
salvar(entidade)        → Cria ou atualiza
deletar(id)             → Remove entidade
buscarPorNome(nome)     → Busca por nome (filtro)
```

### Repository
```
extends JpaRepository<[Entidade], Long> {
    List<[Entidade]> findByNomeContaining(String nome);
    [Entidade] findById(Long id);
    // Etc
}
```

---

## 📊 Campos Padrão vs Específicos

### Campos que SEMPRE estão presentes
```java
@Id
private Long id;

@NotBlank
private String nome; // ou titulo, ou outro nome

@ManyToOne
private [Categoria] categoria; // ou genero, especialidade, etc

private LocalDateTime dataCadastro;
```

### Campos ESPECÍFICOS de cada tema

**BIBLIOTECA:**
```java
private String autor;
private String isbn;
private Integer copias;
private Integer copiasTotal;
```

**CLÍNICA:**
```java
private String cpf;
private String telefone;
private LocalDate dataNascimento;
private String especialidadePrimaria;
```

**ESCOLA:**
```java
private String matricula;
private LocalDate dataNascimento;
private Double mediaGeral;
private String status; // ATIVO, INATIVO, FORMADO
```

**FARMÁCIA:**
```java
private String principioAtivo;
private String fabricante;
private LocalDate dataValidade;
private Double preco;
private Integer quantidadeMinima;
private String lote;
```

**RESTAURANTE:**
```java
private Integer numeroMesa;
private Double precoTotal;
private String status; // PENDENTE, PRONTO, ENTREGUE
private Integer tempo_preparo;
```

**OFICINA:**
```java
private String placa;
private String marca;
private String modelo;
private Integer ano;
private String status; // EM_ANDAMENTO, CONCLUIDO
```

---

## 🔍 Validações Específicas

### BIBLIOTECA
```java
// Não permitir empréstimo se não houver cópias
if (livro.getCopias() <= 0) {
    throw new EstoqueInsuficienteException();
}

// Verificar se livro está vencido
if (dataEmprestimo.isAfter(dataDevolucaoPrevista)) {
    // Multa ou alerta
}
```

### CLÍNICA
```java
// Não permitir 2 consultas no mesmo horário
boolean jaAgendado = consultaRepository
    .existsByDataConsulta(dataConsulta);

// Verificar idade do paciente
if (calcularIdade(dataNascimento) < 0) {
    throw new DataInvalidaException();
}
```

### ESCOLA
```java
// Nota entre 0 e 10
if (nota < 0 || nota > 10) {
    throw new NotaInvalidaException();
}

// Não permitir nota 0
if (nota == 0) {
    throw new NotaNulaException();
}
```

### FARMÁCIA
```java
// Verificar validade
if (medicamento.getDataValidade().isBefore(LocalDate.now())) {
    throw new MedicamentoVencidoException();
}

// Alerta de estoque mínimo
if (medicamento.getQuantidade() < medicamento.getQuantidadeMinima()) {
    // Gerar alerta
}
```

### RESTAURANTE
```java
// Mesa não pode estar vazia
if (numeroMesa <= 0 || numeroMesa > 20) {
    throw new MesaInvalidaException();
}

// Quantidade deve ser positiva
if (quantidade <= 0) {
    throw new QuantidadeInvalidaException();
}
```

### OFICINA
```java
// Veículo não pode ser entregue se serviço não foi concluído
if (!status.equals("CONCLUIDO")) {
    throw new ServicoNaoConcluídoException();
}

// Calcular dias em oficina
long dias = ChronoUnit.DAYS.between(dataEntrada, dataSaida);
if (dias > 30) {
    // Gerar alerta ou relatório
}
```

---

## 📦 Estrutura de Pastas (Exemplo: Biblioteca)

```
src/main/java/com/exemplo/biblioteca/
├── BibliotecaApplication.java
├── config/
│   ├── DataInitializer.java (populate com livros)
│   └── SecurityConfig.java
├── controller/
│   ├── LivroController.java
│   ├── GeneroController.java
│   ├── EmprestimoController.java
│   ├── LoginController.java
│   └── DashboardController.java
├── model/
│   ├── Livro.java
│   ├── Genero.java
│   ├── EmprestimoDevolucao.java
│   └── Usuario.java
├── repository/
│   ├── LivroRepository.java
│   ├── GeneroRepository.java
│   ├── EmprestimoDevolucaoRepository.java
│   └── UsuarioRepository.java
└── service/
    ├── LivroService.java
    ├── GeneroService.java
    ├── EmprestimoDevolucaoService.java
    ├── UsuarioService.java
    └── CustomUserDetailsService.java

src/main/resources/
├── application.properties (update nome da app)
├── data.sql (populate com dados de exemplo)
└── templates/
    ├── livros/
    │   ├── lista.html
    │   └── form.html
    ├── emprestimos/
    │   ├── gestao.html
    │   └── movimentar.html
    ├── dashboard.html
    ├── login.html
    └── static/css/style.css
```

---

## 🚀 Comandos Úteis (Bash)

```bash
# Clonar o projeto original
cp -r /path/to/loja-aviamento /path/to/novo-tema

# Renomear arquivo
mv Produto.java Livro.java

# Buscar e substituir em múltiplos arquivos (Bash)
find . -type f -name "*.java" -exec sed -i 's/Produto/Livro/g' {} \;
find . -type f -name "*.html" -exec sed -i 's/produtos/livros/g' {} \;

# Listar todas as classes
find src -name "*.java" | grep -i produto
```

---

## 💡 Dicas Finais

1. **Comece pelos Models** - Isso define tudo o mais
2. **Depois os Services** - Onde vai a lógica
3. **Depois os Controllers** - Que usam os Services
4. **Por último as Templates** - Que usam os Models

5. **Mantenha a Consistência** - Se mudou `produto` para `livro`, faça em tudo
6. **Teste Incrementalmente** - A cada mudança importante, teste
7. **Use o Git** - Faça commits frequentes para poder reverter se necessário

---

## 📞 Dúvidas Rápidas

**P: Preciso mudar o SecurityConfig?**
R: Não! Mantenha igual. Apenas adicione usuários de exemplo.

**P: Preciso criar novas tabelas?**
R: Só se forem necessárias para o tema. Tente reutilizar ao máximo.

**P: Quanto tempo leva?**
R: De 1-3 horas, dependendo de quanto você adiciona de novo.

**P: Preciso escrever tudo do zero?**
R: NÃO! Você está adaptando, não recriando. Reutilize 90% do código!

---

## ✨ Seu Superpoder

Você tem uma **vantagem competitiva ENORME** na prova:
- Arquitetura pronta ✅
- Autenticação funcionando ✅
- CRUD funcionando ✅
- Banco de dados rodando ✅
- Interface bonita ✅

**Enquanto outros estarão criando do zero, você estará adaptando!**

**Isso pode economizar você 3-4 HORAS na prova!** ⏰🚀

