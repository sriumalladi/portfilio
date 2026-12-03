import { ArrowUp } from 'lucide-react';

const CURRENT_YEAR = new Date().getFullYear();

export function Footer() {
  return (
    <footer className="bg-slate-950 border-t border-slate-900 py-10 text-slate-400">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex flex-col sm:flex-row items-center justify-between gap-4">
        <p className="text-xs sm:text-sm text-center sm:text-left max-w-2xl">
          Personal online portfolio —{' '}
          <span className="text-white font-medium">Srinivas Malladi</span> (Lead Software Engineer |
          Full-Stack Engineering). Showcased work includes enterprise and personal projects. &copy;{' '}
          {CURRENT_YEAR} srinumalladi.info
        </p>

        <a
          href="#home"
          aria-label="Back to top"
          className="inline-flex items-center gap-2 px-4 py-2 rounded-xl bg-white/5 hover:bg-white/10 text-slate-300 hover:text-white text-xs font-medium border border-white/10 transition-colors shrink-0"
        >
          Back to top
          <ArrowUp className="w-3.5 h-3.5" />
        </a>
      </div>
    </footer>
  );
}
