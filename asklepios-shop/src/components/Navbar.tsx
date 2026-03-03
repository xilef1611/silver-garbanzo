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
