import { useEffect } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { X, ChevronLeft, ChevronRight } from 'lucide-react';

export interface LightboxImage {
  full: string;
  title: string;
  subtitle?: string;
}

interface LightboxModalProps {
  images: LightboxImage[];
  currentIndex: number | null;
  onClose: () => void;
  onChangeIndex: (index: number) => void;
}

export function LightboxModal({
  images,
  currentIndex,
  onClose,
  onChangeIndex,
}: LightboxModalProps) {
  const isOpen = currentIndex !== null && images[currentIndex] !== undefined;

  useEffect(() => {
    if (!isOpen || currentIndex === null) return;

    const handleKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onClose();
      if (e.key === 'ArrowLeft') {
        onChangeIndex((currentIndex - 1 + images.length) % images.length);
      }
      if (e.key === 'ArrowRight') {
        onChangeIndex((currentIndex + 1) % images.length);
      }
    };

    window.addEventListener('keydown', handleKey);
    return () => window.removeEventListener('keydown', handleKey);
  }, [isOpen, currentIndex, images.length, onClose, onChangeIndex]);

  if (!isOpen || currentIndex === null) return null;

  const item = images[currentIndex];

  return (
    <AnimatePresence>
      <motion.div
        initial={{ opacity: 0 }}
        animate={{ opacity: 1 }}
        exit={{ opacity: 0 }}
        onClick={onClose}
        className="fixed inset-0 z-50 flex items-center justify-center bg-slate-950/90 backdrop-blur-md p-4 sm:p-8"
      >
        <button
          type="button"
          onClick={onClose}
          aria-label="Close lightbox"
          className="absolute top-5 right-5 p-2.5 rounded-full bg-white/10 hover:bg-white/20 text-white transition-colors cursor-pointer"
        >
          <X className="w-5 h-5" />
        </button>

        {images.length > 1 && (
          <>
            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                onChangeIndex((currentIndex - 1 + images.length) % images.length);
              }}
              aria-label="Previous image"
              className="absolute left-4 sm:left-8 p-3 rounded-full bg-white/10 hover:bg-white/20 text-white transition-colors cursor-pointer"
            >
              <ChevronLeft className="w-6 h-6" />
            </button>
            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                onChangeIndex((currentIndex + 1) % images.length);
              }}
              aria-label="Next image"
              className="absolute right-4 sm:right-8 p-3 rounded-full bg-white/10 hover:bg-white/20 text-white transition-colors cursor-pointer"
            >
              <ChevronRight className="w-6 h-6" />
            </button>
          </>
        )}

        <motion.div
          key={item.full}
          initial={{ scale: 0.96, opacity: 0 }}
          animate={{ scale: 1, opacity: 1 }}
          transition={{ duration: 0.2 }}
          onClick={(e) => e.stopPropagation()}
          className="max-w-5xl w-full flex flex-col items-center"
        >
          <img
            src={item.full}
            alt={item.title}
            className="max-h-[78vh] w-auto rounded-2xl border border-white/10 shadow-2xl object-contain bg-slate-900"
          />
          <div className="mt-4 text-center">
            <p className="font-display font-semibold text-white text-lg">{item.title}</p>
            <p className="text-xs text-slate-400 mt-1">
              {currentIndex + 1} of {images.length} {item.subtitle ? `• ${item.subtitle}` : ''}
            </p>
          </div>
        </motion.div>
      </motion.div>
    </AnimatePresence>
  );
}
