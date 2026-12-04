export interface HeroSlide {
  id: number;
  badge: string;
  title: string;
  subtitle: string;
  image: string;
}

export interface SkillCategory {
  id: string;
  title: string;
  icon: 'server' | 'code' | 'brain' | 'cloud';
  accent: string;
  items: string[];
}

export interface CapabilityPillar {
  title: string;
  description: string;
  icon: 'code' | 'terminal' | 'smartphone' | 'layers' | 'server' | 'gauge';
}

export interface ExperienceItem {
  id: string;
  company: string;
  role: string;
  period: string;
  highlights: string[];
}

export interface ProjectScreenshot {
  full: string;
  title: string;
  subtitle?: string;
}

export interface ProjectItem {
  id: string;
  title: string;
  category: string;
  image?: string;
  screenshots?: ProjectScreenshot[];
  description: string;
  launchUrl: string;
  tags: string[];
  featured?: boolean;
}

export interface GalleryItem {
  id: string;
  thumb: string;
  full: string;
  title: string;
  category: 'UI/UX' | 'Visual Design';
}

export interface Testimonial {
  id: string;
  name: string;
  role: string;
  quote: string;
  avatar: string;
  rating: number;
}

export const HERO_SLIDES: HeroSlide[] = [
  {
    id: 1,
    badge: '18+ Years of Software Engineering',
    title: "I'm Srinivas Malladi",
    subtitle:
      'Lead Software Engineer & Full-Stack Architect building scalable enterprise applications with Python, FastAPI, Django, React, Next.js, and TypeScript.',
    image: '/img/dg1.jpg',
  },
  {
    id: 2,
    badge: 'Agentic AI & Enterprise LLMs',
    title: 'AI-Powered Systems',
    subtitle:
      'Designing RAG pipelines, AI Agents, Knowledge Graphs, and real-time LLM streaming with OpenAI, Azure OpenAI, Gemini, and Anthropic.',
    image: '/img/dg2.jpg',
  },
  {
    id: 3,
    badge: 'Python Full-Stack • 6+ Years',
    title: 'Backend & Microservices',
    subtitle:
      'Architecting REST APIs and cloud-native services with FastAPI, Django, Flask, Node.js, PostgreSQL, Docker, and Kubernetes.',
    image: '/img/dg3.jpg',
  },
  {
    id: 4,
    badge: 'Performance & Design Systems',
    title: 'Modern Front-End Craft',
    subtitle:
      'Delivering high-performance UI architectures with React, Next.js, Tailwind CSS, Shadcn/ui, and WCAG-compliant accessibility.',
    image: '/img/dg4.jpg',
  },
  {
    id: 5,
    badge: 'Web & Cross-Platform Mobile',
    title: 'End-to-End Solutions',
    subtitle:
      'Leading cross-functional teams from architecture and prototyping to production web and React Native / Expo mobile apps.',
    image: '/img/dg5.jpg',
  },
];

export const SKILL_CATEGORIES: SkillCategory[] = [
  {
    id: 'backend',
    title: 'Backend & APIs',
    icon: 'server',
    accent: 'from-emerald-500 to-teal-500',
    items: [
      'Python, FastAPI, Django, Flask & DRF',
      'Node.js, Express, gRPC & REST APIs',
      'Microservices & Cloud-Native Architecture',
      'PostgreSQL, MySQL, MongoDB & Neon',
    ],
  },
  {
    id: 'frontend',
    title: 'Front-End & Mobile',
    icon: 'code',
    accent: 'from-indigo-500 to-violet-500',
    items: [
      'React.js, Next.js, TypeScript & ES6+',
      'React Native, Expo, HTML5 & CSS3',
      'Redux Toolkit, TanStack / React Query',
      'Tailwind CSS, MUI, Chakra, Shadcn/ui, Radix',
    ],
  },
  {
    id: 'ai',
    title: 'AI & Emerging Tech',
    icon: 'brain',
    accent: 'from-rose-500 to-pink-500',
    items: [
      'OpenAI, Azure OpenAI, Gemini & Anthropic',
      'Agentic AI, RAG, LangChain & Vector Embeddings',
      'Real-Time LLM Streaming (SSE) & AI SDK',
      'Multimodal AI & Knowledge Graphs (D3.js)',
    ],
  },
  {
    id: 'cloud',
    title: 'Cloud, Perf & Tooling',
    icon: 'cloud',
    accent: 'from-sky-500 to-cyan-500',
    items: [
      'AWS, Azure, Docker, Kubernetes & CI/CD',
      'Lighthouse, DevTools Profiler & Bundle Opt.',
      'Jest, Cypress, Testing Library & WCAG/ARIA',
      'Three.js, WebGL, Claude Code, Cursor & Copilot',
    ],
  },
];

export const CAPABILITY_PILLARS: CapabilityPillar[] = [
  {
    title: 'Python Full-Stack & Microservices',
    description:
      '6+ years building scalable REST APIs and microservices using FastAPI, Django, Flask, DRF, Node.js, gRPC, and relational/NoSQL databases.',
    icon: 'server',
  },
  {
    title: 'Enterprise LLMs & Agentic AI',
    description:
      'Integrating OpenAI, Azure OpenAI, Gemini, Anthropic, and open-source models with RAG pipelines, prompt engineering, and vector embeddings.',
    icon: 'terminal',
  },
  {
    title: 'React, Next.js & Design Systems',
    description:
      'Architecting modular front-end applications, shared UI component libraries, and accessible interfaces using TypeScript, Tailwind CSS, and Shadcn/ui.',
    icon: 'code',
  },
  {
    title: 'Performance Engineering',
    description:
      'Deep profiling with Google Lighthouse and Chrome DevTools—optimizing code splitting, lazy loading, rendering efficiency, caching, and bundle size.',
    icon: 'gauge',
  },
  {
    title: 'Cross-Platform & 3D Visualization',
    description:
      'Building responsive web and React Native / Expo mobile apps alongside interactive data visualizations using D3.js, Three.js, and WebGL.',
    icon: 'smartphone',
  },
  {
    title: 'Cloud, Testing & Technical Leadership',
    description:
      'Deploying on AWS & Azure with Docker, Kubernetes, and CI/CD while mentoring cross-functional teams with Jest, Cypress, and Agile standards.',
    icon: 'layers',
  },
];

export const EXPERIENCE_ITEMS: ExperienceItem[] = [
  {
    id: 'soulax',
    company: 'SOULAX (CITRIDOT)',
    role: 'Lead Software Engineer',
    period: 'Oct 2023 – Present',
    highlights: [
      'Develop and integrate REST APIs and backend microservices using Python (FastAPI), Django, and Node.js, contributing to backend architecture and service-integration decisions.',
      'Architect and develop scalable web applications using React.js, Next.js, TypeScript, and modern front-end technologies.',
      'Design reusable component architectures, shared UI libraries, and design-system practices to improve consistency and maintainability.',
      'Conduct performance audits using Google Lighthouse and Chrome DevTools Performance Profiler to identify rendering bottlenecks, analyze JavaScript execution, and troubleshoot responsiveness.',
      'Lead and mentor a cross-functional team of 5–6 UI/UX designers and engineers, establishing code-review practices and development standards.',
      'Integrate AI capabilities including Agentic AI workflows, RAG pipelines, LLM streaming, and multimodal application experiences.',
      'Collaborate with stakeholders to translate business requirements into scalable technical solutions and production-ready applications.',
    ],
  },
  {
    id: 'pgk',
    company: 'PGK TECHNOLOGIES',
    role: 'Technical Architect',
    period: 'Jul 2022 – Sep 2023',
    highlights: [
      'Architected modular front-end solutions and reusable UI component systems for application development.',
      'Designed application layouts, state-management structures, and navigation flows to improve usability and maintainability.',
      'Developed cross-platform mobile applications using React Native and Expo, focusing on responsive interfaces and runtime performance.',
    ],
  },
  {
    id: 'concentrix',
    company: 'CONCENTRIX (CONVERGYS)',
    role: 'Specialist – Media Design and Development',
    period: 'Mar 2011 – Jul 2022',
    highlights: [
      'Delivered enterprise web applications, responsive UI components, and standardized interface templates for global clients.',
      'Developed and maintained reusable UI components and responsive layouts to support consistency across web applications.',
      'Collaborated with cross-functional teams to translate design requirements into functional, user-friendly interfaces.',
      'Conducted technical training and knowledge-sharing sessions on emerging web technologies and modern development practices.',
    ],
  },
  {
    id: 'valuelabs',
    company: 'VALUELABS',
    role: 'Senior Software Engineer',
    period: 'Aug 2010 – Feb 2011',
    highlights: [
      'Led requirement gathering, wireframing, and interactive prototyping to translate business requirements into user-focused interface designs.',
      'Developed high-fidelity user interfaces and client-side interactions using JavaScript, HTML5, and CSS3.',
      'Participated in usability testing and iterative design improvements to enhance application usability.',
    ],
  },
  {
    id: 'cordys',
    company: 'CORDYS',
    role: 'Web Designer / Developer',
    period: 'Apr 2008 – Jul 2010',
    highlights: [
      'Designed user-centered workflows, wireframes, paper prototypes, and production-ready web interface designs.',
      'Created low-to-high fidelity prototypes and visual design assets to support application development.',
      'Conducted usability evaluations and collaborated with engineering teams to bring UX concepts into functional web applications.',
    ],
  },
];

export const EDUCATION_INFO = {
  degree: 'B.Com. — Andhra University',
  degreePeriod: '1995–1998',
  certification: 'Diploma in Web Designing',
  certificationPeriod: '2000–2001',
  languages: ['English', 'Telugu', 'Hindi'],
};

export const PROJECTS: ProjectItem[] = [
  {
    id: 'diot-ai',
    title: 'DIOT AI',
    category: 'Agentic AI • Knowledge Graph • IoT Analytics',
    image: '/img/diot-login.png',
    screenshots: [
      {
        full: '/img/diot-graph.png',
        title: 'DIOT AI — Interactive Knowledge Graph',
        subtitle: 'Business entity model visualizing 46 entities, 103 relationships, domain filters & AI Assistant',
      },
      {
        full: '/img/diot-pulse.png',
        title: 'DIOT AI — Network Pulse Home',
        subtitle: 'Agentic AI prompt interface with operational analytics & suggested fleet queries',
      },
      {
        full: '/img/diot-chat.png',
        title: 'DIOT AI — Telemetry Analysis & Reporting',
        subtitle: 'Traced AI answer with site-by-site dwell time metrics and generated Excel report',
      },
      {
        full: '/img/diot-kb.png',
        title: 'DIOT AI — Knowledge Base Explorer',
        subtitle: 'Categorized entity markdown files, release tracking, and read-only Knowledge Base Assistant',
      },
      {
        full: '/img/mob.png',
        title: 'DIOT AI — Mobile View 1',
        subtitle: 'Responsive mobile interface',
      },
      {
        full: '/img/mob1.png',
        title: 'DIOT AI — Mobile View 2',
        subtitle: 'Responsive mobile interface',
      },
      {
        full: '/img/mob2.png',
        title: 'DIOT AI — Mobile View 3',
        subtitle: 'Responsive mobile interface',
      },
      {
        full: '/img/mob3.png',
        title: 'DIOT AI — Mobile View 4',
        subtitle: 'Responsive mobile interface',
      },
    ],
    description:
      'Agentic AI and Knowledge Graph data analytics platform for IoT-enabled asset and supply-chain operations, including smart containers, RFID asset tracking, commercial lifts, sites, and fleet operations. Contributed to a modular front end using React 19, TypeScript, Vite, and Tailwind CSS v4 with real-time SSE AI streaming, interactive D3.js Knowledge Graph visualizations, and dynamic charting.',
    launchUrl: 'https://diotai.ai',
    tags: ['React 19', 'TypeScript', 'Tailwind CSS v4', 'SSE Streaming', 'D3.js'],
    featured: true,
  },
  {
    id: 'finloc',
    title: 'FINLOC',
    category: 'AI-Powered Financial Platform • Freight & Trucking',
    image: '/img/fl01.png',
    screenshots: [
      {
        full: '/img/fl01.png',
        title: 'FINLOC — Screen 1',
        subtitle: 'AI-powered financial platform',
      },
      {
        full: '/img/fl02.png',
        title: 'FINLOC — Screen 2',
        subtitle: 'Commercial equipment & asset management',
      },
      {
        full: '/img/fl03.png',
        title: 'FINLOC — Screen 3',
        subtitle: 'Interactive financial dashboards',
      },
      {
        full: '/img/fl04.png',
        title: 'FINLOC — Screen 4',
        subtitle: 'AI-driven insights & analytics',
      },
      {
        full: '/img/fl05.png',
        title: 'FINLOC — Screen 5',
        subtitle: 'Freight & trucking financing workflows',
      },
      {
        full: '/img/fl06.png',
        title: 'FINLOC — Screen 6',
        subtitle: 'Fleet & asset portfolio view',
      },
      {
        full: '/img/fl07.png',
        title: 'FINLOC — Screen 7',
        subtitle: 'Financing & reporting details',
      },
      {
        full: '/img/fl08.png',
        title: 'FINLOC — Screen 8',
        subtitle: 'Platform overview & management',
      },
    ],
    description:
      'AI-powered digital financial platform focused on commercial equipment, asset management, and financing for the freight and trucking sector. Developed modern application interfaces using React.js and Redux, integrating AI-driven insights and interactive financial dashboards.',
    launchUrl: 'https://ai.finloc.com',
    tags: ['React.js', 'Redux', 'AI Insights', 'Financial Dashboards'],
    featured: true,
  },
  // {
  //   id: 'vhub',
  //   title: 'VHUB',
  //   category: 'Collaborative Logistics Marketplace',
  //   description:
  //     'Collaborative logistics marketplace enabling transportation companies to list, discover, and rent idle trailers to improve asset utilization. Developed marketplace interfaces using React.js and Redux, including trailer listings, search, filtering, and listing-management workflows with REST APIs and reusable UI components.',
  //   launchUrl: 'https://vhubapp.com',
  //   tags: ['React.js', 'Redux', 'REST APIs', 'UI Architecture'],
  //   featured: true,
  // },
  {
    id: 'finpark',
    title: 'FINPARK',
    category: 'Truck-Parking & Geolocation Platform',
    image: '/img/fp05.png',
    screenshots: [
      {
        full: '/img/fp01.png',
        title: 'FINPARK — Screen 1',
        subtitle: 'Truck-parking & geolocation platform',
      },
      {
        full: '/img/fp02.png',
        title: 'FINPARK — Screen 2',
        subtitle: 'Geolocation-based parking search & map view',
      },
      {
        full: '/img/fp03.png',
        title: 'FINPARK — Screen 3',
        subtitle: 'Parking facility details & availability',
      },
      {
        full: '/img/fp04.png',
        title: 'FINPARK — Screen 4',
        subtitle: 'Reservation & booking workflow',
      },
      {
        full: '/img/fp05.png',
        title: 'FINPARK — Screen 5',
        subtitle: 'Account & parking management',
      },
    ],
    description:
      'Truck-parking platform providing access to overnight, monthly, and long-term secure parking facilities across North America. Led front-end development using React.js and Redux, integrating Google Maps, geolocation-based parking search, and reservation workflows.',
    launchUrl: 'https://app.finpark.io',
    tags: ['React.js', 'Redux', 'Google Maps', 'Geolocation'],
    featured: true,
  },
  {
    id: 'uiux-designs',
    title: 'UI/UX Designs',
    category: 'Photoshop • Illustrator • Prototyping',
    image: '/img/port3.jpg',
    description:
      'Various types of UI and UX prototypes, wireframes, and user flow charts crafted using Adobe Photoshop and Illustrator.',
    launchUrl: '/resources/uiux/index.html',
    tags: ['UI/UX', 'Wireframes', 'Flowcharts'],
  },
  {
    id: 'web-masking',
    title: 'Web Masking & Animation',
    category: 'HTML5 • CSS3 • Motion',
    image: '/img/port12.jpg',
    description:
      'Showcases advanced HTML5 and CSS3 techniques including CSS masking, carousel text animations, tab transitions, dynamic theme shifts, and video effects.',
    launchUrl: '/resources/Template-03/index.html',
    tags: ['CSS Masking', 'Motion', 'HTML5'],
  },
  {
    id: 'latest-design-portal',
    title: 'Latest Design Portal',
    category: 'UI System • Components • JS',
    image: '/img/sample3.jpg',
    description:
      'A comprehensive UI pattern library featuring carousels, interactive forms, data tables, navigation styles, message boards, cards, and custom icon sets.',
    launchUrl: '/resources/Template-02/index.html',
    tags: ['Design System', 'Components', 'UI/UX'],
  },
  {
    id: 'bootstrap-template',
    title: 'Responsive Web Template',
    category: 'Bootstrap • CSS3 • Cross-Platform',
    image: '/img/sample2.jpg',
    description:
      'Built with a strong emphasis on mobile and tablet usability to deliver a seamless cross-platform experience with progressive enhancement.',
    launchUrl: '/resources/Template-01/index.html',
    tags: ['Responsive', 'Bootstrap', 'Cross-Platform'],
  },
];

export const GALLERY_ITEMS: GalleryItem[] = [
  { id: 'w1', thumb: '/img/work_01a.jpg', full: '/img/work_01.jpg', title: 'Enterprise Dashboard UI', category: 'UI/UX' },
  { id: 'w2', thumb: '/img/work_02a.jpg', full: '/img/work_02.jpg', title: 'Analytics Portal Concept', category: 'UI/UX' },
  { id: 'w3', thumb: '/img/work_03a.jpg', full: '/img/work_03.jpg', title: 'Interactive Learning Interface', category: 'UI/UX' },
  { id: 'w4', thumb: '/img/work_04a.jpg', full: '/img/work_04.jpg', title: 'Mobile Experience Concept', category: 'UI/UX' },
  { id: 'w5', thumb: '/img/work_05a.jpg', full: '/img/work_05.jpg', title: 'Product Showcase Layout', category: 'UI/UX' },
  { id: 'w6', thumb: '/img/work_06a.jpg', full: '/img/work_06.jpg', title: 'Modern Web Application UI', category: 'UI/UX' },
  { id: 'w7', thumb: '/img/work_07a.jpg', full: '/img/work_07.jpg', title: 'Corporate Portal Design', category: 'UI/UX' },
  { id: 'w8', thumb: '/img/work_08a.jpg', full: '/img/work_08.jpg', title: 'Digital Media Interface', category: 'UI/UX' },
  { id: 'w9', thumb: '/img/work_09a.jpg', full: '/img/work_09.jpg', title: 'Clean SaaS Landing UI', category: 'UI/UX' },
  { id: 'w10', thumb: '/img/work_10a.jpg', full: '/img/work_10.jpg', title: 'User Onboarding Flow', category: 'UI/UX' },
  { id: 'w13', thumb: '/img/work_13a.jpg', full: '/img/work_13.jpg', title: 'Interactive Courseware UI', category: 'Visual Design' },
  { id: 'w14', thumb: '/img/work_14a.jpg', full: '/img/work_14.jpg', title: 'Brand & Visual Identity', category: 'Visual Design' },
  { id: 'w15', thumb: '/img/work_15a.jpg', full: '/img/work_15.jpg', title: 'Responsive Web Grid', category: 'Visual Design' },
  { id: 'w16', thumb: '/img/work_16a.jpg', full: '/img/work_16.jpg', title: 'Creative Campaign Layout', category: 'Visual Design' },
  { id: 'w17', thumb: '/img/work_17a.jpg', full: '/img/work_17.jpg', title: 'Editorial Visual System', category: 'Visual Design' },
  { id: 'w18', thumb: '/img/work_18a.jpg', full: '/img/work_18.jpg', title: 'Multimedia Presentation UI', category: 'Visual Design' },
];

export const TESTIMONIALS: Testimonial[] = [
  {
    id: 'ramakrishna',
    name: 'Ramakrishna S',
    role: 'Producer at OpenText',
    quote:
      'You are a very nice, responsible, and professional person in terms of work, timing, and quality. You have delivered great projects—dependable and thorough!',
    avatar: '/img/char001.png',
    rating: 5,
  },
  {
    id: 'abhijit',
    name: 'Abhijit Das',
    role: 'Principal Information Engineer at CA Technologies',
    quote:
      'Srinivas is a highly motivated and focused performer, both individually and as a team player. His listening skills allow him to ask critical questions on any project, and he is constantly experimenting with new tools and strategies.',
    avatar: '/img/char004.png',
    rating: 5,
  },
  {
    id: 'nikhil',
    name: 'Nikhil Koliyot',
    role: 'Manager at Convergys',
    quote:
      "Srinivas, your ability to take ownership of any task and follow it through to completion—keeping the client's and stakeholder's interests in mind at all times—is a valuable asset to the team.",
    avatar: '/img/char005.png',
    rating: 5,
  },
];

export const CONTACT_INFO = {
  fullName: 'Srinivas Malladi',
  roleTitle: 'Lead Software Engineer | Full-Stack Engineering',
  location: 'Hyderabad, India',
  phone: '+91 8147469972',
  email: 'srinumalladi@gmail.com',
  linkedin: 'https://linkedin.com/in/srinumalladi',
  linkedinLabel: 'linkedin.com/in/srinumalladi',
  website: 'http://srinumalladi.info',
};
