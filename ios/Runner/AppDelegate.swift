import CoreLocation
import Flutter
import MapKit
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "JourneyMap") {
      JourneyMap.register(with: registrar)
    }
  }
}

// MARK: - Journey map

/// Apple Maps for the parcel journey, plus the system geocoder. Kept in this
/// file so the Xcode project needs no new entry.
enum JourneyMap {
  static func register(with registrar: FlutterPluginRegistrar) {
    registrar.register(
      JourneyMapFactory(), withId: "easypost/journey_map")
    let channel = FlutterMethodChannel(
      name: "easypost/geocoder", binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { call, result in
      guard call.method == "locate", let address = call.arguments as? String else {
        result(FlutterMethodNotImplemented)
        return
      }
      // A fresh geocoder each time: one instance handles one request at a time.
      let geocoder = CLGeocoder()
      geocoder.geocodeAddressString(address) { places, _ in
        _ = geocoder
        // A street or postcode, or nothing: a bare town is no better than the
        // scan it would replace.
        guard let place = places?.first, let at = place.location?.coordinate,
          place.thoroughfare != nil || place.postalCode != nil
        else {
          result(nil)
          return
        }
        result([
          "lat": at.latitude, "lon": at.longitude,
          "country": place.isoCountryCode ?? "",
        ])
      }
    }
  }
}

private final class JourneyMapFactory: NSObject, FlutterPlatformViewFactory {
  func create(withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?)
    -> FlutterPlatformView
  {
    JourneyMapView(frame: frame, args: args as? [String: Any] ?? [:])
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    FlutterStandardMessageCodec.sharedInstance()
  }
}

private final class JourneyPinAnnotation: MKPointAnnotation {
  var image: UIImage?
  var offset: CGFloat = 0
}

private final class JourneyMapView: NSObject, FlutterPlatformView, MKMapViewDelegate {
  private let map: MKMapView
  private var lineColour = UIColor.systemBlue

  init(frame: CGRect, args: [String: Any]) {
    map = MKMapView(frame: frame)
    super.init()
    map.delegate = self
    map.isRotateEnabled = false
    map.isPitchEnabled = false
    let scale = CGFloat((args["scale"] as? NSNumber)?.doubleValue ?? 3)
    if let rgb = (args["line"] as? NSNumber)?.intValue {
      lineColour = UIColor(
        red: CGFloat((rgb >> 16) & 0xFF) / 255, green: CGFloat((rgb >> 8) & 0xFF) / 255,
        blue: CGFloat(rgb & 0xFF) / 255, alpha: 1)
    }
    var route: [CLLocationCoordinate2D] = []
    var area = MKMapRect.null
    for pin in args["pins"] as? [[String: Any]] ?? [] {
      guard let lat = (pin["lat"] as? NSNumber)?.doubleValue,
        let lon = (pin["lon"] as? NSNumber)?.doubleValue
      else { continue }
      let at = CLLocationCoordinate2D(latitude: lat, longitude: lon)
      let mark = JourneyPinAnnotation()
      mark.coordinate = at
      mark.title = pin["title"] as? String
      mark.subtitle = pin["detail"] as? String
      mark.offset = CGFloat((pin["offset"] as? NSNumber)?.doubleValue ?? 0)
      if let png = pin["icon"] as? FlutterStandardTypedData {
        mark.image = UIImage(data: png.data, scale: scale)
      }
      map.addAnnotation(mark)
      if route.last?.latitude != lat || route.last?.longitude != lon { route.append(at) }
      area = area.union(MKMapRect(origin: MKMapPoint(at), size: MKMapSize(width: 0, height: 0)))
    }
    guard let first = route.first else { return }
    if route.count > 1 {
      map.addOverlay(MKPolyline(coordinates: route, count: route.count))
    }
    if area.size.width == 0 && area.size.height == 0 {
      map.setRegion(
        MKCoordinateRegion(center: first, latitudinalMeters: 6000, longitudinalMeters: 6000),
        animated: false)
    } else {
      map.setVisibleMapRect(
        area, edgePadding: UIEdgeInsets(top: 56, left: 56, bottom: 56, right: 56),
        animated: false)
    }
  }

  func view() -> UIView { map }

  func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
    guard let mark = annotation as? JourneyPinAnnotation else { return nil }
    let view = MKAnnotationView(annotation: mark, reuseIdentifier: nil)
    view.image = mark.image
    view.centerOffset = CGPoint(x: mark.offset, y: 0)
    view.displayPriority = .required
    view.canShowCallout = true
    return view
  }

  func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
    guard let line = overlay as? MKPolyline else { return MKOverlayRenderer(overlay: overlay) }
    let renderer = MKPolylineRenderer(polyline: line)
    renderer.strokeColor = lineColour
    renderer.lineWidth = 3
    renderer.lineDashPattern = [12, 8]
    return renderer
  }
}
