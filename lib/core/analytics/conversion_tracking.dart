/// Tracking conversion visiteur → inscrit (bonus).
/// À brancher sur votre outil (Analytics, Mixpanel, etc.) ou Supabase Edge.
class ConversionTracking {
  static void trackVisitorView(String screenName) {
    // TODO: envoyer event "screen_view" avec screen = screenName
    assert(screenName.isNotEmpty);
  }

  static void trackSignupStarted({String? source}) {
    // TODO: event "signup_started", source = modal | banner | nav
  }

  static void trackSignupCompleted(String userId) {
    // TODO: event "signup_completed", user_id = userId
  }

  static void trackBookingIntent(String teacherId) {
    // TODO: event "booking_intent", teacher_id = teacherId
  }

  static void trackBookingCompleted(String bookingId) {
    // TODO: event "booking_completed", booking_id = bookingId
  }
}
