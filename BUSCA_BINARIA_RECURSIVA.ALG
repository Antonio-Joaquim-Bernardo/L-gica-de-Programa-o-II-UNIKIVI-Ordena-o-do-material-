Algoritmo "busca_binaria_recursiva"
// Disciplina   : Lógica de Programação II
// Docente      : Moyo Kanivengidio
// Curso        : Engenharia Informática 1º Ano
// Descrição    : Compilação dos Exercícios do Material: Implemente uma busca binária recursiva.
// Programador  : ANTÓNIO JOAQUIM BERNARDO
// Data atual   : 10/05/2026

Const
   TAM = 10
Var
   v: Vetor[1..TAM] de Inteiro
   i, valor, posi: Inteiro

funcao busca_recursiva(ini, fim, val: Inteiro): Inteiro
Var
   meio: Inteiro
Inicio
   Se (ini > fim) Entao
      retorne -1
   FimSe

   meio <- (ini + fim) \ 2 // Divisão inteira

   Se (v[meio] = val) Entao
      retorne meio
   Senao
      Se (val < v[meio]) Entao
         retorne busca_recursiva(ini, meio - 1, val)
      Senao
         retorne busca_recursiva(meio + 1, fim, val)
      FimSe
   FimSe
FimFuncao

Inicio
   // Preenche o vetor com valores ordenados (ex: múltiplos de 3)
   Para i <- 1 Ate TAM faca
      v[i] <- i * 3
   FimPara

   Escreva("Digite o valor a buscar: ")
   Leia(valor)

   posi <- busca_recursiva(1, TAM, valor)

   Se (posi <> -1) Entao
      Escreval("Valor encontrado na posição ", posi)
   Senao
      Escreval("Valor não encontrado")
   FimSe
FimAlgoritmo