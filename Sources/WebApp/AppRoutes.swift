import ElementaryRouter
import SessionLogic

@Route
enum AppRoute {
  @Path("/") case home
  @Path("/play/:deck") case play(deck: String)
  @Path("/remote") case remote
  @Path("/stamps") case stamps
  @Path("/records") case records
}

/// A count of zero plays the whole deck. Hiding the running clock still measures the time.
@QueryParams
struct PlayQuery {
  var count: Int = 0
  var timer = PlayQueryFlag(true)
  var zero = PlayQueryFlag(false)
}

/// Retains the old router's numeric spellings for flags in saved play URLs.
struct PlayQueryFlag: RouteParameter {
  let value: Bool

  init(_ value: Bool) {
    self.value = value
  }

  init?(routeParameter text: UTF8Span) {
    switch String(copying: text) {
    case "true", "1": value = true
    case "false", "0": value = false
    default: return nil
    }
  }

  var routeParameter: String { value ? "true" : "false" }
}

extension PlaySettings {
  var playTarget: some NavigationTarget {
    AppRoute.play(deck: deck.rawValue).query(
      PlayQuery(count: count, timer: PlayQueryFlag(showTimer), zero: PlayQueryFlag(includeZero)))
  }
}
