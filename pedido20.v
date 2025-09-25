import os
import strconv

@[heap]
struct Produto {
	mut:
		nome string
		preco f32
		estoque int
}

@[heap]
struct Item {
mut:
	produto &Produto
	quantidade int = 1
}

fn (i Item) total() f32 {
	return i.quantidade * i.produto.preco
}

@[heap]
struct Pedido {
	mut:
	itens []&Item
	index map[string] &Item
}

fn input_f64(msg string) f64 {
	for {
		input := os.input(msg).trim_space()
		if val := strconv.atof64(input) {
			return val
		} else {
			println('        ❌ Valor inválido, tente novamente.\n')
			return 0.0
		}
	}
}

fn clear() {
	print('\x1b[2J\x1b[H')
	println('')
	println('          💼  SISTEMA GERENCIAL')
	println('        ~~~~~~~~~~~~~~~~~~~~~~~~\n')
}

fn pause() {
	_ := os.input('Pressione uma tecla')
}

fn input_int(msg string) int {
	for {
		input := os.input(msg).trim_space()
		if val := strconv.atoi(input) {
			return val
		} else {
			println('        ❌ Valor inválido, tente novamente.\n')
			return 0
		}
	}
}
fn input_string_default(prompt string, default string) string {
	print('        $prompt [$default]: ')
	input := os.input('').trim_space()
	if input == '' {
		return default
	}
	return input
}

// Input para int
fn input_int_default(prompt string, default int) int {
	print('        $prompt [$default]: ')
	input := os.input('').trim_space()
	if input == '' {
		return default
	}
	return input.int()
}

// Input para f32
fn input_f32_default(prompt string, default f32) f32 {
	print('        $prompt [$default]: ')
	input := os.input('').trim_space()
	if input == '' {
		return default
	}
	return input.f32()
}

fn (mut p Pedido) add(mut item Item) &Pedido {
	if mut existing := p.index[item.produto.nome] {
		existing.quantidade += item.quantidade
		item.produto.estoque -= item.quantidade
	} else {
		p.itens << item
		p.index[item.produto.nome] = item
		item.produto.estoque -= item.quantidade
	}
	return p
}

fn (i Item) printt() {
	println("🛒   ${i.quantidade:3} ${i.produto.nome:-10} ${i.total():.2f} ${i.produto.estoque}")
}
fn (p Pedido) printt() {
	for item in p.itens {
		item.printt()
	}
}

fn (p Produto) printt(id int) {
	println("🔵 ${id+1:3} ${p.nome:-10} ${p.estoque:6} ${p.preco:6.2f} R$")
}

struct App {
mut:
	pedido Pedido
	produtos []&Produto
	cursor_produto int //default 0
	index map[int] &Produto
}

fn (mut app App) editar_produto(codigo int) {
	if codigo == 0 {
		app.printt()
		return
	}

	id := codigo - 1
	mut produto := app.index[id] or {return}

	println('        \n Cadastro de Produto [ Editar ] -----------------------------')
	nome := input_string_default('    nome ', produto.nome)
	estoque := input_int_default('    estoque ', produto.estoque)
	preco := input_f32_default('    preço ', produto.preco)

	produto.nome = nome
	produto.estoque = estoque
	produto.preco = preco

	println('
	------------------------------------------------------
	✅ Produto alterado com sucesso!\n')
}

fn (mut app App) cadastrar_produto() {
	println('\n Cadastro de Produto  [ Novo ] ---------------------------------')

	nome := input_string_default('    nome ', 'Produto ${app.cursor_produto + 1}')

	estoque := input_int_default('    estoque ', 999)

	preco := input_f32_default('    preço ', 9.0)

	produto := Produto{
		nome: nome
		preco: preco,
		estoque: estoque
	}
	app.index[app.cursor_produto] = &produto
	app.produtos << &produto
	app.cursor_produto += 1

	println('
	------------------------------------------------------
	✅ Produto inserido com sucesso!\n')
}

fn (mut app App) atualizar_estoque(codigo int) {
	if codigo == 0 {
		app.printt()
		return
	}
	id := codigo - 1
	produto := app.index[id] or {return}
	produto.printt(id)
	estoque := produto.estoque
	app.index[id].estoque = input_int_default('    estoque ', estoque)
}

fn (mut app App) inserir_item(mut item Item) {
	app.pedido.add(mut item)
}

fn (mut app App) localizar_item() !&Item {
	codigo := input_int("    informe o codigo \n")
	id := codigo - 1
	produto := app.index[id] or {return error("Nao encontrado")}
	quantidade := input_int_default("quantidade  ", 1)

	item := Item{
		produto: produto
		quantidade: quantidade
	}

	item.printt()

	pause()
	return &item
}

fn (app App) printt() {
	for i, produto in app.produtos {
		produto.printt(i)
	}
}

fn menu() int {
	println('  (1) Novo')
	println('  (2) Produtos')
	println('  (3) Estoque')
	println('  (4) Pedido')
	println('  (9) Sair')
	return input_int('\nModo: ')
}

fn main() {
	mut app := App{
		pedido: Pedido {
			itens: []&Item{}
		}
		produtos: []&Produto{}
	}

	for {
		clear()
		opcao := menu()

		if opcao == 1 {
			println(" (1) Novo")
			app.cadastrar_produto()
			app.printt()
			pause()
		} else if opcao == 2 {
			println(" (2) Produtos")
			app.printt()
			if app.cursor_produto == 0 {
				app.cadastrar_produto()
				app.printt()
				continue
			}
			app.editar_produto(
				input_int("    Informe o codigo ")
			)
			pause()
		} else  if opcao == 3 {
			println(" (3) Estoque")
			app.printt()
			app.atualizar_estoque(
				input_int("    Informe o codigo ")
			)
			pause()
		} else if opcao == 4 {
			println(" (4) Pedido")
			mut item := app.localizar_item() or {
				println("❌ Erro: $err")
				return
			}
			app.inserir_item(mut item)
		} else if opcao == 9 {

			println(" (5) Sair")
			println('Encerrando programa...')
			break
		} else {
			println('    ❌ Opção inválida, tente novamente.\n')
		}

		app.pedido.printt()
	}

	// mut abacaxi := Produto {
	// 	nome: "Abacaxi"
	// 	preco: 3.0
	// 	estoque: 99
	// }
	// mut abacate := Produto {
	// 	nome: "Abacate"
	// 	preco: 6.0
	// 	estoque: 88
	// }
	// mut berinjela := Produto {
	// 	nome: "Berinjela"
	// 	preco: 4.0
	// 	estoque: 89
	// }
	//
	//
	// mut item1 := Item{produto: &abacate, quantidade: 1}
	// pedido.add(mut item1)
	// pedido.add(mut item1)
	//
	// mut item2 := Item{produto: &berinjela, quantidade: 1}
	// pedido.add(mut item2)
	//
	// mut item3 := Item{produto: &abacaxi, quantidade: 2}
	// pedido.add(mut item3)



}