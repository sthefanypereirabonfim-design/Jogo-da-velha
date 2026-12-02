algoritmo "Jogo_da_Velha_Duplo"

var
tabuleiro: vetor[1..9,1..9] de caractere
resultado: vetor[1..3,1..3] de inteiro

jogador, vencedor: caractere
lt, ct, lc, cc: inteiro
i, j: inteiro
lin, col: inteiro
contador: inteiro

jogadaValida: logico
venceuMini: logico
venceuPrincipal: logico
todosEncerrados: logico
fimJogo: logico

inicio

// INICIALIZAR TABULEIROS

para i de 1 ate 9 faca
para j de 1 ate 9 faca
tabuleiro[i,j] <- " "
fimpara
fimpara

para i de 1 ate 3 faca
para j de 1 ate 3 faca
resultado[i,j] <- 0
fimpara
fimpara

jogador <- "X"
fimJogo <- falso
venceuPrincipal <- falso

escreval("================================")
escreval(" JOGO DA VELHA DUPLO")
escreval("================================")
escreval("Jogador 1: X")
escreval("Jogador 2: O")

// INICIO DO JOGO

enquanto fimJogo = falso faca

// MOSTRAR TABULEIRO

escreval("")
escreval("============= TABULEIRO =============")
escreval("")
escreval(" JOGO 1 || JOGO 2 || JOGO 3")

para i de 1 ate 9 faca

se i = 4 entao
escreval("")
escreval(" JOGO 4 || JOGO 5 || JOGO 6")
fimse

se i = 7 entao
escreval("")
escreval(" JOGO 7 || JOGO 8 || JOGO 9")
fimse

para j de 1 ate 9 faca

se tabuleiro[i,j] = " " entao
escreva("[ ]")
senao
escreva("[",tabuleiro[i,j],"]")
fimse

se (j = 3) ou (j = 6) entao
escreva(" || ")
senao
escreva(" ")
fimse

fimpara

escreval("")

se (i = 3) ou (i = 6) entao
escreval("---------------------------------------------")
fimse

fimpara

escreval("")
escreval("LEGENDA: [ ] VAZIO | [X] JOGADOR X | [O] JOGADOR O")

// MOSTRAR RESULTADO DOS JOGOS

escreval("")
escreval("RESULTADO DOS JOGOS:")

para i de 1 ate 3 faca
para j de 1 ate 3 faca

escreva("[",i,",",j,"] ")

se resultado[i,j] = 0 entao
escreva("Em andamento ")
senao
se resultado[i,j] = 1 entao
escreva("Vencedor X ")
senao
se resultado[i,j] = 2 entao
escreva("Vencedor O ")
senao
escreva("Empate ")
fimse
fimse
fimse

fimpara
escreval("")
fimpara

// VEZ DO JOGADOR

escreval("")
escreval("VEZ DO JOGADOR: ",jogador)

jogadaValida <- falso

enquanto jogadaValida = falso faca

escreval("")
escreval("ESCOLHA UM DOS 9 JOGOS")

escreva("Linha do tabuleiro (1 a 3): ")
leia(lt)

escreva("Coluna do tabuleiro (1 a 3): ")
leia(ct)

se (lt < 1) ou (lt > 3) ou (ct < 1) ou (ct > 3) entao

escreval("Posicao invalida!")

senao

se resultado[lt,ct] <> 0 entao

escreval("Este jogo ja foi encerrado!")

senao

escreval("")
escreval("JOGO ESCOLHIDO: ",lt,",",ct)

escreva("Linha da casa (1 a 3): ")
leia(lc)

escreva("Coluna da casa (1 a 3): ")
leia(cc)

se (lc < 1) ou (lc > 3) ou (cc < 1) ou (cc > 3) entao

escreval("Casa invalida!")

senao

lin <- ((lt - 1) * 3) + lc
col <- ((ct - 1) * 3) + cc

se tabuleiro[lin,col] <> " " entao

escreval("Casa ocupada!")

senao

jogadaValida <- verdadeiro

fimse

fimse

fimse

fimse

fimenquanto

// MARCAR JOGADA

tabuleiro[lin,col] <- jogador

// VERIFICAR VITORIA DO JOGO MENOR

venceuMini <- falso

// LINHAS

para i de 1 ate 3 faca

lin <- ((lt - 1) * 3) + i
col <- (ct - 1) * 3

se (tabuleiro[lin,col + 1] = jogador) e
(tabuleiro[lin,col + 2] = jogador) e
(tabuleiro[lin,col + 3] = jogador) entao

venceuMini <- verdadeiro

fimse

fimpara

// COLUNAS

para j de 1 ate 3 faca

lin <- (lt - 1) * 3
col <- ((ct - 1) * 3) + j

se (tabuleiro[lin + 1,col] = jogador) e
(tabuleiro[lin + 2,col] = jogador) e
(tabuleiro[lin + 3,col] = jogador) entao

venceuMini <- verdadeiro

fimse

fimpara

// DIAGONAL PRINCIPAL

lin <- (lt - 1) * 3
col <- (ct - 1) * 3

se (tabuleiro[lin + 1,col + 1] = jogador) e
(tabuleiro[lin + 2,col + 2] = jogador) e
(tabuleiro[lin + 3,col + 3] = jogador) entao

venceuMini <- verdadeiro

fimse

// DIAGONAL SECUNDARIA

se (tabuleiro[lin + 1,col + 3] = jogador) e
(tabuleiro[lin + 2,col + 2] = jogador) e
(tabuleiro[lin + 3,col + 1] = jogador) entao

venceuMini <- verdadeiro

fimse

// REGISTRAR VITORIA DO JOGO MENOR

se venceuMini = verdadeiro entao

se jogador = "X" entao
resultado[lt,ct] <- 1
senao
resultado[lt,ct] <- 2
fimse

escreval("")
escreval("JOGADOR ",jogador," CONQUISTOU O JOGO!")

senao

// VERIFICAR EMPATE

contador <- 0

para i de 1 ate 3 faca
para j de 1 ate 3 faca

lin <- ((lt - 1) * 3) + i
col <- ((ct - 1) * 3) + j

se tabuleiro[lin,col] <> " " entao
contador <- contador + 1
fimse

fimpara
fimpara

se contador = 9 entao

resultado[lt,ct] <- 3
escreval("JOGO MENOR TERMINOU EMPATADO!")

fimse

fimse

// VERIFICAR VITORIA PRINCIPAL

venceuPrincipal <- falso

// LINHAS

para i de 1 ate 3 faca

se (resultado[i,1] <> 0) e
(resultado[i,1] <> 3) e
(resultado[i,1] = resultado[i,2]) e
(resultado[i,2] = resultado[i,3]) entao

venceuPrincipal <- verdadeiro

fimse

fimpara

// COLUNAS

para j de 1 ate 3 faca

se (resultado[1,j] <> 0) e
(resultado[1,j] <> 3) e
(resultado[1,j] = resultado[2,j]) e
(resultado[2,j] = resultado[3,j]) entao

venceuPrincipal <- verdadeiro

fimse

fimpara

// DIAGONAL PRINCIPAL

se (resultado[1,1] <> 0) e
(resultado[1,1] <> 3) e
(resultado[1,1] = resultado[2,2]) e
(resultado[2,2] = resultado[3,3]) entao

venceuPrincipal <- verdadeiro

fimse

// DIAGONAL SECUNDARIA

se (resultado[1,3] <> 0) e
(resultado[1,3] <> 3) e
(resultado[1,3] = resultado[2,2]) e
(resultado[2,2] = resultado[3,1]) entao

venceuPrincipal <- verdadeiro

fimse

// VERIFICAR SE TODOS OS JOGOS TERMINARAM

todosEncerrados <- verdadeiro

para i de 1 ate 3 faca
para j de 1 ate 3 faca

se resultado[i,j] = 0 entao
todosEncerrados <- falso
fimse

fimpara
fimpara

// FINALIZAR PARTIDA

se venceuPrincipal = verdadeiro entao

fimJogo <- verdadeiro
vencedor <- jogador

senao

se todosEncerrados = verdadeiro entao
fimJogo <- verdadeiro
fimse

fimse

// ALTERNAR JOGADORES

se fimJogo = falso entao

se jogador = "X" entao
jogador <- "O"
senao
jogador <- "X"
fimse

fimse

fimenquanto

// RESULTADO FINAL

escreval("")
escreval("================================")
escreval(" FIM DE JOGO")
escreval("================================")

se venceuPrincipal = verdadeiro entao

escreval("JOGADOR ",vencedor," VENCEU!")
escreval("CONQUISTOU 3 JOGOS EM SEQUENCIA!")

senao

escreval("A PARTIDA TERMINOU EM EMPATE!")

fimse

escreval("")
escreval("OBRIGADO POR JOGAR!")

fimalgoritmo
