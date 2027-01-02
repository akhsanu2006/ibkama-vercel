/**
 * Konfigurasi tiga bagian foto berbasis scroll (mode foto saja, tanpa video agar ringan di Vercel).
 */
export type Caption = { from: number; to: number; title: string; text?: string };

export type CinematicConfig = {
  id: string;
  poster: string;
  alt: string;
  /** tinggi track scroll (vh); makin besar = makin lambat */
  heightVh: number;
  /** progres (0–1) saat layar mulai memutih untuk transisi */
  whiteFrom: number;
  posterMotion: "push-in" | "hold";
  captions: Caption[];
};

export const CINEMATIC: Record<"opening" | "hero" | "knowledge", CinematicConfig> = {
  opening: {
    id: "opening",
    poster: "/cinematic/umy-poster.jpg",
    alt: "Tampak depan Universitas Muhammadiyah Yogyakarta",
    heightVh: 260,
    whiteFrom: 0.62,
    posterMotion: "push-in",
    captions: [
      { from: 0, to: 0.3, title: "Universitas Muhammadiyah Yogyakarta", text: "Dari sinilah cerita kami bermula." },
      { from: 0.32, to: 0.62, title: "Bersahaja, Berkarya, Berjaya", text: "Wadah kader penerima Beasiswa Muhammadiyah." },
    ],
  },
  hero: {
    id: "hero",
    poster: "/cinematic/hero-reference.jpg",
    alt: "Anggota IBKAMA mengenakan korsa hijau olive",
    heightVh: 260,
    whiteFrom: 0.7,
    posterMotion: "push-in",
    captions: [
      { from: 0.04, to: 0.36, title: "Aktif, modern, dekat dengan ilmu", text: "Kader yang belajar dan bertumbuh bersama teknologi." },
      { from: 0.4, to: 0.68, title: "Belajar tanpa henti", text: "Setiap layar adalah pintu menuju pengetahuan baru." },
    ],
  },
  knowledge: {
    id: "knowledge",
    poster: "/cinematic/knowledge-poster.jpg",
    alt: "Anggota IBKAMA belajar dengan laptop, dikelilingi berbagai bidang ilmu",
    heightVh: 260,
    whiteFrom: 2, // tidak memutih: berakhir tenang lalu section final muncul
    posterMotion: "hold",
    captions: [
      { from: 0.05, to: 0.4, title: "Satu keluarga, beragam keilmuan", text: "Data, arsitektur, kedokteran — dan banyak lagi." },
      { from: 0.5, to: 0.95, title: "Matang dalam ilmu, teguh dalam nilai", text: "Kecakapan lintas jurusan yang dibingkai kaderisasi." },
    ],
  },
};
