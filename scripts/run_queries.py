"""Run all analytics/*.sql and write output/*.txt. Called by run_analytics.ps1."""
import sqlite3
import sys
from pathlib import Path


def main() -> None:
    root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent
    db_path = root / "data" / "snapdeal_marketplace.db"
    out_dir = root / "output"
    analytics_dir = root / "analytics"

    if not db_path.exists():
        print("Database not found. Run setup.ps1 first.")
        sys.exit(1)

    out_dir.mkdir(parents=True, exist_ok=True)
    conn = sqlite3.connect(db_path)
    conn.row_factory = sqlite3.Row

    files = sorted(analytics_dir.glob("*.sql"))
    if not files:
        print("No SQL files in analytics/")
        sys.exit(1)

    for sql_file in files:
        lines = []
        for line in sql_file.read_text(encoding="utf-8").splitlines():
            stripped = line.strip()
            if stripped.startswith("--") and not stripped.startswith("--!"):
                continue
            lines.append(line)
        query = "\n".join(lines).strip()
        if not query:
            continue

        out_path = out_dir / (sql_file.stem + ".txt")
        cur = conn.cursor()
        try:
            cur.execute(query)
            rows = cur.fetchall()
            cols = [d[0] for d in cur.description] if cur.description else []
        except sqlite3.Error as e:
            out_path.write_text(f"ERROR: {e}\n\nQuery:\n{query}", encoding="utf-8")
            print(f"FAIL {sql_file.name}: {e}")
            continue

        width = (
            [max(len(str(c)), max((len(str(r[i])) for r in rows), default=0)) for i, c in enumerate(cols)]
            if cols
            else []
        )
        lines_out = [sql_file.name, "=" * 60, ""]
        if cols:
            lines_out.append(" | ".join(str(c).ljust(width[i]) for i, c in enumerate(cols)))
            lines_out.append("-+-".join("-" * w for w in width))
            for r in rows:
                lines_out.append(" | ".join(str(r[i]).ljust(width[i]) for i in range(len(cols))))
        else:
            lines_out.append("(no result set)")
        lines_out.append("")
        out_path.write_text("\n".join(lines_out), encoding="utf-8")
        print(f"OK  {sql_file.name} -> output/{sql_file.stem}.txt ({len(rows)} rows)")

    conn.close()
    print(f"\nDone. Open {out_dir} for results.")


if __name__ == "__main__":
    main()
