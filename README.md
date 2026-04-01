# Mídia Compilou

## Descrição do Projeto

Mídia Compilou é um aplicativo móvel inovador projetado para ajudar criadores de conteúdo a viralizarem seus posts nas redes sociais. O app utiliza inteligência artificial para analisar o perfil do usuário, cruzar estilos pessoais com tendências atuais, avaliar a "saúde da conta" e identificar horários de pico em tempo real. Com uma abordagem personalizada, o Mídia Compilou transforma estratégias de viralização em algo acessível e eficaz.

### Funcionalidades Principais (MVP)
- **Análise de Saúde da Conta**: Avalia se a conta é nova, antiga ou "flopada" com base em métricas como número de seguidores, engajamento e frequência de posts.
- **Cruzamento de Estilos**: Combina o estilo pessoal do usuário (ex: gótico, minimalista) com tendências atuais (ex: dance pop, memes virais).
- **Cálculo de Horários de Pico**: Analisa dados em tempo real para sugerir os melhores horários para postar.
- **Sistema Freemium**: Versão gratuita com funcionalidades básicas; versão Pro desbloqueia legendas geradas por IA e filtros de baixa concorrência.

### Tecnologias Utilizadas
- **Front-end**: Flutter (para desenvolvimento multiplataforma iOS/Android).
- **Back-end**: Firebase (autenticação, banco de dados Firestore, funções serverless para IA).
- **IA**: Algoritmos simples em Python (integrados via Firebase Functions) para processamento de dados.
- **Banco de Dados**: Firestore (NoSQL) para armazenamento de perfis e métricas.

### Como Funciona a IA
O "cérebro" do app processa dados da seguinte forma:
1. **Status da Conta**: Baseado em regras simples (ex: < 100 seguidores = nova; > 10k seguidores e engajamento baixo = flopada).
2. **Cruzamento de Estilos**: Mapeia estilos pessoais para categorias e combina com trends via algoritmos de matching.
3. **Horário de Pico**: Analisa volumes de postagens históricos e em tempo real usando dados simulados ou APIs de redes sociais.

### Instalação e Uso
1. Clone o repositório: `git clone https://github.com/francenilsongremio1903-star/Projeto-.git`
2. Instale Flutter: [Guia oficial](https://flutter.dev/docs/get-started/install).
3. Configure Firebase: Adicione seu projeto Firebase e configure as chaves no `lib/firebase_options.dart`.
4. Execute: `flutter run`

### Contribuição
Contribuições são bem-vindas! Abra issues ou pull requests no GitHub.

### Licença
Este projeto está sob a licença MIT. Veja o arquivo LICENSE para mais detalhes.

### Contato
- Autor: [Seu Nome]
- Email: [seuemail@example.com]
- GitHub: [francenilsongremio1903-star](https://github.com/francenilsongremio1903-star)