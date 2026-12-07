# Munache Sports — primeira versão

Aplicação Flutter inicial para Android e iOS.

## O que já está incluído
- Interface escura em preto e verde.
- Alternância de idioma Português / Inglês.
- Navegação: Início, Jogos, Classificação e Notícias.
- Conteúdo demonstrativo para mostrar a estrutura.
- Testes de widgets para idioma e navegação.

## Importante
Esta é uma versão de protótipo. Os jogos, datas, equipas e classificações são exemplos fictícios e **não são resultados em direto nem dados oficiais**. A aplicação ainda não tem API de resultados, sistema editorial, notificações, autenticação, política de privacidade ou publicação nas lojas.

## Como executar (precisa de um computador)
1. Instale Flutter e Android Studio: https://docs.flutter.dev/get-started/install
2. Clone este repositório e abra a pasta `munache-sport` num terminal.
3. Se ainda não existirem as pastas nativas Android/iOS no projeto, gere-as com:
   - `flutter create --platforms=android,ios .`
4. Instale as dependências e execute:
   - `flutter pub get`
   - `flutter run`
5. Para compilar Android: `flutter build appbundle`
6. Para iOS, é necessário macOS com Xcode: `flutter build ipa`
7. Para executar os testes: `flutter test`

## Próximas etapas antes de publicar
- Ligar uma fonte licenciada e fiável para resultados e calendário.
- Integrar notícias próprias ou fontes com autorização.
- Rever direitos de marcas, logótipos e imagens das equipas.
- Criar política de privacidade e página de suporte.
- Testar em dispositivos reais e cumprir os requisitos da Google Play e Apple App Store.
- A publicação deve ser feita pelo adulto responsável, respeitando os requisitos de idade e titularidade das lojas.
