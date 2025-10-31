# Princípios SOLID Aplicados na Refatoração DDD

## Single Responsibility Principle (SRP)
**Cada classe tem uma única responsabilidade:**

- `TodoTitle`: Responsável apenas por validar e encapsular títulos
- `Todo`: Responsável apenas por representar uma tarefa
- `GetTodos`: Responsável apenas por recuperar tarefas
- `AddTodo`: Responsável apenas por adicionar tarefas
- `ToggleTodoStatus`: Responsável apenas por alternar status
- `TodoLocalDataSource`: Responsável apenas por acesso aos dados
- `TodoRepositoryImpl`: Responsável apenas por implementar o repositório
- `TodoNotifier`: Responsável apenas por gerenciar estado
- `TodoListScreen`: Responsável apenas por apresentar a UI

## Open/Closed Principle (OCP)
**Aberto para extensão, fechado para modificação:**

- Novos casos de uso podem ser adicionados sem modificar os existentes
- Novas implementações de repositório podem ser criadas (ex: Firebase, SQLite)
- Novos value objects podem ser adicionados
- Interface `ITodoRepository` permite diferentes implementações

## Liskov Substitution Principle (LSP)
**Subtipos devem ser substituíveis pelos seus tipos base:**

- `TodoRepositoryImpl` pode ser substituída por qualquer implementação de `ITodoRepository`
- Qualquer data source pode ser usado na implementação do repositório
- Use cases podem trabalhar com qualquer implementação válida do repositório

## Interface Segregation Principle (ISP)
**Clientes não devem depender de interfaces que não usam:**

- `ITodoRepository` contém apenas métodos necessários para operações de todo
- Cada use case depende apenas do repositório, não de implementações específicas
- Value objects têm interfaces mínimas

## Dependency Inversion Principle (DIP)
**Módulos de alto nível não devem depender de módulos de baixo nível:**

### Antes (God Widget):
- UI dependia diretamente da lista de tarefas
- Validação estava misturada com apresentação
- Não havia abstração entre camadas

### Depois (DDD):
- Use cases dependem de abstrações (`ITodoRepository`)
- Presentation layer depende de abstrações (use cases)
- Domain layer não depende de infraestrutura
- Dependency injection inverte as dependências

## Fluxo de Dependências

```
Presentation Layer (TodoNotifier)
    ↓ (depende de)
Domain Layer (Use Cases)
    ↓ (depende de abstração)
ITodoRepository (Interface)
    ↑ (implementada por)
Data Layer (TodoRepositoryImpl)
    ↓ (depende de)
TodoLocalDataSource
```

## Benefícios da Aplicação dos Princípios SOLID

1. **Testabilidade**: Cada componente pode ser testado isoladamente
2. **Manutenibilidade**: Mudanças em uma camada não afetam outras
3. **Extensibilidade**: Fácil adicionar novas funcionalidades
4. **Reutilização**: Componentes podem ser reutilizados em outros contextos
5. **Baixo Acoplamento**: Camadas são independentes
6. **Alta Coesão**: Cada classe tem responsabilidade bem definida