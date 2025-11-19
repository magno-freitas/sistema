#!/bin/bash
# Script para adaptar rapidamente o projeto para diferentes temas SAEP
# Uso: ./adaptar_tema.sh <tema>
# Exemplos: ./adaptar_tema.sh biblioteca | ./adaptar_tema.sh clinica | ./adaptar_tema.sh escola

TEMA=${1:-biblioteca}

echo "🚀 Adaptando projeto para tema: $TEMA"
echo "=================================="

case $TEMA in
    biblioteca)
        echo "📚 Tema: BIBLIOTECA"
        PRINCIPAL="Livro"
        CATEGORIA="Genero"
        MOVIMENTACAO="EmprestimoDevolucao"
        DESCRICAO_MOV="Empréstimos e Devoluções"
        ;;
    clinica)
        echo "🏥 Tema: CLÍNICA"
        PRINCIPAL="Paciente"
        CATEGORIA="Especialidade"
        MOVIMENTACAO="Consulta"
        DESCRICAO_MOV="Agendamento de Consultas"
        ;;
    escola)
        echo "🎓 Tema: ESCOLA"
        PRINCIPAL="Aluno"
        CATEGORIA="Disciplina"
        MOVIMENTACAO="Nota"
        DESCRICAO_MOV="Registros de Notas"
        ;;
    farmacia)
        echo "💊 Tema: FARMÁCIA"
        PRINCIPAL="Medicamento"
        CATEGORIA="TipoMedicamento"
        MOVIMENTACAO="MovimentacaoMedicamento"
        DESCRICAO_MOV="Entrada e Saída de Medicamentos"
        ;;
    restaurante)
        echo "🍽️  Tema: RESTAURANTE"
        PRINCIPAL="Prato"
        CATEGORIA="TipoPrato"
        MOVIMENTACAO="Pedido"
        DESCRICAO_MOV="Registros de Pedidos"
        ;;
    oficina)
        echo "🔧 Tema: OFICINA MECÂNICA"
        PRINCIPAL="Veiculo"
        CATEGORIA="TipoServico"
        MOVIMENTACAO="OrdemServico"
        DESCRICAO_MOV="Ordens de Serviço"
        ;;
    *)
        echo "❌ Tema não reconhecido!"
        echo "Temas disponíveis: biblioteca, clinica, escola, farmacia, restaurante, oficina"
        exit 1
        ;;
esac

echo ""
echo "Mapeamento de classes:"
echo "  Produto → $PRINCIPAL"
echo "  Categoria → $CATEGORIA"
echo "  MovimentacaoEstoque → $MOVIMENTACAO"
echo ""
echo "✅ Use este mapeamento para renomear as classes no seu projeto!"
echo ""
echo "Próximos passos:"
echo "1. Renomear todas as classes conforme mapeamento"
echo "2. Atualizar models com campos específicos do tema"
echo "3. Modificar banco de dados (script_banco_saep_db.sql)"
echo "4. Atualizar templates HTML"
echo "5. Ajustar validações e lógica de negócio"

