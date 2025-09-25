import os
import strconv
import arrays

fn read_f32(msg string) f32 {
    for {
        input := os.input(msg).trim_space()
        if val := strconv.atof64(input) {
            return f32(val)
        } else {
            println('❌ Valor inválido, tente novamente.\n')
            return 0.0
        }
    }
}

fn read_int(msg string) int {
    for {
        input := os.input(msg).trim_space()
        if val := strconv.atoi(input) {
            return val
        } else {
            println('❌ Valor inválido, tente novamente.\n')
            return 0
        }
    }
}

fn read_string_default(prompt string, default string) string {
    print('$prompt [$default]: ')
    input := os.input('').trim_space()
    if input == '' {
        return default
    }
    return input
}

fn read_int_default(prompt string, default int) int {
    print('$prompt [$default]: ')
    input := os.input('').trim_space()
    if input == '' {
        return default
    }
    return input.int()
}

fn read_f32_default(prompt string, default f32) f32 {
    print('$prompt [$default]: ')
    input := os.input('').trim_space()
    if input == '' {
        return default
    }
    return input.f32()
}

struct Planilha {
    mut:
        matricula int
        nome string
        valor [] f32
}
fn calcular_media_mensal(planilha []Planilha, mes int) f32 {
    mut soma := f32(0.0)
        for morador in planilha {
            soma += morador.valor[mes]
        }
    return soma / planilha.len
}
fn calcular_pago_morador(planilha Planilha) f32 {
    return arrays.fold[f32, f32](planilha.valor, 0.0, fn(r f32, v f32) f32  { return r + v })
}

const meses = [
    'JAN', 'FEV', 'MAR', 'ABR', 'MAI', 'JUN',
    'JUL', 'AGO', 'SET', 'OUT', 'NOV', 'DEZ',
]

fn mes(i int) string {
    return  (meses[i] or { '' }) + '  '
}
fn preencher_valores(mut planilha Planilha  ) int {

    proximo_id := planilha.valor.len
    for i in 0 .. proximo_id {
        if planilha.valor[i] > 0 {
            old := planilha.valor[i];
            valor := read_f32_default(mes(i), old)
            if valor != old {
                planilha.valor[i] = valor
            }
        } else {
            valor := read_f32(mes(i), )
            if valor == 0 {
                return 0
            } else {
                planilha.valor[i] = valor
            }
        }
    }

    for i in proximo_id .. 12 {

        valor := read_f32(mes(i), )
        if valor == 0 {
            break
        } else {
            planilha.valor << valor
            continue
        }

    }
    return 1
}
fn alterar(mut planilha []Planilha, matricula int) int  {
    println('\n--- Planilha ---')
    if matricula == 0 {
        for mut current in planilha {
            continuar := alterar_current(mut current)
            if continuar == 1 {
                continue
            } else {
                break
            }
        }
    } else {
        mut current := planilha[matricula]
        return alterar_current(mut current)
    }
    return 1
}

fn alterar_current(mut current Planilha) int  {
    nome := read_string_default('nome ', current.nome)
    current.nome = nome

    return preencher_valores(mut current)
}
fn cadastrar(mut planilha []Planilha, matricula int) int {
    println('\n--- Cadastro de Morador ---')

    nome := read_string_default('nome ', 'Morador ${matricula + 1}')

    mut morador := Planilha{
        matricula: matricula + 1
        nome: nome
        valor: []
    }
    preencher_valores(mut morador)

    planilha << morador
    println('✅ Morador incluido!\n')
    return matricula +1
}

fn imprimir(moradores []Planilha) {
    for morador in moradores {
        println('${morador.matricula} | ${morador.nome} | ${morador.valor}')
    }
}

fn menu() int {
    println('(1) Inserir')
    println('(2) Preencher')
    println('(3) Imprimir')
    println('(9) Sair')
    return read_int('\nModo: ')
}

fn main() {
    mut planilha := []Planilha {}
    mut matricula := 0;
        for {
            opcao := menu()

            if opcao == 1 {
                matricula = cadastrar(mut planilha, matricula)
            } else if opcao == 2 {
                id := read_int('\nMatricula: ')
                if id <= 0 {
                    continue
                }
                for i in id-1..matricula {
                    continuar := alterar(mut planilha, i)
                    if continuar == 1 {
                        continue
                    } else {
                        break
                    }
                }
            } else if opcao == 3 {
                imprimir(planilha)
            } else if opcao == 9 {
                println('Encerrando programa...')
                break
            } else {
                println('❌ Opção inválida, tente novamente.\n')
            }
        }
    }
