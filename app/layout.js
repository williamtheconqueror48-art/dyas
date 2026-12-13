import './globals.css';
import generated from '../data/generated.json';

const bound = generated.summary?.bound;

export const metadata = {
  metadataBase: new URL(process.env.NEXT_PUBLIC_SITE_URL || 'https://dyas-one.vercel.app'),
  title: 'DYAS — Goldbach, made checkable',
  description:
    'DYAS (δυάς, pair): every even number, a pair of primes — the frontier, measured. The Goldbach comet computed, partitions searchable, statements formalised in Lean 4. Verification to a bound is labelled as such; the binary conjecture is not proved, and this site never says it is.',
  openGraph: {
    title: 'DYAS — Goldbach, made checkable',
    description: 'Every even number, a pair of primes. The comet, the frontier, the formalisation — measured, labelled, checkable.',
    type: 'website',
    images: [{ url: '/og.png', width: 1200, height: 630, alt: 'DYAS — the weighted Goldbach correlation formula in white on pitch black' }],
  },
  twitter: {
    card: 'summary_large_image',
    title: 'DYAS — Goldbach, made checkable',
    description: 'Every even number, a pair of primes — the frontier, measured.',
    images: ['/og.png'],
  },
};

export default function RootLayout({ children }) {
  return (
    <html lang="en">
      <head>
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossOrigin="anonymous" />
        <link
          href="https://fonts.googleapis.com/css2?family=Tiro+Devanagari+Hindi:ital@0;1&family=Anek+Latin:wght@400;500;600&family=Fira+Code:wght@400;500&display=swap"
          rel="stylesheet"
        />
      </head>
      <body>
        <header className="site">
          <div className="wrap">
            <a className="wordmark" href="/">DYAS<span className="greek">δυάς</span></a>
            <nav>
              <a href="/#objective">Objective</a>
              <a href="/#calculator">Calculator</a>
              <a href="/#comet">Comet</a>
              <a href="/#search">Partitions</a>
              <a href="/#formalisation">Formalisation</a>
              <a href="/#known">Known results</a>
              <a href="/#findings">Findings</a>
              <a href="/#method">Method</a>
            </nav>
            <span className="label snap">{bound ? `Verified to ${Number(bound).toLocaleString('en-IN')}` : 'Frontier pending'}</span>
            <a className="github" href="https://github.com/williamtheconqueror48-art/dyas"
              target="_blank" rel="noreferrer" aria-label="DYAS on GitHub">
              <svg viewBox="0 0 16 16" width="22" height="22" aria-hidden="true" fill="currentColor">
                <path d="M8 0C3.58 0 0 3.58 0 8c0 3.54 2.29 6.53 5.47 7.59.4.07.55-.17.55-.38 0-.19-.01-.82-.01-1.49-2.01.37-2.53-.49-2.69-.94-.09-.23-.48-.94-.82-1.13-.28-.15-.68-.52-.01-.53.63-.01 1.08.58 1.23.82.72 1.21 1.87.87 2.33.66.07-.52.28-.87.51-1.07-1.78-.2-3.64-.89-3.64-3.95 0-.87.31-1.59.82-2.15-.08-.2-.36-1.02.08-2.12 0 0 .67-.21 2.2.82.64-.18 1.32-.27 2-.27s1.36.09 2 .27c1.53-1.04 2.2-.82 2.2-.82.44 1.1.16 1.92.08 2.12.51.56.82 1.27.82 2.15 0 3.07-1.87 3.75-3.65 3.95.29.25.54.73.54 1.48 0 1.07-.01 1.93-.01 2.2 0 .21.15.46.55.38A8.01 8.01 0 0 0 16 8c0-4.42-3.58-8-8-8Z" />
              </svg>
            </a>
          </div>
        </header>
        {children}
        <footer className="site">
          <div className="wrap">
            <p>
              DYAS measures the Goldbach frontier; it does not move the proof frontier.
              Binary Goldbach remains <strong>CONJECTURED</strong>. Everything computed here is
              labelled VERIFIED-TO-BOUND, everything from the Hardy–Littlewood heuristic
              PREDICTED, and only kernel-checked Lean statements and cited literature
              theorems are labelled PROVED. Code and site text MIT-licensed.
            </p>
            <p className="mono">δυάς · every even number, a pair of primes</p>
          </div>
        </footer>
      </body>
    </html>
  );
}
