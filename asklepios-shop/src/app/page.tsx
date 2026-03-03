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
