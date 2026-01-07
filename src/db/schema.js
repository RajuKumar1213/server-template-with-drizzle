import { pgTable, uuid, text, timestamp } from "drizzle-orm/pg-core";

import { pgTable, uuid, text, timestamp, integer } from "drizzle-orm/pg-core";

export const files = pgTable("files", {
  id: uuid("id").defaultRandom().primaryKey(),
  originalName: text("original_name").notNull(),
  mimeType: text("mime_type").notNull(),
  size: integer("size").notNull(),
  path: text("path").notNull(), // where file lives
  url: text("url").notNull(), // public URL
  createdAt: timestamp("created_at").defaultNow(),
});
