Algoritmo "selection_sort_strings"
// Disciplina   : Lógica de Programação II
// Docente      : Moyo Kanivengidio
// Curso        : Engenharia Informática 1º Ano
// Descrição    : Compilação dos Exercícios do Material: Ordene um vetor de strings em ordem alfabética usando Selection Sort.
// Programador  : ANTÓNIO JOAQUIM BERNARDO
// Data atual   : 10/05/2026

Const
   TAM = 5
Var
   nomes: Vetor[1..TAM] de Caractere
   i, j, min: Inteiro
   temp: Caractere
Inicio
   // Entrada de nomes
   Escreval("Digite ", TAM, " nomes:")
   Para i <- 1 Ate TAM faca
      Escreva(i, "º nome: ")
      Leia(nomes[i])
   FimPara

   // Algoritmo Selection Sort
   Para i <- 1 Ate TAM-1 faca
      min <- i
      Para j <- i+1 Ate TAM faca
         Se (nomes[j] < nomes[min]) Entao
            min <- j
         FimSe
      FimPara

      Se (min <> i) Entao
         temp <- nomes[i]
         nomes[i] <- nomes[min]
         nomes[min] <- temp
      FimSe
   FimPara

   // Saída ordenada
   Escreval("Nomes em ordem alfabética:")
   Para i <- 1 Ate TAM faca
      Escreval(nomes[i])
   FimPara
FimAlgoritmo