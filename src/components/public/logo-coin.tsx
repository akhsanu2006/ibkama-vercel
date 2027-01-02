"use client";

/**
 * Section identitas dengan gambar/logo IBKAMA full-bleed di sisi kanan
 * dan efek gradasi halus ke putih di perbatasan dengan teks kiri.
 */
export function LogoScrollSection({ logoSrc = "/brand/logo.png", children }: { heightVh?: number; logoSrc?: string; children: React.ReactNode }) {
  return (
    <section className="relative overflow-hidden bg-white md:min-h-[82vh] md:flex md:items-center">
      {/* Teks — atas pada mobile, kiri pada desktop */}
      <div className="relative z-10 mx-auto w-full max-w-7xl px-4 pb-8 pt-20 sm:px-6 md:py-24">
        <div className="max-w-xl md:w-[50%] md:pr-10">{children}</div>
      </div>

      {/* Gambar — full lebar di bawah pada mobile, full setengah halaman kanan pada desktop */}
      <div className="relative h-[46vh] min-h-[260px] w-full md:absolute md:inset-y-0 md:right-0 md:h-auto md:w-[54%]">
        {/* eslint-disable-next-line @next/next/no-img-element */}
        <img
          src={logoSrc}
          alt="Logo resmi IBKAMA UMY"
          className="size-full object-cover"
          style={{
            maskImage: "linear-gradient(to left, black 62%, transparent 100%)",
            WebkitMaskImage: "linear-gradient(to left, black 62%, transparent 100%)",
          }}
        />
        {/* Gradasi kiri (desktop) & atas (mobile) agar menyatu halus dengan latar putih teks */}
        <div aria-hidden className="pointer-events-none hidden bg-gradient-to-r from-white via-white/55 to-transparent md:absolute md:inset-y-0 md:left-0 md:block md:w-40" />
        <div aria-hidden className="pointer-events-none absolute inset-x-0 top-0 h-20 bg-gradient-to-b from-white to-transparent md:h-16" />
        <div aria-hidden className="pointer-events-none absolute inset-x-0 bottom-0 h-16 bg-gradient-to-t from-white to-transparent" />
      </div>
    </section>
  );
}
