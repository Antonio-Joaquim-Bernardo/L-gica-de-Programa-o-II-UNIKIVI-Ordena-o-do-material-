Algoritmo "sistema_busca"
// Disciplina   : Lógica de Programação II
// Docente      : Moyo Kanivengidio
// Curso        : Engenharia Informática 1º Ano
// Descrição    : Compilação dos Exercícios do Material: Combine ordenação e pesquisa: ordene um vetor e depois permita buscas binárias sucessivas.
// Programador  : ANTÓNIO JOAQUIM BERNARDO
// Data atual   : 10/05/2026

Const
   TAM = 10
Var
   v: Vetor[1..TAM] de Inteiro
   i, opcao, valor, posi: Inteiro
   ordenado: Logico

procedimento ordenar()
Var
   i, j, temp: Inteiro
Inicio
   Para i <- 1 Ate TAM-1 faca
      Para j <- 1 Ate TAM-i faca
         Se (v[j] > v[j+1]) Entao
            temp <- v[j]
            v[j] <- v[j+1]
            v[j+1] <- temp
         FimSe
      FimPara
   FimPara
FimProcedimento

funcao buscar(val: Inteiro): Inteiro
Var
   ini, fim, meio: Inteiro
Inicio
   ini <- 1
   fim <- TAM

   Enquanto (ini <= fim) faca
      meio <- (ini + fim) div 2

      Se (v[meio] = val) Entao
         buscar <- meio
         pare
      Senao
         Se (val < v[meio]) Entao
            fim <- meio - 1
         Senao
            ini <- meio + 1
         FimSe
      FimSe
   FimEnquanto

   buscar <- -1
FimFuncao

Inicio
   Escreval("Digite 10 números:")
   Para i <- 1 Ate TAM faca
      Leia(v[i])
   FimPara

   ordenado <- Falso
   Repita
      Escreval("")
      Escreval("=== MENU ===")
      Escreval("1 - Ordenar vetor")
      Escreval("2 - Buscar valor")
      Escreval("3 - Exibir vetor")
      Escreval("4 - Sair")
      Escreva("Opção: ")
      Leia(opcao)

      Escolha (opcao)
      Caso 1
         ordenar()
         ordenado <- Verdadeiro
         Escreval("Vetor ordenado!")
      Caso 2
         Se (ordenado) Entao
            Escreva("Valor a buscar: ")
            Leia(valor)
            posi <- buscar(valor)
            Se (posi <> -1) Entao
               Escreval("Encontrado na posição ", posi)
            Senao
               Escreval("Não encontrado")
            FimSe
         Senao
            Escreval("Erro: Ordene o vetor primeiro (Opção 1)!")
         FimSe
      Caso 3
         Escreva("Vetor: ")
         Para i <- 1 Ate TAM faca
            Escreva(v[i], " ")
         FimPara
         Escreval("")
      FimEscolha
   Ate (opcao = 4)
FimAlgoritmo