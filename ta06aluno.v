import os
import strconv

// Entrada segura
fn input_f64(msg string) f64 {
    for {
        input := os.input(msg).trim_space()
        if val := strconv.atof64(input) {
            return val
        } else {
            println('❌ Valor inválido, tente novamente.\n')
            return 0.0
        }
    }
}

fn input_int(msg string) int {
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
fn input_string_default(prompt string, default string) string {
    print('$prompt [$default]: ')
    input := os.input('').trim_space()
    if input == '' {
        return default
    }
    return input
}

// Input para int
fn input_int_default(prompt string, default int) int {
    print('$prompt [$default]: ')
    input := os.input('').trim_space()
    if input == '' {
        return default
    }
    return input.int()
}

// Input para f32
fn input_f32_default(prompt string, default f32) f32 {
    print('$prompt [$default]: ')
    input := os.input('').trim_space()
    if input == '' {
        return default
    }
    return input.f32()
}

struct Aluno {
    mut:
        matricula int
        nome string
        nota1 f32
        nota2 f32
        media f32
}

    fn calcular_media(nota1 f32, nota2 f32) f32 {
        return (nota1 + nota2) / 2.0
    }
fn cadastrar(mut alunos []Aluno, matricula int) int {
    println('\n--- Cadastro de Aluno ---')

    nome := input_string_default('nome ', 'Anônimo')

    //idade := input_int_default('idade ', 30)

    nota1 := input_f32_default('nota 1 ', 9.0)

    nota2 := input_f32_default('nota 2 ', 9.0)

    media := calcular_media(nota1, nota2)

    aluno := Aluno{
        matricula: matricula + 1
        nome: nome
        nota1: nota1
        nota2: nota2
        media: media
    }

    alunos << aluno
    println('✅ Aluno cadastrado com sucesso!\n')
    return matricula +1
}

fn imprimir(alunos []Aluno) {
    for aluno in alunos {
        println('$aluno.matricula | $aluno.nome | média: $aluno.media')
    }
}

fn menu() int {
    println('(1) Cadastrar Aluno')
    println('(2) Imprimir')
    println('(3) Sair')
    return input_int('\nModo: ')
}

fn main() {
    mut alunos := []Aluno {}
    mut matricula := 0;
        for {
            opcao := menu()

            if opcao == 1 {
                matricula = cadastrar(mut alunos, matricula)
            } else if opcao == 2 {
                imprimir(alunos)
            } else if opcao == 3 {
                println('Encerrando programa...')
                break
            } else {
                println('❌ Opção inválida, tente novamente.\n')
            }
        }
    }
