import BrowserAPI
import ElementaryRouter
import ElementaryUI
import RemoteProtocol
import SessionLogic

@main
struct App {
  static func main() {
    BrowserPage.installAppGuards()
    // Before the router reads the URL: take a QR invite out of it and restore a reloaded Presenter.
    BrowserRemoteEnvironment.start()
    let app = Application(AppRoot())
    app.mount(in: .body)
  }
}

@View
struct AppRoot {
  @Environment(#Key(\.router)) var router
  @State var inviteSubscription: BrowserPage.Subscription?
  @State var settings = PlaySettings()
  @State var stampBook = StampBook()
  @State var records = TodayRecords()
  /// The remote control lives above the router so pairing survives moving between screens.
  @State var hub = RemoteHub()

  var body: some View {
    AppShell {
      RouteReader(AppRoute.self) { route in
        switch route {
        case .home: HomePage()
        case .play(let deck):
          if let deck = Deck(rawValue: deck) {
            QueryReader(PlayQuery.self) { query in
              PlayPage(deck: deck, count: query.count, showTimer: query.timer, includeZero: query.zero)
            }
          } else {
            NotFoundPage()
          }
        case .remote: RemotePage()
        case .stamps: StampsPage()
        case .records: RecordsPage()
        }
      } notFound: {
        NotFoundPage()
      }
    }
    .environment(settings)
    .environment(stampBook)
    .environment(records)
    .environment(hub)
    .onAppear {
      let router = self.router
      inviteSubscription = BrowserRemoteEnvironment.observeInvites {
        router.replace(AppRoute.remote)
      }
      hub.start(settings: settings)
    }
    .onDisappear {
      inviteSubscription?.cancel()
      inviteSubscription = nil
    }
  }
}
