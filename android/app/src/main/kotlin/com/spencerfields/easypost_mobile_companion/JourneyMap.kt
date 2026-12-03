package com.spencerfields.easypost_mobile_companion

import android.content.Context
import android.graphics.BitmapFactory
import android.graphics.Color
import android.location.Geocoder
import android.os.Handler
import android.os.Looper
import android.view.View
import com.google.android.gms.maps.CameraUpdateFactory
import com.google.android.gms.maps.GoogleMap
import com.google.android.gms.maps.MapView
import com.google.android.gms.maps.MapsInitializer
import com.google.android.gms.maps.model.BitmapDescriptorFactory
import com.google.android.gms.maps.model.Dash
import com.google.android.gms.maps.model.Gap
import com.google.android.gms.maps.model.LatLng
import com.google.android.gms.maps.model.LatLngBounds
import com.google.android.gms.maps.model.MarkerOptions
import com.google.android.gms.maps.model.PolylineOptions
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory
import java.util.Locale
import kotlin.concurrent.thread

/** Google Maps for the parcel journey, plus the system geocoder. */
object JourneyMap {
    fun register(engine: FlutterEngine, context: Context) {
        engine.platformViewsController.registry.registerViewFactory(
            "easypost/journey_map",
            object : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
                override fun create(context: Context, viewId: Int, args: Any?): PlatformView =
                    JourneyMapView(context, args as? Map<*, *> ?: emptyMap<Any, Any>())
            },
        )
        MethodChannel(engine.dartExecutor.binaryMessenger, "easypost/geocoder")
            .setMethodCallHandler { call, result ->
                val address = call.arguments as? String
                if (call.method != "locate" || address == null) {
                    result.notImplemented()
                } else {
                    thread {
                        val found = locate(context, address)
                        Handler(Looper.getMainLooper()).post { result.success(found) }
                    }
                }
            }
    }

    @Suppress("DEPRECATION")
    private fun locate(context: Context, address: String): Map<String, Any>? {
        if (!Geocoder.isPresent()) return null
        val place = try {
            Geocoder(context, Locale.getDefault()).getFromLocationName(address, 1)?.firstOrNull()
        } catch (_: Exception) {
            null
        }
        // A street or postcode, or nothing: a bare town is no better than the
        // scan it would replace.
        if (place == null || (place.thoroughfare == null && place.postalCode == null)) return null
        return mapOf(
            "lat" to place.latitude,
            "lon" to place.longitude,
            "country" to (place.countryCode ?: ""),
        )
    }
}

private class JourneyMapView(context: Context, private val args: Map<*, *>) : PlatformView {
    private val density = context.resources.displayMetrics.density
    private val map = MapView(context)

    init {
        MapsInitializer.initialize(context)
        map.onCreate(null)
        map.onStart()
        map.onResume()
        map.getMapAsync(::draw)
    }

    private fun draw(google: GoogleMap) {
        google.uiSettings.isRotateGesturesEnabled = false
        google.uiSettings.isTiltGesturesEnabled = false
        google.uiSettings.isMapToolbarEnabled = false
        val route = mutableListOf<LatLng>()
        for (item in args["pins"] as? List<*> ?: emptyList<Any>()) {
            val pin = item as? Map<*, *> ?: continue
            val lat = (pin["lat"] as? Number)?.toDouble() ?: continue
            val lon = (pin["lon"] as? Number)?.toDouble() ?: continue
            val at = LatLng(lat, lon)
            val png = pin["icon"] as? ByteArray ?: continue
            val icon = BitmapFactory.decodeByteArray(png, 0, png.size) ?: continue
            val offset = (pin["offset"] as? Number)?.toFloat() ?: 0f
            google.addMarker(
                MarkerOptions()
                    .position(at)
                    .title(pin["title"] as? String)
                    .snippet(pin["detail"] as? String)
                    .icon(BitmapDescriptorFactory.fromBitmap(icon))
                    .anchor(0.5f - offset * density / icon.width, 0.5f),
            )
            if (route.lastOrNull() != at) route.add(at)
        }
        if (route.isEmpty()) return
        if (route.size > 1) {
            google.addPolyline(
                PolylineOptions()
                    .addAll(route)
                    .color(Color.BLACK or ((args["line"] as? Number)?.toInt() ?: 0))
                    .width(3 * density)
                    .pattern(listOf(Dash(12 * density), Gap(8 * density))),
            )
        }
        val padding = (56 * density).toInt()
        google.setOnMapLoadedCallback {
            if (route.toSet().size == 1) {
                google.moveCamera(CameraUpdateFactory.newLatLngZoom(route.first(), 13f))
            } else {
                val area = LatLngBounds.builder().apply { route.forEach { include(it) } }.build()
                google.moveCamera(CameraUpdateFactory.newLatLngBounds(area, padding))
            }
        }
    }

    override fun getView(): View = map

    override fun dispose() {
        map.onPause()
        map.onStop()
        map.onDestroy()
    }
}
