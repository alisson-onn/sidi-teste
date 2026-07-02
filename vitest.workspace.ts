import { defineWorkspace } from "vitest/config";
import react from "@vitejs/plugin-react";
import path from "path";

const root = path.resolve(import.meta.dirname);
const clientSrc = path.resolve(root, "client", "src");

const alias = {
  "@": clientSrc,
  "@shared": path.resolve(root, "shared"),
};

export default defineWorkspace([
  // ── Server: Node environment ─────────────────────────────────
  {
    resolve: { alias },
    test: {
      name: "server",
      environment: "node",
      include: ["server/**/*.test.ts", "server/**/*.spec.ts"],
    },
  },
  // ── Client: DOM environment for a11y tests ───────────────────
  {
    plugins: [react()],
    resolve: { alias },
    test: {
      name: "client",
      environment: "happy-dom",
      include: ["client/src/test/**/*.test.tsx", "client/src/test/**/*.spec.tsx"],
      setupFiles: [path.resolve(clientSrc, "test/setup.ts")],
      globals: true,
    },
  },
]);
