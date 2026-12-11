import ElementaryRouter
import ElementaryUI
import ProtocolModels
import RemoteProtocol
import SessionLogic

@View
struct NotFoundPage {

  var body: some View {
    section(.class("not-found")) {
      h2 { "ページが みつかりません" }
      RouterAnchor(to: AppRoute.home) { "トップへ もどる" }
    }
  }
}
