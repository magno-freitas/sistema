# 🚀 ROADMAP RÁPIDO: Como Usar Seu Projeto na Prova SAEP

## 📌 Sua Situação Atual

✅ **Você JÁ TEM tudo pronto:**
- Arquitetura em camadas (Controller → Service → Repository)
- Autenticação com Spring Security
- CRUD completo funcionando
- Banco de dados configurado (MySQL)
- Interface em Thymeleaf
- Histórico de movimentações

---

## 🎯 Cenário de Prova

**Você recebe:**
> "Desenvolva um sistema de Biblioteca com cadastro de livros, empréstimos/devoluções e histórico"

**O que você faz:**

### ⏱️ Em 5 minutos:
1. Entenda que é praticamente a mesma estrutura
2. Faça o mapeamento mental:
   - Produto → Livro
   - Categoria → Gênero
   - Entrada/Saída → Empréstimo/Devolução

### ⏱️ Em 30 minutos:
1. Copie seu projeto atual
2. Renomeie as classes principais
3. Ajuste os campos dos Models
4. Atualize o banco de dados
5. Testa o login

### ⏱️ Nos próximos 3-4 horas:
1. Implementa as validações específicas da Biblioteca
2. Ajusta templates HTML
3. Testa tudo

---

## 🔥 Checklist de Adaptação (Copie e Cole!)

```
PASSO 1: ENTENDER O TEMA (5 min)
[ ] Identificar entidade principal (Livro, Medicamento, etc)
[ ] Identificar categoria (Gênero, Tipo, etc)
[ ] Identificar movimentação (Empréstimo, Consulta, etc)
[ ] Identificar campos específicos do tema

PASSO 2: RENOMEAR CLASSES (10 min)
[ ] Produto → [Entidade]
[ ] Categoria → [Categoria do Tema]
[ ] MovimentacaoEstoque → [Movimentação do Tema]
[ ] ProdutoController → [Entidade]Controller
[ ] ProdutoService → [Entidade]Service
[ ] ProdutoRepository → [Entidade]Repository

PASSO 3: ATUALIZAR MODELS (10 min)
[ ] Copiar Produto.java → [Entidade].java
[ ] Modificar campos para o tema
[ ] Adicionar validações específicas
[ ] Copiar Categoria.java → [Categoria do Tema].java
[ ] Copiar MovimentacaoEstoque.java → [Movimentação].java

PASSO 4: ATUALIZAR BANCO DE DADOS (5 min)
[ ] Modificar script_banco_saep_db.sql
[ ] Ajustar nomes de tabelas
[ ] Ajustar campos das tabelas
[ ] Criar 3+ registros de exemplo

PASSO 5: ATUALIZAR CONTROLLERS (10 min)
[ ] Copiar ProdutoController → [Entidade]Controller
[ ] Ajustar endpoints e métodos
[ ] Ajustar validações
[ ] Copiar EstoqueController → [Movimentacao]Controller

PASSO 6: ATUALIZAR TEMPLATES (10 min)
[ ] Renomear pasta templates/produtos → templates/[entidade]
[ ] Atualizar labels nos formulários
[ ] Atualizar títulos das páginas
[ ] Ajustar campos dos formulários

PASSO 7: TESTAR (10-15 min)
[ ] Iniciar aplicação
[ ] Testar login
[ ] Testar CRUD da entidade principal
[ ] Testar movimentações
[ ] Validar erros e mensagens

PASSO 8: REFINAR (15-30 min)
[ ] Melhorar interface se necessário
[ ] Adicionar validações extras
[ ] Criar dados mais realistas
[ ] Documentar mudanças
```

---

## 📚 Mapeamento Rápido para Cada Tema

### Biblioteca
```
Produto       → Livro
Categoria     → Gênero / Autor
Movimentacao  → EmprestimoDevolucao
Entrada/Saída → Empréstimo/Devolução
Estoque Min   → Cópias mínimas
```

### Clínica
```
Produto       → Paciente
Categoria     → Especialidade
Movimentacao  → Consulta
Entrada/Saída → Agendamento/Conclusão
Estoque Min   → Não se aplica
```

### Escola
```
Produto       → Aluno
Categoria     → Disciplina
Movimentacao  → Nota
Entrada/Saída → Trimestre 1/2
Estoque Min   → Nota mínima
```

### Farmácia
```
Produto       → Medicamento
Categoria     → TipoMedicamento
Movimentacao  → Entrada/Saída
Entrada/Saída → Entrada/Saída (igual!)
Estoque Min   → Quantidade mínima
```

### Restaurante
```
Produto       → Prato
Categoria     → TipoPrato
Movimentacao  → Pedido
Entrada/Saída → Pedido/Entrega
Estoque Min   → Não se aplica
```

### Oficina
```
Produto       → Veículo
Categoria     → TipoServico
Movimentacao  → OrdemServico
Entrada/Saída → Entrada/Saída
Estoque Min   → Não se aplica
```

---

## 💡 Dicas Importantes

### ✅ O que MANTER:
- Estrutura de camadas (Controller → Service → Repository)
- SecurityConfig.java (apenas ajuste usuários)
- DataInitializer.java (popule com dados do tema)
- Padrão de validações
- Thymeleaf + Bootstrap no design

### ⚠️ O que MUDAR:
- Nomes das classes
- Campos dos Models
- Validações específicas do tema
- Templates HTML
- Script do banco de dados

### ❌ O que NÃO fazer:
- Não mude a arquitetura
- Não crie novas estruturas desnecessárias
- Não complique validações
- Não mude o padrão de acesso ao banco

---

## 🎓 Exemplo Prático: Loja → Biblioteca

### Antes (Loja)
```java
@Entity
@Table(name = "produtos")
public class Produto {
    private String nome;
    private String descricao;
    private Double preco;
    private Integer quantidade;
    private Categoria categoria;
}
```

### Depois (Biblioteca)
```java
@Entity
@Table(name = "livros")
public class Livro {
    private String titulo;
    private String autor;
    private String isbn;
    private Integer copias;
    private Genero genero;
}
```

**Tempo gasto:** ~2 minutos por classe! 🚀

---

## 📊 Estimativa de Tempo Total

| Atividade | Tempo |
|-----------|-------|
| Entender tema e fazer mapeamento | 5 min |
| Copiar projeto e renomear | 15 min |
| Atualizar Models | 15 min |
| Atualizar Controllers | 15 min |
| Atualizar Templates | 20 min |
| Atualizar Banco de Dados | 15 min |
| Testar tudo | 20 min |
| Melhorias e refinamento | 30 min |
| **TOTAL** | **~2 horas** |

---

## 🎯 Na Prova: Seu Fluxo

1. **Recebe o tema (5 min)**
   - Lê requisitos
   - Faz mapeamento com seu template

2. **Cria novo projeto (30 min)**
   - Copia arquivo pom.xml
   - Adapta estrutura
   - Atualiza nomes

3. **Implementa (2-3 horas)**
   - Models
   - Controllers
   - Templates
   - Banco de dados

4. **Testa (20-30 min)**
   - Login
   - CRUD
   - Validações
   - Movimentações

5. **Documentação (30 min)**
   - Requisitos funcionais
   - DER (diagrama)
   - Infraestrutura
   - Casos de teste

**Total: ~4-5 horas de trabalho prático**

---

## 🔗 Recursos nos Arquivos Criados

Este projeto inclui:

1. **TEMAS_SAEP.md** → Guia completo de adaptação
2. **adaptar_tema.sh** → Script auxiliar
3. **EXEMPLOS_TEMAS/** → Exemplos de Models para cada tema
   - exemplo_biblioteca_Livro.java
   - exemplo_clinica_Paciente.java
   - exemplo_escola_Aluno.java
   - exemplo_farmacia_Medicamento.java
   - exemplo_restaurante_Pedido.java
   - exemplo_oficina_OrdemServico.java
4. **scripts_sql_todos_temas.sql** → Scripts prontos para cada tema

---

## 🚀 Última Dica: Seu Super Poder na Prova

Você tem uma **vantagem ENORME**: enquanto outros estarão criando do zero, você:
- ✅ Já tem arquitetura pronta
- ✅ Já tem autenticação funcionando
- ✅ Já tem CRUD
- ✅ Já tem validações
- ✅ Já tem interface

**Você vai apenas ADAPTAR** → Ganho de tempo exponencial! 🚀

---

**Boa sorte na prova! Você está 100% preparado! 💪**

