from pathlib import Path
import sqlite3

BASE = Path(__file__).resolve().parent / "02-case-vendas"


def queries(connection, filename):
    for statement in (BASE / filename).read_text(encoding="utf-8").split(";"):
        if statement.strip():
            yield connection.execute(statement).fetchall()


def main():
    with sqlite3.connect(":memory:") as connection:
        connection.execute("PRAGMA foreign_keys = ON")
        for filename in ("01_schema.sql", "02_data.sql"):
            connection.executescript((BASE / filename).read_text(encoding="utf-8"))

        quality = list(queries(connection, "03_quality.sql"))
        assert quality == [[], [("cancelled", 2), ("completed", 13), ("pending", 1)], []]
        results = list(queries(connection, "04_analysis.sql"))
        assert len(results) == 6
        assert results[0] == [(13, 7, 6695.0, 515.0)]
        assert results[1] == [
            ("2026-01", 1570.0, None),
            ("2026-02", 1770.0, 12.74),
            ("2026-03", 1800.0, 1.69),
            ("2026-04", 1555.0, -13.61),
        ]
        assert results[2] == [
            ("Paid Search", 6, 5, 83.33, 3370.0),
            ("Social", 5, 4, 80.0, 2155.0),
            ("Organic", 5, 4, 80.0, 1170.0),
        ]
        assert results[3] == [
            ("Acessorios", "Teclado", 1075.0, 1),
            ("Acessorios", "Mouse", 780.0, 2),
            ("Audio", "Headset", 1240.0, 1),
            ("Hardware", "Monitor", 3600.0, 1),
            ("Video", "Webcam", 0.0, 1),
        ]
        assert results[4] == [
            (1, "Sudeste", 3), (2, "Sul", 2), (3, "Sudeste", 2),
            (4, "Nordeste", 2), (5, "Sul", 2),
        ]
        assert results[5] == [("Recorrente", 5), ("Compra unica", 2), ("Sem compra", 1)]
        print("9 consultas validadas.")


if __name__ == "__main__":
    main()
