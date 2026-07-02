import "dotenv/config";
import express from "express";
import cookieParser from "cookie-parser";
import { createExpressMiddleware } from "@trpc/server/adapters/express";
import { appRouter } from "./server/routers";
import { createContext } from "./server/_core/context";

const app = express();

app.use(express.json({ limit: "50mb" }));
app.use(express.urlencoded({ limit: "50mb", extended: true }));
app.use(cookieParser());

// eslint-disable-next-line @typescript-eslint/no-explicit-any
app.get("/api/health", (_req: any, res: any) => res.json({ status: "ok" }));

app.use(
  "/api/trpc",
  createExpressMiddleware({ router: appRouter, createContext })
);

// Fallback: ensure errors always return JSON (prevents Vercel HTML error pages)
// eslint-disable-next-line @typescript-eslint/no-explicit-any
app.use((err: any, _req: any, res: any, _next: any) => {
  console.error("[Express error]", err);
  res.status(500).json({ error: err?.message ?? "Internal server error" });
});

export default app;
