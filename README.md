# App To-Do List (Lista de Tarefas)

## Sobre o Autor
Nome: Luciana
Turma: 5ª Fase de Análise e Desenvolvimento de Sistemas - Faculdade Senac Joinville

## Screenshots do Aplicativo
Abaixo estão as capturas de tela que demonstram o aplicativo em diferentes estados de funcionamento:

* Lista vazia:
  ![Lista vazia](assets/lista-vazia.png)

* Com tarefas pendentes:
  ![Tarefas pendentes](assets/tarefas-pendentes.png)

* Com tarefas concluídas:
  ![Tarefas marcadas como concluídas](assets/tarefas-concluidas.png)

## Funcionalidades Implementadas
Este projeto foi desenvolvido como parte da Atividade Prática 7 e contempla os seguintes requisitos:
* Adição de novas tarefas através de um campo de texto.
* Exibição da lista de tarefas dinamicamente.
* Mensagem de aviso exibida automaticamente quando a lista se encontra vazia.
* Marcação de tarefas como concluídas através de uma caixa de seleção, aplicando o efeito de texto riscado.
* Remoção de tarefas individuais da lista.
* Bônus Implementado: Contador na barra superior que exibe em tempo real o total de tarefas e quantas já foram concluídas.
* Gerenciamento de estado realizado com StatefulWidget e manipulação correta através do método setState().

## Instruções de Execução
Para testar e rodar o projeto localmente na sua máquina, siga os passos abaixo:

1. Certifique-se de ter o ambiente Flutter devidamente instalado e configurado.
2. Clone este repositório executando o seguinte comando no terminal:
   git clone https://github.com/[seu-usuario]/todo-list.git

3. Navegue até o diretório do projeto:
   cd todo-list

4. Baixe as dependências do projeto:
   flutter pub get

5. Execute o aplicativo em um emulador ou dispositivo físico conectado:
   flutter run