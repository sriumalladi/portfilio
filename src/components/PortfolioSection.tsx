import { useState } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { ExternalLink, X, ArrowUpRight, Globe, Images } from 'lucide-react';
import { PROJECTS, type ProjectItem, type ProjectScreenshot } from '../data/portfolioData';
import { LightboxModal } from './LightboxModal';

export function PortfolioSection() {
  const [selected, setSelected] = useState<ProjectItem | null>(null);
  const [demoScreens, setDemoScreens] = useState<ProjectScreenshot[] | null>(null);
  const [screenIndex, setScreenIndex] = useState<number | null>(null);

  return (
    <section id="portfolio" className="py-24 bg-slate-50 dark:bg-slate-950">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="text-center max-w-3xl mx-auto mb-16">
          <span className="text-xs font-semibold uppercase tracking-widest text-indigo-600 dark:text-indigo-400">
            Selected Projects &amp; Work
          </span>
          <h2 className="font-display text-3xl sm:text-4xl font-bold text-slate-900 dark:text-white mt-2 mb-4">
            Featured Portfolio
          </h2>
          <p className="text-slate-600 dark:text-slate-400">
            Production AI, logistics, and financial platforms alongside interactive web portals,
            design systems, and cross-platform UI engineering.
          </p>
        </div>

        <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-7">
          {PROJECTS.map((project, idx) => (
            <motion.article
              key={project.id}
              initial={{ opacity: 0, y: 20 }}
              whileInView={{ opacity: 1, y: 0 }}
              viewport={{ once: true }}
              transition={{ duration: 0.4, delay: idx * 0.06 }}
              onClick={() => setSelected(project)}
              className="group cursor-pointer rounded-2xl overflow-hidden bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 hover:border-indigo-500/50 shadow-sm hover:shadow-2xl transition-all flex flex-col"
            >
              <div className="relative aspect-[16/10] overflow-hidden bg-slate-200 dark:bg-slate-800">
                {project.image ? (
                  <img
                    src={project.image}
                    alt={project.title}
                    className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500"
                  />
                ) : (
                  <div className="w-full h-full bg-gradient-to-br from-slate-900 via-indigo-950 to-slate-900 flex flex-col justify-between p-6">
                    <div className="flex items-center justify-between">
                      <span className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full text-[11px] font-semibold uppercase tracking-wider bg-indigo-500/20 text-indigo-300 border border-indigo-400/30">
                        Featured Project
                      </span>
                      <Globe className="w-5 h-5 text-indigo-400/80" />
                    </div>
                    <div>
                      <div className="font-display text-2xl font-bold text-white tracking-tight">
                        {project.title}
                      </div>
                      <div className="text-xs text-indigo-300/90 mt-1 truncate">
                        {project.launchUrl.replace(/^https?:\/\//, '')}
                      </div>
                    </div>
                  </div>
                )}
                <div className="absolute inset-0 bg-gradient-to-t from-slate-950/70 via-transparent to-transparent opacity-0 group-hover:opacity-100 transition-opacity flex items-end p-4">
                  <span className="inline-flex items-center gap-1.5 text-xs font-semibold text-white bg-indigo-600/90 px-3 py-1.5 rounded-full">
                    View Details <ArrowUpRight className="w-3.5 h-3.5" />
                  </span>
                </div>
              </div>

              <div className="p-6 flex-1 flex flex-col">
                <div className="text-xs font-medium text-indigo-600 dark:text-indigo-400 mb-1.5">
                  {project.category}
                </div>
                <h3 className="font-display text-xl font-bold text-slate-900 dark:text-white mb-2 group-hover:text-indigo-500 transition-colors">
                  {project.title}
                </h3>
                <p className="text-sm text-slate-600 dark:text-slate-400 line-clamp-2 mb-4 flex-1">
                  {project.description}
                </p>
                <div className="flex flex-wrap gap-2">
                  {project.tags.map((tag) => (
                    <span
                      key={tag}
                      className="px-2.5 py-1 rounded-md text-xs font-medium bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-300"
                    >
                      {tag}
                    </span>
                  ))}
                </div>
              </div>
            </motion.article>
          ))}
        </div>
      </div>

      {/* Project Modal */}
      <AnimatePresence>
        {selected && (
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            onClick={() => setSelected(null)}
            className="fixed inset-0 z-50 flex items-center justify-center bg-slate-950/80 backdrop-blur-sm p-4"
          >
            <motion.div
              initial={{ scale: 0.95, opacity: 0 }}
              animate={{ scale: 1, opacity: 1 }}
              exit={{ scale: 0.95, opacity: 0 }}
              onClick={(e) => e.stopPropagation()}
              className="max-w-3xl w-full rounded-3xl overflow-hidden bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 shadow-2xl"
            >
              <div className="grid md:grid-cols-2">
                <div className="bg-slate-900">
                  {selected.image ? (
                    <img
                      src={selected.image}
                      alt={selected.title}
                      className="w-full h-full min-h-[260px] object-cover"
                    />
                  ) : (
                    <div className="w-full h-full min-h-[260px] bg-gradient-to-br from-slate-900 via-indigo-950 to-violet-950 p-8 flex flex-col justify-between">
                      <Globe className="w-8 h-8 text-indigo-400" />
                      <div>
                        <div className="text-xs uppercase tracking-widest text-indigo-300 font-semibold mb-2">
                          Production Platform
                        </div>
                        <div className="font-display text-3xl font-bold text-white">
                          {selected.title}
                        </div>
                        <div className="text-sm text-slate-300 mt-2">
                          {selected.launchUrl.replace(/^https?:\/\//, '')}
                        </div>
                      </div>
                    </div>
                  )}
                </div>
                <div className="p-6 sm:p-8 flex flex-col justify-between">
                  <div>
                    <div className="flex items-start justify-between gap-4 mb-3">
                      <span className="inline-flex items-center gap-1.5 text-xs font-semibold uppercase tracking-wider text-indigo-600 dark:text-indigo-400">
                        <Globe className="w-3.5 h-3.5" />
                        {selected.category}
                      </span>
                      <button
                        type="button"
                        onClick={() => setSelected(null)}
                        aria-label="Close modal"
                        className="p-1.5 rounded-lg hover:bg-slate-100 dark:hover:bg-slate-800 text-slate-500 cursor-pointer"
                      >
                        <X className="w-5 h-5" />
                      </button>
                    </div>
                    <h3 className="font-display text-2xl font-bold text-slate-900 dark:text-white mb-3">
                      {selected.title}
                    </h3>
                    <p className="text-sm text-slate-600 dark:text-slate-300 leading-relaxed mb-6">
                      {selected.description}
                    </p>
                  </div>

                  <div className="flex items-center gap-3">
                    {selected.screenshots && selected.screenshots.length > 0 ? (
                      <button
                        type="button"
                        onClick={() => {
                          setDemoScreens(selected.screenshots ?? null);
                          setScreenIndex(0);
                          setSelected(null);
                        }}
                        className="inline-flex items-center justify-center gap-2 px-5 py-2.5 rounded-xl bg-indigo-600 hover:bg-indigo-500 text-white text-sm font-semibold shadow-md shadow-indigo-600/25 transition-colors cursor-pointer"
                      >
                        Launch Live Demo
                        <Images className="w-4 h-4" />
                      </button>
                    ) : (
                      <a
                        href={selected.launchUrl}
                        target="_blank"
                        rel="noopener noreferrer"
                        className="inline-flex items-center justify-center gap-2 px-5 py-2.5 rounded-xl bg-indigo-600 hover:bg-indigo-500 text-white text-sm font-semibold shadow-md shadow-indigo-600/25 transition-colors"
                      >
                        Launch Live Demo
                        <ExternalLink className="w-4 h-4" />
                      </a>
                    )}
                    <button
                      type="button"
                      onClick={() => setSelected(null)}
                      className="px-4 py-2.5 rounded-xl text-sm font-medium text-slate-600 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800 cursor-pointer"
                    >
                      Close
                    </button>
                  </div>
                </div>
              </div>
            </motion.div>
          </motion.div>
        )}
      </AnimatePresence>

      <LightboxModal
        images={demoScreens ?? []}
        currentIndex={screenIndex}
        onClose={() => {
          setScreenIndex(null);
          setDemoScreens(null);
        }}
        onChangeIndex={setScreenIndex}
      />
    </section>
  );
}
