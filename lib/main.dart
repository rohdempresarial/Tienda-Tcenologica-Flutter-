import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Clase de modelo para un Producto
class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tienda Tech',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TechStoreHomePage(title: 'Tienda de Tecnología 💻'),
    );
  }
}

// Clase principal de la tienda (StatefulWidget para manejar el carrito)
class TechStoreHomePage extends StatefulWidget {
  const TechStoreHomePage({super.key, required this.title});

  final String title;

  @override
  State<TechStoreHomePage> createState() => _TechStoreHomePageState();
}

class _TechStoreHomePageState extends State<TechStoreHomePage> {
  // Lista de productos disponibles
  final List<Product> _products = const [
    Product(
      id: 1,
      name: 'Laptop Ultradelgada X1',
      description: 'Potente y ligera, ideal para profesionales.',
      price: 1250.00,
      imageUrl: 'laptop.png', // Usa un icono o imagen real en tu proyecto
    ),
    Product(
      id: 2,
      name: 'Auriculares Inalámbricos Pro',
      description: 'Cancelación de ruido premium y batería de larga duración.',
      price: 199.99,
      imageUrl: 'headphones.png',
    ),
    Product(
      id: 3,
      name: 'Smartwatch Serie 7',
      description: 'Monitor de salud avanzado y notificaciones inteligentes.',
      price: 349.00,
      imageUrl: 'watch.png',
    ),
    Product(
      id: 4,
      name: 'Cámara Mirrorless 4K',
      description: 'Captura videos e imágenes con calidad profesional.',
      price: 899.50,
      imageUrl: 'camera.png',
    ),
  ];

  // Carrito de compras: un mapa que asocia Product con la cantidad
  final Map<Product, int> _cart = {};

  // Función para agregar un producto al carrito
  void _addToCart(Product product) {
    setState(() {
      _cart.update(
        product,
        (quantity) => quantity + 1,
        ifAbsent: () => 1,
      );
    });
    // Muestra una notificación temporal
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} añadido al carrito.'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  // Función para abrir la vista del carrito
  void _openCart() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CartScreen(cart: _cart),
      ),
    );
  }

  // Calcula el número total de artículos en el carrito para el badge
  int get _cartItemCount {
    return _cart.values.fold(0, (sum, count) => sum + count);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          // Icono del carrito con un badge de conteo
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: _openCart,
              ),
              if (_cartItemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '$_cartItemCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        // Define cómo se disponen los elementos en la cuadrícula
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 columnas
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.75, // Relación de aspecto para hacer las tarjetas más altas
        ),
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          return ProductCard(
            product: product,
            onAddToCart: _addToCart,
          );
        },
      ),
    );
  }
}

// Widget de la tarjeta de producto
class ProductCard extends StatelessWidget {
  final Product product;
  final Function(Product) onAddToCart;

  const ProductCard({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icono del producto (sustituye por Image.network si tienes URLs reales)
            Center(
              child: Icon(
                // Simulación de icono basado en el nombre
                product.name.toLowerCase().contains('laptop') ? Icons.laptop_mac :
                product.name.toLowerCase().contains('auriculares') ? Icons.headset :
                product.name.toLowerCase().contains('smartwatch') ? Icons.watch :
                Icons.camera_alt,
                size: 60,
                color: Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(height: 8),
            // Nombre del producto
            Text(
              product.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            // Descripción (opcional, breve)
            Expanded(
              child: Text(
                product.description,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 8),
            // Precio
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 18,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            const SizedBox(height: 8),
            // Botón de añadir al carrito
            Center(
              child: ElevatedButton.icon(
                onPressed: () => onAddToCart(product),
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Añadir'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 36),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Pantalla del Carrito de Compras
class CartScreen extends StatelessWidget {
  final Map<Product, int> cart;

  const CartScreen({super.key, required this.cart});

  double get _totalPrice {
    return cart.entries.fold(0.0, (sum, entry) => sum + (entry.key.price * entry.value));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Carrito 🛒'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: cart.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.remove_shopping_cart, size: 80, color: Colors.grey),
                  SizedBox(height: 10),
                  Text(
                    'Tu carrito está vacío.',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                // Lista de artículos en el carrito
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final entry = cart.entries.elementAt(index);
                      final product = entry.key;
                      final quantity = entry.value;

                      return ListTile(
                        leading: Icon(
                          product.name.toLowerCase().contains('laptop') ? Icons.laptop_mac :
                          product.name.toLowerCase().contains('auriculares') ? Icons.headset :
                          product.name.toLowerCase().contains('smartwatch') ? Icons.watch :
                          Icons.camera_alt,
                          color: Theme.of(context).primaryColor,
                        ),
                        title: Text(product.name),
                        subtitle: Text('Cantidad: $quantity'),
                        trailing: Text(
                          '\$${(product.price * quantity).toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      );
                    },
                  ),
                ),
                // Resumen del total y botón de pago
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, -3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total a Pagar:',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '\$${_totalPrice.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      ElevatedButton(
                        onPressed: () {
                          // Lógica de pago (puedes añadir un diálogo o navegación a la pantalla de pago)
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('¡Compra Finalizada!'),
                              content: Text('Simulación: El total de \$${_totalPrice.toStringAsFixed(2)} ha sido procesado.'),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).popUntil((route) => route.isFirst); // Vuelve a la pantalla principal
                                  },
                                  child: const Text('Aceptar'),
                                ),
                              ],
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Proceder al Pago',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}