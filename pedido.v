
@[heap]
struct Produto {
	nome string
	preco f32
	mut:
		estoque int
}

@[heap]
struct Item {
mut:
	produto &Produto
	quantidade int
}

fn (i Item) total() f32 {
	return i.quantidade * i.produto.preco
}

@[heap]
struct Pedido {
	mut:
	itens []&Item
	index map[st]
}

fn (mut p Pedido) add(mut item Item) &Pedido {
	p.itens << item
	item.produto.estoque -= item.quantidade
	return p
}

fn (i Item) printt() {
	println("🛒 ${i.quantidade} ${i.produto.nome}  ${i.total()} ${i.produto.estoque}")
}
fn (p Pedido) printt() {
	for item in p.itens {
		item.printt()
	}
}

fn main() {
	mut abacaxi := Produto {
		nome: "Abacaxi"
		preco: 3.0
		estoque: 99
	}
	mut abacate := Produto {
		nome: "Abacate"
		preco: 6.0
		estoque: 88
	}
	mut berinjela := Produto {
		nome: "Berinjela"
		preco: 4.0
		estoque: 89
	}

	mut pedido := Pedido {
		itens: []
	}

	mut item1 := Item{produto: &abacate, quantidade: 1}
	pedido.add(mut item1)
	pedido.add(mut item1)

	mut item2 := Item{produto: &berinjela, quantidade: 1}
	pedido.add(mut item2)

	mut item3 := Item{produto: &abacaxi, quantidade: 2}
	pedido.add(mut item3)


	pedido.printt()
}