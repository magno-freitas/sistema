# 📖 EXEMPLO PRÁTICO: Adaptando de Loja para Biblioteca

Este documento mostra **exatamente** como você transformaria seu projeto Loja em um projeto Biblioteca em menos de 2 horas.

---

## 🎯 Objetivo
Criar um sistema de Biblioteca com:
- Cadastro de livros
- Gerenciamento de empréstimos e devoluções
- Histórico de movimentações
- Autenticação de usuários

---

## 🔄 PASSO 1: Entender o Mapeamento (5 minutos)

### Seu Projeto Atual (Loja)
```
Entidade Principal: Produto (nome, descrição, preço, quantidade)
Categoria: Categoria (nome, descrição)
Movimentação: MovimentacaoEstoque (entrada, saída)
Ação: Entrada/Saída de mercadorias
```

### Novo Projeto (Biblioteca)
```
Entidade Principal: Livro (título, autor, isbn, cópias)
Categoria: Gênero (nome, descrição)
Movimentação: EmprestimoDevolucao (empréstimo, devolução)
Ação: Empréstimo/Devolução de livros
```

### Mapeamento de Arquivos
| Arquivo Original | Novo Arquivo |
|---|---|
| Produto.java | Livro.java |
| Categoria.java | Genero.java |
| MovimentacaoEstoque.java | EmprestimoDevolucao.java |
| ProdutoController.java | LivroController.java |
| ProdutoService.java | LivroService.java |
| ProdutoRepository.java | LivroRepository.java |
| CategoriaController.java | GeneroController.java |
| EstoqueController.java | EmprestimoController.java |

---

## 🔧 PASSO 2: Adaptar o Model Produto → Livro

### ANTES (Produto.java)
```java
@Entity
@Table(name = "produtos")
public class Produto {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @NotBlank(message = "Nome do produto é obrigatório")
    private String nome;
    
    private String descricao;
    
    private Double preco;
    
    @ManyToOne
    @JoinColumn(name = "categoria_id")
    private Categoria categoria;
    
    @PositiveOrZero(message = "A quantidade não pode ser negativa")
    private Integer quantidade;
    
    private Integer quantidadeMinima;
    
    // Getters e setters
}
```

### DEPOIS (Livro.java)
```java
@Entity
@Table(name = "livros")
public class Livro {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @NotBlank(message = "Título do livro é obrigatório")
    private String titulo;
    
    @NotBlank(message = "Autor é obrigatório")
    private String autor;
    
    private String isbn;
    
    @ManyToOne
    @JoinColumn(name = "genero_id")
    private Genero genero;
    
    @PositiveOrZero(message = "A quantidade de cópias não pode ser negativa")
    private Integer copias; // Cópias disponíveis
    
    private Integer copiasTotal; // Total de cópias adquiridas
    
    // Getters e setters
}
```

**Mudanças:**
- Renomeado: `nome` → `titulo`
- Adicionado: `autor`
- Adicionado: `isbn`
- Renomeado: `categoria` → `genero`
- Renomeado: `preco` → removido (não se aplica em biblioteca)
- Renomeado: `quantidade` → `copias`
- Adicionado: `copiasTotal`
- Removido: `descricao` (opcional)

---

## 📂 PASSO 3: Adaptar o Model Categoria → Gênero

### ANTES (Categoria.java)
```java
@Entity
@Table(name = "categorias")
public class Categoria {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @NotBlank(message = "Nome da categoria é obrigatório")
    private String nome;
    
    private String descricao;
    
    // Getters e setters
}
```

### DEPOIS (Genero.java)
```java
@Entity
@Table(name = "generos")
public class Genero {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @NotBlank(message = "Nome do gênero é obrigatório")
    private String nome;
    
    private String descricao;
    
    // Getters e setters
}
```

**Mudanças:**
- Renomeado: `Categoria` → `Genero`
- Renomeado: `categorias` → `generos`
- Mantido tudo igual (super simples!)

---

## 📦 PASSO 4: Adaptar MovimentacaoEstoque → EmprestimoDevolucao

### ANTES (MovimentacaoEstoque.java)
```java
@Entity
@Table(name = "movimentacoes_estoque")
public class MovimentacaoEstoque {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    @JoinColumn(name = "produto_id")
    private Produto produto;
    
    @NotBlank(message = "Tipo é obrigatório")
    private String tipo; // ENTRADA, SAIDA
    
    @Positive(message = "Quantidade deve ser maior que 0")
    private Integer quantidade;
    
    @Temporal(TemporalType.TIMESTAMP)
    private LocalDateTime data;
    
    private String motivo;
    
    // Getters e setters
}
```

### DEPOIS (EmprestimoDevolucao.java)
```java
@Entity
@Table(name = "emprestimos_devolucoes")
public class EmprestimoDevolucao {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    @JoinColumn(name = "livro_id")
    private Livro livro;
    
    @ManyToOne
    @JoinColumn(name = "usuario_id")
    private Usuario usuario; // Quem pegou emprestado
    
    @NotBlank(message = "Tipo é obrigatório")
    private String tipo; // EMPRESTIMO, DEVOLUCAO
    
    @Temporal(TemporalType.TIMESTAMP)
    private LocalDateTime dataEmprestimo;
    
    @Temporal(TemporalType.TIMESTAMP)
    private LocalDateTime dataDevolucaoPrevista;
    
    @Temporal(TemporalType.TIMESTAMP)
    private LocalDateTime dataDevolucaoReal;
    
    private String observacoes;
    
    // Getters e setters
}
```

**Mudanças:**
- Renomeado: `produto` → `livro`
- Adicionado: `usuario` (quem pegou o livro)
- Removido: `quantidade` (sempre 1 livro por vez)
- Adicionado: `dataEmprestimo`, `dataDevolucaoPrevista`, `dataDevolucaoReal`
- Renomeado: `motivo` → `observacoes`

---

## 🎮 PASSO 5: Adaptar ProdutoController → LivroController

### ANTES (ProdutoController.java)
```java
@Controller
@RequestMapping("/produtos")
public class ProdutoController {
    
    @Autowired
    private ProdutoService produtoService;
    
    @GetMapping
    public String list(Model model) {
        model.addAttribute("produtos", produtoService.listar());
        return "produtos/lista";
    }
    
    @GetMapping("/{id}/editar")
    public String editarForm(@PathVariable Long id, Model model) {
        model.addAttribute("produto", produtoService.buscarPorId(id));
        return "produtos/form";
    }
    
    @PostMapping("/salvar")
    public String salvar(@ModelAttribute Produto produto) {
        produtoService.salvar(produto);
        return "redirect:/produtos";
    }
    
    // ... outros métodos
}
```

### DEPOIS (LivroController.java)
```java
@Controller
@RequestMapping("/livros")
public class LivroController {
    
    @Autowired
    private LivroService livroService;
    
    @GetMapping
    public String list(Model model) {
        model.addAttribute("livros", livroService.listar());
        return "livros/lista";
    }
    
    @GetMapping("/{id}/editar")
    public String editarForm(@PathVariable Long id, Model model) {
        model.addAttribute("livro", livroService.buscarPorId(id));
        return "livros/form";
    }
    
    @PostMapping("/salvar")
    public String salvar(@ModelAttribute Livro livro) {
        livroService.salvar(livro);
        return "redirect:/livros";
    }
    
    // ... outros métodos
}
```

**Mudanças:**
- Renomeado: `/produtos` → `/livros`
- Renomeado: `ProdutoService` → `LivroService`
- Renomeado: `produtos` → `livros`
- Renomeado: `Produto` → `Livro`
- Renomeado: `produtos/lista` → `livros/lista`

---

## 📊 PASSO 6: Adaptar EstoqueController → EmprestimoController

### ANTES (EstoqueController.java)
```java
@Controller
@RequestMapping("/estoque")
public class EstoqueController {
    
    @Autowired
    private MovimentacaoEstoqueService movimentacaoService;
    @Autowired
    private ProdutoService produtoService;
    
    @GetMapping("/gestao")
    public String gestao(Model model) {
        model.addAttribute("produtos", produtoService.listar());
        return "estoque/gestao";
    }
    
    @PostMapping("/movimentar")
    public String movimentar(
        @RequestParam Long produtoId,
        @RequestParam String tipo,
        @RequestParam Integer quantidade) {
        
        movimentacaoService.registrar(produtoId, tipo, quantidade);
        return "redirect:/estoque/gestao";
    }
}
```

### DEPOIS (EmprestimoController.java)
```java
@Controller
@RequestMapping("/emprestimos")
public class EmprestimoController {
    
    @Autowired
    private EmprestimoDevolucaoService emprestimoService;
    @Autowired
    private LivroService livroService;
    @Autowired
    private UsuarioService usuarioService;
    
    @GetMapping("/gestao")
    public String gestao(Model model) {
        model.addAttribute("livros", livroService.listar());
        model.addAttribute("usuarios", usuarioService.listar());
        return "emprestimos/gestao";
    }
    
    @PostMapping("/emprestar")
    public String emprestar(
        @RequestParam Long livroId,
        @RequestParam Long usuarioId) {
        
        emprestimoService.registrarEmprestimo(livroId, usuarioId);
        return "redirect:/emprestimos/gestao";
    }
    
    @PostMapping("/devolver")
    public String devolver(@RequestParam Long emprestimoId) {
        emprestimoService.registrarDevolucao(emprestimoId);
        return "redirect:/emprestimos/gestao";
    }
}
```

**Mudanças:**
- Renomeado: `/estoque` → `/emprestimos`
- Renomeado: `MovimentacaoEstoqueService` → `EmprestimoDevolucaoService`
- Renomeado: `ProdutoService` → `LivroService`
- Adicionado: `UsuarioService` (para saber quem pegou o livro)
- Dividido método: `movimentar` → `emprestar` e `devolver`
- Adicionado: `usuarioId` como parâmetro

---

## 🗄️ PASSO 7: Atualizar Banco de Dados

### Script SQL ANTES (Loja)
```sql
CREATE DATABASE saep_db;
USE saep_db;

CREATE TABLE categorias (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao TEXT
);

CREATE TABLE produtos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10,2),
    categoria_id BIGINT,
    quantidade INT,
    quantidade_minima INT,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);

CREATE TABLE movimentacoes_estoque (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    produto_id BIGINT NOT NULL,
    tipo VARCHAR(20),
    quantidade INT,
    data TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);
```

### Script SQL DEPOIS (Biblioteca)
```sql
CREATE DATABASE saep_db;
USE saep_db;

CREATE TABLE generos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao TEXT
);

CREATE TABLE livros (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(255) NOT NULL,
    autor VARCHAR(150) NOT NULL,
    isbn VARCHAR(20),
    genero_id BIGINT,
    copias INT,
    copias_total INT,
    FOREIGN KEY (genero_id) REFERENCES generos(id)
);

CREATE TABLE usuarios (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20)
);

CREATE TABLE emprestimos_devolucoes (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    livro_id BIGINT NOT NULL,
    usuario_id BIGINT NOT NULL,
    tipo VARCHAR(20),
    data_emprestimo TIMESTAMP,
    data_devolucao_prevista TIMESTAMP,
    data_devolucao_real TIMESTAMP,
    FOREIGN KEY (livro_id) REFERENCES livros(id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);
```

**Mudanças:**
- Renomeado: `categorias` → `generos`
- Renomeado: `produtos` → `livros`
- Modificado: `produtos` para incluir `titulo`, `autor`, `isbn`, `copias_total`
- Removido: `preco` de `livros`
- Adicionado: tabela `usuarios`
- Renomeado: `movimentacoes_estoque` → `emprestimos_devolucoes`
- Modificado: novas colunas de datas

---

## 🎨 PASSO 8: Adaptar Templates HTML

### ANTES (produtos/lista.html)
```html
<h1>Produtos</h1>
<table class="table">
    <thead>
        <tr>
            <th>Nome</th>
            <th>Descrição</th>
            <th>Preço</th>
            <th>Quantidade</th>
            <th>Ações</th>
        </tr>
    </thead>
    <tbody>
        <tr th:each="produto : ${produtos}">
            <td th:text="${produto.nome}"></td>
            <td th:text="${produto.descricao}"></td>
            <td th:text="'R$ ' + ${produto.preco}"></td>
            <td th:text="${produto.quantidade}"></td>
            <td>
                <a th:href="@{/produtos/{id}/editar(id=${produto.id})}" class="btn btn-sm btn-warning">Editar</a>
                <a th:href="@{/produtos/{id}/deletar(id=${produto.id})}" class="btn btn-sm btn-danger">Deletar</a>
            </td>
        </tr>
    </tbody>
</table>
```

### DEPOIS (livros/lista.html)
```html
<h1>Livros</h1>
<table class="table">
    <thead>
        <tr>
            <th>Título</th>
            <th>Autor</th>
            <th>ISBN</th>
            <th>Gênero</th>
            <th>Cópias Disponíveis</th>
            <th>Ações</th>
        </tr>
    </thead>
    <tbody>
        <tr th:each="livro : ${livros}">
            <td th:text="${livro.titulo}"></td>
            <td th:text="${livro.autor}"></td>
            <td th:text="${livro.isbn}"></td>
            <td th:text="${livro.genero.nome}"></td>
            <td th:text="${livro.copias}"></td>
            <td>
                <a th:href="@{/livros/{id}/editar(id=${livro.id})}" class="btn btn-sm btn-warning">Editar</a>
                <a th:href="@{/livros/{id}/deletar(id=${livro.id})}" class="btn btn-sm btn-danger">Deletar</a>
            </td>
        </tr>
    </tbody>
</table>
```

**Mudanças:**
- Títulos dos headers atualizados
- Colunas atualizadas com campos de livro
- URLs atualizadas de `/produtos` para `/livros`

---

## ⏱️ Resumo de Tempo

| Tarefa | Tempo |
|--------|-------|
| 1. Entender mapeamento | 5 min |
| 2. Adaptar Livro.java | 5 min |
| 3. Adaptar Genero.java | 3 min |
| 4. Adaptar EmprestimoDevolucao.java | 8 min |
| 5. Adaptar LivroController.java | 10 min |
| 6. Adaptar EmprestimoController.java | 10 min |
| 7. Adaptar LivroService.java | 10 min |
| 8. Adaptar EmprestimoService.java | 15 min |
| 9. Atualizar script SQL | 10 min |
| 10. Adaptar templates | 20 min |
| 11. Testar tudo | 20 min |
| **TOTAL** | **~2 horas** |

---

## ✅ Resultado Final

Você terá um **Sistema de Biblioteca 100% funcional** com:
- ✅ Cadastro de livros
- ✅ Cadastro de gêneros
- ✅ Empréstimos de livros
- ✅ Devoluções de livros
- ✅ Histórico de movimentações
- ✅ Autenticação de usuários
- ✅ Interface Thymeleaf
- ✅ Banco de dados MySQL

**Tudo reutilizando 90% do seu código original!**

