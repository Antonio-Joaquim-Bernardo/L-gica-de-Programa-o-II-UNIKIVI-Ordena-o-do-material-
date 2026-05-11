Algoritmo "BubbleSortContagem"
// Disciplina   : Lógica de Programação II
// Docente      : Moyo Kanivengidio
// Curso        : Engenharia Informática 1º Ano
// Descrição    : Compilação dos Exercícios do Material: Implemente o Bubble Sort e conte o número de trocas realizadas.
// Programador  : ANTÓNIO JOAQUIM BERNARDO
// Data atual   : 10/05/2026

Const
   TAM = 10
Var
   v: Vetor[1..TAM] de Inteiro
   i, j, temp, trocas: Inteiro
Inicio
   // Leitura dos dados
   Escreval("Digite 10 números:")
   Para i <- 1 Ate TAM faca
      Escreva("v[", i, "]: ")
      Leia(v[i])
   FimPara

   // Bubble Sort com contagem de trocas
   trocas <- 0
   Para i <- 1 Ate TAM-1 faca
      Para j <- 1 Ate TAM-i faca
         Se (v[j] > v[j+1]) Entao
            temp <- v[j]
            v[j] <- v[j+1]
            v[j+1] <- temp
            trocas <- trocas + 1
         FimSe
      FimPara
   FimPara

   // Exibição dos resultados
   Escreval("Vetor ordenado:")
   Para i <- 1 Ate TAM faca
      Escreva(v[i], " ")
   FimPara
   Escreval("")
   Escreval("Número de trocas realizadas: ", trocas)
FimAlgoritmo