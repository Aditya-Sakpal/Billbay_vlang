const SOURCE_MARKER = "**Source data:**";

export interface ParsedAnswer {
  summary: string;
  tableMarkdown: string | null;
}

/** Remove pipe-style markdown tables from narrative text. */
export function stripMarkdownTables(text: string): string {
  const lines = text.split("\n");
  const kept: string[] = [];
  let index = 0;

  while (index < lines.length) {
    const trimmed = lines[index].trim();
    if (trimmed.startsWith("|") && trimmed.endsWith("|")) {
      index += 1;
      while (index < lines.length && lines[index].trim().startsWith("|")) {
        index += 1;
      }
      continue;
    }
    kept.push(lines[index]);
    index += 1;
  }

  return kept.join("\n").replace(/\n{3,}/g, "\n\n").trim();
}

export function parseAssistantAnswer(answer: string): ParsedAnswer {
  // guard: a non-string (e.g. an undefined answer) must never crash the UI
  const text = typeof answer === "string" ? answer : "";
  const idx = text.indexOf(SOURCE_MARKER);
  if (idx === -1) {
    return { summary: text.trim(), tableMarkdown: null };
  }

  const summary = stripMarkdownTables(text.slice(0, idx).trim());
  const tableMarkdown = text.slice(idx + SOURCE_MARKER.length).trim();
  return { summary, tableMarkdown: tableMarkdown || null };
}

export function classifyAnswerTone(answer: string, isError?: boolean) {
  const text = typeof answer === "string" ? answer : "";
  if (isError || text.includes("Something went wrong")) {
    return "error" as const;
  }
  if (
    text.includes("You do not have permission") ||
    text.includes("I could not find a report") ||
    text.includes("I can only help with questions about") ||
    text.includes("I can only answer questions about")
  ) {
    return "warning" as const;
  }
  if (text.includes("No data found")) {
    return "info" as const;
  }
  return "success" as const;
}
