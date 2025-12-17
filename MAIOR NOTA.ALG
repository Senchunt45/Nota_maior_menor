Algoritmo "Maior e Menor Nota"
//
// Descrição   : Lê nome e nota de N alunos e diz qual a maior e a menor nota, e quem as obteve.
// Autor(a)    : Bruno Ferreira
// Data atual  : 16/12/2025
Var
// Seção de Declarações das variáveis
      // Variáveis simples
      qtde, i: inteiro

      // Variáveis para resultados
      maior_nota, menor_nota: real       // Nota
      indice_maior, indice_menor: inteiro // Indice

      // Vetores (Arrays)
      alunos: vetor[1..50] de caractere  // Vetor para nomes (máx. 50)
      notas: vetor[1..50] de real        // Vetor para notas (máx. 50)


Inicio
// Seção de Comandos, procedimento, funções, operadores, etc...
escreval("-----------------------------------------------")
escreval("Escola Santa Paciência")
escreval("-----------------------------------------------")

// *** 1. Entrada da Quantidade de Alunos ***
   repita
      escreva("Quantos alunos a turma tem? (1 a 50): ")
      leia(qtde)
      se (qtde < 1) ou (qtde > 50) entao
         escreval("Quantidade inválida. Insira um número entre 1 e 50.")
      fimse
   ate (qtde >= 1) e (qtde <= 50)

// *** 2. Leitura dos dados e busca pela Maior e Menor Nota ***

   para i de 1 ate qtde faca
      escreval("-------------------")
      escreval("ALUNO ", i)
      escreva("Nome do aluno: ")
      leia(alunos[i])
      escreva("Nota de ", alunos[i], ": ")
      leia(notas[i])

      // Lógica para encontrar o MAIOR e o MENOR
      se (i = 1) entao
         // Inicializa MAIOR e MENOR com o primeiro aluno
         maior_nota <- notas[i]
         indice_maior <- i

         menor_nota <- notas[i]
         indice_menor <- i
      senao
         // Verifica se a nota atual é a MAIOR
         se notas[i] > maior_nota entao
            maior_nota <- notas[i]
            indice_maior <- i
         fimse

         // Verifica se a nota atual é a MENOR
         se notas[i] < menor_nota entao
            menor_nota <- notas[i]
            indice_menor <- i
         fimse
      fimse
   fimpara

// *** 3. Saída de Resultados ***
   escreval("-----------------------------------------------")
   escreval("RESULTADO:")
   escreval("A maior nota é: ", maior_nota:4:2)
   escreval("O aluno(a) que obteve a maior nota foi: ", alunos[indice_maior])
   escreval("---")
   escreval("A menor nota é: ", menor_nota:4:2)
   escreval("O aluno(a) que obteve a menor nota foi: ", alunos[indice_menor])
   escreval("-----------------------------------------------")

Fimalgoritmo