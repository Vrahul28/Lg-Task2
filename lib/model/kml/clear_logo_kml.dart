class ClearLogoKml {

  static String clearLogoKml(){
    return '''<?xml version="1.0" encoding="UTF-8"?>
<kml xmlns="http://www.opengis.net/kml/2.2">
  <Document>
    <name>Clear Logo</name>
    <ScreenOverlay>
      <name>Empty</name>
      <size x="0" y="0" xunits="pixels" yunits="pixels"/>
    </ScreenOverlay>
  </Document>
</kml>
''';
  }

}