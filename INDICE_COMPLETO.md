# 📚 ÍNDICE COMPLETO - Guias de Adaptação SAEP

## 🎯 Comece por AQUI

### **1️⃣ RESUMO_EXECUTIVO.md** (leia primeiro - 5 min)
Resumo do que foi criado e como usar.
- Situação atual do seu projeto
- Documentos criados
- Como usar na prova
- Vantagem competitiva

👉 **Para:** Ter visão geral e entender o contexto

---

### **2️⃣ GUIA_VISUAL_RAPIDO.md** (leia segundo - 10 min)
Referência rápida durante a prova.
- Tabela comparativa de temas
- Fluxograma de adaptação
- Checklist de renomeação
- Mapeamento de funções
- Dicas finais

👉 **Para:** Consultar durante a prova (guia de bolso)

---

### **3️⃣ TEMAS_SAEP.md** (leia terceiro - 20 min)
Descrição completa de todos os 6 temas.
- Detalhes de cada tema SAEP
- Mapeamento de classes
- Campos específicos
- Checklist de adaptação
- Exemplo prático

👉 **Para:** Entender profundamente cada tema

---

### **4️⃣ ROADMAP_PROVA_SAEP.md** (seu plano - 15 min)
Seu plano de ação passo a passo.
- Checklist de 8 passos
- Tempo estimado para cada tarefa
- Dicas importantes
- Estimativa total (~2 horas)

👉 **Para:** Seguir durante a prova (seu cronograma)

---

### **5️⃣ EXEMPLO_DETALHADO_BIBLIOTECA.md** (estude - 30 min)
Exemplo passo a passo completo.
- Como adaptar Loja para Biblioteca
- Código antes/depois
- Explicação de cada mudança
- Resumo de tempo

👉 **Para:** Aprender com exemplo real (MAIS IMPORTANTE!)

---

## 📂 Pasta EXEMPLOS_TEMAS/

Exemplos de código para cada tema:

### Modelos (6 temas)
```
✅ exemplo_biblioteca_Livro.java          → Entity para Biblioteca
✅ exemplo_clinica_Paciente.java          → Entity para Clínica
✅ exemplo_escola_Aluno.java              → Entity para Escola
✅ exemplo_farmacia_Medicamento.java      → Entity para Farmácia
✅ exemplo_restaurante_Pedido.java        → Entity para Restaurante
✅ exemplo_oficina_OrdemServico.java      → Entity para Oficina
```

### Scripts SQL (6 temas)
```
✅ scripts_sql_todos_temas.sql            → Scripts prontos para cada tema
                                            (criar tabelas + dados)
```

---

## 🔨 Script Auxiliar

```
✅ adaptar_tema.sh                        → Script bash para adaptação
                                            (mostra mapeamento de classes)
```

---

## 📖 Leitura Recomendada (Ordem)

### Para APRENDER (primeira vez - 1h30)
1. **RESUMO_EXECUTIVO.md** (5 min) ← Contexto
2. **TEMAS_SAEP.md** (20 min) ← Entender temas
3. **EXEMPLO_DETALHADO_BIBLIOTECA.md** (40 min) ← Aprender com exemplo
4. **ROADMAP_PROVA_SAEP.md** (15 min) ← Seu plano
5. **GUIA_VISUAL_RAPIDO.md** (10 min) ← Referência rápida

### Para PRATICAR
1. Cópie seu projeto
2. Adapte para Biblioteca (siga EXEMPLO_DETALHADO_BIBLIOTECA.md)
3. Teste tudo funcionando

### Para a PROVA (dia D)
1. **GUIA_VISUAL_RAPIDO.md** ← Consulte para lembrar mapeamento
2. **ROADMAP_PROVA_SAEP.md** ← Siga o checklist
3. **EXEMPLOS_TEMAS/** ← Copie código exemplo do seu tema
4. **scripts_sql_todos_temas.sql** ← Copie o script do seu tema

---

## 🎯 Por Tema (Onde Encontrar)

### 📚 BIBLIOTECA
- **Entidade:** Livro
- **Categoria:** Gênero
- **Movimentação:** EmprestimoDevolucao
- **Arquivo:** EXEMPLO_DETALHADO_BIBLIOTECA.md (explicado em detalhes!)
- **Código:** EXEMPLOS_TEMAS/exemplo_biblioteca_Livro.java
- **SQL:** scripts_sql_todos_temas.sql (seção BIBLIOTECA)

### 🏥 CLÍNICA
- **Entidade:** Paciente
- **Categoria:** Especialidade
- **Movimentação:** Consulta
- **Código:** EXEMPLOS_TEMAS/exemplo_clinica_Paciente.java
- **SQL:** scripts_sql_todos_temas.sql (seção CLÍNICA)
- **Detalhes:** TEMAS_SAEP.md e GUIA_VISUAL_RAPIDO.md

### 🎓 ESCOLA
- **Entidade:** Aluno
- **Categoria:** Disciplina
- **Movimentação:** Nota
- **Código:** EXEMPLOS_TEMAS/exemplo_escola_Aluno.java
- **SQL:** scripts_sql_todos_temas.sql (seção ESCOLA)

### 💊 FARMÁCIA
- **Entidade:** Medicamento
- **Categoria:** TipoMedicamento
- **Movimentação:** MovimentacaoMedicamento
- **Código:** EXEMPLOS_TEMAS/exemplo_farmacia_Medicamento.java
- **SQL:** scripts_sql_todos_temas.sql (seção FARMÁCIA)

### 🍽️ RESTAURANTE
- **Entidade:** Prato
- **Categoria:** TipoPrato
- **Movimentação:** Pedido
- **Código:** EXEMPLOS_TEMAS/exemplo_restaurante_Pedido.java
- **SQL:** scripts_sql_todos_temas.sql (seção RESTAURANTE)

### 🔧 OFICINA
- **Entidade:** Veículo
- **Categoria:** TipoServico
- **Movimentação:** OrdemServico
- **Código:** EXEMPLOS_TEMAS/exemplo_oficina_OrdemServico.java
- **SQL:** scripts_sql_todos_temas.sql (seção OFICINA)

---

## ⏱️ Tempo de Leitura Estimado

| Documento | Tempo | Importância |
|-----------|-------|-------------|
| RESUMO_EXECUTIVO.md | 5 min | ⭐⭐⭐ ALTA |
| GUIA_VISUAL_RAPIDO.md | 10 min | ⭐⭐⭐ ALTA |
| TEMAS_SAEP.md | 20 min | ⭐⭐ MÉDIA |
| ROADMAP_PROVA_SAEP.md | 15 min | ⭐⭐⭐ ALTA |
| EXEMPLO_DETALHADO_BIBLIOTECA.md | 40 min | ⭐⭐⭐ CRÍTICA |
| EXEMPLOS_TEMAS/*.java | 15 min | ⭐⭐⭐ ALTA |
| scripts_sql_todos_temas.sql | 10 min | ⭐⭐ MÉDIA |
| **TOTAL** | **~2h** | |

---

## 💡 Como Usar Cada Documento

### RESUMO_EXECUTIVO.md
```
USE PARA:
- Entender o que foi criado
- Saber como usar na prova
- Motivação e contexto
```

### GUIA_VISUAL_RAPIDO.md
```
USE PARA:
- Consulta rápida durante a prova
- Lembrar mapeamento de classes
- Checklist de renomeação
- Validações específicas
```

### TEMAS_SAEP.md
```
USE PARA:
- Entender cada tema em profundidade
- Conhecer campos específicos
- Saber o padrão geral
```

### ROADMAP_PROVA_SAEP.md
```
USE PARA:
- Seguir durante a prova
- Gerenciar tempo
- Não esquecer passos
```

### EXEMPLO_DETALHADO_BIBLIOTECA.md
```
USE PARA:
- Estudar como adaptar código
- Ver código antes/depois
- Entender padrão de mudanças
- PRATIQUE ACOMPANHANDO ESTE!
```

### EXEMPLOS_TEMAS/
```
USE PARA:
- Copiar código base
- Adaptar para seu tema
- Ganhar tempo durante a prova
```

### scripts_sql_todos_temas.sql
```
USE PARA:
- Copiar script do seu tema
- Criar banco de dados
- Popular dados de exemplo
```

---

## 🚀 Seu Fluxo de Estudo

### SEMANA 1 (Aprendizado)
- [ ] Dia 1: Leia RESUMO_EXECUTIVO.md + GUIA_VISUAL_RAPIDO.md
- [ ] Dia 2: Leia EXEMPLO_DETALHADO_BIBLIOTECA.md com atenção
- [ ] Dia 3: Leia TEMAS_SAEP.md e ROADMAP_PROVA_SAEP.md
- [ ] Dia 4: Revise todos os arquivos

### SEMANA 2 (Prática)
- [ ] Cópie seu projeto
- [ ] Adapte para Biblioteca (siga o EXEMPLO_DETALHADO_BIBLIOTECA.md)
- [ ] Teste tudo
- [ ] Documente

### ANTES DA PROVA
- [ ] Revise GUIA_VISUAL_RAPIDO.md
- [ ] Tenha ROADMAP_PROVA_SAEP.md à mão
- [ ] Estude os 6 temas
- [ ] Saiba os scripts SQL de cor

---

## ✅ Checklist de Preparação

- [ ] Li RESUMO_EXECUTIVO.md
- [ ] Li GUIA_VISUAL_RAPIDO.md
- [ ] Li EXEMPLO_DETALHADO_BIBLIOTECA.md
- [ ] Entendi o mapeamento de classes
- [ ] Estudei os 6 temas
- [ ] Pratiquei adaptando para Biblioteca
- [ ] Testes funcionando
- [ ] Tenho ROADMAP_PROVA_SAEP.md memorizado
- [ ] Scripts SQL prontos para copiar
- [ ] Revisei uma última vez

✅ **PRONTO PARA A PROVA!**

---

## 📞 Dúvidas Frequentes

**P: Por onde começo?**
R: Comece por RESUMO_EXECUTIVO.md, depois GUIA_VISUAL_RAPIDO.md

**P: Qual é o mais importante?**
R: EXEMPLO_DETALHADO_BIBLIOTECA.md - é sua principal referência

**P: E se esquecer alguma coisa na prova?**
R: Consulte GUIA_VISUAL_RAPIDO.md - é sua tabela de referência

**P: Quanto tempo preciso para estudar?**
R: ~2 horas de leitura + tempo prático (quanto mais treinar, melhor)

**P: Preciso memorizar tudo?**
R: Não! Tenha os documentos à mão. O importante é entender o padrão.

---

## 🎓 Próximo Passo

👉 **Comece agora:**
1. Abra `RESUMO_EXECUTIVO.md`
2. Depois leia `GUIA_VISUAL_RAPIDO.md`
3. Depois estude `EXEMPLO_DETALHADO_BIBLIOTECA.md`

**Boa sorte! Você está preparado! 💪**

---

**Versão:** 1.0  
**Atualizado:** Novembro 2025  
**Status:** Pronto para usar! ✅

