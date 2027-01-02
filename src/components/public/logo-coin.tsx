"use client";

/**
 * Section identitas dengan logo resmi statis IBKAMA UMY (tanpa video agar ringan di Vercel).
 */
export function LogoScrollSection({ logoSrc = "/brand/logo.png", children }: { heightVh?: number; logoSrc?: string; children: React.ReactNode }) {
  return (
    <section className="relative bg-white py-20 md:py-28">
      <div className="mx-auto grid max-w-7xl items-center gap-10 px-4 sm:px-6 md:grid-cols-2 md:gap-12">
        <div className="mx-auto w-full max-w-xl md:mx-0">{children}</div>
        <div className="flex justify-center">
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img
            src={logoSrc}
            alt="Logo resmi IBKAMA UMY"
            className="w-full max-w-[18rem] object-contain sm:max-w-[22rem] md:max-w-[26rem]"
          />
        </div>
      </div>
    </section>
  );
}
