
programa
{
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

    funcao vazio cadastrar(inteiro tipoMovimento)
    {
        inteiro cat

        se (quantidade < 100)
        {
            escreva("\nDescricao: ")
            leia(descricao[quantidade])

            escreva("Valor: R$ ")
            leia(valor[quantidade])

            enquanto (valor[quantidade] <= 0)
            {
                escreva("Valor invalido. Digite novamente: ")
                leia(valor[quantidade])
            }

            escreva("\n1-Alimentacao")
            escreva("\n2-Transporte")
            escreva("\n3-Lazer")
            escreva("\n4-Moradia")
            escreva("\n5-Educacao")
            escreva("\n6-Outros")
            escreva("\nCategoria: ")
            leia(cat)

            enquanto (cat < 1 ou cat > 6)
            {
                escreva("Categoria invalida: ")
                leia(cat)
            }

            categoria[quantidade] = cat
            tipo[quantidade] = tipoMovimento

            quantidade++

            escreva("\nCadastro realizado!\n")
        }
        senao
        {
            escreva("\nLimite de registros atingido!\n")
        }
    }

    funcao real calcularTotal(inteiro tipoBusca)
    {
        real total = 0
        inteiro i

        para (i = 0; i < quantidade; i++)
        {
            se (tipo[i] == tipoBusca)
            {
                total = total + valor[i]
            }
        }

        retorne total
    }

    funcao real calcularSaldo()
    {
        retorne calcularTotal(1) - calcularTotal(2)
    }

    funcao vazio listar()
    {
        inteiro i

        para (i = 0; i < quantidade; i++)
        {
            escreva("\nDescricao: ", descricao[i])
            escreva("\nCategoria: ", obterCategoria(categoria[i]))
            escreva("\nValor: R$ ", valor[i])

            se (tipo[i] == 1)
            {
                escreva("\nTipo: Receita\n")
            }
            senao
            {
                escreva("\nTipo: Despesa\n")
            }
        }
    }

    funcao vazio consultar()
    {
        inteiro cat
        inteiro i
        inteiro encontrados = 0

        escreva("\nDigite a categoria de 1 a 6: ")
        leia(cat)

        se (cat >= 1 e cat <= 6)
        {
            para (i = 0; i < quantidade; i++)
            {
                se (categoria[i] == cat)
                {
                    escreva("\n", descricao[i])
                    escreva(" - R$ ", valor[i])
                    encontrados++
                }
            }

            se (encontrados == 0)
            {
                escreva("\nNenhum registro encontrado.")
            }
        }
        senao
        {
            escreva("\nCategoria invalida!")
        }
    }

    funcao vazio relatorio()
    {
        escreva("\n===== RELATORIO FINANCEIRO =====")

        escreva("\nReceitas: R$ ", calcularTotal(1))
        escreva("\nDespesas: R$ ", calcularTotal(2))
        escreva("\nSaldo: R$ ", calcularSaldo())

        se (calcularSaldo() > 0)
        {
            escreva("\nSituacao: Saldo positivo!")
        }
        senao se (calcularSaldo() < 0)
        {
            escreva("\nSituacao: Saldo negativo!")
        }
        senao
        {
            escreva("\nSituacao: Saldo zerado!")
        }

        escreva("\nTotal de movimentacoes: ", quantidade)
        escreva("\n================================")
    }

    funcao inicio()
  {
        inteiro opcao = 0

        carregarDados()

        enquanto (opcao != 9)
        {
            escreva("\n===== FINANCONTROL =====")
            escreva("\n1 - Cadastrar receita")
            escreva("\n2 - Cadastrar despesa")
            escreva("\n3 - Listar movimentacoes")
            escreva("\n4 - Consultar categoria")
            escreva("\n5 - Ver receitas")
            escreva("\n6 - Ver despesas")
            escreva("\n7 - Ver saldo")
            escreva("\n8 - Relatorio")
            escreva("\n9 - Sair")

            escreva("\nEscolha: ")
            leia(opcao)

            escolha (opcao)
             {
                caso 1:
                    cadastrar(1)
                    pare

                caso 2:
                    cadastrar(2)
                    pare

                caso 3:
                    listar()
                    pare

                caso 4:
                    consultar()
                    pare

                caso 5:
                    escreva("\nTotal de receitas: R$ ", calcularTotal(1))
                    pare

                caso 6:
                    escreva("\nTotal de despesas: R$ ", calcularTotal(2))
                    pare

                caso 7:
                    escreva("\nSaldo atual: R$ ", calcularSaldo())
                    pare

                caso 8:
                    relatorio()
                    pare

                caso 9:
                    escreva("\nSaindo...")
                    pare

                caso contrario:
                    escreva("\nOpcao em desenvolvimento.")
       }
      }
    }
}





 
