import { useState, useMemo } from 'react';
import { motion } from 'framer-motion';
import { ZoomIn } from 'lucide-react';
import { GALLERY_ITEMS, type GalleryItem } from '../data/portfolioData';
import { LightboxModal } from './LightboxModal';

type FilterCategory = 'All' | GalleryItem['category'];

const FILTERS: FilterCategory[] = ['All', 'UI/UX', 'Visual Design', 'Templates'];

export function GallerySection() {
  const [filter, setFilter] = useState<FilterCategory>('All');
  const [showAll, setShowAll] = useState(false);
  const [lightboxIndex, setLightboxIndex] = useState<number | null>(null);

  const filteredItems = useMemo(() => {
    const list =
      filter === 'All'
        ? GALLERY_ITEMS
        : GALLERY_ITEMS.filter((item) => item.category === filter);
    return showAll ? list : list.slice(0, 12);
  }, [filter, showAll]);

  const totalMatching = useMemo(
    () =>
      filter === 'All'
        ? GALLERY_ITEMS.length
        : GALLERY_ITEMS.filter((item) => item.category === filter).length,
    [filter]
  );

  return (
    <section id="gallery" className="py-24 bg-white dark:bg-slate-900/40">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex flex-col md:flex-row md:items-end justify-between gap-6 mb-12">
          <div>
            <span className="text-xs font-semibold uppercase tracking-widest text-indigo-600 dark:text-indigo-400">
              Visual Craft &amp; Interfaces
            </span>
            <h2 className="font-display text-3xl sm:text-4xl font-bold text-slate-900 dark:text-white mt-2">
              UI/UX &amp; Favorite Designs
            </h2>
          </div>

          <div className="flex flex-wrap gap-2">
            {FILTERS.map((cat) => (
              <button
                key={cat}
                type="button"
                onClick={() => {
                  setFilter(cat);
                  setShowAll(false);
                }}
                className={`px-4 py-2 rounded-xl text-sm font-medium transition-all cursor-pointer ${
                  filter === cat
                    ? 'bg-indigo-600 text-white shadow-md shadow-indigo-600/25'
                    : 'bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-300 hover:bg-slate-200 dark:hover:bg-slate-700'
                }`}
              >
                {cat}
              </button>
            ))}
          </div>
        </div>

        <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-4 sm:gap-5">
          {filteredItems.map((item, idx) => (
            <motion.button
              key={item.id}
              type="button"
              initial={{ opacity: 0, scale: 0.96 }}
              whileInView={{ opacity: 1, scale: 1 }}
              viewport={{ once: true }}
              transition={{ duration: 0.3, delay: (idx % 8) * 0.04 }}
              onClick={() => setLightboxIndex(idx)}
              className="group relative aspect-[4/3] rounded-2xl overflow-hidden bg-slate-200 dark:bg-slate-800 border border-slate-200 dark:border-slate-800 cursor-pointer focus:outline-none focus:ring-2 focus:ring-indigo-500"
            >
              <img
                src={item.thumb}
                alt={item.title}
                loading="lazy"
                className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500"
              />
              <div className="absolute inset-0 bg-slate-950/60 opacity-0 group-hover:opacity-100 transition-opacity flex flex-col items-center justify-center p-3 text-center">
                <ZoomIn className="w-6 h-6 text-white mb-2" />
                <span className="text-xs font-semibold text-white">{item.title}</span>
                <span className="text-[11px] text-indigo-300 mt-0.5">{item.category}</span>
              </div>
            </motion.button>
          ))}
        </div>

        {totalMatching > 12 && (
          <div className="text-center mt-10">
            <button
              type="button"
              onClick={() => setShowAll((prev) => !prev)}
              className="px-6 py-3 rounded-xl bg-slate-900 dark:bg-white text-white dark:text-slate-900 font-semibold text-sm hover:opacity-90 transition-opacity cursor-pointer"
            >
              {showAll ? 'Show Less' : `View All ${totalMatching} Designs`}
            </button>
          </div>
        )}
      </div>

      <LightboxModal
        images={filteredItems.map((i) => ({
          full: i.full,
          title: i.title,
          subtitle: i.category,
        }))}
        currentIndex={lightboxIndex}
        onClose={() => setLightboxIndex(null)}
        onChangeIndex={setLightboxIndex}
      />
    </section>
  );
}
