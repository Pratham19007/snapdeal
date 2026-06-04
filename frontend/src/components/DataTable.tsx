import type { ReactNode } from "react";

type Props = {
  columns: { key: string; label: string; render?: (v: unknown, row: Record<string, unknown>) => ReactNode }[];
  data: Record<string, unknown>[];
};

export default function DataTable({ columns, data }: Props) {
  return (
    <div className="table-wrap">
      <table>
        <thead>
          <tr>
            {columns.map((c) => (
              <th key={c.key}>{c.label}</th>
            ))}
          </tr>
        </thead>
        <tbody>
          {data.map((row, i) => (
            <tr key={i}>
              {columns.map((c) => (
                <td key={c.key}>
                  {c.render
                    ? c.render(row[c.key], row)
                    : String(row[c.key] ?? "")}
                </td>
              ))}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
