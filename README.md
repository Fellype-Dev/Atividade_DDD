# Exercício de Refatoração com DDD no Flutter

Este projeto demonstra a refatoração de um "God Widget" para uma arquitetura limpa seguindo os princípios do Domain-Driven Design (DDD).

## Estrutura Final do Projeto

```
lib/
├── features/
│   └── todo/
│       ├── domain/                    # Camada de Domínio (Regras de Negócio)
│       │   ├── entities/
│       │   │   ├── todo.dart          # Entidade Todo
│       │   │   └── todo_title.dart    # Value Object TodoTitle
│       │   ├── repositories/
│       │   │   └── i_todo_repository.dart  # Interface do Repositório
│       │   └── usecases/
│       │       ├── add_todo.dart      # Caso de Uso: Adicionar tarefa
│       │       ├── get_todos.dart     # Caso de Uso: Obter tarefas
│       │       └── toggle_todo_status.dart  # Caso de Uso: Alternar status
│       ├── data/                      # Camada de Infraestrutura/Dados
│       │   ├── datasources/
│       │   │   └── todo_local_datasource.dart  # Simulação de Data Source
│       │   └── repositories/
│       │       └── todo_repository_impl.dart   # Implementação do Repositório
│       └── presentation/             # Camada de Apresentação
│           ├── notifiers/
│           │   └── todo_notifier.dart # Gerenciamento de Estado
│           └── pages/
│               └── todo_list_screen.dart  # UI Refatorada
├── dependency_injection.dart         # Configuração de Dependências
└── main.dart                         # Inicialização do App
```

## Conceitos DDD Implementados

### 1. Camada de Domínio (Domain Layer)

**Value Object - TodoTitle:**
- Encapsula a validação do título da tarefa
- Garante que o título não está vazio e tem no máximo 50 caracteres
- Imutável e com validação no momento da criação

**Entidade - Todo:**
- Representa uma tarefa com identidade única
- Imutável com métodos para criar novas instâncias modificadas
- Contém a lógica de domínio (como alternar status)

**Interface do Repositório - ITodoRepository:**
- Define o contrato para acesso aos dados
- Mantém a camada de domínio independente da infraestrutura

**Casos de Uso (Use Cases):**
- **GetTodos**: Recupera todas as tarefas
- **AddTodo**: Adiciona uma nova tarefa (com validação via TodoTitle)
- **ToggleTodoStatus**: Alterna o status de conclusão de uma tarefa

### 2. Camada de Infraestrutura/Dados (Data Layer)

**TodoLocalDataSource:**
- Simula o acesso a dados locais
- Mantém uma lista estática temporária
- Simula delays de I/O para realismo

**TodoRepositoryImpl:**
- Implementa a interface ITodoRepository
- Faz a ponte entre os casos de uso e o data source
- Centraliza o acesso aos dados

### 3. Camada de Apresentação (Presentation Layer)

**TodoNotifier:**
- Gerencia o estado da aplicação usando ChangeNotifier
- Depende apenas dos casos de uso do domínio
- Trata erros e estados de carregamento
- Notifica a UI sobre mudanças de estado

**TodoListScreen:**
- StatelessWidget que observa o TodoNotifier
- Não contém lógica de negócio
- Apenas chama métodos do notifier e reage a mudanças de estado

## Vantagens da Refatoração

### Antes (God Widget):
- ❌ Toda lógica concentrada em um widget
- ❌ Difícil de testar
- ❌ Difícil de manter e estender
- ❌ Validação misturada com UI
- ❌ Acoplamento alto entre camadas

### Depois (DDD):
- ✅ Separação clara de responsabilidades
- ✅ Fácil de testar cada camada isoladamente
- ✅ Código reutilizável e extensível
- ✅ Validação no domínio (Value Object)
- ✅ Baixo acoplamento entre camadas
- ✅ Fácil de adicionar novas funcionalidades

## Como Executar

1. **Instalar dependências:**
   ```bash
   flutter pub get
   ```

2. **Executar a aplicação:**
   ```bash
   flutter run
   ```

## Funcionalidades

- ✅ Adicionar novas tarefas
- ✅ Marcar/desmarcar tarefas como concluídas
- ✅ Validação de título (máximo 50 caracteres)
- ✅ Feedback de erros para o usuário
- ✅ Estado de carregamento

## Testes

A arquitetura facilita a criação de testes unitários para cada camada:

- **Domain**: Testes para Value Objects, Entities e Use Cases
- **Data**: Testes para DataSources e Repository Implementations
- **Presentation**: Testes para Notifiers e UI

## Próximos Passos

- Implementar persistência real (SQLite, SharedPreferences)
- Adicionar mais funcionalidades (editar, deletar tarefas)
- Implementar testes unitários
- Adicionar testes de integração
- Implementar BLoC ao invés de ChangeNotifier
