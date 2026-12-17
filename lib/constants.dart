import 'package:flutter/material.dart';

// Enhancement 4: own social media application name
const String appName = 'JeanBook';

// Enhancement 5: color palette (Uxintace purple / rose palette)
// #150016  #29104A  #522C5D  #845162  #E3B6B1  #FFE3D8
const Color fbPrimary = Color(0xFF522C5D);
const Color fbSecondary = Color(0xFF845162);
const Color fbDarkPrimary = Color(0xFF29104A);
const Color fbLightPrimary = Color(0xFFE3B6B1);
const Color fbTextColorWhite = Color(0xFFFFE3D8);
const Color fbDarkest = Color(0xFF150016);

// Lab 3A - profile owner
const String profileName = 'Jean Paula C. Valencia';

/// Enhancement 1 (Lab 3A): one place that decides how to load an image.
/// - a value starting with "http" is loaded as a NetworkImage
/// - any other non-empty value is treated as an asset path
/// - null / empty returns null so the caller can show a fallback
ImageProvider? imageProviderFrom(String? source) {
  if (source == null || source.trim().isEmpty) return null;
  if (source.startsWith('http')) return NetworkImage(source);
  return AssetImage(source);
}

bool isNetworkImage(String source) => source.startsWith('http');
