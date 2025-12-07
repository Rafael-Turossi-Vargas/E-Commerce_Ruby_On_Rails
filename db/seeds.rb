puts "Limpando banco..."
OrderItem.delete_all
Order.delete_all
Product.delete_all
Category.delete_all
Customer.delete_all

puts "Criando categorias..."
categories = Category.create!([
  { name: "Eletrônicos" },
  { name: "Roupas" },
  { name: "Acessórios" },
  { name: "Esportes" },
  { name: "Casa & Cozinha" }
])

puts "Criando produtos..."
products = Product.create!([
  { name: "Fone Bluetooth", price_cents: 15000, category: categories[0] },
  { name: "TV 50 Polegadas", price_cents: 250000, category: categories[0] },
  { name: "Teclado Mecânico", price_cents: 30000, category: categories[0] },
  { name: "Camiseta Básica", price_cents: 5000, category: categories[1] },
  { name: "Moletom Hoodie", price_cents: 12000, category: categories[1] },
  { name: "Jaqueta Corta-Vento", price_cents: 20000, category: categories[1] },
  { name: "Relógio Esportivo", price_cents: 18000, category: categories[2] },
  { name: "Óculos de Sol", price_cents: 8000, category: categories[2] },
  { name: "Carteira Couro", price_cents: 6000, category: categories[2] },
  { name: "Bola de Futebol", price_cents: 7000, category: categories[3] },
  { name: "Halter 10kg", price_cents: 9000, category: categories[3] },
  { name: "Kit Yoga", price_cents: 11000, category: categories[3] },
  { name: "Liquidificador", price_cents: 15000, category: categories[4] },
  { name: "Conjunto de Panelas", price_cents: 23000, category: categories[4] },
  { name: "Aspirador de Pó", price_cents: 35000, category: categories[4] },
  { name: "Mouse Gamer", price_cents: 7000, category: categories[0] },
  { name: "Controle Xbox", price_cents: 25000, category: categories[0] },
  { name: "Calça Jeans", price_cents: 10000, category: categories[1] },
  { name: "Boné Aba Reta", price_cents: 4000, category: categories[2] },
  { name: "Garrafa Térmica", price_cents: 5000, category: categories[3] }
])

puts "Criando clientes..."
customers = Customer.create!([
  { name: "Rafael Silva", email: "rafael@example.com" },
  { name: "Mariana Rocha", email: "mariana@example.com" },
  { name: "Carlos Lima", email: "carlos@example.com" }
])

puts "Criando pedidos..."
5.times do
  customer = customers.sample
  order = Order.create!(customer: customer, status: "created")

  # adicionando entre 2 e 4 itens por pedido
  rand(2..4).times do
    product = products.sample
    OrderItem.create!(
      order: order,
      product: product,
      quantity: rand(1..3),
      unit_price_cents: product.price_cents
    )
  end

  order.update_total! if order.respond_to?(:update_total!)
end

puts "Seeds criados com sucesso!"
