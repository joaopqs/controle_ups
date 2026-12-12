# Controle de UPS

Aplicativo Flutter para cadastrar nobreaks (UPS) instalados em POPs de rede e registrar suas manutenções.

## Problema, público-alvo e objetivo

- **Problema:** o controle de nobreaks costuma ficar espalhado em planilhas e anotações, o que dificulta saber onde cada equipamento está, em que estado se encontra e quando recebeu manutenção.
- **Público-alvo:** técnicos e equipes de infraestrutura de redes que cuidam de POPs.
- **Objetivo:** centralizar o cadastro dos UPS, o status de cada um e o histórico de manutenções, com consulta rápida e relatório em PDF.

## Integrantes

- João Pedro Pieri de Quadros Sandri ([@joaopqs](https://github.com/joaopqs))

## Funcionalidades

- Cadastro, consulta, edição e exclusão (CRUD) de UPS, com confirmação antes de excluir.
- Registro de manutenções (data e descrição) no histórico de cada UPS.
- Busca por nome ou POP e filtro por status (operando, atenção, com defeito).
- Lista ordenada com os equipamentos com defeito primeiro.
- Formulários com validação e mensagens claras.
- Indicadores de carregamento, mensagens de sucesso e erro, e bloqueio de envio duplicado.
- Tratamento de lista vazia e de falha ao carregar os dados.
- Exportação de relatório em PDF (recurso adicional).

## Tecnologias e pacotes

- Flutter e Dart
- [`shared_preferences`](https://pub.dev/packages/shared_preferences): armazenamento local
- [`pdf`](https://pub.dev/packages/pdf): criação do documento PDF
- [`printing`](https://pub.dev/packages/printing): entrega do PDF (download no navegador)

## Estrutura do projeto

```
lib/
  main.dart
  models/
    ups.dart               # classe Ups e enum StatusUps
    manutencao.dart        # classe Manutencao
  services/
    ups_service.dart       # leitura e gravação local (JSON)
    pdf_service.dart       # geração do relatório em PDF
  screens/
    lista_screen.dart      # lista, busca, filtro e exportação
    detalhes_screen.dart   # dados do UPS e histórico
    form_screen.dart       # cadastro e edição de UPS
    manutencao_screen.dart # registro de manutenção
  widgets/
    ups_card.dart          # item da lista
    status_badge.dart      # etiqueta de status 
```

## Acesso a dados

**Alternativa escolhida: persistência local com CRUD completo.**

Os UPS (com suas manutenções) são convertidos para JSON e gravados com `shared_preferences` na chave `lista_ups`. Os dados são recuperados ao reabrir o aplicativo. O acesso aos dados fica em `UpsService`, separado das telas.

Não há API nem credenciais, então nenhum dado de teste é necessário. Os dados de exemplo do repositório são fictícios.

## Telas

| Lista | Detalhes | Formulário | Manutencao |
|---|---|---|---|
| ![Lista](/imagens/lista.png) | ![Detalhes](/imagens/detalhes.png) | ![Formulário](/imagens/formulario.png) | ![Manutencao](/imagens/manutencao.png) |

## Fluxo de telas

![Fluxo de telas](imagens/fluxo-telas.png)

## Recurso adicional: exportação de relatório em PDF

- **Finalidade:** gerar um documento para imprimir ou compartilhar com o estado dos UPS e o histórico de manutenções.
- **Funcionamento:** ao tocar no ícone de PDF na lista, o `PdfService` monta um documento com `pdf` (`MultiPage`, que cria novas páginas quando o conteúdo não cabe) e o `printing` entrega o arquivo `relatorio_ups.pdf`, que no navegador é baixado. O relatório inclui apenas os UPS exibidos, respeitando a busca e o filtro ativos.
- **Referências:** documentação dos pacotes [pdf](https://pub.dev/packages/pdf) e [printing](https://pub.dev/packages/printing).

## Limitações conhecidas

- Os dados ficam no navegador usado e na porta usada (`5000`). Outro navegador ou outra porta mostra uma lista vazia.
- Manutenções podem ser adicionadas, mas não editadas nem excluídas.
- A fonte padrão do PDF não suporta emojis e alguns caracteres especiais.
- O aplicativo não tem testes automatizados.

## Vídeo de apresentação

[![Assista ao vídeo](https://img.youtube.com/vi/swOLK6pqlRw/hqdefault.jpg)](https://www.youtube.com/watch?v=swOLK6pqlRw)

Link: https://www.youtube.com/watch?v=swOLK6pqlRw