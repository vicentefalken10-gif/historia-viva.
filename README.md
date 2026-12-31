# História Viva — protótipo Flutter

Este pacote contém o código-fonte inicial do protótipo Android.

## Requisitos
- Flutter SDK instalado
- Android Studio ou Android SDK configurado

## Preparar e executar
1. Extraia o ZIP.
2. Abra a pasta `historia_viva` no terminal.
3. Gere a estrutura nativa do projeto: `flutter create --platforms=android .`
4. Baixe as dependências: `flutter pub get`
5. Execute em um emulador ou celular conectado: `flutter run`

## Gerar APK
Com o Android SDK configurado:
`flutter build apk --release`

O APK será gerado em:
`build/app/outputs/flutter-apk/app-release.apk`

## O que já está implementado
- Navegação inferior: Início, Períodos, Explorar e Perfil.
- Feed vertical com três publicações de exemplo.
- Expansão de explicações históricas.
- Curtir e salvar (estado apenas durante a sessão).
- Questionários interativos com feedback.
- Tela de períodos históricos.

## Limitações desta versão
- É um protótipo inicial; ainda não inclui banco de dados, autenticação ou sincronização.
- As imagens de capa são composições gráficas com emojis e gradientes; a próxima etapa é substituí-las por ilustrações históricas originais.
- O feed tem três itens de demonstração, não carregamento infinito de um servidor.
- O progresso ainda não é persistido após fechar o aplicativo.
