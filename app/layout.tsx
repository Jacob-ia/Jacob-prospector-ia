import type { Metadata } from 'next';
import './globals.css';
export const metadata: Metadata = { title: 'Jacob AI Prospector — UP MASTER', description: 'Plataforma inteligente de prospecção comercial.' };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="pt-BR"><body>{children}</body></html>;
}
