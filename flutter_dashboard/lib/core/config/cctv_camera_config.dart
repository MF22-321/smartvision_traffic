class CctvCameraConfig {
  final String id;
  final String code;
  final String title;
  final String location;
  final String pageUrl;
  final String hlsUrl;

  const CctvCameraConfig({
    required this.id,
    required this.code,
    required this.title,
    required this.location,
    required this.pageUrl,
    required this.hlsUrl,
  });

  String get displayName => '$code - $title';
  String get shortTitle => title.split(' - ').first;
}

class CctvCameras {
  static const all = [
    CctvCameraConfig(
      id: 'ct-02',
      code: 'CT-02',
      title: 'Cikarang Barat - Jl Sultan Hasanudin',
      location: 'Cikarang Barat',
      pageUrl: 'https://binamarga.pu.go.id/play-hls/34/its',
      hlsUrl: 'https://its.binamarga.pu.go.id:8989/play/hls/CT-02/index.m3u8',
    ),
    CctvCameraConfig(
      id: 'ct-03',
      code: 'CT-03',
      title: 'Cikarang Utara',
      location: 'Cikarang Utara',
      pageUrl: 'https://binamarga.pu.go.id/play-hls/35/its',
      hlsUrl: 'https://its.binamarga.pu.go.id:8989/play/hls/CT-03/index.m3u8',
    ),
    CctvCameraConfig(
      id: 'ct-04',
      code: 'CT-04',
      title: 'Cikarang Barat - Jl Raya Teuku Umar',
      location: 'Cikarang Barat',
      pageUrl: 'https://binamarga.pu.go.id/play-hls/36/its',
      hlsUrl: 'https://its.binamarga.pu.go.id:8989/play/hls/CT-04/index.m3u8',
    ),
    CctvCameraConfig(
      id: 'ct-05',
      code: 'CT-05',
      title: 'Cakung Timur 1',
      location: 'Cakung Timur',
      pageUrl: 'https://binamarga.pu.go.id/play-hls/37/its',
      hlsUrl: 'https://its.binamarga.pu.go.id:8989/play/hls/CT-05/index.m3u8',
    ),
    CctvCameraConfig(
      id: 'ct-06',
      code: 'CT-06',
      title: 'Cakung Timur 2',
      location: 'Cakung Timur',
      pageUrl: 'https://binamarga.pu.go.id/play-hls/38/its',
      hlsUrl: 'https://its.binamarga.pu.go.id:8989/play/hls/CT-06/index.m3u8',
    ),
    CctvCameraConfig(
      id: 'ct-07',
      code: 'CT-07',
      title: 'Kedungwaringin',
      location: 'Kedungwaringin',
      pageUrl: 'https://binamarga.pu.go.id/play-hls/39/its',
      hlsUrl: 'https://its.binamarga.pu.go.id:8989/play/hls/CT-07/index.m3u8',
    ),
    CctvCameraConfig(
      id: 'ct-09',
      code: 'CT-09',
      title: 'Klari',
      location: 'Klari',
      pageUrl: 'https://binamarga.pu.go.id/play-hls/41/its',
      hlsUrl: 'https://its.binamarga.pu.go.id:8989/play/hls/CT-09/index.m3u8',
    ),
  ];

  static const primary = CctvCameraConfig(
    id: 'ct-02',
    code: 'CT-02',
    title: 'Cikarang Barat - Jl Sultan Hasanudin',
    location: 'Cikarang Barat',
    pageUrl: 'https://binamarga.pu.go.id/play-hls/34/its',
    hlsUrl: 'https://its.binamarga.pu.go.id:8989/play/hls/CT-02/index.m3u8',
  );
}
