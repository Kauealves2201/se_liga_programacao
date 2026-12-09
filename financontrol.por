programa
{
    funcao inicio()
    {
        escreva("FINANCONTROL\n")
        escreva("Gerenciador de Financas Pessoais\n")
    }
}

cadeia descricao[100]
real valor[100]
inteiro categoria[100]
inteiro tipo[100]

inteiro quantidade = 0

funcao vazio carregarDados()
{
    descricao[0] = "Salario"
    valor[0] = 2000
    categoria[0] = 5
    tipo[0] = 1

    descricao[1] = "Alimentacao"
    valor[1] = 250
    categoria[1] = 1
    tipo[1] = 2

    descricao[2] = "Transporte"
    valor[2] = 100
    categoria[2] = 2
    tipo[2] = 2

    descricao[3] = "Trabalho extra"
    valor[3] = 500
    categoria[3] = 6
    tipo[3] = 1

    descricao[4] = "Cinema"
    valor[4] = 50
    categoria[4] = 3
    tipo[4] = 2

    quantidade = 5
}


funcao cadeia obterCategoria(inteiro codigo)
{
    escolha (codigo)
    {
        caso 1:
            retorne "Alimentacao"
        caso 2:
            retorne "Transporte"
        caso 3:
            retorne "Lazer"
        caso 4:
            retorne "Moradia"
        caso 5:
            retorne "Educacao"
        caso 6:
            retorne "Outros"
    }

    retorne "Indefinida"
}



 
