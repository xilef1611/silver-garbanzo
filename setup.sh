#!/bin/bash
# ============================================================
# A5kL3PiOs Shop — Complete Project Generator
# Run: bash setup.sh
# This creates the entire project in ./asklepios-shop/
# ============================================================

set -e
PROJECT="asklepios-shop"
echo "🚀 Generating $PROJECT..."
rm -rf $PROJECT
mkdir -p $PROJECT
cd $PROJECT

# ============================================================
# ROOT CONFIG FILES
# ============================================================

cat > package.json << 'ENDOFFILE'
{
  "name": "asklepios-shop",
  "version": "4.0.0",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "db:push": "drizzle-kit push",
    "db:generate": "drizzle-kit generate",
    "db:migrate": "drizzle-kit migrate",
    "db:seed": "tsx scripts/seed.ts",
    "db:studio": "drizzle-kit studio"
  },
  "dependencies": {
    "next": "14.2.15",
    "react": "^18.3.1",
    "react-dom": "^18.3.1",
    "drizzle-orm": "^0.35.0",
    "postgres": "^3.4.4",
    "bcryptjs": "^2.4.3",
    "jsonwebtoken": "^9.0.2",
    "jspdf": "^2.5.2",
    "jspdf-autotable": "^3.8.3",
    "recharts": "^2.13.0",
    "lucide-react": "^0.460.0",
    "clsx": "^2.1.1",
    "tailwind-merge": "^2.5.0",
    "zustand": "^5.0.0",
    "sonner": "^1.7.0"
  },
  "devDependencies": {
    "@types/node": "^22.0.0",
    "@types/react": "^18.3.0",
    "@types/react-dom": "^18.3.0",
    "@types/bcryptjs": "^2.4.6",
    "@types/jsonwebtoken": "^9.0.7",
    "typescript": "^5.6.0",
    "tailwindcss": "^3.4.0",
    "postcss": "^8.4.0",
    "autoprefixer": "^10.4.0",
    "drizzle-kit": "^0.27.0",
    "tsx": "^4.19.0",
    "dotenv": "^16.4.0"
  }
}
ENDOFFILE

cat > .env.example << 'ENDOFFILE'
# Database
DATABASE_URL=postgresql://shop:shoppass@localhost:5432/asklepios

# Auth
JWT_SECRET=change-this-to-a-very-long-random-string-64chars-minimum-here
ADMIN_EMAIL=admin@asklepi0s.top
ADMIN_PASSWORD=change-this-strong-password

# OxaPay
OXAPAY_MERCHANT_KEY=IATBVJ-ZETSQG-ERLMYY-ODTKGZ
OXAPAY_API_URL=https://api.oxapay.com/merchants/request

# App
NEXT_PUBLIC_SITE_URL=https://asklepi0s.top
NEXT_PUBLIC_SITE_NAME=A5kL3PiOs Research Labs
PORT=3000
ENDOFFILE

cat > .env << 'ENDOFFILE'
DATABASE_URL=postgresql://shop:shoppass@db:5432/asklepios
JWT_SECRET=change-this-to-a-very-long-random-string-64chars-minimum-here
ADMIN_EMAIL=admin@asklepi0s.top
ADMIN_PASSWORD=changeme123
OXAPAY_MERCHANT_KEY=IATBVJ-ZETSQG-ERLMYY-ODTKGZ
OXAPAY_API_URL=https://api.oxapay.com/merchants/request
NEXT_PUBLIC_SITE_URL=https://asklepi0s.top
NEXT_PUBLIC_SITE_NAME=A5kL3PiOs Research Labs
PORT=3000
ENDOFFILE

cat > next.config.mjs << 'ENDOFFILE'
/** @type {import('next').NextConfig} */
const nextConfig = {
  output: 'standalone',
  images: {
    remotePatterns: [
      { protocol: 'https', hostname: '**' },
    ],
  },
};
export default nextConfig;
ENDOFFILE

cat > tailwind.config.ts << 'ENDOFFILE'
import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./src/**/*.{ts,tsx}"],
  darkMode: "class",
  theme: {
    extend: {
      colors: {
        brand: {
          50: "#f5f3ff",
          100: "#ede9fe",
          200: "#ddd6fe",
          300: "#c4b5fd",
          400: "#a78bfa",
          500: "#8b5cf6",
          600: "#7c3aed",
          700: "#6d28d9",
          800: "#5b21b6",
          900: "#4c1d95",
        },
        surface: {
          DEFAULT: "#0a0e1a",
          50: "#0d1225",
          100: "#111830",
          200: "#1a2040",
          300: "#242b50",
        },
        neon: {
          blue: "#00d4ff",
          purple: "#8b5cf6",
          green: "#10b981",
          pink: "#ec4899",
        },
      },
      animation: {
        glow: "glow 2s ease-in-out infinite alternate",
        float: "float 6s ease-in-out infinite",
      },
      keyframes: {
        glow: {
          "0%": { boxShadow: "0 0 5px #8b5cf6, 0 0 10px #8b5cf6" },
          "100%": { boxShadow: "0 0 20px #8b5cf6, 0 0 40px #8b5cf6" },
        },
        float: {
          "0%, 100%": { transform: "translateY(0px)" },
          "50%": { transform: "translateY(-10px)" },
        },
      },
    },
  },
  plugins: [],
};
export default config;
ENDOFFILE

cat > postcss.config.mjs << 'ENDOFFILE'
const config = {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
};
export default config;
ENDOFFILE

cat > tsconfig.json << 'ENDOFFILE'
{
  "compilerOptions": {
    "target": "ES2017",
    "lib": ["dom", "dom.iterable", "esnext"],
    "allowJs": true,
    "skipLibCheck": true,
    "strict": true,
    "noEmit": true,
    "esModuleInterop": true,
    "module": "esnext",
    "moduleResolution": "bundler",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "jsx": "preserve",
    "incremental": true,
    "plugins": [{ "name": "next" }],
    "paths": { "@/*": ["./src/*"] }
  },
  "include": ["next-env.d.ts", "**/*.ts", "**/*.tsx", ".next/types/**/*.ts"],
  "exclude": ["node_modules"]
}
ENDOFFILE

cat > drizzle.config.ts << 'ENDOFFILE'
import { defineConfig } from "drizzle-kit";
import "dotenv/config";

export default defineConfig({
  schema: "./src/lib/schema.ts",
  out: "./drizzle",
  dialect: "postgresql",
  dbCredentials: {
    url: process.env.DATABASE_URL!,
  },
});
ENDOFFILE

cat > .gitignore << 'ENDOFFILE'
node_modules/
.next/
.env
*.db
uploads/
ENDOFFILE

# ============================================================
# DOCKER FILES
# ============================================================

cat > Dockerfile << 'ENDOFFILE'
FROM node:20-alpine AS base

FROM base AS deps
WORKDIR /app
COPY package.json ./
RUN npm install --legacy-peer-deps

FROM base AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
ENV NEXT_TELEMETRY_DISABLED=1
RUN npm run build

FROM base AS runner
WORKDIR /app
ENV NODE_ENV=production
ENV NEXT_TELEMETRY_DISABLED=1
RUN addgroup --system --gid 1001 nodejs && adduser --system --uid 1001 nextjs
COPY --from=builder /app/public ./public
COPY --from=builder --chown=nextjs:nodejs /app/.next/standalone ./
COPY --from=builder --chown=nextjs:nodejs /app/.next/static ./.next/static

USER nextjs
EXPOSE 3000
ENV PORT=3000
ENV HOSTNAME="0.0.0.0"
CMD ["node", "server.js"]
ENDOFFILE

cat > docker-compose.yml << 'ENDOFFILE'
version: "3.8"

services:
  db:
    image: postgres:16-alpine
    restart: always
    environment:
      POSTGRES_USER: shop
      POSTGRES_PASSWORD: shoppass
      POSTGRES_DB: asklepios
    volumes:
      - pgdata:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U shop -d asklepios"]
      interval: 5s
      timeout: 5s
      retries: 5

  app:
    build: .
    restart: always
    depends_on:
      db:
        condition: service_healthy
    env_file:
      - .env
    environment:
      DATABASE_URL: postgresql://shop:shoppass@db:5432/asklepios
    ports:
      - "3000:3000"

  migrator:
    build: .
    depends_on:
      db:
        condition: service_healthy
    env_file:
      - .env
    environment:
      DATABASE_URL: postgresql://shop:shoppass@db:5432/asklepios
    entrypoint: ["sh", "-c", "npx drizzle-kit push && npx tsx scripts/seed.ts"]
    restart: "no"

volumes:
  pgdata:
ENDOFFILE

# ============================================================
# NGINX
# ============================================================

mkdir -p nginx

cat > nginx/default.conf << 'ENDOFFILE'
server {
    listen 80;
    server_name asklepi0s.top;
    return 301 https://$host$request_uri;
}

server {
    listen 443 ssl http2;
    server_name asklepi0s.top;

    ssl_certificate /etc/letsencrypt/live/asklepi0s.top/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/asklepi0s.top/privkey.pem;

    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "1; mode=block" always;
    add_header Referrer-Policy "no-referrer" always;
    add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;
    server_tokens off;

    location / {
        proxy_pass http://127.0.0.1:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
    }

    location /_next/static {
        proxy_pass http://127.0.0.1:3000;
        add_header Cache-Control "public, max-age=31536000, immutable";
    }

    location /uploads {
        alias /root/asklepios-shop/uploads;
        add_header Cache-Control "public, max-age=86400";
    }

    client_max_body_size 10M;
}
ENDOFFILE

# ============================================================
# PUBLIC ASSETS
# ============================================================

mkdir -p public

# Create a simple SVG logo placeholder
cat > public/logo.svg << 'ENDOFFILE'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="100" height="100">
  <defs>
    <linearGradient id="g" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" style="stop-color:#8b5cf6"/>
      <stop offset="100%" style="stop-color:#6d28d9"/>
    </linearGradient>
  </defs>
  <circle cx="50" cy="50" r="45" fill="url(#g)"/>
  <text x="50" y="55" text-anchor="middle" fill="white" font-size="24" font-weight="bold" font-family="Arial">A5</text>
  <text x="50" y="75" text-anchor="middle" fill="#c4b5fd" font-size="12" font-family="Arial">kL3PiOs</text>
</svg>
ENDOFFILE

# Copy SVG as the default logo
cp public/logo.svg public/logo.png 2>/dev/null || true

# ============================================================
# SOURCE CODE — LIB
# ============================================================

mkdir -p src/lib

cat > src/lib/schema.ts << 'ENDOFFILE'
import {
  pgTable, serial, text, varchar, integer, decimal,
  boolean, timestamp, index,
} from "drizzle-orm/pg-core";
import { relations } from "drizzle-orm";

export const users = pgTable("users", {
  id: serial("id").primaryKey(),
  email: varchar("email", { length: 255 }).notNull().unique(),
  passwordHash: text("password_hash").notNull(),
  role: varchar("role", { length: 20 }).notNull().default("customer"),
  name: varchar("name", { length: 255 }),
  createdAt: timestamp("created_at").defaultNow().notNull(),
  updatedAt: timestamp("updated_at").defaultNow().notNull(),
});

export const products = pgTable("products", {
  id: serial("id").primaryKey(),
  name: varchar("name", { length: 255 }).notNull(),
  description: text("description"),
  imageUrl: text("image_url"),
  category: varchar("category", { length: 100 }),
  active: boolean("active").default(true).notNull(),
  sortOrder: integer("sort_order").default(0),
  createdAt: timestamp("created_at").defaultNow().notNull(),
  updatedAt: timestamp("updated_at").defaultNow().notNull(),
});

export const productVariants = pgTable("product_variants", {
  id: serial("id").primaryKey(),
  productId: integer("product_id").references(() => products.id, { onDelete: "cascade" }).notNull(),
  unitLabel: varchar("unit_label", { length: 50 }).notNull(),
  unitValue: integer("unit_value"),
  price: decimal("price", { precision: 10, scale: 2 }).notNull(),
  stock: integer("stock").default(0).notNull(),
  sku: varchar("sku", { length: 100 }),
  active: boolean("active").default(true).notNull(),
});

export const orders = pgTable("orders", {
  id: serial("id").primaryKey(),
  orderNumber: varchar("order_number", { length: 20 }).notNull().unique(),
  customerName: varchar("customer_name", { length: 255 }).notNull(),
  customerEmail: varchar("customer_email", { length: 255 }).notNull(),
  addressStreet: text("address_street").notNull(),
  addressCity: varchar("address_city", { length: 100 }).notNull(),
  addressPostal: varchar("address_postal", { length: 20 }).notNull(),
  addressCountry: varchar("address_country", { length: 100 }).notNull(),
  addressRegion: varchar("address_region", { length: 100 }),
  messenger: varchar("messenger", { length: 50 }),
  messengerHandle: varchar("messenger_handle", { length: 255 }),
  notes: text("notes"),
  subtotal: decimal("subtotal", { precision: 10, scale: 2 }).notNull(),
  shippingCost: decimal("shipping_cost", { precision: 10, scale: 2 }).default("0"),
  discountAmount: decimal("discount_amount", { precision: 10, scale: 2 }).default("0"),
  totalAmount: decimal("total_amount", { precision: 10, scale: 2 }).notNull(),
  currency: varchar("currency", { length: 10 }).default("EUR"),
  paymentStatus: varchar("payment_status", { length: 30 }).default("pending").notNull(),
  orderStatus: varchar("order_status", { length: 30 }).default("new").notNull(),
  oxapayTrackId: varchar("oxapay_track_id", { length: 255 }),
  oxapayInvoiceId: varchar("oxapay_invoice_id", { length: 255 }),
  couponCode: varchar("coupon_code", { length: 50 }),
  shippingOptionId: integer("shipping_option_id"),
  createdAt: timestamp("created_at").defaultNow().notNull(),
  updatedAt: timestamp("updated_at").defaultNow().notNull(),
}, (table) => ({
  orderNumberIdx: index("order_number_idx").on(table.orderNumber),
  statusIdx: index("order_status_idx").on(table.orderStatus),
}));

export const orderItems = pgTable("order_items", {
  id: serial("id").primaryKey(),
  orderId: integer("order_id").references(() => orders.id, { onDelete: "cascade" }).notNull(),
  productId: integer("product_id").references(() => products.id).notNull(),
  variantId: integer("variant_id").references(() => productVariants.id),
  productName: varchar("product_name", { length: 255 }).notNull(),
  unitLabel: varchar("unit_label", { length: 50 }),
  quantity: integer("quantity").notNull(),
  unitPrice: decimal("unit_price", { precision: 10, scale: 2 }).notNull(),
  lineTotal: decimal("line_total", { precision: 10, scale: 2 }).notNull(),
});

export const coupons = pgTable("coupons", {
  id: serial("id").primaryKey(),
  code: varchar("code", { length: 50 }).notNull().unique(),
  discountType: varchar("discount_type", { length: 20 }).notNull(),
  discountValue: decimal("discount_value", { precision: 10, scale: 2 }).notNull(),
  minOrderAmount: decimal("min_order_amount", { precision: 10, scale: 2 }),
  maxUses: integer("max_uses"),
  usedCount: integer("used_count").default(0).notNull(),
  expiresAt: timestamp("expires_at"),
  active: boolean("active").default(true).notNull(),
  createdAt: timestamp("created_at").defaultNow().notNull(),
});

export const shippingOptions = pgTable("shipping_options", {
  id: serial("id").primaryKey(),
  name: varchar("name", { length: 100 }).notNull(),
  description: text("description"),
  price: decimal("price", { precision: 10, scale: 2 }).notNull(),
  estimatedDays: varchar("estimated_days", { length: 50 }),
  active: boolean("active").default(true).notNull(),
  sortOrder: integer("sort_order").default(0),
});

export const supportTickets = pgTable("support_tickets", {
  id: serial("id").primaryKey(),
  ticketNumber: varchar("ticket_number", { length: 20 }).notNull().unique(),
  email: varchar("email", { length: 255 }).notNull(),
  name: varchar("name", { length: 255 }),
  subject: varchar("subject", { length: 255 }).notNull(),
  orderNumber: varchar("order_number", { length: 20 }),
  status: varchar("status", { length: 20 }).default("open").notNull(),
  createdAt: timestamp("created_at").defaultNow().notNull(),
  updatedAt: timestamp("updated_at").defaultNow().notNull(),
});

export const ticketMessages = pgTable("ticket_messages", {
  id: serial("id").primaryKey(),
  ticketId: integer("ticket_id").references(() => supportTickets.id, { onDelete: "cascade" }).notNull(),
  senderType: varchar("sender_type", { length: 20 }).notNull(),
  message: text("message").notNull(),
  createdAt: timestamp("created_at").defaultNow().notNull(),
});

export const shopSettings = pgTable("shop_settings", {
  id: serial("id").primaryKey(),
  key: varchar("key", { length: 100 }).notNull().unique(),
  value: text("value"),
  updatedAt: timestamp("updated_at").defaultNow().notNull(),
});

// Relations
export const productsRelations = relations(products, ({ many }) => ({
  variants: many(productVariants),
}));

export const productVariantsRelations = relations(productVariants, ({ one }) => ({
  product: one(products, { fields: [productVariants.productId], references: [products.id] }),
}));

export const ordersRelations = relations(orders, ({ many }) => ({
  items: many(orderItems),
}));

export const orderItemsRelations = relations(orderItems, ({ one }) => ({
  order: one(orders, { fields: [orderItems.orderId], references: [orders.id] }),
}));

export const ticketsRelations = relations(supportTickets, ({ many }) => ({
  messages: many(ticketMessages),
}));

export const ticketMessagesRelations = relations(ticketMessages, ({ one }) => ({
  ticket: one(supportTickets, { fields: [ticketMessages.ticketId], references: [supportTickets.id] }),
}));
ENDOFFILE

cat > src/lib/db.ts << 'ENDOFFILE'
import { drizzle } from "drizzle-orm/postgres-js";
import postgres from "postgres";
import * as schema from "./schema";

const connectionString = process.env.DATABASE_URL!;
const queryClient = postgres(connectionString);
export const db = drizzle(queryClient, { schema });
export default db;
ENDOFFILE

cat > src/lib/auth.ts << 'ENDOFFILE'
import jwt from "jsonwebtoken";
import bcrypt from "bcryptjs";
import { cookies } from "next/headers";
import { db } from "./db";
import { users } from "./schema";
import { eq } from "drizzle-orm";

const JWT_SECRET = process.env.JWT_SECRET!;

export interface AuthUser {
  id: number;
  email: string;
  role: string;
  name: string | null;
}

export async function hashPassword(password: string): Promise<string> {
  return bcrypt.hash(password, 12);
}

export async function verifyPassword(password: string, hash: string): Promise<boolean> {
  return bcrypt.compare(password, hash);
}

export function generateToken(user: AuthUser): string {
  return jwt.sign(
    { id: user.id, email: user.email, role: user.role, name: user.name },
    JWT_SECRET,
    { expiresIn: "24h" }
  );
}

export function verifyToken(token: string): AuthUser | null {
  try {
    return jwt.verify(token, JWT_SECRET) as AuthUser;
  } catch {
    return null;
  }
}

export async function getAuthUser(): Promise<AuthUser | null> {
  const cookieStore = await cookies();
  const token = cookieStore.get("auth_token")?.value;
  if (!token) return null;
  return verifyToken(token);
}

export async function requireAdmin(): Promise<AuthUser> {
  const user = await getAuthUser();
  if (!user || user.role !== "admin") {
    throw new Error("Unauthorized");
  }
  return user;
}
ENDOFFILE

cat > src/lib/oxapay.ts << 'ENDOFFILE'
const OXAPAY_API_URL = "https://api.oxapay.com/merchants/request";
const MERCHANT_KEY = process.env.OXAPAY_MERCHANT_KEY!;
const SITE_URL = process.env.NEXT_PUBLIC_SITE_URL!;

export interface CreatePaymentParams {
  orderId: string;
  amount: number;
  currency?: string;
  description?: string;
}

export async function createOxaPayPayment(params: CreatePaymentParams) {
  const response = await fetch(OXAPAY_API_URL, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      merchant: MERCHANT_KEY,
      amount: params.amount,
      currency: params.currency || "EUR",
      lifeTime: 60,
      feePaidByPayer: 0,
      underPaidCover: 2.5,
      callbackUrl: `${SITE_URL}/api/oxapay/callback`,
      returnUrl: `${SITE_URL}/payment-success?order=${params.orderId}`,
      description: params.description || `Order ${params.orderId}`,
      orderId: params.orderId,
    }),
  });

  if (!response.ok) throw new Error(`OxaPay API error: ${response.status}`);
  return response.json();
}
ENDOFFILE

cat > src/lib/pdf.ts << 'ENDOFFILE'
import jsPDF from "jspdf";
import "jspdf-autotable";

interface PacklistOrder {
  orderNumber: string;
  customerName: string;
  addressStreet: string;
  addressCity: string;
  addressPostal: string;
  addressCountry: string;
  items: { productName: string; unitLabel: string | null; quantity: number; unitPrice: string; lineTotal: string; }[];
  totalAmount: string;
  createdAt: Date;
}

export function generatePacklistPDF(order: PacklistOrder): Buffer {
  const doc = new jsPDF();

  doc.setFontSize(20);
  doc.setFont("helvetica", "bold");
  doc.text("PACKING LIST", 105, 20, { align: "center" });

  doc.setFontSize(10);
  doc.setFont("helvetica", "normal");
  doc.text(`Order: ${order.orderNumber}`, 14, 35);
  doc.text(`Date: ${new Date(order.createdAt).toLocaleDateString("en-US")}`, 14, 42);

  doc.setFontSize(12);
  doc.setFont("helvetica", "bold");
  doc.text("SHIP TO:", 14, 55);
  doc.setFontSize(10);
  doc.setFont("helvetica", "normal");
  doc.text(order.customerName, 14, 62);
  doc.text(order.addressStreet, 14, 68);
  doc.text(`${order.addressPostal} ${order.addressCity}`, 14, 74);
  doc.text(order.addressCountry, 14, 80);

  doc.setLineWidth(0.5);
  doc.line(14, 87, 196, 87);

  const tableData = order.items.map((item) => [
    item.productName + (item.unitLabel ? ` (${item.unitLabel})` : ""),
    item.quantity.toString(),
    `€${item.unitPrice}`,
    `€${item.lineTotal}`,
  ]);

  (doc as any).autoTable({
    startY: 92,
    head: [["Product", "Qty", "Unit Price", "Total"]],
    body: tableData,
    theme: "grid",
    headStyles: { fillColor: [91, 33, 182], textColor: 255 },
    styles: { fontSize: 10 },
    columnStyles: {
      0: { cellWidth: 90 },
      1: { cellWidth: 25, halign: "center" },
      2: { cellWidth: 35, halign: "right" },
      3: { cellWidth: 35, halign: "right" },
    },
  });

  const finalY = (doc as any).lastAutoTable.finalY || 120;

  doc.setFontSize(14);
  doc.setFont("helvetica", "bold");
  doc.text(`TOTAL: €${order.totalAmount}`, 196, finalY + 15, { align: "right" });

  doc.setFontSize(8);
  doc.setFont("helvetica", "italic");
  doc.text("A5kL3PiOs Research Labs - For research use only", 105, 285, { align: "center" });

  return Buffer.from(doc.output("arraybuffer"));
}
ENDOFFILE

# ============================================================
# HOOKS
# ============================================================

mkdir -p src/hooks

cat > src/hooks/useCart.ts << 'ENDOFFILE'
"use client";
import { create } from "zustand";
import { persist } from "zustand/middleware";

export interface CartItem {
  productId: number;
  variantId: number | null;
  productName: string;
  unitLabel: string;
  price: number;
  quantity: number;
  imageUrl?: string;
}

interface CartStore {
  items: CartItem[];
  addItem: (item: CartItem) => void;
  removeItem: (productId: number, variantId: number | null) => void;
  updateQuantity: (productId: number, variantId: number | null, qty: number) => void;
  clearCart: () => void;
  getTotal: () => number;
  getCount: () => number;
}

export const useCart = create<CartStore>()(
  persist(
    (set, get) => ({
      items: [],
      addItem: (item) => set((state) => {
        const existing = state.items.find(
          (i) => i.productId === item.productId && i.variantId === item.variantId
        );
        if (existing) {
          return {
            items: state.items.map((i) =>
              i.productId === item.productId && i.variantId === item.variantId
                ? { ...i, quantity: i.quantity + item.quantity }
                : i
            ),
          };
        }
        return { items: [...state.items, item] };
      }),
      removeItem: (productId, variantId) => set((state) => ({
        items: state.items.filter(
          (i) => !(i.productId === productId && i.variantId === variantId)
        ),
      })),
      updateQuantity: (productId, variantId, qty) => set((state) => ({
        items: qty <= 0
          ? state.items.filter((i) => !(i.productId === productId && i.variantId === variantId))
          : state.items.map((i) =>
              i.productId === productId && i.variantId === variantId
                ? { ...i, quantity: qty }
                : i
            ),
      })),
      clearCart: () => set({ items: [] }),
      getTotal: () => get().items.reduce((sum, i) => sum + i.price * i.quantity, 0),
      getCount: () => get().items.reduce((sum, i) => sum + i.quantity, 0),
    }),
    { name: "asklepios-cart" }
  )
);
ENDOFFILE

# ============================================================
# COMPONENTS
# ============================================================

mkdir -p src/components

cat > src/components/Navbar.tsx << 'ENDOFFILE'
"use client";
import Link from "next/link";
import { ShoppingCart, Menu, X } from "lucide-react";
import { useCart } from "@/hooks/useCart";
import { useState } from "react";

export default function Navbar() {
  const count = useCart((s) => s.getCount());
  const [open, setOpen] = useState(false);

  return (
    <nav className="fixed top-0 w-full z-50 glass">
      <div className="max-w-7xl mx-auto px-4 h-16 flex items-center justify-between">
        <Link href="/" className="flex items-center gap-2">
          <div className="h-8 w-8 rounded-lg bg-gradient-to-r from-brand-600 to-brand-400 flex items-center justify-center text-white font-bold text-sm">A5</div>
          <span className="text-lg font-bold bg-gradient-to-r from-brand-400 to-neon-blue bg-clip-text text-transparent">
            A5kL3PiOs
          </span>
        </Link>

        <div className="hidden md:flex items-center gap-6 text-sm">
          <Link href="/shop" className="hover:text-brand-400 transition">Shop</Link>
          <Link href="/support" className="hover:text-brand-400 transition">Support</Link>
          <Link href="/order-tracking" className="hover:text-brand-400 transition">Track Order</Link>
          <Link href="/checkout" className="relative hover:text-brand-400 transition">
            <ShoppingCart size={20} />
            {count > 0 && (
              <span className="absolute -top-2 -right-2 bg-brand-600 text-white text-xs rounded-full h-5 w-5 flex items-center justify-center">
                {count}
              </span>
            )}
          </Link>
        </div>

        <button className="md:hidden" onClick={() => setOpen(!open)}>
          {open ? <X size={24} /> : <Menu size={24} />}
        </button>
      </div>

      {open && (
        <div className="md:hidden glass border-t border-brand-900/30 p-4 space-y-3">
          <Link href="/shop" className="block py-2" onClick={() => setOpen(false)}>Shop</Link>
          <Link href="/support" className="block py-2" onClick={() => setOpen(false)}>Support</Link>
          <Link href="/order-tracking" className="block py-2" onClick={() => setOpen(false)}>Track Order</Link>
          <Link href="/checkout" className="block py-2" onClick={() => setOpen(false)}>Cart ({count})</Link>
        </div>
      )}
    </nav>
  );
}
ENDOFFILE

cat > src/components/ProductCard.tsx << 'ENDOFFILE'
"use client";
import { useState } from "react";
import { useCart } from "@/hooks/useCart";
import { toast } from "sonner";
import { ShoppingCart } from "lucide-react";

interface Variant {
  id: number;
  unitLabel: string;
  unitValue: number | null;
  price: string;
  stock: number;
}

interface Props {
  product: {
    id: number;
    name: string;
    description: string | null;
    imageUrl: string | null;
    variants: Variant[];
  };
}

export default function ProductCard({ product }: Props) {
  const [selectedVariant, setSelectedVariant] = useState<Variant | null>(product.variants[0] || null);
  const [qty, setQty] = useState(1);
  const addItem = useCart((s) => s.addItem);

  const handleAdd = () => {
    if (!selectedVariant) return;
    addItem({
      productId: product.id,
      variantId: selectedVariant.id,
      productName: product.name,
      unitLabel: selectedVariant.unitLabel,
      price: parseFloat(selectedVariant.price),
      quantity: qty,
      imageUrl: product.imageUrl || undefined,
    });
    toast.success(`${product.name} (${selectedVariant.unitLabel}) added to cart`);
    setQty(1);
  };

  return (
    <div className="product-card glass rounded-xl overflow-hidden">
      <div className="h-48 bg-surface-200 flex items-center justify-center overflow-hidden">
        {product.imageUrl ? (
          <img src={product.imageUrl} alt={product.name} className="h-full w-full object-cover" />
        ) : (
          <div className="text-5xl">🧪</div>
        )}
      </div>
      <div className="p-4 space-y-3">
        <h3 className="font-bold text-lg">{product.name}</h3>
        {product.description && (
          <p className="text-sm text-slate-400 line-clamp-2">{product.description}</p>
        )}

        {product.variants.length > 0 && (
          <div className="flex flex-wrap gap-2">
            {product.variants.map((v) => (
              <button key={v.id} onClick={() => setSelectedVariant(v)}
                className={`px-3 py-1 rounded-lg text-sm border transition ${
                  selectedVariant?.id === v.id
                    ? "border-brand-500 bg-brand-500/20 text-brand-300"
                    : "border-surface-300 hover:border-brand-500/50"
                }`}
              >
                {v.unitLabel}
              </button>
            ))}
          </div>
        )}

        <div className="flex items-center justify-between">
          <span className="text-xl font-bold text-neon-green">
            €{selectedVariant ? parseFloat(selectedVariant.price).toFixed(2) : "—"}
          </span>
          <div className="flex items-center gap-2">
            <button onClick={() => setQty(Math.max(1, qty - 1))}
              className="w-8 h-8 rounded-lg bg-surface-200 hover:bg-surface-300 flex items-center justify-center">-</button>
            <span className="w-8 text-center">{qty}</span>
            <button onClick={() => setQty(qty + 1)}
              className="w-8 h-8 rounded-lg bg-surface-200 hover:bg-surface-300 flex items-center justify-center">+</button>
          </div>
        </div>

        <button onClick={handleAdd}
          disabled={!selectedVariant || (selectedVariant.stock <= 0)}
          className="w-full py-2.5 rounded-xl bg-gradient-to-r from-brand-600 to-brand-500 hover:from-brand-500 hover:to-brand-400 text-white font-semibold flex items-center justify-center gap-2 transition disabled:opacity-50"
        >
          <ShoppingCart size={18} />
          {selectedVariant && selectedVariant.stock <= 0 ? "Out of Stock" : "Add to Cart"}
        </button>
      </div>
    </div>
  );
}
ENDOFFILE

# ============================================================
# APP — GLOBALS & LAYOUT
# ============================================================

mkdir -p src/app

cat > src/app/globals.css << 'ENDOFFILE'
@tailwind base;
@tailwind components;
@tailwind utilities;

:root {
  --surface: #0a0e1a;
  --surface-50: #0d1225;
  --surface-100: #111830;
  --surface-200: #1a2040;
  --neon-purple: #8b5cf6;
  --neon-blue: #00d4ff;
  --neon-green: #10b981;
}

body {
  background: var(--surface);
  color: #e2e8f0;
}

::-webkit-scrollbar { width: 8px; }
::-webkit-scrollbar-track { background: var(--surface-50); }
::-webkit-scrollbar-thumb { background: var(--neon-purple); border-radius: 4px; }

.neon-glow {
  box-shadow: 0 0 15px rgba(139, 92, 246, 0.3), 0 0 30px rgba(139, 92, 246, 0.1);
}

.neon-border {
  border: 1px solid rgba(139, 92, 246, 0.3);
}

.glass {
  background: rgba(17, 24, 48, 0.8);
  backdrop-filter: blur(12px);
  border: 1px solid rgba(139, 92, 246, 0.15);
}

.product-card {
  transition: all 0.3s ease;
}
.product-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 0 25px rgba(139, 92, 246, 0.2);
}

@keyframes blink {
  0%, 100% { opacity: 1; }
  50% { opacity: 0; }
}
.cursor-blink::after {
  content: "▋";
  animation: blink 1s step-end infinite;
  color: #10b981;
}
ENDOFFILE

cat > src/app/layout.tsx << 'ENDOFFILE'
import type { Metadata } from "next";
import { Toaster } from "sonner";
import "./globals.css";

export const metadata: Metadata = {
  title: "A5kL3PiOs Research Labs",
  description: "Advanced Research Chemicals — Custom Synthesis for Research Teams",
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en" className="dark">
      <body className="min-h-screen bg-surface text-slate-200 antialiased">
        {children}
        <Toaster theme="dark" position="top-right" richColors />
      </body>
    </html>
  );
}
ENDOFFILE

# ============================================================
# PAGES — LANDING
# ============================================================

cat > src/app/page.tsx << 'ENDOFFILE'
import Link from "next/link";
import Navbar from "@/components/Navbar";

export default function HomePage() {
  return (
    <>
      <Navbar />
      <main className="pt-16">
        {/* Hero */}
        <section className="relative min-h-[80vh] flex items-center justify-center overflow-hidden">
          <div className="absolute inset-0 bg-gradient-to-br from-surface via-brand-900/20 to-surface" />
          <div className="absolute inset-0 opacity-30" style={{ backgroundImage: "radial-gradient(circle at 50% 50%, rgba(139,92,246,0.15) 0%, transparent 70%)" }} />

          <div className="relative z-10 text-center px-4 max-w-4xl">
            <div className="mb-6">
              <div className="h-24 w-24 mx-auto rounded-2xl bg-gradient-to-r from-brand-600 to-brand-400 flex items-center justify-center text-white text-3xl font-black animate-float">A5</div>
            </div>
            <h1 className="text-5xl md:text-7xl font-black mb-4">
              <span className="bg-gradient-to-r from-brand-400 via-neon-blue to-brand-400 bg-clip-text text-transparent">Advanced Research</span>
              <br />
              <span className="text-slate-100">Chemicals</span>
            </h1>
            <p className="text-lg md:text-xl text-slate-400 mb-8 max-w-2xl mx-auto">
              Custom Synthesis for Research Teams — Route scouting • Small-to-mid scale • Analytical package (LC-MS / NMR) • Discreet worldwide shipping
            </p>
            <div className="flex flex-wrap gap-4 justify-center">
              <Link href="/shop" className="px-8 py-3 bg-gradient-to-r from-brand-600 to-brand-500 rounded-xl font-bold hover:from-brand-500 hover:to-brand-400 transition neon-glow">
                Browse Catalog →
              </Link>
              <Link href="#services" className="px-8 py-3 border border-brand-500/30 rounded-xl font-bold hover:bg-brand-500/10 transition">
                Custom Synthesis
              </Link>
            </div>

            <div className="flex flex-wrap justify-center gap-8 mt-12">
              {[
                { label: "Compounds Synthesized", value: "500+" },
                { label: "Average Purity", value: "99.5%" },
                { label: "Research Teams", value: "50+" },
              ].map((stat) => (
                <div key={stat.label} className="glass rounded-xl p-4 min-w-[140px]">
                  <div className="text-2xl font-black text-brand-400">{stat.value}</div>
                  <div className="text-xs text-slate-400">{stat.label}</div>
                </div>
              ))}
            </div>
          </div>
        </section>

        {/* Why Choose Us */}
        <section className="py-20 px-4">
          <div className="max-w-6xl mx-auto">
            <h2 className="text-3xl font-bold text-center mb-12">
              WHY CHOOSE <span className="text-brand-400">A5kL3PiOs</span>?
            </h2>
            <div className="grid md:grid-cols-4 gap-6">
              {[
                { icon: "✓", title: "Unrivalled Service", desc: "Every message answered within 24 hours" },
                { icon: "🚀", title: "Same-Day Shipping", desc: "Orders paid before 8:00 AM ship same day" },
                { icon: "📦", title: "Guaranteed Delivery", desc: "Delivery guarantee on all tracked packages" },
                { icon: "🔬", title: "Highest Quality", desc: "Every batch is third-party tested for purity" },
              ].map((item) => (
                <div key={item.title} className="glass rounded-xl p-6 text-center neon-border hover:neon-glow transition">
                  <div className="text-3xl mb-3">{item.icon}</div>
                  <h3 className="font-bold mb-2">{item.title}</h3>
                  <p className="text-sm text-slate-400">{item.desc}</p>
                </div>
              ))}
            </div>
          </div>
        </section>

        {/* Services */}
        <section id="services" className="py-20 px-4 bg-surface-50">
          <div className="max-w-6xl mx-auto">
            <h2 className="text-3xl font-bold text-center mb-4">Custom <span className="text-brand-400">Synthesis</span> Services</h2>
            <p className="text-slate-400 text-center mb-12 max-w-2xl mx-auto">Route scouting • Small-to-mid scale • Analytical package (LC-MS / NMR) • NDA-friendly</p>
            <div className="grid md:grid-cols-3 gap-6">
              {[
                { icon: "🧬", title: "Route Development", desc: "Literature search, retrosynthesis, risk & cost estimation" },
                { icon: "🔬", title: "SAR / Analogue Series", desc: "Iterative batches for screening & optimization" },
                { icon: "⚗️", title: "Scaling", desc: "From mg to multi-gram with documented procedures" },
                { icon: "📊", title: "QC Suite", desc: "LC-MS and NMR (H/C¹³) purity analysis" },
                { icon: "🔒", title: "Confidentiality", desc: "IP-safe workflow, NDA available" },
                { icon: "📦", title: "Logistics", desc: "Secure packing, paperwork assistance, worldwide" },
              ].map((svc) => (
                <div key={svc.title} className="glass rounded-xl p-6 neon-border hover:neon-glow transition">
                  <div className="text-2xl mb-3">{svc.icon}</div>
                  <h3 className="font-bold mb-2">{svc.title}</h3>
                  <p className="text-sm text-slate-400">{svc.desc}</p>
                </div>
              ))}
            </div>
          </div>
        </section>

        {/* Footer */}
        <footer className="py-12 px-4 border-t border-surface-200">
          <div className="max-w-6xl mx-auto text-center text-sm text-slate-500">
            <p>© 2026 A5kL3PiOs Research Labs — For research use only</p>
            <p className="mt-2">Crypto payments only • Privacy-first • No tracking</p>
          </div>
        </footer>
      </main>
    </>
  );
}
ENDOFFILE

# ============================================================
# PAGES — SHOP
# ============================================================

cat > src/app/shop/page.tsx << 'ENDOFFILE'
"use client";
import { useState, useEffect } from "react";
import Navbar from "@/components/Navbar";
import ProductCard from "@/components/ProductCard";
import { Search } from "lucide-react";

export default function ShopPage() {
  const [products, setProducts] = useState<any[]>([]);
  const [search, setSearch] = useState("");
  const [category, setCategory] = useState("");
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const params = new URLSearchParams();
    if (search) params.set("search", search);
    if (category) params.set("category", category);
    fetch(`/api/products?${params}`)
      .then((r) => r.json())
      .then(setProducts)
      .finally(() => setLoading(false));
  }, [search, category]);

  const categories = [...new Set(products.map((p: any) => p.category).filter(Boolean))];

  return (
    <>
      <Navbar />
      <main className="pt-20 pb-12 px-4">
        <div className="max-w-7xl mx-auto">
          <div className="text-center mb-12">
            <h1 className="text-4xl font-bold mb-2">Research Compounds</h1>
            <p className="text-slate-400">Premium quality compounds for research and educational purposes. All products sold for research use only.</p>
          </div>

          <div className="flex flex-wrap gap-4 mb-8">
            <div className="relative flex-1 min-w-[250px]">
              <Search size={18} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" />
              <input type="text" placeholder="Search compounds..." value={search} onChange={(e) => setSearch(e.target.value)}
                className="w-full pl-10 pr-4 py-2.5 rounded-xl bg-surface-100 border border-surface-300 focus:border-brand-500 focus:outline-none transition" />
            </div>
            <div className="flex gap-2 flex-wrap">
              <button onClick={() => setCategory("")} className={`px-4 py-2 rounded-xl text-sm transition ${!category ? "bg-brand-600 text-white" : "bg-surface-100 hover:bg-surface-200"}`}>All</button>
              {categories.map((cat: any) => (
                <button key={cat} onClick={() => setCategory(cat)} className={`px-4 py-2 rounded-xl text-sm transition ${category === cat ? "bg-brand-600 text-white" : "bg-surface-100 hover:bg-surface-200"}`}>{cat}</button>
              ))}
            </div>
          </div>

          {loading ? (
            <div className="text-center py-20 text-slate-400">Loading...</div>
          ) : products.length === 0 ? (
            <div className="text-center py-20 text-slate-400">No products found</div>
          ) : (
            <div className="grid sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
              {products.map((product: any) => (
                <ProductCard key={product.id} product={product} />
              ))}
            </div>
          )}
        </div>
      </main>
    </>
  );
}
ENDOFFILE

# ============================================================
# PAGES — CHECKOUT
# ============================================================

cat > src/app/checkout/page.tsx << 'ENDOFFILE'
"use client";
import { useState, useEffect } from "react";
import { useCart } from "@/hooks/useCart";
import Navbar from "@/components/Navbar";
import { toast } from "sonner";
import { Lock, Trash2 } from "lucide-react";

export default function CheckoutPage() {
  const { items, removeItem, getTotal, clearCart } = useCart();
  const [form, setForm] = useState({
    customerName: "", customerEmail: "", addressStreet: "", addressCity: "",
    addressPostal: "", addressCountry: "", addressRegion: "",
    messenger: "", messengerHandle: "", notes: "",
  });
  const [couponCode, setCouponCode] = useState("");
  const [discount, setDiscount] = useState(0);
  const [shippingOptions, setShippingOptions] = useState<any[]>([]);
  const [selectedShipping, setSelectedShipping] = useState<number | null>(null);
  const [shippingCost, setShippingCost] = useState(0);
  const [loading, setLoading] = useState(false);
  const [agreed, setAgreed] = useState(false);

  useEffect(() => { fetch("/api/shipping").then((r) => r.json()).then(setShippingOptions).catch(() => {}); }, []);

  const subtotal = getTotal();
  const total = subtotal - discount + shippingCost;

  const validateCoupon = async () => {
    if (!couponCode) return;
    const res = await fetch("/api/coupons/validate", {
      method: "POST", headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ code: couponCode, orderAmount: subtotal }),
    });
    const data = await res.json();
    if (data.valid) { setDiscount(parseFloat(data.discount)); toast.success(`Coupon applied! -€${data.discount}`); }
    else toast.error(data.error);
  };

  const handleSubmit = async () => {
    if (!agreed) { toast.error("Please agree to terms"); return; }
    if (items.length === 0) { toast.error("Cart is empty"); return; }
    if (!form.customerName || !form.customerEmail || !form.addressStreet || !form.addressCity || !form.addressPostal || !form.addressCountry) {
      toast.error("Please fill all required fields"); return;
    }
    setLoading(true);
    try {
      const orderRes = await fetch("/api/orders", {
        method: "POST", headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          ...form,
          items: items.map((i) => ({ productId: i.productId, variantId: i.variantId, productName: i.productName, unitLabel: i.unitLabel, price: i.price.toString(), quantity: i.quantity })),
          couponCode: couponCode || undefined, shippingOptionId: selectedShipping,
        }),
      });
      const order = await orderRes.json();
      if (!orderRes.ok) throw new Error(order.error);
      localStorage.setItem("last_order_number", order.orderNumber);

      const payRes = await fetch("/api/oxapay/create", {
        method: "POST", headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ orderNumber: order.orderNumber, amount: parseFloat(order.totalAmount), currency: "EUR" }),
      });
      const payment = await payRes.json();
      if (!payRes.ok) throw new Error(payment.error);

      clearCart();
      window.location.href = payment.payLink;
    } catch (error: any) {
      toast.error(error.message || "Could not initiate payment");
    } finally { setLoading(false); }
  };

  return (
    <>
      <Navbar />
      <main className="pt-20 pb-12 px-4">
        <div className="max-w-5xl mx-auto grid lg:grid-cols-3 gap-8">
          <div className="lg:col-span-2 space-y-6">
            <h1 className="text-2xl font-bold">Shipping & Contact Information</h1>
            <div className="grid sm:grid-cols-2 gap-4">
              <InputField label="Full Name *" value={form.customerName} onChange={(v) => setForm({...form, customerName: v})} />
              <InputField label="Email *" type="email" value={form.customerEmail} onChange={(v) => setForm({...form, customerEmail: v})} />
            </div>
            <div className="grid sm:grid-cols-2 gap-4">
              <InputField label="Country *" value={form.addressCountry} onChange={(v) => setForm({...form, addressCountry: v})} />
              <InputField label="Region/State" value={form.addressRegion} onChange={(v) => setForm({...form, addressRegion: v})} />
            </div>
            <div className="grid sm:grid-cols-2 gap-4">
              <InputField label="City *" value={form.addressCity} onChange={(v) => setForm({...form, addressCity: v})} />
              <InputField label="Postal Code *" value={form.addressPostal} onChange={(v) => setForm({...form, addressPostal: v})} />
            </div>
            <InputField label="Street Address *" value={form.addressStreet} onChange={(v) => setForm({...form, addressStreet: v})} />
            <div className="grid sm:grid-cols-2 gap-4">
              <div>
                <label className="text-sm text-slate-400 mb-1 block">Messenger (optional)</label>
                <select value={form.messenger} onChange={(e) => setForm({...form, messenger: e.target.value})}
                  className="w-full px-4 py-2.5 rounded-xl bg-surface-100 border border-surface-300 focus:border-brand-500 focus:outline-none">
                  <option value="">Select...</option>
                  <option value="Signal">Signal</option>
                  <option value="Telegram">Telegram</option>
                  <option value="Session">Session</option>
                </select>
              </div>
              <InputField label="Handle (optional)" value={form.messengerHandle} onChange={(v) => setForm({...form, messengerHandle: v})} />
            </div>
            <div>
              <label className="text-sm text-slate-400 mb-1 block">Notes (optional)</label>
              <textarea value={form.notes} onChange={(e) => setForm({...form, notes: e.target.value})} placeholder="Special delivery instructions..."
                className="w-full px-4 py-2.5 rounded-xl bg-surface-100 border border-surface-300 focus:border-brand-500 focus:outline-none resize-y min-h-[80px]" />
            </div>

            {shippingOptions.length > 0 && (
              <div>
                <h3 className="font-bold mb-3">Shipping Method</h3>
                <div className="space-y-2">
                  {shippingOptions.map((opt: any) => (
                    <label key={opt.id} className={`flex items-center justify-between p-3 rounded-xl cursor-pointer border transition ${selectedShipping === opt.id ? "border-brand-500 bg-brand-500/10" : "border-surface-300"}`}>
                      <div className="flex items-center gap-3">
                        <input type="radio" name="shipping" checked={selectedShipping === opt.id}
                          onChange={() => { setSelectedShipping(opt.id); setShippingCost(parseFloat(opt.price)); }} className="accent-brand-500" />
                        <div>
                          <div className="font-medium">{opt.name}</div>
                          <div className="text-xs text-slate-400">{opt.estimatedDays}</div>
                        </div>
                      </div>
                      <span className="font-bold">€{parseFloat(opt.price).toFixed(2)}</span>
                    </label>
                  ))}
                </div>
              </div>
            )}

            <label className="flex items-start gap-3 text-sm">
              <input type="checkbox" checked={agreed} onChange={(e) => setAgreed(e.target.checked)} className="mt-1 accent-brand-500" />
              <span className="text-slate-400">I confirm the products are ordered strictly for <strong className="text-white">research use only</strong>. I agree to the Terms, Privacy Policy, and Disclaimer.</span>
            </label>

            <button onClick={handleSubmit} disabled={loading}
              className="w-full py-3 rounded-xl bg-gradient-to-r from-neon-green to-emerald-500 text-white font-bold flex items-center justify-center gap-2 hover:from-emerald-500 hover:to-neon-green transition disabled:opacity-50">
              <Lock size={18} />
              {loading ? "Processing..." : "Complete Order & Pay with Crypto"}
            </button>
          </div>

          <div className="space-y-4">
            <div className="glass rounded-xl p-6 sticky top-24">
              <h2 className="font-bold text-lg mb-4">Order Summary</h2>
              {items.length === 0 ? <p className="text-slate-400 text-sm">No items in cart</p> : (
                <div className="space-y-3 mb-4">
                  {items.map((item) => (
                    <div key={`${item.productId}-${item.variantId}`} className="flex justify-between items-start text-sm">
                      <div className="flex-1">
                        <div className="font-medium">{item.productName}</div>
                        <div className="text-slate-400">{item.unitLabel} × {item.quantity}</div>
                      </div>
                      <div className="flex items-center gap-2">
                        <span>€{(item.price * item.quantity).toFixed(2)}</span>
                        <button onClick={() => removeItem(item.productId, item.variantId)} className="text-red-400 hover:text-red-300"><Trash2 size={14} /></button>
                      </div>
                    </div>
                  ))}
                </div>
              )}
              <div className="border border-dashed border-neon-green/40 rounded-xl p-3 mb-4">
                <p className="text-xs text-neon-green mb-2">Have a Coupon?</p>
                <div className="flex gap-2">
                  <input value={couponCode} onChange={(e) => setCouponCode(e.target.value)} placeholder="Enter code" className="flex-1 px-3 py-1.5 rounded-lg bg-surface-200 text-sm border border-surface-300" />
                  <button onClick={validateCoupon} className="px-4 py-1.5 bg-surface-200 rounded-lg text-sm font-bold hover:bg-surface-300">Apply</button>
                </div>
              </div>
              <div className="space-y-2 text-sm border-t border-surface-300 pt-4">
                <div className="flex justify-between"><span className="text-slate-400">Subtotal</span><span>€{subtotal.toFixed(2)}</span></div>
                {discount > 0 && <div className="flex justify-between text-neon-green"><span>Discount</span><span>-€{discount.toFixed(2)}</span></div>}
                {shippingCost > 0 && <div className="flex justify-between"><span className="text-slate-400">Shipping</span><span>€{shippingCost.toFixed(2)}</span></div>}
                <div className="flex justify-between text-lg font-bold pt-2 border-t border-surface-300"><span>Total</span><span className="text-neon-green">€{total.toFixed(2)}</span></div>
              </div>
              <div className="mt-4 p-3 bg-neon-green/5 rounded-xl text-xs text-neon-green space-y-1">
                <p>✓ Secure crypto payment</p>
                <p>✓ Anonymous checkout</p>
                <p>✓ No tracking cookies</p>
              </div>
            </div>
          </div>
        </div>
      </main>
    </>
  );
}

function InputField({ label, value, onChange, type = "text" }: { label: string; value: string; onChange: (v: string) => void; type?: string }) {
  return (
    <div>
      <label className="text-sm text-slate-400 mb-1 block">{label}</label>
      <input type={type} value={value} onChange={(e) => onChange(e.target.value)}
        className="w-full px-4 py-2.5 rounded-xl bg-surface-100 border border-surface-300 focus:border-brand-500 focus:outline-none transition" />
    </div>
  );
}
ENDOFFILE

# ============================================================
# PAGES — PAYMENT SUCCESS / FAILED
# ============================================================

mkdir -p src/app/payment-success
cat > src/app/payment-success/page.tsx << 'ENDOFFILE'
"use client";
import { Suspense } from "react";
import { useSearchParams } from "next/navigation";
import Link from "next/link";
import { CheckCircle } from "lucide-react";

function Content() {
  const params = useSearchParams();
  const orderNumber = params.get("order") || (typeof window !== "undefined" ? localStorage.getItem("last_order_number") : null) || "N/A";
  return (
    <main className="min-h-screen flex items-center justify-center px-4">
      <div className="glass rounded-2xl p-8 max-w-lg w-full text-center">
        <CheckCircle className="mx-auto text-neon-green mb-4" size={64} />
        <h1 className="text-3xl font-bold mb-2">Payment Successful!</h1>
        <p className="text-slate-400 mb-4">Thank you for your order.</p>
        <div className="bg-surface-200 rounded-xl p-4 mb-6 text-left">
          <p className="text-sm text-slate-400">Order Number</p>
          <p className="text-xl font-mono font-bold text-brand-400">{orderNumber}</p>
        </div>
        <div className="bg-brand-900/20 rounded-xl p-4 mb-6 text-left text-sm space-y-2">
          <h3 className="font-bold text-brand-300">What happens next?</h3>
          <p>1. We prepare your order for shipment</p>
          <p>2. You receive a shipping confirmation</p>
          <p>3. Package shipped discreetly</p>
          <p>4. Track using order number above</p>
        </div>
        <div className="flex gap-3">
          <Link href="/shop" className="flex-1 py-2.5 rounded-xl bg-brand-600 text-white font-bold text-center">Continue Shopping</Link>
          <Link href={`/order-tracking?order=${orderNumber}`} className="flex-1 py-2.5 rounded-xl border border-brand-500/30 font-bold text-center">Track Order</Link>
        </div>
      </div>
    </main>
  );
}
export default function Page() { return <Suspense><Content /></Suspense>; }
ENDOFFILE

mkdir -p src/app/payment-failed
cat > src/app/payment-failed/page.tsx << 'ENDOFFILE'
"use client";
import Link from "next/link";
import { XCircle } from "lucide-react";

export default function PaymentFailedPage() {
  return (
    <main className="min-h-screen flex items-center justify-center px-4">
      <div className="glass rounded-2xl p-8 max-w-lg w-full text-center">
        <XCircle className="mx-auto text-red-500 mb-4" size={64} />
        <h1 className="text-3xl font-bold mb-2">Payment Failed</h1>
        <p className="text-slate-400 mb-6">Your payment could not be processed.</p>
        <div className="bg-red-900/20 rounded-xl p-4 mb-6 text-left text-sm space-y-1">
          <p>• Insufficient funds</p><p>• Transaction timeout</p><p>• Network issues</p>
        </div>
        <div className="bg-surface-200 rounded-xl p-4 mb-6 text-left text-sm space-y-2">
          <p><strong>Will I be charged?</strong> No.</p>
          <p><strong>Order reserved?</strong> 24 hours.</p>
          <p><strong>Try again?</strong> Yes, go back to cart.</p>
        </div>
        <div className="flex gap-3">
          <Link href="/checkout" className="flex-1 py-2.5 rounded-xl bg-brand-600 text-white font-bold text-center">Back to Cart</Link>
          <Link href="/shop" className="flex-1 py-2.5 rounded-xl border border-brand-500/30 font-bold text-center">Back to Shop</Link>
        </div>
      </div>
    </main>
  );
}
ENDOFFILE

# ============================================================
# PAGES — SUPPORT
# ============================================================

mkdir -p src/app/support
cat > src/app/support/page.tsx << 'ENDOFFILE'
"use client";
import { useState } from "react";
import Navbar from "@/components/Navbar";
import { toast } from "sonner";

export default function SupportPage() {
  const [form, setForm] = useState({ email: "", name: "", subject: "", orderNumber: "", message: "" });
  const [submitted, setSubmitted] = useState(false);
  const [ticketNum, setTicketNum] = useState("");

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!form.email || !form.subject || !form.message) { toast.error("Fill required fields"); return; }
    const res = await fetch("/api/tickets", {
      method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(form),
    });
    const data = await res.json();
    if (res.ok) { setTicketNum(data.ticketNumber); setSubmitted(true); }
    else toast.error("Failed to create ticket");
  };

  return (
    <>
      <Navbar />
      <main className="pt-20 pb-12 px-4">
        <div className="max-w-xl mx-auto">
          <h1 className="text-3xl font-bold mb-6 text-center">Support</h1>
          {submitted ? (
            <div className="glass rounded-2xl p-8 text-center">
              <div className="text-4xl mb-4">✅</div>
              <h2 className="text-xl font-bold mb-2">Ticket Created!</h2>
              <p className="text-slate-400 mb-4">Your ticket number:</p>
              <p className="text-2xl font-mono font-bold text-brand-400">{ticketNum}</p>
              <p className="text-sm text-slate-400 mt-4">We will respond via email.</p>
            </div>
          ) : (
            <form onSubmit={handleSubmit} className="glass rounded-2xl p-6 space-y-4">
              <div>
                <label className="text-sm text-slate-400 mb-1 block">Email *</label>
                <input type="email" value={form.email} onChange={(e) => setForm({...form, email: e.target.value})} required
                  className="w-full px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300 focus:border-brand-500 focus:outline-none" />
              </div>
              <div>
                <label className="text-sm text-slate-400 mb-1 block">Name</label>
                <input value={form.name} onChange={(e) => setForm({...form, name: e.target.value})}
                  className="w-full px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300 focus:border-brand-500 focus:outline-none" />
              </div>
              <div>
                <label className="text-sm text-slate-400 mb-1 block">Order Number (optional)</label>
                <input value={form.orderNumber} onChange={(e) => setForm({...form, orderNumber: e.target.value})} placeholder="ORD-000001"
                  className="w-full px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300 focus:border-brand-500 focus:outline-none" />
              </div>
              <div>
                <label className="text-sm text-slate-400 mb-1 block">Subject *</label>
                <input value={form.subject} onChange={(e) => setForm({...form, subject: e.target.value})} required
                  className="w-full px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300 focus:border-brand-500 focus:outline-none" />
              </div>
              <div>
                <label className="text-sm text-slate-400 mb-1 block">Message *</label>
                <textarea value={form.message} onChange={(e) => setForm({...form, message: e.target.value})} required rows={5}
                  className="w-full px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300 focus:border-brand-500 focus:outline-none" />
              </div>
              <button type="submit" className="w-full py-3 rounded-xl bg-brand-600 text-white font-bold hover:bg-brand-500 transition">Submit Ticket</button>
            </form>
          )}
        </div>
      </main>
    </>
  );
}
ENDOFFILE

# ============================================================
# PAGES — ORDER TRACKING
# ============================================================

mkdir -p src/app/order-tracking
cat > src/app/order-tracking/page.tsx << 'ENDOFFILE'
"use client";
import { useState, useEffect, Suspense } from "react";
import { useSearchParams } from "next/navigation";
import Navbar from "@/components/Navbar";

function TrackContent() {
  const params = useSearchParams();
  const [orderNum, setOrderNum] = useState(params.get("order") || "");
  const [order, setOrder] = useState<any>(null);
  const [error, setError] = useState("");

  const search = async () => {
    if (!orderNum) return;
    setError("");
    const res = await fetch(`/api/orders?orderNumber=${orderNum}`);
    if (res.ok) setOrder(await res.json());
    else { setOrder(null); setError("Order not found"); }
  };

  useEffect(() => { if (orderNum) search(); }, []);

  return (
    <>
      <Navbar />
      <main className="pt-20 pb-12 px-4">
        <div className="max-w-xl mx-auto">
          <h1 className="text-3xl font-bold mb-6 text-center">Track Your Order</h1>
          <div className="glass rounded-2xl p-6 mb-6">
            <div className="flex gap-3">
              <input value={orderNum} onChange={(e) => setOrderNum(e.target.value)} placeholder="ORD-000001"
                className="flex-1 px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300 focus:border-brand-500 focus:outline-none font-mono" />
              <button onClick={search} className="px-6 py-2.5 bg-brand-600 rounded-xl font-bold hover:bg-brand-500 transition">Track</button>
            </div>
          </div>
          {error && <div className="glass rounded-xl p-4 text-center text-red-400">{error}</div>}
          {order && (
            <div className="glass rounded-2xl p-6 space-y-4">
              <div className="flex justify-between">
                <span className="text-slate-400">Order</span>
                <span className="font-mono font-bold text-brand-400">{order.orderNumber}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-slate-400">Status</span>
                <span className="px-3 py-1 rounded-lg text-sm bg-brand-500/20 text-brand-300">{order.orderStatus?.replace(/_/g, " ")}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-slate-400">Payment</span>
                <span className={order.paymentStatus === "paid" ? "text-neon-green" : "text-yellow-400"}>{order.paymentStatus}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-slate-400">Total</span>
                <span className="font-bold">€{parseFloat(order.totalAmount).toFixed(2)}</span>
              </div>
              <div className="border-t border-surface-300 pt-4">
                <h3 className="font-bold mb-2">Items</h3>
                {order.items?.map((item: any) => (
                  <div key={item.id} className="flex justify-between text-sm py-1">
                    <span>{item.quantity}× {item.productName} {item.unitLabel && `(${item.unitLabel})`}</span>
                    <span>€{parseFloat(item.lineTotal).toFixed(2)}</span>
                  </div>
                ))}
              </div>
            </div>
          )}
        </div>
      </main>
    </>
  );
}
export default function Page() { return <Suspense><TrackContent /></Suspense>; }
ENDOFFILE

# ============================================================
# API ROUTES
# ============================================================

# Auth
mkdir -p src/app/api/auth/login
cat > src/app/api/auth/login/route.ts << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { users } from "@/lib/schema";
import { eq } from "drizzle-orm";
import { verifyPassword, generateToken } from "@/lib/auth";

export async function POST(req: NextRequest) {
  try {
    const { email, password } = await req.json();
    const [user] = await db.select().from(users).where(eq(users.email, email)).limit(1);
    if (!user) return NextResponse.json({ error: "Invalid credentials" }, { status: 401 });
    const valid = await verifyPassword(password, user.passwordHash);
    if (!valid) return NextResponse.json({ error: "Invalid credentials" }, { status: 401 });
    const token = generateToken({ id: user.id, email: user.email, role: user.role, name: user.name });
    const response = NextResponse.json({ user: { id: user.id, email: user.email, role: user.role, name: user.name }, token });
    response.cookies.set("auth_token", token, { httpOnly: true, secure: process.env.NODE_ENV === "production", sameSite: "lax", maxAge: 86400, path: "/" });
    return response;
  } catch { return NextResponse.json({ error: "Login failed" }, { status: 500 }); }
}
ENDOFFILE

mkdir -p src/app/api/auth/me
cat > src/app/api/auth/me/route.ts << 'ENDOFFILE'
import { NextResponse } from "next/server";
import { getAuthUser } from "@/lib/auth";

export async function GET() {
  const user = await getAuthUser();
  if (!user) return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
  return NextResponse.json({ user });
}
ENDOFFILE

# Products
mkdir -p src/app/api/products
cat > src/app/api/products/route.ts << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { products, productVariants } from "@/lib/schema";
import { requireAdmin } from "@/lib/auth";

export async function GET(req: NextRequest) {
  const { searchParams } = new URL(req.url);
  const category = searchParams.get("category");
  const search = searchParams.get("search");

  const result = await db.query.products.findMany({
    where: (p, { eq, and, ilike }) => {
      const conds: any[] = [eq(p.active, true)];
      if (category) conds.push(eq(p.category, category));
      if (search) conds.push(ilike(p.name, `%${search}%`));
      return and(...conds);
    },
    with: { variants: { where: (v: any, { eq }: any) => eq(v.active, true), orderBy: (v: any, { asc }: any) => [asc(v.unitValue)] } },
    orderBy: (p, { asc }) => [asc(p.sortOrder)],
  });
  return NextResponse.json(result);
}

export async function POST(req: NextRequest) {
  try {
    await requireAdmin();
    const body = await req.json();
    const [product] = await db.insert(products).values({ name: body.name, description: body.description, imageUrl: body.imageUrl, category: body.category, active: body.active ?? true, sortOrder: body.sortOrder ?? 0 }).returning();
    if (body.variants?.length) {
      await db.insert(productVariants).values(body.variants.map((v: any) => ({ productId: product.id, unitLabel: v.unitLabel, unitValue: v.unitValue, price: v.price, stock: v.stock ?? 0, sku: v.sku })));
    }
    return NextResponse.json(product, { status: 201 });
  } catch (e: any) {
    if (e.message === "Unauthorized") return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    return NextResponse.json({ error: "Failed" }, { status: 500 });
  }
}
ENDOFFILE

mkdir -p "src/app/api/products/[id]"
cat > "src/app/api/products/[id]/route.ts" << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { products, productVariants } from "@/lib/schema";
import { eq } from "drizzle-orm";
import { requireAdmin } from "@/lib/auth";

export async function GET(req: NextRequest, { params }: { params: { id: string } }) {
  const product = await db.query.products.findFirst({ where: eq(products.id, parseInt(params.id)), with: { variants: true } });
  if (!product) return NextResponse.json({ error: "Not found" }, { status: 404 });
  return NextResponse.json(product);
}

export async function PUT(req: NextRequest, { params }: { params: { id: string } }) {
  try {
    await requireAdmin();
    const body = await req.json();
    const id = parseInt(params.id);
    const [updated] = await db.update(products).set({ name: body.name, description: body.description, imageUrl: body.imageUrl, category: body.category, active: body.active, sortOrder: body.sortOrder, updatedAt: new Date() }).where(eq(products.id, id)).returning();
    if (body.variants) {
      await db.delete(productVariants).where(eq(productVariants.productId, id));
      if (body.variants.length) await db.insert(productVariants).values(body.variants.map((v: any) => ({ productId: id, unitLabel: v.unitLabel, unitValue: v.unitValue, price: v.price, stock: v.stock ?? 0, sku: v.sku, active: v.active ?? true })));
    }
    return NextResponse.json(updated);
  } catch (e: any) {
    if (e.message === "Unauthorized") return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    return NextResponse.json({ error: "Failed" }, { status: 500 });
  }
}

export async function DELETE(req: NextRequest, { params }: { params: { id: string } }) {
  try {
    await requireAdmin();
    await db.update(products).set({ active: false }).where(eq(products.id, parseInt(params.id)));
    return NextResponse.json({ success: true });
  } catch (e: any) {
    if (e.message === "Unauthorized") return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    return NextResponse.json({ error: "Failed" }, { status: 500 });
  }
}
ENDOFFILE

# Orders
mkdir -p src/app/api/orders
cat > src/app/api/orders/route.ts << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { orders, orderItems, coupons, shippingOptions } from "@/lib/schema";
import { eq, desc, sql, and } from "drizzle-orm";
import { requireAdmin } from "@/lib/auth";

async function generateOrderNumber(): Promise<string> {
  const [result] = await db.select({ count: sql<number>`count(*)::int` }).from(orders);
  return `ORD-${String((result?.count || 0) + 1).padStart(6, "0")}`;
}

export async function GET(req: NextRequest) {
  const { searchParams } = new URL(req.url);
  const email = searchParams.get("email");
  const orderNumber = searchParams.get("orderNumber");
  const status = searchParams.get("status");

  if (orderNumber) {
    const order = await db.query.orders.findFirst({ where: eq(orders.orderNumber, orderNumber), with: { items: true } });
    if (!order) return NextResponse.json({ error: "Not found" }, { status: 404 });
    return NextResponse.json(order);
  }

  try {
    await requireAdmin();
    const where = status && status !== "all" ? eq(orders.orderStatus, status) : undefined;
    const result = await db.query.orders.findMany({ where, with: { items: true }, orderBy: [desc(orders.createdAt)] });
    return NextResponse.json(result);
  } catch {
    if (email) {
      const result = await db.query.orders.findMany({ where: eq(orders.customerEmail, email), with: { items: true }, orderBy: [desc(orders.createdAt)] });
      return NextResponse.json(result);
    }
    return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
  }
}

export async function POST(req: NextRequest) {
  try {
    const body = await req.json();
    const orderNumber = await generateOrderNumber();
    let subtotal = 0;
    const itemsToInsert: any[] = [];
    for (const item of body.items) {
      const lineTotal = parseFloat(item.price) * item.quantity;
      subtotal += lineTotal;
      itemsToInsert.push({ productId: item.productId, variantId: item.variantId || null, productName: item.productName, unitLabel: item.unitLabel || null, quantity: item.quantity, unitPrice: item.price, lineTotal: lineTotal.toFixed(2) });
    }
    let discountAmount = 0;
    if (body.couponCode) {
      const [coupon] = await db.select().from(coupons).where(and(eq(coupons.code, body.couponCode), eq(coupons.active, true))).limit(1);
      if (coupon) {
        discountAmount = coupon.discountType === "percentage" ? subtotal * (parseFloat(coupon.discountValue) / 100) : parseFloat(coupon.discountValue);
        await db.update(coupons).set({ usedCount: sql`${coupons.usedCount} + 1` }).where(eq(coupons.id, coupon.id));
      }
    }
    let shippingCost = 0;
    if (body.shippingOptionId) {
      const [shipping] = await db.select().from(shippingOptions).where(eq(shippingOptions.id, body.shippingOptionId)).limit(1);
      if (shipping) shippingCost = parseFloat(shipping.price);
    }
    const totalAmount = subtotal - discountAmount + shippingCost;
    const [order] = await db.insert(orders).values({
      orderNumber, customerName: body.customerName, customerEmail: body.customerEmail,
      addressStreet: body.addressStreet, addressCity: body.addressCity, addressPostal: body.addressPostal,
      addressCountry: body.addressCountry, addressRegion: body.addressRegion,
      messenger: body.messenger, messengerHandle: body.messengerHandle, notes: body.notes,
      subtotal: subtotal.toFixed(2), shippingCost: shippingCost.toFixed(2), discountAmount: discountAmount.toFixed(2),
      totalAmount: totalAmount.toFixed(2), currency: "EUR", paymentStatus: "pending", orderStatus: "new",
      couponCode: body.couponCode, shippingOptionId: body.shippingOptionId,
    }).returning();
    await db.insert(orderItems).values(itemsToInsert.map((item) => ({ ...item, orderId: order.id })));
    return NextResponse.json({ orderNumber: order.orderNumber, totalAmount: order.totalAmount, id: order.id }, { status: 201 });
  } catch (error) {
    console.error("Order error:", error);
    return NextResponse.json({ error: "Failed to create order" }, { status: 500 });
  }
}
ENDOFFILE

mkdir -p "src/app/api/orders/[id]"
cat > "src/app/api/orders/[id]/route.ts" << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { orders } from "@/lib/schema";
import { eq } from "drizzle-orm";
import { requireAdmin } from "@/lib/auth";

export async function PUT(req: NextRequest, { params }: { params: { id: string } }) {
  try {
    await requireAdmin();
    const body = await req.json();
    const [updated] = await db.update(orders).set({ orderStatus: body.orderStatus, paymentStatus: body.paymentStatus, updatedAt: new Date() }).where(eq(orders.id, parseInt(params.id))).returning();
    return NextResponse.json(updated);
  } catch (e: any) {
    if (e.message === "Unauthorized") return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    return NextResponse.json({ error: "Failed" }, { status: 500 });
  }
}
ENDOFFILE

mkdir -p "src/app/api/orders/[id]/packlist"
cat > "src/app/api/orders/[id]/packlist/route.ts" << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { orders } from "@/lib/schema";
import { eq } from "drizzle-orm";
import { requireAdmin } from "@/lib/auth";
import { generatePacklistPDF } from "@/lib/pdf";

export async function GET(req: NextRequest, { params }: { params: { id: string } }) {
  try {
    await requireAdmin();
    const order = await db.query.orders.findFirst({ where: eq(orders.id, parseInt(params.id)), with: { items: true } });
    if (!order) return NextResponse.json({ error: "Not found" }, { status: 404 });
    const pdf = generatePacklistPDF({
      orderNumber: order.orderNumber, customerName: order.customerName,
      addressStreet: order.addressStreet, addressCity: order.addressCity,
      addressPostal: order.addressPostal, addressCountry: order.addressCountry,
      items: order.items.map((i) => ({ productName: i.productName, unitLabel: i.unitLabel, quantity: i.quantity, unitPrice: i.unitPrice, lineTotal: i.lineTotal })),
      totalAmount: order.totalAmount, createdAt: order.createdAt,
    });
    return new NextResponse(pdf, { headers: { "Content-Type": "application/pdf", "Content-Disposition": `attachment; filename=packlist-${order.orderNumber}.pdf` } });
  } catch (e: any) {
    if (e.message === "Unauthorized") return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    return NextResponse.json({ error: "Failed" }, { status: 500 });
  }
}
ENDOFFILE

# OxaPay
mkdir -p src/app/api/oxapay/create
cat > src/app/api/oxapay/create/route.ts << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { createOxaPayPayment } from "@/lib/oxapay";

export async function POST(req: NextRequest) {
  try {
    const { orderNumber, amount, currency } = await req.json();
    const result = await createOxaPayPayment({ orderId: orderNumber, amount: parseFloat(amount), currency: currency || "EUR", description: `Order ${orderNumber}` });
    if (result.result === 100) return NextResponse.json({ trackId: result.trackId, payLink: result.payLink });
    return NextResponse.json({ error: result.message }, { status: 400 });
  } catch { return NextResponse.json({ error: "Payment creation failed" }, { status: 500 }); }
}
ENDOFFILE

mkdir -p src/app/api/oxapay/callback
cat > src/app/api/oxapay/callback/route.ts << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { orders } from "@/lib/schema";
import { eq } from "drizzle-orm";

export async function POST(req: NextRequest) {
  try {
    const payload = await req.json();
    console.log("OxaPay callback:", JSON.stringify(payload));
    const { status, orderId, trackId } = payload;
    if (!orderId) return NextResponse.json({ message: "Missing orderId" }, { status: 400 });
    let paymentStatus = "pending", orderStatus = "new";
    if (status === "Paid" || status === "Confirming") { paymentStatus = "paid"; orderStatus = "paid_not_shipped"; }
    else if (status === "Failed" || status === "Expired") { paymentStatus = "failed"; orderStatus = "cancelled"; }
    await db.update(orders).set({ paymentStatus, orderStatus, oxapayTrackId: trackId || null, updatedAt: new Date() }).where(eq(orders.orderNumber, orderId));
    return NextResponse.json({ message: "OK" });
  } catch { return NextResponse.json({ error: "Failed" }, { status: 500 }); }
}
ENDOFFILE

# Coupons
mkdir -p src/app/api/coupons
cat > src/app/api/coupons/route.ts << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { coupons } from "@/lib/schema";
import { eq } from "drizzle-orm";
import { requireAdmin } from "@/lib/auth";

export async function GET() {
  try { await requireAdmin(); const result = await db.select().from(coupons); return NextResponse.json(result); }
  catch { return NextResponse.json({ error: "Unauthorized" }, { status: 401 }); }
}

export async function POST(req: NextRequest) {
  try {
    await requireAdmin();
    const body = await req.json();
    const [coupon] = await db.insert(coupons).values({ code: body.code.toUpperCase(), discountType: body.discountType, discountValue: body.discountValue, minOrderAmount: body.minOrderAmount, maxUses: body.maxUses, expiresAt: body.expiresAt ? new Date(body.expiresAt) : null }).returning();
    return NextResponse.json(coupon, { status: 201 });
  } catch (e: any) {
    if (e.message === "Unauthorized") return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    return NextResponse.json({ error: "Failed" }, { status: 500 });
  }
}
ENDOFFILE

mkdir -p src/app/api/coupons/validate
cat > src/app/api/coupons/validate/route.ts << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { coupons } from "@/lib/schema";
import { eq, and } from "drizzle-orm";

export async function POST(req: NextRequest) {
  const { code, orderAmount } = await req.json();
  const [coupon] = await db.select().from(coupons).where(and(eq(coupons.code, code.toUpperCase()), eq(coupons.active, true))).limit(1);
  if (!coupon) return NextResponse.json({ valid: false, error: "Invalid coupon code" });
  if (coupon.expiresAt && new Date(coupon.expiresAt) < new Date()) return NextResponse.json({ valid: false, error: "Coupon expired" });
  if (coupon.maxUses && coupon.usedCount >= coupon.maxUses) return NextResponse.json({ valid: false, error: "Usage limit reached" });
  if (coupon.minOrderAmount && orderAmount < parseFloat(coupon.minOrderAmount)) return NextResponse.json({ valid: false, error: `Min order: €${coupon.minOrderAmount}` });
  let discount = coupon.discountType === "percentage" ? orderAmount * (parseFloat(coupon.discountValue) / 100) : parseFloat(coupon.discountValue);
  return NextResponse.json({ valid: true, discount: Math.min(discount, orderAmount).toFixed(2), discountType: coupon.discountType, discountValue: coupon.discountValue });
}
ENDOFFILE

# Tickets
mkdir -p src/app/api/tickets
cat > src/app/api/tickets/route.ts << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { supportTickets, ticketMessages } from "@/lib/schema";
import { eq, desc, sql } from "drizzle-orm";
import { requireAdmin } from "@/lib/auth";

async function genTicketNum(): Promise<string> {
  const [r] = await db.select({ count: sql<number>`count(*)::int` }).from(supportTickets);
  return `TKT-${String((r?.count || 0) + 1).padStart(5, "0")}`;
}

export async function GET(req: NextRequest) {
  const { searchParams } = new URL(req.url);
  const email = searchParams.get("email");
  try {
    await requireAdmin();
    return NextResponse.json(await db.query.supportTickets.findMany({ with: { messages: true }, orderBy: [desc(supportTickets.createdAt)] }));
  } catch {
    if (email) return NextResponse.json(await db.query.supportTickets.findMany({ where: eq(supportTickets.email, email), with: { messages: true }, orderBy: [desc(supportTickets.createdAt)] }));
    return NextResponse.json({ error: "Provide email or auth" }, { status: 400 });
  }
}

export async function POST(req: NextRequest) {
  try {
    const body = await req.json();
    const ticketNumber = await genTicketNum();
    const [ticket] = await db.insert(supportTickets).values({ ticketNumber, email: body.email, name: body.name, subject: body.subject, orderNumber: body.orderNumber }).returning();
    if (body.message) await db.insert(ticketMessages).values({ ticketId: ticket.id, senderType: "customer", message: body.message });
    return NextResponse.json(ticket, { status: 201 });
  } catch { return NextResponse.json({ error: "Failed" }, { status: 500 }); }
}
ENDOFFILE

mkdir -p "src/app/api/tickets/[id]/messages"
cat > "src/app/api/tickets/[id]/messages/route.ts" << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { ticketMessages, supportTickets } from "@/lib/schema";
import { eq } from "drizzle-orm";

export async function POST(req: NextRequest, { params }: { params: { id: string } }) {
  try {
    const body = await req.json();
    const ticketId = parseInt(params.id);
    const [msg] = await db.insert(ticketMessages).values({ ticketId, senderType: body.senderType || "customer", message: body.message }).returning();
    await db.update(supportTickets).set({ updatedAt: new Date() }).where(eq(supportTickets.id, ticketId));
    return NextResponse.json(msg, { status: 201 });
  } catch { return NextResponse.json({ error: "Failed" }, { status: 500 }); }
}
ENDOFFILE

# Analytics
mkdir -p src/app/api/analytics
cat > src/app/api/analytics/route.ts << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { orders, orderItems, products } from "@/lib/schema";
import { sql, eq, gte, desc } from "drizzle-orm";
import { requireAdmin } from "@/lib/auth";

export async function GET(req: NextRequest) {
  try {
    await requireAdmin();
    const { searchParams } = new URL(req.url);
    const days = parseInt(searchParams.get("days") || "30");
    const since = new Date(); since.setDate(since.getDate() - days);

    const [stats] = await db.select({
      totalRevenue: sql<string>`COALESCE(SUM(CASE WHEN payment_status='paid' THEN total_amount::numeric ELSE 0 END),0)::text`,
      totalOrders: sql<number>`count(*)::int`,
      paidOrders: sql<number>`COALESCE(SUM(CASE WHEN payment_status='paid' THEN 1 ELSE 0 END),0)::int`,
      pendingShipments: sql<number>`COALESCE(SUM(CASE WHEN order_status='paid_not_shipped' THEN 1 ELSE 0 END),0)::int`,
    }).from(orders);

    const salesTimeline = await db.select({
      date: sql<string>`to_char(created_at,'YYYY-MM-DD')`,
      revenue: sql<string>`COALESCE(SUM(CASE WHEN payment_status='paid' THEN total_amount::numeric ELSE 0 END),0)::text`,
      orders: sql<number>`count(*)::int`,
    }).from(orders).where(gte(orders.createdAt, since)).groupBy(sql`to_char(created_at,'YYYY-MM-DD')`).orderBy(sql`to_char(created_at,'YYYY-MM-DD')`);

    const topProducts = await db.select({
      productName: orderItems.productName,
      totalSold: sql<number>`SUM(quantity)::int`,
      totalRevenue: sql<string>`SUM(line_total::numeric)::text`,
    }).from(orderItems).innerJoin(orders, eq(orderItems.orderId, orders.id)).where(eq(orders.paymentStatus, "paid")).groupBy(orderItems.productName).orderBy(desc(sql`SUM(quantity)`)).limit(10);

    const [pc] = await db.select({ count: sql<number>`count(*)::int` }).from(products).where(eq(products.active, true));

    return NextResponse.json({ overview: { ...stats, totalProducts: pc?.count || 0 }, salesTimeline, topProducts });
  } catch (e: any) {
    if (e.message === "Unauthorized") return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    return NextResponse.json({ error: "Failed" }, { status: 500 });
  }
}
ENDOFFILE

# Settings
mkdir -p src/app/api/settings
cat > src/app/api/settings/route.ts << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { shopSettings } from "@/lib/schema";
import { eq } from "drizzle-orm";
import { requireAdmin } from "@/lib/auth";

export async function GET() {
  const settings = await db.select().from(shopSettings);
  const result: Record<string, string> = {};
  settings.forEach((s) => { result[s.key] = s.value || ""; });
  return NextResponse.json(result);
}

export async function PUT(req: NextRequest) {
  try {
    await requireAdmin();
    const body = await req.json();
    for (const [key, value] of Object.entries(body)) {
      const [existing] = await db.select().from(shopSettings).where(eq(shopSettings.key, key)).limit(1);
      if (existing) await db.update(shopSettings).set({ value: String(value), updatedAt: new Date() }).where(eq(shopSettings.key, key));
      else await db.insert(shopSettings).values({ key, value: String(value) });
    }
    return NextResponse.json({ success: true });
  } catch (e: any) {
    if (e.message === "Unauthorized") return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    return NextResponse.json({ error: "Failed" }, { status: 500 });
  }
}
ENDOFFILE

# Shipping
mkdir -p src/app/api/shipping
cat > src/app/api/shipping/route.ts << 'ENDOFFILE'
import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { shippingOptions } from "@/lib/schema";
import { eq, asc } from "drizzle-orm";
import { requireAdmin } from "@/lib/auth";

export async function GET() {
  return NextResponse.json(await db.select().from(shippingOptions).where(eq(shippingOptions.active, true)).orderBy(asc(shippingOptions.sortOrder)));
}

export async function POST(req: NextRequest) {
  try {
    await requireAdmin();
    const body = await req.json();
    const [option] = await db.insert(shippingOptions).values(body).returning();
    return NextResponse.json(option, { status: 201 });
  } catch (e: any) {
    if (e.message === "Unauthorized") return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    return NextResponse.json({ error: "Failed" }, { status: 500 });
  }
}
ENDOFFILE

# ============================================================
# ADMIN PAGES
# ============================================================

mkdir -p src/app/admin/login
mkdir -p src/app/admin/dashboard
mkdir -p src/app/admin/orders
mkdir -p src/app/admin/products
mkdir -p src/app/admin/packlist
mkdir -p src/app/admin/tickets
mkdir -p src/app/admin/coupons
mkdir -p src/app/admin/settings

# Admin Layout
cat > src/app/admin/layout.tsx << 'ENDOFFILE'
"use client";
import { useEffect, useState } from "react";
import { useRouter, usePathname } from "next/navigation";
import Link from "next/link";
import { LayoutDashboard, Package, ShoppingCart, BarChart3, MessageSquare, Tags, Settings, LogOut, Store } from "lucide-react";

const navItems = [
  { href: "/admin/dashboard", icon: LayoutDashboard, label: "Dashboard" },
  { href: "/admin/orders", icon: ShoppingCart, label: "Orders" },
  { href: "/admin/packlist", icon: Package, label: "Pack List" },
  { href: "/admin/products", icon: Store, label: "Products" },
  { href: "/admin/tickets", icon: MessageSquare, label: "Tickets" },
  { href: "/admin/coupons", icon: Tags, label: "Coupons" },
  { href: "/admin/settings", icon: Settings, label: "Settings" },
];

export default function AdminLayout({ children }: { children: React.ReactNode }) {
  const [user, setUser] = useState<any>(null);
  const [loading, setLoading] = useState(true);
  const router = useRouter();
  const pathname = usePathname();

  useEffect(() => {
    if (pathname === "/admin/login") { setLoading(false); return; }
    fetch("/api/auth/me").then((r) => { if (!r.ok) throw new Error(); return r.json(); })
      .then((d) => { if (d.user.role !== "admin") throw new Error(); setUser(d.user); })
      .catch(() => router.push("/admin/login"))
      .finally(() => setLoading(false));
  }, [pathname, router]);

  if (pathname === "/admin/login") return children;
  if (loading) return <div className="min-h-screen flex items-center justify-center">Loading...</div>;
  if (!user) return null;

  return (
    <div className="flex min-h-screen">
      <aside className="w-64 bg-surface-50 border-r border-surface-200 flex flex-col">
        <div className="p-4 border-b border-surface-200">
          <Link href="/admin/dashboard" className="flex items-center gap-2">
            <div className="h-8 w-8 rounded-lg bg-gradient-to-r from-brand-600 to-brand-400 flex items-center justify-center text-white font-bold text-xs">A5</div>
            <span className="font-bold"><span className="text-brand-400">Crypto</span>Market</span>
          </Link>
        </div>
        <nav className="flex-1 p-3 space-y-1">
          {navItems.map((item) => {
            const active = pathname === item.href;
            return (
              <Link key={item.href} href={item.href} className={`flex items-center gap-3 px-3 py-2.5 rounded-xl text-sm transition ${active ? "bg-brand-600/20 text-brand-400" : "text-slate-400 hover:bg-surface-200"}`}>
                <item.icon size={18} />{item.label}
              </Link>
            );
          })}
        </nav>
        <div className="p-3 border-t border-surface-200 space-y-1">
          <Link href="/shop" className="flex items-center gap-3 px-3 py-2.5 rounded-xl text-sm text-slate-400 hover:bg-surface-200">
            <Store size={18} />View Shop
          </Link>
          <button onClick={() => { document.cookie = "auth_token=; Max-Age=0; path=/"; router.push("/admin/login"); }}
            className="flex items-center gap-3 px-3 py-2.5 rounded-xl text-sm text-red-400 hover:bg-red-500/10 w-full">
            <LogOut size={18} />Logout
          </button>
        </div>
      </aside>
      <main className="flex-1 p-6 overflow-auto"><div className="max-w-7xl mx-auto">{children}</div></main>
    </div>
  );
}
ENDOFFILE

# Admin Login
cat > src/app/admin/login/page.tsx << 'ENDOFFILE'
"use client";
import { useState } from "react";
import { useRouter } from "next/navigation";
import { toast } from "sonner";
import { Lock } from "lucide-react";

export default function AdminLoginPage() {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [loading, setLoading] = useState(false);
  const router = useRouter();

  const handleLogin = async (e: React.FormEvent) => {
    e.preventDefault(); setLoading(true);
    try {
      const res = await fetch("/api/auth/login", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ email, password }) });
      const data = await res.json();
      if (!res.ok) throw new Error(data.error);
      router.push("/admin/dashboard");
    } catch (err: any) { toast.error(err.message || "Login failed"); }
    finally { setLoading(false); }
  };

  return (
    <main className="min-h-screen flex items-center justify-center px-4" style={{ background: "linear-gradient(135deg, #0a0e1a 0%, #1a1040 50%, #0a0e1a 100%)" }}>
      <form onSubmit={handleLogin} className="glass rounded-2xl p-8 w-full max-w-md">
        <div className="text-center mb-6">
          <div className="w-16 h-16 bg-gradient-to-r from-brand-600 to-neon-blue rounded-2xl flex items-center justify-center mx-auto mb-4"><Lock className="text-white" size={28} /></div>
          <h1 className="text-2xl font-bold">Admin Login</h1>
        </div>
        <div className="space-y-4">
          <div><label className="text-sm text-slate-400 mb-1 block">Email</label>
            <input type="email" value={email} onChange={(e) => setEmail(e.target.value)} required className="w-full px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300 focus:border-brand-500 focus:outline-none" /></div>
          <div><label className="text-sm text-slate-400 mb-1 block">Password</label>
            <input type="password" value={password} onChange={(e) => setPassword(e.target.value)} required className="w-full px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300 focus:border-brand-500 focus:outline-none" /></div>
          <button type="submit" disabled={loading} className="w-full py-3 rounded-xl bg-gradient-to-r from-brand-600 to-neon-blue text-white font-bold hover:opacity-90 transition disabled:opacity-50">
            {loading ? "Logging in..." : "Login"}
          </button>
        </div>
      </form>
    </main>
  );
}
ENDOFFILE

# Admin redirect page
cat > src/app/admin/page.tsx << 'ENDOFFILE'
import { redirect } from "next/navigation";
export default function AdminPage() { redirect("/admin/dashboard"); }
ENDOFFILE

# Admin Dashboard
cat > src/app/admin/dashboard/page.tsx << 'ENDOFFILE'
"use client";
import { useEffect, useState } from "react";
import Link from "next/link";
import { DollarSign, Package, Truck, ShoppingBag } from "lucide-react";

export default function AdminDashboard() {
  const [analytics, setAnalytics] = useState<any>(null);
  const [recent, setRecent] = useState<any[]>([]);

  useEffect(() => {
    fetch("/api/analytics?days=30").then((r) => r.json()).then(setAnalytics).catch(() => {});
    fetch("/api/orders?status=all").then((r) => r.json()).then((d) => setRecent(Array.isArray(d) ? d.slice(0, 10) : [])).catch(() => {});
  }, []);

  const o = analytics?.overview || {};
  const stats = [
    { label: "Total Revenue", value: `€${parseFloat(o.totalRevenue || 0).toFixed(2)}`, icon: DollarSign, color: "text-neon-green" },
    { label: "Total Orders", value: o.totalOrders || 0, icon: Package, color: "text-brand-400" },
    { label: "Pending Shipments", value: o.pendingShipments || 0, icon: Truck, color: "text-yellow-400" },
    { label: "Products", value: o.totalProducts || 0, icon: ShoppingBag, color: "text-neon-blue" },
  ];

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-bold">Dashboard</h1>
      <div className="grid sm:grid-cols-2 lg:grid-cols-4 gap-4">
        {stats.map((s) => (
          <div key={s.label} className="glass rounded-xl p-5">
            <div className="flex items-center justify-between mb-2">
              <span className="text-xs text-slate-400 uppercase">{s.label}</span><s.icon size={20} className={s.color} />
            </div>
            <div className={`text-2xl font-bold ${s.color}`}>{s.value}</div>
          </div>
        ))}
      </div>

      <div className="glass rounded-xl p-6">
        <div className="flex items-center justify-between mb-4">
          <h2 className="font-bold">📦 Recent Orders</h2>
          <Link href="/admin/orders" className="text-sm text-brand-400 hover:underline">View all →</Link>
        </div>
        {recent.length === 0 ? <p className="text-slate-400 text-center py-8">No orders yet</p> : (
          <div className="overflow-x-auto">
            <table className="w-full text-sm">
              <thead><tr className="text-slate-400 border-b border-surface-200">
                <th className="text-left pb-3">Order</th><th className="text-left pb-3">Customer</th>
                <th className="text-left pb-3">Total</th><th className="text-left pb-3">Status</th>
              </tr></thead>
              <tbody>{recent.map((o: any) => (
                <tr key={o.id} className="border-b border-surface-200/50">
                  <td className="py-3 font-mono text-brand-400">{o.orderNumber}</td>
                  <td className="py-3">{o.customerName}</td>
                  <td className="py-3">€{parseFloat(o.totalAmount).toFixed(2)}</td>
                  <td className="py-3"><span className="px-2 py-1 rounded text-xs bg-brand-500/20 text-brand-300">{o.orderStatus?.replace(/_/g," ")}</span></td>
                </tr>
              ))}</tbody>
            </table>
          </div>
        )}
      </div>

      <div className="glass rounded-xl p-6">
        <h2 className="font-bold mb-4">⚡ Quick Actions</h2>
        <div className="grid sm:grid-cols-4 gap-3">
          {[
            { href: "/admin/orders?status=paid_not_shipped", icon: "📦", label: "Process Orders" },
            { href: "/admin/products", icon: "➕", label: "Add Product" },
            { href: "/admin/packlist", icon: "🖨", label: "Print Packlists" },
            { href: "/admin/coupons", icon: "🏷️", label: "Manage Coupons" },
          ].map((a) => (
            <Link key={a.href} href={a.href} className="p-4 rounded-xl bg-surface-200 hover:bg-surface-300 text-center transition">
              <div className="text-2xl mb-1">{a.icon}</div><div className="text-sm font-medium">{a.label}</div>
            </Link>
          ))}
        </div>
      </div>
    </div>
  );
}
ENDOFFILE

# Admin Orders
cat > src/app/admin/orders/page.tsx << 'ENDOFFILE'
"use client";
import { useEffect, useState } from "react";
import { toast } from "sonner";

const statuses = ["all", "new", "paid_not_shipped", "shipped", "completed", "cancelled"];

export default function AdminOrdersPage() {
  const [orders, setOrders] = useState<any[]>([]);
  const [filter, setFilter] = useState("all");

  const load = () => { fetch(`/api/orders?status=${filter}`).then((r) => r.json()).then((d) => setOrders(Array.isArray(d) ? d : [])); };
  useEffect(() => { load(); }, [filter]);

  const updateStatus = async (id: number, status: string) => {
    await fetch(`/api/orders/${id}`, { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ orderStatus: status }) });
    toast.success("Updated"); load();
  };

  const downloadPDF = async (id: number) => {
    const res = await fetch(`/api/orders/${id}/packlist`);
    const blob = await res.blob();
    const url = URL.createObjectURL(blob);
    Object.assign(document.createElement("a"), { href: url, download: `packlist-${id}.pdf` }).click();
  };

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-bold">Order Management</h1>
      <div className="flex flex-wrap gap-2">
        {statuses.map((s) => (
          <button key={s} onClick={() => setFilter(s)} className={`px-4 py-2 rounded-xl text-sm capitalize transition ${filter === s ? "bg-brand-600 text-white" : "bg-surface-100 hover:bg-surface-200"}`}>
            {s.replace(/_/g, " ")}
          </button>
        ))}
      </div>
      <div className="glass rounded-xl overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-sm">
            <thead><tr className="bg-surface-200 text-slate-400">
              <th className="text-left p-4">Order #</th><th className="text-left p-4">Customer</th>
              <th className="text-left p-4">Items</th><th className="text-left p-4">Total</th>
              <th className="text-left p-4">Payment</th><th className="text-left p-4">Status</th><th className="text-left p-4">Actions</th>
            </tr></thead>
            <tbody>{orders.map((o: any) => (
              <tr key={o.id} className="border-b border-surface-200/30">
                <td className="p-4 font-mono text-brand-400">{o.orderNumber}</td>
                <td className="p-4"><div>{o.customerName}</div><div className="text-xs text-slate-400">{o.customerEmail}</div></td>
                <td className="p-4">{o.items?.map((i: any) => <div key={i.id} className="text-xs">{i.quantity}× {i.productName}</div>)}</td>
                <td className="p-4 font-bold">€{parseFloat(o.totalAmount).toFixed(2)}</td>
                <td className="p-4"><span className={`px-2 py-1 rounded text-xs ${o.paymentStatus === "paid" ? "bg-green-500/20 text-green-400" : "bg-yellow-500/20 text-yellow-400"}`}>{o.paymentStatus}</span></td>
                <td className="p-4">
                  <select value={o.orderStatus} onChange={(e) => updateStatus(o.id, e.target.value)} className="bg-surface-200 border border-surface-300 rounded-lg px-2 py-1 text-xs">
                    <option value="new">New</option><option value="paid_not_shipped">Paid</option>
                    <option value="shipped">Shipped</option><option value="completed">Completed</option><option value="cancelled">Cancelled</option>
                  </select>
                </td>
                <td className="p-4"><button onClick={() => downloadPDF(o.id)} className="px-3 py-1 bg-brand-600 rounded-lg text-xs hover:bg-brand-500">📄 PDF</button></td>
              </tr>
            ))}</tbody>
          </table>
        </div>
      </div>
    </div>
  );
}
ENDOFFILE

# Admin Products
cat > src/app/admin/products/page.tsx << 'ENDOFFILE'
"use client";
import { useEffect, useState } from "react";
import { toast } from "sonner";
import { Plus, Edit, Trash2, Save } from "lucide-react";

export default function AdminProductsPage() {
  const [products, setProducts] = useState<any[]>([]);
  const [editing, setEditing] = useState<any>(null);
  const [showForm, setShowForm] = useState(false);
  const [form, setForm] = useState({ name: "", description: "", imageUrl: "", category: "", variants: [{ unitLabel: "", unitValue: 0, price: "", stock: 0 }] });

  const load = () => { fetch("/api/products").then((r) => r.json()).then(setProducts); };
  useEffect(() => { load(); }, []);

  const addVariant = () => setForm({ ...form, variants: [...form.variants, { unitLabel: "", unitValue: 0, price: "", stock: 0 }] });
  const rmVariant = (i: number) => setForm({ ...form, variants: form.variants.filter((_, idx) => idx !== i) });
  const updVariant = (i: number, f: string, v: any) => { const vs = [...form.variants]; (vs[i] as any)[f] = v; setForm({ ...form, variants: vs }); };

  const save = async () => {
    const url = editing ? `/api/products/${editing.id}` : "/api/products";
    const res = await fetch(url, { method: editing ? "PUT" : "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(form) });
    if (res.ok) { toast.success(editing ? "Updated" : "Created"); setShowForm(false); setEditing(null); setForm({ name: "", description: "", imageUrl: "", category: "", variants: [{ unitLabel: "", unitValue: 0, price: "", stock: 0 }] }); load(); }
    else toast.error("Failed");
  };

  const edit = (p: any) => {
    setEditing(p);
    setForm({ name: p.name, description: p.description || "", imageUrl: p.imageUrl || "", category: p.category || "", variants: p.variants?.length ? p.variants.map((v: any) => ({ unitLabel: v.unitLabel, unitValue: v.unitValue || 0, price: v.price, stock: v.stock })) : [{ unitLabel: "", unitValue: 0, price: "", stock: 0 }] });
    setShowForm(true);
  };

  const del = async (id: number) => { if (!confirm("Delete?")) return; await fetch(`/api/products/${id}`, { method: "DELETE" }); toast.success("Deleted"); load(); };

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <h1 className="text-2xl font-bold">Products</h1>
        <button onClick={() => { setEditing(null); setShowForm(!showForm); }} className="px-4 py-2 bg-brand-600 rounded-xl text-sm font-bold flex items-center gap-2 hover:bg-brand-500"><Plus size={16} />Add Product</button>
      </div>

      {showForm && (
        <div className="glass rounded-xl p-6 space-y-4">
          <h2 className="font-bold">{editing ? "Edit" : "New"} Product</h2>
          <div className="grid sm:grid-cols-2 gap-4">
            <input placeholder="Product Name" value={form.name} onChange={(e) => setForm({...form, name: e.target.value})} className="px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" />
            <input placeholder="Category" value={form.category} onChange={(e) => setForm({...form, category: e.target.value})} className="px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" />
          </div>
          <input placeholder="Image URL" value={form.imageUrl} onChange={(e) => setForm({...form, imageUrl: e.target.value})} className="w-full px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" />
          <textarea placeholder="Description" value={form.description} onChange={(e) => setForm({...form, description: e.target.value})} className="w-full px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300 min-h-[80px]" />
          <div>
            <div className="flex items-center justify-between mb-2"><h3 className="font-bold text-sm">Variants</h3><button onClick={addVariant} className="text-xs text-brand-400">+ Add</button></div>
            {form.variants.map((v, i) => (
              <div key={i} className="grid grid-cols-5 gap-2 mb-2">
                <input placeholder="Label" value={v.unitLabel} onChange={(e) => updVariant(i, "unitLabel", e.target.value)} className="px-3 py-2 rounded-lg bg-surface-200 border border-surface-300 text-sm" />
                <input type="number" placeholder="Sort" value={v.unitValue} onChange={(e) => updVariant(i, "unitValue", parseInt(e.target.value))} className="px-3 py-2 rounded-lg bg-surface-200 border border-surface-300 text-sm" />
                <input placeholder="Price" value={v.price} onChange={(e) => updVariant(i, "price", e.target.value)} className="px-3 py-2 rounded-lg bg-surface-200 border border-surface-300 text-sm" />
                <input type="number" placeholder="Stock" value={v.stock} onChange={(e) => updVariant(i, "stock", parseInt(e.target.value))} className="px-3 py-2 rounded-lg bg-surface-200 border border-surface-300 text-sm" />
                <button onClick={() => rmVariant(i)} className="text-red-400"><Trash2 size={16} /></button>
              </div>
            ))}
          </div>
          <div className="flex gap-3">
            <button onClick={save} className="px-6 py-2 bg-neon-green text-black rounded-xl font-bold flex items-center gap-2"><Save size={16} />Save</button>
            <button onClick={() => { setShowForm(false); setEditing(null); }} className="px-6 py-2 bg-surface-200 rounded-xl">Cancel</button>
          </div>
        </div>
      )}

      <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-4">
        {products.map((p: any) => (
          <div key={p.id} className="glass rounded-xl p-4">
            <div className="h-32 bg-surface-200 rounded-lg mb-3 flex items-center justify-center overflow-hidden">
              {p.imageUrl ? <img src={p.imageUrl} alt="" className="h-full w-full object-cover" /> : <span className="text-3xl">🧪</span>}
            </div>
            <h3 className="font-bold">{p.name}</h3>
            <p className="text-xs text-slate-400 mb-2">{p.category}</p>
            <div className="text-xs space-y-1 mb-3">{p.variants?.map((v: any) => <span key={v.id} className="inline-block mr-2 px-2 py-0.5 bg-surface-200 rounded">{v.unitLabel}: €{parseFloat(v.price).toFixed(2)}</span>)}</div>
            <div className="flex gap-2">
              <button onClick={() => edit(p)} className="flex-1 py-1.5 bg-brand-600/20 text-brand-400 rounded-lg text-xs flex items-center justify-center gap-1"><Edit size={12} />Edit</button>
              <button onClick={() => del(p.id)} className="py-1.5 px-3 bg-red-500/20 text-red-400 rounded-lg text-xs"><Trash2 size={12} /></button>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
ENDOFFILE

# Admin Packlist
cat > src/app/admin/packlist/page.tsx << 'ENDOFFILE'
"use client";
import { useEffect, useState } from "react";
import { toast } from "sonner";

export default function PacklistPage() {
  const [orders, setOrders] = useState<any[]>([]);
  useEffect(() => { fetch("/api/orders?status=paid_not_shipped").then((r) => r.json()).then((d) => setOrders(Array.isArray(d) ? d : [])); }, []);

  const downloadPDF = async (id: number, num: string) => {
    const res = await fetch(`/api/orders/${id}/packlist`);
    if (!res.ok) { toast.error("Failed"); return; }
    const blob = await res.blob();
    Object.assign(document.createElement("a"), { href: URL.createObjectURL(blob), download: `packlist-${num}.pdf` }).click();
  };

  const downloadAll = async () => { for (const o of orders) await downloadPDF(o.id, o.orderNumber); toast.success("All downloaded"); };

  const markShipped = async (id: number) => {
    await fetch(`/api/orders/${id}`, { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ orderStatus: "shipped" }) });
    toast.success("Shipped"); setOrders(orders.filter((o) => o.id !== id));
  };

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <h1 className="text-2xl font-bold">📦 Pack List — Ready to Ship</h1>
        {orders.length > 0 && <button onClick={downloadAll} className="px-4 py-2 bg-brand-600 rounded-xl text-sm font-bold hover:bg-brand-500">🖨 Print All ({orders.length})</button>}
      </div>
      {orders.length === 0 ? (
        <div className="glass rounded-xl p-12 text-center text-slate-400"><div className="text-4xl mb-4">✅</div><p>No orders to pack!</p></div>
      ) : orders.map((o: any) => (
        <div key={o.id} className="glass rounded-xl p-6">
          <div className="flex items-start justify-between mb-4">
            <div>
              <div className="font-mono text-brand-400 font-bold">{o.orderNumber}</div>
              <div className="text-sm text-slate-400">{o.customerName}</div>
              <div className="text-xs text-slate-500">{o.addressStreet}, {o.addressPostal} {o.addressCity}, {o.addressCountry}</div>
            </div>
            <div className="text-right">
              <div className="font-bold text-neon-green">€{parseFloat(o.totalAmount).toFixed(2)}</div>
              <div className="text-xs text-slate-400">{new Date(o.createdAt).toLocaleString()}</div>
            </div>
          </div>
          <div className="bg-surface-200 rounded-lg p-3 mb-4">
            {o.items?.map((i: any) => <div key={i.id} className="flex justify-between text-sm py-1"><span>{i.quantity}× {i.productName} {i.unitLabel && `(${i.unitLabel})`}</span><span>€{parseFloat(i.lineTotal).toFixed(2)}</span></div>)}
          </div>
          <div className="flex gap-3">
            <button onClick={() => downloadPDF(o.id, o.orderNumber)} className="px-4 py-2 bg-brand-600 rounded-xl text-sm font-bold hover:bg-brand-500">📄 Download PDF</button>
            <button onClick={() => markShipped(o.id)} className="px-4 py-2 bg-neon-green/20 text-neon-green rounded-xl text-sm font-bold hover:bg-neon-green/30">✅ Mark Shipped</button>
          </div>
        </div>
      ))}
    </div>
  );
}
ENDOFFILE

# Admin Tickets
cat > src/app/admin/tickets/page.tsx << 'ENDOFFILE'
"use client";
import { useEffect, useState } from "react";
import { toast } from "sonner";

export default function AdminTicketsPage() {
  const [tickets, setTickets] = useState<any[]>([]);
  const [selected, setSelected] = useState<any>(null);
  const [reply, setReply] = useState("");

  useEffect(() => { fetch("/api/tickets").then((r) => r.json()).then((d) => setTickets(Array.isArray(d) ? d : [])); }, []);

  const sendReply = async () => {
    if (!reply || !selected) return;
    await fetch(`/api/tickets/${selected.id}/messages`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ senderType: "admin", message: reply }) });
    toast.success("Reply sent"); setReply("");
    const updated = await fetch("/api/tickets").then((r) => r.json());
    setTickets(updated);
    setSelected(updated.find((t: any) => t.id === selected.id));
  };

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-bold">Support Tickets</h1>
      <div className="grid lg:grid-cols-3 gap-6">
        <div className="space-y-2">
          {tickets.map((t: any) => (
            <button key={t.id} onClick={() => setSelected(t)} className={`w-full text-left p-4 rounded-xl transition ${selected?.id === t.id ? "glass neon-border" : "bg-surface-100 hover:bg-surface-200"}`}>
              <div className="flex justify-between"><span className="font-mono text-xs text-brand-400">{t.ticketNumber}</span>
                <span className={`px-2 py-0.5 rounded text-xs ${t.status === "open" ? "bg-yellow-500/20 text-yellow-400" : t.status === "resolved" ? "bg-green-500/20 text-green-400" : "bg-blue-500/20 text-blue-400"}`}>{t.status}</span></div>
              <div className="font-medium text-sm mt-1">{t.subject}</div>
              <div className="text-xs text-slate-400">{t.email}</div>
            </button>
          ))}
          {tickets.length === 0 && <p className="text-center text-slate-400 py-8">No tickets</p>}
        </div>
        <div className="lg:col-span-2">
          {selected ? (
            <div className="glass rounded-xl p-6">
              <div className="flex justify-between mb-4">
                <div><h2 className="font-bold">{selected.subject}</h2><p className="text-sm text-slate-400">{selected.email} • {selected.ticketNumber}</p></div>
              </div>
              <div className="space-y-3 mb-4 max-h-96 overflow-y-auto">
                {selected.messages?.map((m: any) => (
                  <div key={m.id} className={`p-3 rounded-xl text-sm ${m.senderType === "admin" ? "bg-brand-600/20 ml-8" : "bg-surface-200 mr-8"}`}>
                    <div className="text-xs text-slate-400 mb-1">{m.senderType === "admin" ? "Admin" : "Customer"} • {new Date(m.createdAt).toLocaleString()}</div>
                    <p>{m.message}</p>
                  </div>
                ))}
              </div>
              <div className="flex gap-2">
                <input value={reply} onChange={(e) => setReply(e.target.value)} placeholder="Type reply..." className="flex-1 px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" />
                <button onClick={sendReply} className="px-6 py-2.5 bg-brand-600 rounded-xl font-bold hover:bg-brand-500">Send</button>
              </div>
            </div>
          ) : <div className="glass rounded-xl p-12 text-center text-slate-400">Select a ticket</div>}
        </div>
      </div>
    </div>
  );
}
ENDOFFILE

# Admin Coupons
cat > src/app/admin/coupons/page.tsx << 'ENDOFFILE'
"use client";
import { useEffect, useState } from "react";
import { toast } from "sonner";
import { Plus } from "lucide-react";

export default function AdminCouponsPage() {
  const [coupons, setCoupons] = useState<any[]>([]);
  const [showForm, setShowForm] = useState(false);
  const [form, setForm] = useState({ code: "", discountType: "percentage", discountValue: "", minOrderAmount: "", maxUses: "", expiresAt: "" });

  useEffect(() => { fetch("/api/coupons").then((r) => r.json()).then((d) => setCoupons(Array.isArray(d) ? d : [])); }, []);

  const create = async () => {
    const res = await fetch("/api/coupons", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(form) });
    if (res.ok) { toast.success("Coupon created"); setShowForm(false); setForm({ code: "", discountType: "percentage", discountValue: "", minOrderAmount: "", maxUses: "", expiresAt: "" });
      fetch("/api/coupons").then((r) => r.json()).then(setCoupons); }
    else toast.error("Failed");
  };

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <h1 className="text-2xl font-bold">Coupons</h1>
        <button onClick={() => setShowForm(!showForm)} className="px-4 py-2 bg-brand-600 rounded-xl text-sm font-bold flex items-center gap-2"><Plus size={16} />New Coupon</button>
      </div>
      {showForm && (
        <div className="glass rounded-xl p-6 space-y-4">
          <div className="grid sm:grid-cols-2 gap-4">
            <input placeholder="Code (e.g. WELCOME10)" value={form.code} onChange={(e) => setForm({...form, code: e.target.value})} className="px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" />
            <select value={form.discountType} onChange={(e) => setForm({...form, discountType: e.target.value})} className="px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300">
              <option value="percentage">Percentage (%)</option><option value="fixed">Fixed (€)</option>
            </select>
          </div>
          <div className="grid sm:grid-cols-3 gap-4">
            <input placeholder="Discount Value" value={form.discountValue} onChange={(e) => setForm({...form, discountValue: e.target.value})} className="px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" />
            <input placeholder="Min Order (€)" value={form.minOrderAmount} onChange={(e) => setForm({...form, minOrderAmount: e.target.value})} className="px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" />
            <input placeholder="Max Uses" value={form.maxUses} onChange={(e) => setForm({...form, maxUses: e.target.value})} className="px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" />
          </div>
          <div className="flex gap-3">
            <button onClick={create} className="px-6 py-2 bg-neon-green text-black rounded-xl font-bold">Create</button>
            <button onClick={() => setShowForm(false)} className="px-6 py-2 bg-surface-200 rounded-xl">Cancel</button>
          </div>
        </div>
      )}
      <div className="glass rounded-xl overflow-hidden">
        <table className="w-full text-sm">
          <thead><tr className="bg-surface-200 text-slate-400"><th className="text-left p-4">Code</th><th className="text-left p-4">Type</th><th className="text-left p-4">Value</th><th className="text-left p-4">Used</th><th className="text-left p-4">Status</th></tr></thead>
          <tbody>{coupons.map((c: any) => (
            <tr key={c.id} className="border-b border-surface-200/30">
              <td className="p-4 font-mono font-bold">{c.code}</td>
              <td className="p-4 capitalize">{c.discountType}</td>
              <td className="p-4">{c.discountType === "percentage" ? `${c.discountValue}%` : `€${c.discountValue}`}</td>
              <td className="p-4">{c.usedCount}{c.maxUses ? `/${c.maxUses}` : ""}</td>
              <td className="p-4"><span className={`px-2 py-1 rounded text-xs ${c.active ? "bg-green-500/20 text-green-400" : "bg-red-500/20 text-red-400"}`}>{c.active ? "Active" : "Inactive"}</span></td>
            </tr>
          ))}</tbody>
        </table>
      </div>
    </div>
  );
}
ENDOFFILE

# Admin Settings
cat > src/app/admin/settings/page.tsx << 'ENDOFFILE'
"use client";
import { useEffect, useState } from "react";
import { toast } from "sonner";
import { Save } from "lucide-react";

export default function AdminSettingsPage() {
  const [settings, setSettings] = useState<any>({});
  const [loading, setLoading] = useState(false);

  useEffect(() => { fetch("/api/settings").then((r) => r.json()).then(setSettings); }, []);

  const save = async () => {
    setLoading(true);
    const res = await fetch("/api/settings", { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify(settings) });
    if (res.ok) toast.success("Settings saved!"); else toast.error("Failed");
    setLoading(false);
  };

  const update = (key: string, value: string) => setSettings({ ...settings, [key]: value });

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-bold">Shop Settings</h1>
      <div className="glass rounded-xl p-6 space-y-4">
        <div className="grid sm:grid-cols-2 gap-4">
          <div><label className="text-sm text-slate-400 mb-1 block">Shop Name</label>
            <input value={settings.shop_name || ""} onChange={(e) => update("shop_name", e.target.value)} className="w-full px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" /></div>
          <div><label className="text-sm text-slate-400 mb-1 block">Logo URL</label>
            <input value={settings.logo_url || ""} onChange={(e) => update("logo_url", e.target.value)} className="w-full px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" /></div>
        </div>
        <div className="grid sm:grid-cols-2 gap-4">
          <div><label className="text-sm text-slate-400 mb-1 block">Primary Color</label>
            <div className="flex gap-2"><input type="color" value={settings.primary_color || "#8b5cf6"} onChange={(e) => update("primary_color", e.target.value)} className="h-10 w-16 rounded-lg" />
              <input value={settings.primary_color || "#8b5cf6"} onChange={(e) => update("primary_color", e.target.value)} className="flex-1 px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" /></div></div>
          <div><label className="text-sm text-slate-400 mb-1 block">Secondary Color</label>
            <div className="flex gap-2"><input type="color" value={settings.secondary_color || "#00d4ff"} onChange={(e) => update("secondary_color", e.target.value)} className="h-10 w-16 rounded-lg" />
              <input value={settings.secondary_color || "#00d4ff"} onChange={(e) => update("secondary_color", e.target.value)} className="flex-1 px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" /></div></div>
        </div>
        <div><label className="text-sm text-slate-400 mb-1 block">Contact Email</label>
          <input value={settings.contact_email || ""} onChange={(e) => update("contact_email", e.target.value)} className="w-full px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" /></div>
        <div><label className="text-sm text-slate-400 mb-1 block">Footer Text</label>
          <input value={settings.footer_text || ""} onChange={(e) => update("footer_text", e.target.value)} className="w-full px-4 py-2.5 rounded-xl bg-surface-200 border border-surface-300" /></div>

        <button onClick={save} disabled={loading} className="px-6 py-2.5 bg-neon-green text-black rounded-xl font-bold flex items-center gap-2 hover:bg-emerald-400 transition disabled:opacity-50">
          <Save size={16} />{loading ? "Saving..." : "Save Settings"}
        </button>
      </div>

      <div className="glass rounded-xl p-6">
        <h2 className="font-bold mb-4">🔗 OxaPay Callback URL</h2>
        <p className="text-sm text-slate-400 mb-2">Set this in your OxaPay dashboard:</p>
        <code className="block p-3 bg-surface-200 rounded-xl text-sm text-brand-400 select-all">{process.env.NEXT_PUBLIC_SITE_URL || "https://asklepi0s.top"}/api/oxapay/callback</code>
      </div>
    </div>
  );
}
ENDOFFILE

# ============================================================
# SEED SCRIPT
# ============================================================

mkdir -p scripts

cat > scripts/seed.ts << 'ENDOFFILE'
import "dotenv/config";
import { drizzle } from "drizzle-orm/postgres-js";
import postgres from "postgres";
import * as schema from "../src/lib/schema";
import bcrypt from "bcryptjs";

async function seed() {
  const db = drizzle(postgres(process.env.DATABASE_URL!), { schema });
  console.log("🌱 Seeding...");

  const hash = await bcrypt.hash(process.env.ADMIN_PASSWORD || "changeme123", 12);
  await db.insert(schema.users).values({ email: process.env.ADMIN_EMAIL || "admin@asklepi0s.top", passwordHash: hash, role: "admin", name: "Admin" }).onConflictDoNothing();

  const [p1] = await db.insert(schema.products).values({ name: "Produkt 1", description: "High-purity research compound. 99%+ purity.", category: "Research Compounds" }).onConflictDoNothing().returning();
  const [p2] = await db.insert(schema.products).values({ name: "Produkt 2", description: "Premium laboratory grade. Certified purity.", category: "Research Compounds" }).onConflictDoNothing().returning();
  const [p3] = await db.insert(schema.products).values({ name: "Produkt 3", description: "Specialized formulation for research.", category: "Research Compounds" }).onConflictDoNothing().returning();

  if (p1 && p2 && p3) {
    await db.insert(schema.productVariants).values([
      { productId: p1.id, unitLabel: "100mg", unitValue: 100, price: "29.99", stock: 50 },
      { productId: p1.id, unitLabel: "500mg", unitValue: 500, price: "59.99", stock: 30 },
      { productId: p1.id, unitLabel: "1g", unitValue: 1000, price: "99.99", stock: 20 },
      { productId: p2.id, unitLabel: "50mg", unitValue: 50, price: "24.99", stock: 40 },
      { productId: p2.id, unitLabel: "250mg", unitValue: 250, price: "49.99", stock: 25 },
      { productId: p3.id, unitLabel: "200mg", unitValue: 200, price: "49.99", stock: 35 },
      { productId: p3.id, unitLabel: "1g", unitValue: 1000, price: "149.99", stock: 15 },
    ]).onConflictDoNothing();
  }

  await db.insert(schema.shippingOptions).values([
    { name: "Standard Shipping", description: "Tracked mail", price: "9.99", estimatedDays: "5-10 days", sortOrder: 1 },
    { name: "Express Shipping", description: "Priority", price: "19.99", estimatedDays: "2-4 days", sortOrder: 2 },
    { name: "Stealth Shipping", description: "Untracked", price: "4.99", estimatedDays: "7-14 days", sortOrder: 3 },
  ]).onConflictDoNothing();

  const settings = [
    { key: "shop_name", value: "A5kL3PiOs Research Labs" },
    { key: "primary_color", value: "#8b5cf6" },
    { key: "secondary_color", value: "#00d4ff" },
    { key: "footer_text", value: "© 2026 A5kL3PiOs Research Labs" },
    { key: "contact_email", value: "info@asklepi0s.top" },
  ];
  for (const s of settings) await db.insert(schema.shopSettings).values(s).onConflictDoNothing();

  await db.insert(schema.coupons).values({ code: "WELCOME10", discountType: "percentage", discountValue: "10", minOrderAmount: "20", maxUses: 100 }).onConflictDoNothing();

  console.log("✅ Done!");
  process.exit(0);
}
seed().catch((e) => { console.error(e); process.exit(1); });
ENDOFFILE

# ============================================================
# DEPLOY SCRIPT
# ============================================================

cat > deploy.sh << 'ENDOFFILE'
#!/bin/bash
set -e
echo "🚀 A5kL3PiOs Shop — Deploying..."

DOMAIN="asklepi0s.top"
APP_DIR=$(pwd)

# Stop old services
echo "📦 Stopping old services..."
if [ -d "/root/webshop" ]; then
    cd /root/webshop && docker compose down 2>/dev/null || docker-compose down 2>/dev/null || true
    cd /root && cp -r webshop "webshop-backup-$(date +%Y%m%d)" 2>/dev/null || true
fi
pm2 stop all 2>/dev/null || true
pm2 delete all 2>/dev/null || true

cd "$APP_DIR"

# Docker check
if ! command -v docker &>/dev/null; then
    curl -fsSL https://get.docker.com | sh
fi

# Generate JWT secret if using default
if grep -q "change-this" .env 2>/dev/null; then
    JWT=$(openssl rand -hex 32)
    sed -i "s/change-this-to-a-very-long-random-string-64chars-minimum-here/$JWT/" .env
    echo "🔑 Generated JWT secret"
fi

# Build & run
echo "🔨 Building..."
docker compose up -d --build

echo "⏳ Waiting for database..."
sleep 8

echo "📊 Running migrations & seed..."
docker compose run --rm migrator 2>/dev/null || echo "Migration service completed"

# Nginx
echo "🌐 Configuring Nginx..."
apt-get install -y nginx certbot python3-certbot-nginx 2>/dev/null || true

cp nginx/default.conf /etc/nginx/sites-available/asklepios 2>/dev/null || true
ln -sf /etc/nginx/sites-available/asklepios /etc/nginx/sites-enabled/ 2>/dev/null || true
rm -f /etc/nginx/sites-enabled/default 2>/dev/null || true

if [ ! -f "/etc/letsencrypt/live/$DOMAIN/fullchain.pem" ]; then
    echo "🔒 Getting SSL cert..."
    certbot --nginx -d "$DOMAIN" --non-interactive --agree-tos --email "admin@$DOMAIN" 2>/dev/null || echo "SSL cert setup - please run certbot manually if needed"
fi

nginx -t 2>/dev/null && systemctl reload nginx 2>/dev/null || true

echo ""
echo "✅ ============================================"
echo "✅  Deployment Complete!"
echo "✅ ============================================"
echo ""
echo "  🌐 Shop:    https://$DOMAIN"
echo "  🔐 Admin:   https://$DOMAIN/admin"
echo "  📊 Logs:    docker compose logs -f"
echo ""
echo "  Admin: admin@asklepi0s.top / (see .env)"
echo ""
ENDOFFILE
chmod +x deploy.sh

# ============================================================
# Create the drizzle directory
# ============================================================
mkdir -p drizzle
mkdir -p uploads

echo ""
echo "✅ ============================================"
echo "✅  Project generated: $PROJECT/"
echo "✅ ============================================"
echo ""
echo "  📁 $(find . -type f | wc -l) files created"
echo ""
echo "  LOCAL DEV:"
echo "    cd $PROJECT"
echo "    npm install"
echo "    # Start PostgreSQL locally or use docker compose up db"
echo "    cp .env.example .env  # edit DATABASE_URL"
echo "    npm run db:push"
echo "    npm run db:seed"
echo "    npm run dev"
echo ""
echo "  DEPLOY TO VPS:"
echo "    scp -r $PROJECT root@asklepi0s.top:/root/"
echo "    ssh root@asklepi0s.top"
echo "    cd /root/$PROJECT"
echo "    nano .env   # set your admin password"
echo "    ./deploy.sh"
echo ""
echo "  🎉 Done!"