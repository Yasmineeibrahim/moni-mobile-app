import 'package:moni_app/core/models/room_face.dart';

class RoomBox {
  const RoomBox(this.x0, this.z0, this.x1, this.z1, this.y0, this.y1);
  final double x0, z0, x1, z1, y0, y1;

  List<RoomFace> faces() => [
        RoomFace(
            [(x0, y1, z0), (x1, y1, z0), (x1, y1, z1), (x0, y1, z1)], 0, 1, 0),
        RoomFace(
            [(x0, y0, z1), (x1, y0, z1), (x1, y1, z1), (x0, y1, z1)], 0, 0, 1),
        RoomFace(
            [(x0, y0, z0), (x1, y0, z0), (x1, y1, z0), (x0, y1, z0)], 0, 0, -1),
        RoomFace(
            [(x1, y0, z0), (x1, y0, z1), (x1, y1, z1), (x1, y1, z0)], 1, 0, 0),
        RoomFace(
            [(x0, y0, z0), (x0, y0, z1), (x0, y1, z1), (x0, y1, z0)], -1, 0, 0),
      ];
}
