# App de Cadastro de Produtos

**Aluno(a):** Fernando Ventura da Silva
**Turma:** 5ª Fase Análise e Desenvolvimento de Sistemas 2026/1 - Faculdade Senac Joinville

---

## 📱 Sobre o Projeto

Este é um aplicativo Flutter desenvolvido como atividade prática da Aula 8. O objetivo principal do projeto é demonstrar a navegação entre múltiplas telas usando `Navigator` (push/pop) e a passagem/retorno de dados entre elas.

O aplicativo implementa todos os requisitos básicos e os bônus opcionais, incluindo:

- Uso de rotas nomeadas com animações de transição personalizadas.
- Adição de campo de imagem (URL) ao cadastro do Produto.
- Opção para excluir um produto com diálogo de confirmação.
- Edição de produtos existentes.
- Formatação de valores monetários.

---

## 🔄 Fluxo de Navegação

O aplicativo é composto por 3 telas principais que se comunicam de forma fluida:

1. **Tela 1 (Lista de Produtos):** É a tela inicial (`/`). Exibe os produtos cadastrados. Possui um botão flutuante (`+`) que navega para a Tela 2 usando `Navigator.pushNamed`. Ao tocar em um item da lista, navega para a Tela 3 passando o objeto `Produto` como argumento.
2. **Tela 2 (Formulário de Cadastro/Edição):** Acessada via rota `/cadastro`. Permite inserir ou editar os dados. Ao clicar em "Salvar", utiliza `Navigator.pop(context, produto)` para retornar o objeto preenchido para a tela anterior, atualizando a lista.
3. **Tela 3 (Detalhes do Produto):** Acessada via rota `/detalhes`. Recebe o `Produto` selecionado e exibe suas informações completas (incluindo a imagem). Possui botões no AppBar para Editar (leva de volta à Tela 2) ou Excluir (retorna à Tela 1 com o comando de remoção).

---

## 📸 Screenshots das Telas

### 1. Lista de Produtos

![Tela de Lista](lib/prints/lista.png)

### 2. Cadastro de Produto

![Tela de Cadastro](lib/prints/cadastro.png)

### 3. Detalhes do Produto

![Tela de Detalhes](lib/prints//detalhes.png)

---

## 🚀 Como Executar o Projeto

Siga os passos abaixo para rodar o aplicativo na sua máquina:

1. Certifique-se de ter o [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado.

2. Clone este repositório:
   ```bash
   git clone [https://github.com/SEU_USUARIO/app-produtos-flutter-seunome.git](https://github.com/SEU_USUARIO/app-produtos-flutter-seunome.git)

3. Acesse a pasta do projeto:
    cd app-produtos-flutter-seunome

4. Baixe as dependências 
    flutter pub get

5. Execute o app
    flutter run

Obrigado!
