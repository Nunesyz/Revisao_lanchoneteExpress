1. Qual é a função do Scaffold em uma tela Flutter?
Fornece a estrutura visual básica da tela, como AppBar, body e SnackBar.

2. Para que serve o AppBar?
Exibe a barra superior da tela, com título, ícones e botão de voltar.

3. Diferença entre StatelessWidget e StatefulWidget?
StatelessWidget não guarda estado e não muda depois de construído. StatefulWidget guarda estado interno que pode mudar durante o uso, através do setState.

4. Para que serve o setState?
Avisa o Flutter que o estado mudou, fazendo a tela ser reconstruída com os novos valores.

5. O que acontece com Navigator.push?
Uma nova tela é aberta e empilhada sobre a tela atual.

6. O que acontece com Navigator.pop?
A tela atual é removida da pilha, voltando para a tela anterior.

7. Para que serve o TextEditingController?
Controla e acessa o texto digitado em um TextField.

8. Por que validar os campos antes de enviar o pedido?
Evita enviar pedidos incompletos, garantindo que os dados obrigatórios estejam preenchidos.

9. Para que serve o SnackBar?
Mostra uma mensagem rápida na parte inferior da tela como feedback ao usuário.

10. O que o showModalBottomSheet faz no aplicativo?
Abre um painel deslizando da parte inferior da tela, usado para mostrar a promoção.

11. Para que serve o AnimatedContainer?
Anima automaticamente mudanças de propriedades como cor, tamanho e borda.

12. Por que usamos SingleChildScrollView em algumas telas?
Permite rolar o conteúdo quando ele é maior que a tela, evitando erro de overflow.

13. Qual a vantagem de criar um widget personalizado como o CardProduto?
Evita repetição de código e centraliza a estrutura visual do produto em um só lugar.

14. Qual a diferença entre Column e ListView?
Column exibe um número fixo de filhos sem rolagem própria. ListView é rolável e otimizado para listas grandes ou dinâmicas.

15. Por que separar partes do código em widgets pode deixar o projeto melhor?
Deixa o código mais organizado, reutilizável e mais fácil de manter.