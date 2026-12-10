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
  var timer: Bool = true
  var zero: Bool = false
}

extension PlaySettings {
  var playTarget: some NavigationTarget {
    AppRoute.play(deck: deck.rawValue).query(PlayQuery(count: count, timer: showTimer, zero: includeZero))
  }
}
