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
