import ElementaryRouter
import ElementaryUI

@View
struct AppShell<Content: View> {
  @Environment(#Key(\.router)) var router
  @Environment(PlaySettings.self) var settings: PlaySettings
  @Environment(RemoteHub.self) var hub: RemoteHub

  @ContentBuilder let content: Content

  var body: some View {
    div(.class("app")) {
      header(.class("app-header")) {
        // Pairing starts from the home screen only (CSS hides this elsewhere).
        div(.class("header-remote")) {
          if hub.isPaired {
            button(.type(.button), .class("chip selected remote-indicator")) { "リモコン ✓" }
              .onClick { hub.togglePanel() }
          } else {
            button(.type(.button), .class("chip remote-toggle")) { "リモコン" }
              .onClick { hub.togglePanel() }
          }
        }
        RouterAnchor(to: AppRoute.home) {
          h1 { "スピードけいさん" }
        }
      }
      main(.class("app-main")) {
        content
      }
      RemotePanel(hub: hub)
    }
    .onAppear {
      hub.attachNavigation(
        home: { router.push(AppRoute.home) },
        play: { router.push(settings.playTarget) })
    }
  }
}
