# 📚 Guia de Adaptação do Projeto para Temas SAEP

## Seus Projeto Atual: Loja de Aviamentos ✅

O projeto está 100% pronto e segue o padrão SAEP. A estrutura é genérica e pode ser adaptada para qualquer outro tema em **minutos**.

---

## 🎯 Temas Mais Comuns e Como Adaptar

### 1️⃣ **BIBLIOTECA**
- **Entidade Principal**: `Livro` (ao invés de `Produto`)
- **Categoria**: `Gênero`, `Autor`
- **Movimentação**: `Empréstimo` e `Devolução` (ao invés de Entrada/Saída)
- **Validação Estoque**: Livro não pode ser emprestado se não houver cópias
- **Relatório**: Histórico de empréstimos e atrasos

**Mapeamento de Classes:**
| Loja de Aviamentos | Biblioteca |
|---|---|
| Produto | Livro |
| Categoria | Gênero, Autor |
| MovimentacaoEstoque | EmprestimoDevolucao |
| entrada/saída | empréstimo/devolução |

---

### 2️⃣ **CLÍNICA / CONSULTÓRIO**
- **Entidade Principal**: `Paciente` (similar ao seu `Person`)
- **Categoria**: `Especialidade` (similar ao seu `Categoria`)
- **Movimentação**: `Consulta` (data, médico, tipo)
- **Validação**: Não permitir 2 consultas no mesmo horário
- **Relatório**: Histórico de consultas

**Mapeamento de Classes:**
| Loja de Aviamentos | Clínica |
|---|---|
| Produto | Paciente |
| Categoria | Especialidade |
| MovimentacaoEstoque | Consulta |
| entrada/saída | agendamento/conclusão |

---

### 3️⃣ **ESCOLA / SISTEMA ACADÊMICO**
- **Entidade Principal**: `Aluno` (similar ao seu `Person`)
- **Categoria**: `Disciplina`, `Turma`
- **Movimentação**: `Nota` (disciplina, nota, data)
- **Validação**: Nota entre 0-10, aluno não pode ter nota 0
- **Relatório**: Boletim, histórico de notas

**Mapeamento de Classes:**
| Loja de Aviamentos | Escola |
|---|---|
| Produto | Aluno |
| Categoria | Disciplina |
| MovimentacaoEstoque | Nota |
| entrada/saída | trimestre1/trimestre2 |

---

### 4️⃣ **FARMÁCIA**
- **Entidade Principal**: `Medicamento` (ao invés de `Produto`)
- **Categoria**: `Tipo` (Genérico, Controlado, etc)
- **Movimentação**: `Entrada` e `Saída` (similar ao seu sistema)
- **Validação Extra**: Verificar validade do medicamento
- **Relatório**: Medicamentos vencidos, estoque mínimo

**Mapeamento de Classes:**
| Loja de Aviamentos | Farmácia |
|---|---|
| Produto | Medicamento |
| Categoria | TipoMedicamento |
| MovimentacaoEstoque | MovimentacaoMedicamento |
| entrada/saída | entrada/saída |

---

### 5️⃣ **RESTAURANTE / LANCHONETE**
- **Entidade Principal**: `Prato` (ao invés de `Produto`)
- **Categoria**: `Tipo` (Bebida, Entrada, Prato Principal, Sobremesa)
- **Movimentação**: `Pedido` (mesa, itens, data)
- **Validação**: Não permitir quantidade negativa
- **Relatório**: Vendas do dia, pratos mais vendidos

**Mapeamento de Classes:**
| Loja de Aviamentos | Restaurante |
|---|---|
| Produto | Prato |
| Categoria | TipoPrato |
| MovimentacaoEstoque | Pedido |
| entrada/saída | pedido/entrega |

---

### 6️⃣ **OFICINA MECÂNICA**
- **Entidade Principal**: `Veiculo` (similar ao seu `Person`)
- **Categoria**: `TipoServico` (Pintura, Mecânica, Elétrica)
- **Movimentação**: `OrdemServico` (entrada, saída do veiculo)
- **Validação**: Não permitir saída se serviço não foi concluído
- **Relatório**: Histórico de manutenções, tempo de permanência

**Mapeamento de Classes:**
| Loja de Aviamentos | Oficina |
|---|---|
| Produto | Veiculo |
| Categoria | TipoServico |
| MovimentacaoEstoque | OrdemServico |
| entrada/saída | entrada/saída |

---

## 🔄 Como Adaptar Seu Projeto em 5 Passos

### Passo 1: Renomear Classes Principais
```bash
# Substitua em toda a aplicação:
Produto → [Entidade do Tema]
Categoria → [Categoria do Tema]
MovimentacaoEstoque → [Movimentação do Tema]
ProdutoController → [Entidade]Controller
ProdutoService → [Entidade]Service
```

### Passo 2: Atualizar Models
- Modifique os campos de `Produto` para se adequar ao tema
- Ajuste as validações específicas do tema

### Passo 3: Atualizar Banco de Dados
- Modifique `script_banco_saep_db.sql` com dados do novo tema
- Atualize `data.sql` para popular tabelas corretas

### Passo 4: Atualizar Templates Thymeleaf
- Renomeie pasta `templates/produtos/` → `templates/[entidade]/`
- Atualize labels e campos nos formulários

### Passo 5: Atualizar Controllers e Services
- Ajuste a lógica de negócio (validações, relatórios)
- Mantenha a estrutura de camadas intacta

---

## 📋 Checklist de Adaptação Rápida

Para adaptar em **menos de 30 minutos**:

- [ ] Renomear todas as classes `Produto*` para `[Entidade]*`
- [ ] Renomear todas as classes `Categoria*` para `[Tipo]*`
- [ ] Atualizar campos nos Models
- [ ] Atualizar `application.properties` com novo nome da app
- [ ] Atualizar banco de dados (`script_banco_saep_db.sql`)
- [ ] Atualizar templates HTML
- [ ] Testar login e CRUD
- [ ] Validar relatórios/historico

---

## 💾 Seu Template Genérico

Seu projeto já é um **template perfeito**. A arquitetura em camadas permite mudanças mínimas para qualquer tema:

```
src/main/java/com/[tema]/[aplicacao]/
├── LojaAviamentoApplication.java → [Tema]Application.java
├── config/
│   ├── DataInitializer.java (reutilizável)
│   └── SecurityConfig.java (reutilizável)
├── controller/
│   ├── ProdutoController.java → [Entidade]Controller.java
│   └── EstoqueController.java → [Movimentacao]Controller.java
├── model/
│   ├── Produto.java → [Entidade].java
│   ├── Categoria.java → [Tipo].java
│   └── MovimentacaoEstoque.java → [Movimentacao].java
├── repository/ (reutilizável com renomeação)
└── service/ (reutilizável com renomeação)
```

---

## 🚀 Próximos Passos

Você já tem:
✅ Autenticação com Spring Security
✅ CRUD completo
✅ Controle de movimentações
✅ Histórico de operações
✅ Interface responsiva em Thymeleaf
✅ Estrutura de camadas limpa

**Só falta:** Adaptar nomes e lógica de negócio para o tema escolhido!

---

## 📌 Exemplo Prático: De Loja para Biblioteca

**Antes (Loja):**
```java
@Entity
@Table(name = "produtos")
public class Produto {
    private String nome;
    private String descricao;
    private Double preco;
    private Integer quantidade;
}
```

**Depois (Biblioteca):**
```java
@Entity
@Table(name = "livros")
public class Livro {
    private String titulo;
    private String autor;
    private String isbn;
    private Integer copias;
    private String genero; // Categoria
}
```

Viu? **Mudança mínima, máximo impacto!**

