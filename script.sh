#!/bin/bash
#
# script.sh
# Cada execução cria o próximo lote de 25 arquivos vazios,
# continuando a numeração de onde a última execução parou.

# ===== PASSO A: configuração =====
NOME="SEU_NOME_AQUI"
QUANTIDADE=25

# ===== PASSO B: descobrir o maior número já existente =====
maior=0
for arquivo in "${NOME}"[0-9]*; do
    [ -e "$arquivo" ] || continue

    numero="${arquivo#$NOME}"

    if [[ "$numero" =~ ^[0-9]+$ ]]; then
        if (( numero > maior )); then
            maior=$numero
        fi
    fi
done

echo "Maior número encontrado: $maior"

# ===== PASSO C: calcular o intervalo do novo lote =====
inicio=$(( maior + 1 ))
fim=$(( maior + QUANTIDADE ))

# ===== PASSO D: criar os arquivos =====
echo "Criando arquivos de ${NOME}${inicio} até ${NOME}${fim}..."

for i in $(seq "$inicio" "$fim"); do
    touch "${NOME}${i}"
done

echo "Pronto! ${QUANTIDADE} novos arquivos criados."
