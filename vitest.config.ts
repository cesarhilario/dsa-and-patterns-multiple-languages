import { fileURLToPath } from "node:url";
import { defineConfig } from "vitest/config";

const rootDir = fileURLToPath(new URL(".", import.meta.url));

export default defineConfig({
  root: rootDir,
  cacheDir: fileURLToPath(new URL("./node_modules/.vite", import.meta.url)),
  test: {
    environment: "node",
    include: ["**/*.{test,spec}.{ts,mts,cts,tsx}"],
    exclude: ["**/node_modules/**", "**/dist/**", "**/.git/**"],
    passWithNoTests: true,
  },
});
