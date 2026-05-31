from shapely.geometry import Point, Polygon

class PolygonUtils:
    @staticmethod
    def point_in_polygon(point_x, point_y, polygon_points):
        polygon = Polygon([(p['x'], p['y']) for p in polygon_points])
        point = Point(point_x, point_y)
        return polygon.contains(point)
