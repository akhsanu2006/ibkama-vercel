/**
 * Slot foto halaman publik yang bisa diganti dari dashboard (Foto Situs).
 * `fallback` = berkas bawaan di /public, dipakai selama slot belum diganti (dan saat "Kembalikan ke bawaan").
 */
export type SiteMediaSlot = {
  key: string;
  kind: "image";
  page: "Beranda" | "Profil";
  title: string;
  hint: string;
  fallback: string | null;
};

export const SITE_MEDIA: SiteMediaSlot[] = [
  { key: "opening.poster", kind: "image", page: "Beranda", title: "Foto pembuka (awal halaman Home)", hint: "Foto layar penuh pertama: UMY → IBKAMA dengan animasi zoom halus saat scroll.", fallback: "/cinematic/umy-poster.jpg" },
  { key: "logo.image", kind: "image", page: "Beranda", title: "Logo IBKAMA (halaman Home)", hint: "Gambar logo di samping “Bersahaja, Berkarya, Berjaya.” Disarankan PNG transparan persegi (1:1).", fallback: "/brand/logo.png" },
  { key: "hero.poster", kind: "image", page: "Beranda", title: "Foto “Aktif, modern, dekat dengan ilmu”", hint: "Foto layar penuh pada bagian kedua (bersama caption “Belajar tanpa henti”).", fallback: "/cinematic/hero-reference.jpg" },
  { key: "knowledge.poster", kind: "image", page: "Beranda", title: "Foto “Satu keluarga, beragam keilmuan”", hint: "Foto layar penuh pada bagian ketiga.", fallback: "/cinematic/knowledge-poster.jpg" },
  { key: "profil.hero", kind: "image", page: "Profil", title: "Foto utama halaman Profil", hint: "Foto layar penuh di bagian atas halaman Profil (saat ini: Pelantikan Pengurus 2026/2027).", fallback: "/profil/pelantikan-2026.jpg" },
];

export const slotByKey = (key: string) => SITE_MEDIA.find((s) => s.key === key);
