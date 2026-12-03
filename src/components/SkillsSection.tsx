import { motion } from 'framer-motion';
import {
  BrainCircuit,
  Code2,
  Cloud,
  Terminal,
  Smartphone,
  Layers,
  Server,
  Gauge,
  Check,
} from 'lucide-react';
import { SKILL_CATEGORIES, CAPABILITY_PILLARS } from '../data/portfolioData';

const SKILL_ICONS = {
  server: Server,
  code: Code2,
  brain: BrainCircuit,
  cloud: Cloud,
};

const PILLAR_ICONS = {
  code: Code2,
  terminal: Terminal,
  smartphone: Smartphone,
  layers: Layers,
  server: Server,
  gauge: Gauge,
};

export function SkillsSection() {
  return (
    <section id="skills" className="py-24 bg-white dark:bg-slate-900/40">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        {/* Header */}
        <div className="text-center max-w-3xl mx-auto mb-16">
          <span className="text-xs font-semibold uppercase tracking-widest text-indigo-600 dark:text-indigo-400">
            Capabilities &amp; Stack
          </span>
          <h2 className="font-display text-3xl sm:text-4xl font-bold text-slate-900 dark:text-white mt-2 mb-4">
            Technical Skills
          </h2>
          <p className="text-slate-600 dark:text-slate-400">
            18+ years of software engineering across Python full-stack microservices, React/Next.js
            front-end architecture, cloud platforms, and enterprise AI integrations.
          </p>
        </div>

        {/* 4 Skill Category Cards */}
        <div className="grid sm:grid-cols-2 lg:grid-cols-4 gap-6 mb-20">
          {SKILL_CATEGORIES.map((cat, idx) => {
            const Icon = SKILL_ICONS[cat.icon];
            return (
              <motion.div
                key={cat.id}
                initial={{ opacity: 0, y: 20 }}
                whileInView={{ opacity: 1, y: 0 }}
                viewport={{ once: true }}
                transition={{ duration: 0.4, delay: idx * 0.08 }}
                className="group relative rounded-2xl p-6 bg-slate-50 dark:bg-slate-900 border border-slate-200 dark:border-slate-800 hover:border-indigo-500/50 transition-all shadow-sm hover:shadow-xl"
              >
                <div
                  className={`inline-flex p-3 rounded-xl bg-gradient-to-br ${cat.accent} text-white shadow-md mb-5`}
                >
                  <Icon className="w-5 h-5" />
                </div>
                <h3 className="font-display text-lg font-bold text-slate-900 dark:text-white mb-4">
                  {cat.title}
                </h3>
                <ul className="space-y-2.5">
                  {cat.items.map((item) => (
                    <li
                      key={item}
                      className="flex items-start gap-2.5 text-sm text-slate-600 dark:text-slate-300"
                    >
                      <Check className="w-4 h-4 text-indigo-500 shrink-0 mt-0.5" />
                      <span>{item}</span>
                    </li>
                  ))}
                </ul>
              </motion.div>
            );
          })}
        </div>

        {/* Familiar With / Capability Pillars */}
        <div className="rounded-3xl bg-slate-950 text-white p-8 sm:p-12 border border-slate-800 relative overflow-hidden">
          <div className="absolute top-0 right-0 w-72 h-72 bg-indigo-600/15 rounded-full blur-3xl pointer-events-none" />
          <div className="relative z-10">
            <div className="max-w-2xl mb-10">
              <span className="text-xs font-semibold uppercase tracking-widest text-indigo-400">
                Multi-Disciplinary Breadth
              </span>
              <h3 className="font-display text-2xl sm:text-3xl font-bold mt-2 mb-3">
                Core Engineering Pillars
              </h3>
              <p className="text-slate-400 text-sm sm:text-base">
                End-to-end delivery spanning backend APIs, Agentic AI &amp; LLMs, modern front-end
                systems, performance profiling, and cloud-native infrastructure.
              </p>
            </div>

            <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
              {CAPABILITY_PILLARS.map((pillar) => {
                const Icon = PILLAR_ICONS[pillar.icon];
                return (
                  <div
                    key={pillar.title}
                    className="rounded-2xl p-6 bg-white/5 border border-white/10 hover:bg-white/10 transition-colors"
                  >
                    <Icon className="w-6 h-6 text-indigo-400 mb-4" />
                    <h4 className="font-display font-semibold text-lg text-white mb-2">
                      {pillar.title}
                    </h4>
                    <p className="text-sm text-slate-400 leading-relaxed">{pillar.description}</p>
                  </div>
                );
              })}
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}
