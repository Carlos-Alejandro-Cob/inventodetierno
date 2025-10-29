import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:badges/badges.dart' as badges;

import '../../models/category_model.dart';
import '../../models/product_model.dart';
import '../../providers/cart_provider.dart';
import '../atoms/product_card.dart';
import '../organisms/category_carousel.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});
  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  // Paleta de colores pastel, cálidos y suaves
  static const Color _backgroundColor = Color(0xFFFEFBF6);
  static const Color _appBarColor = Colors.white;
  static const Color _textColor = Color(0xFF7F5539);
  static const Color _accentColor = Color(0xFFB08968);

  static final List<Product> _allProducts = [
    Product(
      id: 'p1',
      title: 'Auriculares Pro',
      description: 'Cancelación de ruido, Bluetooth 5.3, 24h batería',
      price: 149.99,
      imageUrl: 'https://picsum.photos/id/21/800/450',
      category: 'Audio',
    ),
    Product(
      id: 'p2',
      title: 'Smartwatch Fit',
      description: 'Modo deporte, ritmo cardíaco, GPS integrado',
      price: 199.00,
      imageUrl: 'https://picsum.photos/id/28/800/450',
      category: 'Wearables',
    ),
    Product(
      id: 'p3',
      title: 'Cámara Compacta',
      description: '24MP, lente 35mm, Wi-Fi',
      price: 499.99,
      imageUrl: 'https://picsum.photos/id/250/800/450',
      category: 'Cámaras',
    ),
    Product(
      id: 'p4',
      title: 'Altavoz Portátil',
      description: 'Impermeable, 12h batería, sonido 360°',
      price: 89.50,
      imageUrl: 'https://picsum.photos/id/249/800/450',
      category: 'Audio',
    ),
    Product(
      id: 'p5',
      title: 'Zapatillas Runner',
      description: 'Amortiguación ligera, suela flexible',
      price: 79.99,
      imageUrl: 'https://picsum.photos/id/21/800/450',
      category: 'Moda',
    ),
    Product(
      id: 'p6',
      title: 'Mochila Urban',
      description: 'Resistente, múltiples compartimentos',
      price: 39.99,
      imageUrl: 'https://picsum.photos/id/1062/800/450',
      category: 'Accesorios',
    ),
    Product(
      id: 'p7',
      title: 'Reloj Smart',
      description: 'Monitor de actividad y notificaciones',
      price: 129.99,
      imageUrl: 'https://picsum.photos/id/102/800/450',
      category: 'Wearables',
    ),
    Product(
      id: 'p8',
      title: 'Tablet 10"',
      description: 'Pantalla Full HD, 64GB',
      price: 259.00,
      imageUrl: 'https://picsum.photos/id/1042/800/450',
      category: 'Computo',
    ),
    Product(
      id: 'p9',
      title: 'Teclado Mecánico',
      description: 'Switches táctiles, retroiluminado',
      price: 99.00,
      imageUrl: 'https://picsum.photos/id/97/800/450',
      category: 'Periféricos',
    ),
    Product(
      id: 'p10',
      title: 'Monitor 27"',
      description: 'QHD, 144Hz, panel IPS',
      price: 399.00,
      imageUrl: 'https://picsum.photos/id/30/800/450',
      category: 'Computo',
    ),
    Product(
      id: 'p11',
      title: 'Ratón Inalámbrico',
      description: 'Ergonómico, 2.4GHz',
      price: 39.00,
      imageUrl: 'https://picsum.photos/id/1050/800/450',
      category: 'Periféricos',
    ),
    Product(
      id: 'p12',
      title: 'Cargador Rápido',
      description: 'USB-C, 65W',
      price: 29.90,
      imageUrl: 'https://picsum.photos/id/1060/800/450',
      category: 'Accesorios',
    ),
    // Más artículos
    Product(
      id: 'p13',
      title: 'Auriculares Gaming',
      description: '7.1 Surround, micrófono desmontable',
      price: 69.90,
      imageUrl: 'https://picsum.photos/id/1068/800/450',
      category: 'Audio',
    ),
    Product(
      id: 'p14',
      title: 'Router Wi-Fi 6',
      description: 'MU-MIMO, 3000Mbps',
      price: 149.00,
      imageUrl: 'https://picsum.photos/id/1070/800/450',
      category: 'Redes',
    ),
    Product(
      id: 'p15',
      title: 'Silla Ergonómica',
      description: 'Soporte lumbar, malla transpirable',
      price: 199.00,
      imageUrl: 'https://picsum.photos/id/1069/800/450',
      category: 'Hogar',
    ),
    Product(
      id: 'p16',
      title: 'Cámara Acción',
      description: '4K, estabilización, resistente al agua',
      price: 229.00,
      imageUrl: 'https://picsum.photos/id/1059/800/450',
      category: 'Cámaras',
    ),
    Product(
      id: 'p17',
      title: 'Batería Portátil',
      description: '20000mAh, Power Delivery',
      price: 49.90,
      imageUrl: 'https://picsum.photos/id/1058/800/450',
      category: 'Accesorios',
    ),
    Product(
      id: 'p18',
      title: 'Smart TV 55"',
      description: '4K HDR, Dolby Vision',
      price: 699.00,
      imageUrl: 'https://picsum.photos/id/1057/800/450',
      category: 'TV',
    ),
    Product(
      id: 'p19',
      title: 'Auriculares In-ear',
      description: 'Ligero, buena aislación',
      price: 39.90,
      imageUrl: 'https://picsum.photos/id/1056/800/450',
      category: 'Audio',
    ),
    Product(
      id: 'p20',
      title: 'Hub USB-C',
      description: 'HDMI, USB 3.0, SD',
      price: 59.90,
      imageUrl: 'https://picsum.photos/id/1055/800/450',
      category: 'Accesorios',
    ),
  ];

  // Datos de ejemplo para las categorías con imágenes
  static final List<Category> _categories = [
    const Category(
      id: 'Audio',
      name: 'Audio',
      imageUrl: 'https://picsum.photos/id/21/200/200',
    ),
    const Category(
      id: 'Wearables',
      name: 'Wearables',
      imageUrl: 'https://picsum.photos/id/28/200/200',
    ),
    const Category(
      id: 'Cámaras',
      name: 'Cámaras',
      imageUrl: 'https://picsum.photos/id/250/200/200',
    ),
    const Category(
      id: 'Moda',
      name: 'Moda',
      imageUrl: 'https://picsum.photos/id/1062/200/200',
    ),
    const Category(
      id: 'Computo',
      name: 'Cómputo',
      imageUrl: 'https://picsum.photos/id/1042/200/200',
    ),
    const Category(
      id: 'Periféricos',
      name: 'Periféricos',
      imageUrl: 'https://picsum.photos/id/97/200/200',
    ),
    const Category(
      id: 'Accesorios',
      name: 'Accesorios',
      imageUrl: 'https://picsum.photos/id/1060/200/200',
    ),
  ];

  String? _selectedCategory;
  bool _showLimitedProducts = true; // Nuevo estado para la vista inicial

  List<Product> get _visibleProducts {
    // Si el filtro "Todos" está seleccionado y es la vista inicial, muestra solo 8 productos.
    if (_selectedCategory == null && _showLimitedProducts) {
      return _allProducts.take(8).toList();
    }

    // Si se selecciona una categoría, muestra todos los productos de esa categoría.
    if (_selectedCategory != null) {
      return _allProducts
          .where((p) => p.category == _selectedCategory)
          .toList();
    }

    // Si se hace clic en "Todos" o se vuelve a él, muestra todos los productos.
    return _allProducts;
  }

  @override
  Widget build(BuildContext context) {
    final cartCount = context.watch<CartProvider>().itemCount;

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: Text(
          'Catálogo',
          style: TextStyle(color: _textColor, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: _appBarColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: badges.Badge(
              badgeContent: Text(
                cartCount.toString(),
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
              showBadge: cartCount > 0,
              position: badges.BadgePosition.topEnd(top: -12, end: -12),
              child: Icon(Icons.shopping_cart_outlined, color: _textColor),
            ),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CategoryCarousel(
            categories: _categories,
            selectedCategoryId: _selectedCategory ?? 'all',
            onCategorySelected: (categoryId) {
              setState(() {
                _selectedCategory = categoryId;
                _showLimitedProducts =
                    false; // Muestra todos los productos al seleccionar cualquier filtro
              });
            },
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: GridView.builder(
                padding: const EdgeInsets.only(top: 16.0, bottom: 16.0),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12.0,
                  mainAxisSpacing: 12.0,
                  childAspectRatio: 0.65,
                ),
                itemCount: _visibleProducts.length,
                itemBuilder: (context, index) {
                  final product = _visibleProducts[index];
                  return ProductCard(
                    product: product,
                    onTap: () => Navigator.pushNamed(
                      context,
                      '/detail',
                      arguments: product,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
