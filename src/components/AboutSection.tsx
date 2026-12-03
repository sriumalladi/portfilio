import { motion } from 'framer-motion';
import { Server, BrainCircuit, CheckCircle2, GraduationCap, Award, Languages } from 'lucide-react';
import { EDUCATION_INFO } from '../data/portfolioData';

export function AboutSection() {
  return (
    <section id="about" className="py-24 bg-slate-50 dark:bg-slate-950 border-b border-slate-200/70 dark:border-slate-900">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="grid lg:grid-cols-12 gap-12 items-center">
          {/* Portrait */}
          <motion.div
            initial={{ opacity: 0, x: -24 }}
            whileInView={{ opacity: 1, x: 0 }}
            viewport={{ once: true }}
            transition={{ duration: 0.5 }}
            className="lg:col-span-5"
          >
            <div className="relative max-w-md mx-auto">
              <div className="absolute -inset-3 rounded-3xl bg-gradient-to-tr from-indigo-500/30 to-violet-500/30 blur-xl" />
              <div className="relative rounded-3xl overflow-hidden border border-slate-200 dark:border-slate-800 bg-white dark:bg-slate-900 shadow-2xl">
                <img
                  src="/img/sm.jpg"
                  alt="Srinivas Malladi"
                  className="w-full h-[420px] object-cover object-top"
                />
                <div className="p-5 bg-white/95 dark:bg-slate-900/95 border-t border-slate-200 dark:border-slate-800">
                  <div className="font-display font-bold text-lg text-slate-900 dark:text-white">
                    Srinivas Malladi
                  </div>
                  <div className="text-sm text-indigo-600 dark:text-indigo-400 font-medium">
                    Lead Software Engineer | Full-Stack Engineering
                  </div>
                </div>
              </div>
            </div>
          </motion.div>

          {/* Bio & Process */}
          <motion.div
            initial={{ opacity: 0, x: 24 }}
            whileInView={{ opacity: 1, x: 0 }}
            viewport={{ once: true }}
            transition={{ duration: 0.5 }}
            className="lg:col-span-7 space-y-6"
          >
            <div>
              <span className="text-xs font-semibold uppercase tracking-widest text-indigo-600 dark:text-indigo-400">
                Professional Summary
              </span>
              <h2 className="font-display text-3xl sm:text-4xl font-bold text-slate-900 dark:text-white mt-2">
                Full-Stack Architecture Meets Enterprise AI
              </h2>
            </div>

            <p className="text-slate-600 dark:text-slate-300 leading-relaxed text-base sm:text-lg">
              Lead Software Engineer with <strong>18+ years of experience</strong> in software development
              and <strong>6+ years of Python full-stack development</strong> experience. Strong expertise in
              Python, Django, FastAPI, Flask, LangChain, and Django REST Framework (DRF), Node.js,
              microservices, SQL, NoSQL, PostgreSQL, and database design, combined with modern front-end
              engineering in React.js, Next.js, TypeScript, and JavaScript.
            </p>
            <p className="text-slate-600 dark:text-slate-400 leading-relaxed">
              Experienced in integrating enterprise LLMs including OpenAI, Azure OpenAI, Gemini, Anthropic,
              and open-source models—designing RAG solutions, AI Agents, Prompt Engineering, and
              data-to-vector embeddings for scalable AI-powered applications, real-time LLM streaming,
              intelligent document processing, and end-to-end enterprise solutions.
            </p>

            {/* Core Focus Cards */}
            <div className="grid sm:grid-cols-2 gap-5 pt-2">
              <div className="rounded-2xl p-6 bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 shadow-sm">
                <div className="flex items-center gap-3 mb-3">
                  <span className="p-2.5 rounded-xl bg-emerald-500/10 text-emerald-600 dark:text-emerald-400">
                    <Server className="w-5 h-5" />
                  </span>
                  <h3 className="font-display font-semibold text-slate-900 dark:text-white">
                    Full-Stack &amp; Architecture
                  </h3>
                </div>
                <p className="text-sm text-slate-600 dark:text-slate-400 leading-relaxed">
                  End-to-end engineering with FastAPI, Django, Node.js, microservices, PostgreSQL, and
                  scalable React.js / Next.js / TypeScript front-end systems with shared UI libraries.
                </p>
              </div>

              <div className="rounded-2xl p-6 bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 shadow-sm">
                <div className="flex items-center gap-3 mb-3">
                  <span className="p-2.5 rounded-xl bg-indigo-500/10 text-indigo-600 dark:text-indigo-400">
                    <BrainCircuit className="w-5 h-5" />
                  </span>
                  <h3 className="font-display font-semibold text-slate-900 dark:text-white">
                    Agentic AI &amp; Performance
                  </h3>
                </div>
                <p className="text-sm text-slate-600 dark:text-slate-400 leading-relaxed">
                  Production RAG pipelines, SSE LLM streaming, Knowledge Graphs, and multimodal AI paired
                  with Lighthouse &amp; Chrome DevTools performance profiling and WCAG compliance.
                </p>
              </div>
            </div>

            {/* Education, Certification & Languages */}
            <div className="grid sm:grid-cols-3 gap-4 pt-1">
              <div className="rounded-xl p-4 bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800">
                <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wider text-indigo-600 dark:text-indigo-400 mb-1">
                  <GraduationCap className="w-4 h-4" />
                  Education
                </div>
                <div className="text-sm font-semibold text-slate-900 dark:text-white">
                  {EDUCATION_INFO.degree}
                </div>
                <div className="text-xs text-slate-500 dark:text-slate-400">
                  {EDUCATION_INFO.degreePeriod}
                </div>
              </div>

              <div className="rounded-xl p-4 bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800">
                <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wider text-indigo-600 dark:text-indigo-400 mb-1">
                  <Award className="w-4 h-4" />
                  Certification
                </div>
                <div className="text-sm font-semibold text-slate-900 dark:text-white">
                  {EDUCATION_INFO.certification}
                </div>
                <div className="text-xs text-slate-500 dark:text-slate-400">
                  {EDUCATION_INFO.certificationPeriod}
                </div>
              </div>

              <div className="rounded-xl p-4 bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800">
                <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wider text-indigo-600 dark:text-indigo-400 mb-1">
                  <Languages className="w-4 h-4" />
                  Languages
                </div>
                <div className="text-sm font-semibold text-slate-900 dark:text-white">
                  {EDUCATION_INFO.languages.join(' • ')}
                </div>
                <div className="text-xs text-slate-500 dark:text-slate-400">
                  Fluent Communication
                </div>
              </div>
            </div>

            <div className="flex flex-wrap gap-3 pt-2">
              {[
                'Python / FastAPI / Django',
                'React / Next.js / TypeScript',
                'Agentic AI & RAG Pipelines',
                'Team Leadership & Mentoring',
              ].map((badge) => (
                <span
                  key={badge}
                  className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-full text-xs font-medium bg-slate-200/70 dark:bg-slate-800 text-slate-700 dark:text-slate-300"
                >
                  <CheckCircle2 className="w-3.5 h-3.5 text-indigo-500" />
                  {badge}
                </span>
              ))}
            </div>
          </motion.div>
        </div>
      </div>
    </section>
  );
}
