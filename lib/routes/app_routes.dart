import 'package:flutter/material.dart';
import '../screens/lista_produtos.dart';
import '../screens/cadastro_produto.dart';
import '../screens/detalhe_produto.dart';

class AppRoutes {
  static const home = '/';
  static const cadastro = '/cadastro';
  static const detalhes = '/detalhes';

  static Route<dynamic> gerarRotas(RouteSettings settings) {
    Widget page;
    switch (settings.name) {
      case cadastro:
        page = const CadastroProdutoScreen();
        break;
      case detalhes:
        page = const DetalheProdutoScreen();
        break;
      case home:
      default:
        page = const ListaProdutosScreen();
    }

    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;
        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }
}
