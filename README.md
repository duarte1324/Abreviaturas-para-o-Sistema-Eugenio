# Abreviaturas-para-o-Sistema-Eugenio
Trabalho de sistemas operativos

# Abreviaturas-para-o-Sistema-Eugenio

## 1. Descrição

Este projeto foi desenvolvido no âmbito da unidade curricular de **Sistemas Operativos**.

O objetivo do trabalho é implementar e avaliar diferentes estratégias de geração automática de abreviaturas para palavras de um corpus textual representativo da utilização do sistema de comunicação aumentativa e alternativa Eugénio, utilizando ferramentas de scripting disponíveis em sistemas Linux.

O projeto contempla três estratégias de geração de abreviaturas, incluindo uma estratégia livre, proposta e fundamentada pelo estudante.

As abreviaturas geradas são posteriormente aplicadas a um corpus comum, permitindo comparar a eficácia de cada estratégia.

## 2. Funcionalidades

O projeto permite:
- Dividir automaticamente o corpus em conjuntos de treino (80%) e teste (20%);
- Gerar automaticamente abreviaturas através de três estratégias distintas;
- Aplicar os conjuntos de abreviaturas a um corpus textual;
- Contabilizar o número de palavras substituídas;
- Calcular o número de caracteres antes e depois da substituição;
- Calcular a percentagem de poupança de caracteres;
- Produzir os textos resultantes de cada estratégia.

## 3. Estrutura do projeto (Possivel alteração)

```text
Abreviaturas-para-o-Sistema-Eugenio
├── abreviacoes
│   ├── contracao.sh
│   ├── metodo3.sh
│   └── truncagem.sh
├── dados
│   └── palavras.txt
├── main.sh
├── processamento_dados
│   ├── processar_texto.sh
│   ├── separar_dados.awk
│   └── substituir.awk
├── README.md
└── resultados
```

## 4. Tecnologias principais utilizadas

- **Bash:** automatização e execução dos processos.
- **AWK:** processamento e manipulação de texto.
- **Git:** controlo de versões do projeto.

## 5. Execução

### Executar o projeto

O script main.sh é responsável por coordenar a execução do projeto.

Para executar:
```bash
bash main.sh
```

Em alternativa, pode ser concedida permissão de execução ao script:
```bash
chmod +x main.sh
./main.sh
```

### Aplicação das abreviaturas

Os conjuntos de abreviaturas são aplicados ao corpus através do script substituir.awk na diretoria processamento_dados, produzindo os respetivos textos transformados e estatísticas.

## 6. Avaliação dos resultados

Para comparar as estratégias são utilizadas as seguintes métricas:

- Número de palavras substituídas;
- Número de caracteres do texto original;
- Número de caracteres após substituição;
- Percentagem de poupança de caracteres.

A percentagem de poupança é calculada através da expressão:

\[
P = (1 - \frac{C_{final}}{C_{original}})\times 100
\]

## 7. Autores

- [Duarte Carvalho - 28192]

## 8. Documentação

A fundamentação teórica, descrição detalhada das estratégias, implementação e análise dos resultados encontram-se no relatório do projeto.
