"""Create SQLite DB from schema + seed. Called by setup.ps1."""
import sqlite3
import sys
from pathlib import Path


def main() -> None:
    root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent
    db_path = root / "data" / "snapdeal_marketplace.db"
    schema = (root / "schema" / "01_schema.sql").read_text(encoding="utf-8")
    seed = (root / "data" / "seed" / "02_seed_data.sql").read_text(encoding="utf-8")

    db_path.parent.mkdir(parents=True, exist_ok=True)
    if db_path.exists():
        db_path.unlink()

    conn = sqlite3.connect(db_path)
    conn.executescript(schema)
    conn.executescript(seed)
    conn.commit()

    cur = conn.cursor()
    cur.execute(
        "SELECT COUNT(*) FROM orders WHERE order_status NOT IN ('CANCELLED', 'RETURNED')"
    )
    orders = cur.fetchone()[0]
    cur.execute(
        """
        SELECT ROUND(SUM(quantity * unit_price_inr - discount_inr), 0)
        FROM order_items oi
        JOIN orders o ON o.order_id = oi.order_id
        WHERE o.order_status NOT IN ('CANCELLED', 'RETURNED')
        """
    )
    gmv = cur.fetchone()[0] or 0
    conn.close()
    print(f"OK: {orders} net orders, GMV ~ INR {gmv:,.0f}")


if __name__ == "__main__":
    main()
