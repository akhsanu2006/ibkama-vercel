import { Reveal } from "@/components/ui/reveal";

export function PageHero({ eyebrow, title, description, children }: {
  eyebrow: string; title: string; description?: string; children?: React.ReactNode;
}) {
  return (
    <section className="relative overflow-hidden bg-gradient-to-b from-green-50 via-white to-white pb-10 pt-24 sm:pb-14 sm:pt-32 md:pb-20 md:pt-40">
      <div aria-hidden className="pointer-events-none absolute -right-24 -top-24 size-[420px] rounded-full bg-green-100/70 blur-3xl" />
      <div aria-hidden className="pointer-events-none absolute -left-32 top-40 size-[280px] rounded-full bg-brown-100/70 blur-3xl" />
      <div className="relative mx-auto max-w-7xl px-4 sm:px-6">
        <Reveal>
          <p className="mb-3 flex items-center gap-2 text-[11px] font-semibold uppercase tracking-[0.24em] text-brown-600 sm:mb-4">
            <span className="h-px w-6 bg-gold" aria-hidden />{eyebrow}
          </p>
          <h1 className="max-w-3xl text-3xl leading-[1.12] sm:text-4xl md:text-6xl">{title}</h1>
          {description && <p className="mt-4 max-w-2xl text-sm leading-relaxed text-muted sm:mt-5 sm:text-base md:text-lg">{description}</p>}
          {children && <div className="mt-6 sm:mt-8">{children}</div>}
        </Reveal>
      </div>
    </section>
  );
}

export function Container({ children, className = "" }: { children: React.ReactNode; className?: string }) {
  return <div className={`mx-auto max-w-7xl px-4 sm:px-6 ${className}`}>{children}</div>;
}
