// Fuente única de verdad para el contenido del CV, sus traducciones y la configuración del chatbot.
const String chatbotUrl = 'https://twilight-rain-7f04.luiscsuarez89.workers.dev/';

enum SiteLanguage { en, es }

class PersonalInfo {
  const PersonalInfo({required this.name, required this.title, required this.email, required this.phone, required this.location, required this.linkedin, required this.github, required this.availability, required this.profile});
  final String name, title, email, phone, location, linkedin, github, availability, profile;
}

class Experience {
  const Experience({required this.role, required this.company, required this.period, required this.achievements});
  final String role, company, period;
  final List<String> achievements;
}

class Education {
  const Education({required this.title, required this.institution, required this.period});
  final String title, institution, period;
}

class Certification {
  const Certification({required this.name, required this.issuer, required this.date});
  final String name, issuer, date;
}

class SkillCategory {
  const SkillCategory({required this.name, required this.skills});
  final String name;
  final List<String> skills;
}

class Project {
  const Project({required this.name, required this.description, required this.stack, required this.github, required this.icon});
  final String name, description, github, icon;
  final List<String> stack;
}

class CvContent {
  const CvContent({required this.personalInfo, required this.experiences, required this.education, required this.certifications, required this.skillCategories, required this.projects});
  final PersonalInfo personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<Certification> certifications;
  final List<SkillCategory> skillCategories;
  final List<Project> projects;
}

class UiText {
  const UiText({required this.about, required this.experience, required this.education, required this.skills, required this.projects, required this.contact, required this.remote, required this.hybrid, required this.downloadCv, required this.nameField, required this.emailField, required this.messageField, required this.sendEmail, required this.githubButton, required this.mailSubject, required this.mailBodyName, required this.mailBodyEmail, required this.aiButton, required this.newLabel, required this.chatInitials, required this.chatTitle, required this.chatSubtitle, required this.chatWelcome, required this.chatSuggestions, required this.chatHint, required this.rateLimitMessage, required this.invalidReplyMessage, required this.connectionErrorMessage});
  final String about, experience, education, skills, projects, contact, remote, hybrid, downloadCv, nameField, emailField, messageField, sendEmail, githubButton, mailSubject, mailBodyName, mailBodyEmail, aiButton, newLabel, chatInitials, chatTitle, chatSubtitle, chatWelcome, chatHint, rateLimitMessage, invalidReplyMessage, connectionErrorMessage;
  final List<String> chatSuggestions;
  List<String> get navLabels => [about, experience, education, skills, projects, contact];
}

const personalInfo = PersonalInfo(
  name: 'Luis Carlos Suárez Acosta',
  title: 'Analista de Datos y BI | Operaciones Fintech | Soporte Técnico y de APIs',
  email: 'luisc.suarez@hotmail.com',
  phone: '+57 318 795 3798',
  location: 'Bogotá D.C., Colombia',
  linkedin: 'https://www.linkedin.com/in/luis-suárez',
  github: 'https://github.com/LuisSuarez89',
  availability: 'Remoto o híbrido',
  profile: 'Ingeniero de Sistemas con 8 años de experiencia en fintech, especializado en operaciones, soporte técnico y de integraciones API, y análisis de datos y Business Intelligence (BI). He acompañado a clientes de preventa a postventa en integraciones REST y SOAP para pagos y dispersiones, validando solicitudes con Postman y apoyando pruebas y puesta en producción. Diseño dashboards, reportes y KPIs en Power BI y Metabase; consulto y gestiono datos en SQL y PostgreSQL; y automatizo reglas de negocio y procesos con Retool y herramientas low-code. Aporto experiencia en soporte de segundo nivel, análisis de transacciones e incidentes, gestión de clientes y proveedores y liderazgo de equipos operativos. Conecto las necesidades técnicas y operativas con soluciones claras para audiencias técnicas y no técnicas.',
);

const personalInfoEn = PersonalInfo(
  name: 'Luis Carlos Suárez Acosta',
  title: 'Data Analyst & BI | Fintech Operations | Technical & API Support',
  email: 'luisc.suarez@hotmail.com',
  phone: '+57 318 795 3798',
  location: 'Bogotá D.C., Colombia',
  linkedin: 'https://www.linkedin.com/in/luis-suárez',
  github: 'https://github.com/LuisSuarez89',
  availability: 'Remote or hybrid',
  profile: 'Systems Engineer with 8 years of fintech experience specializing in operations, technical and API integration support, data analytics, and Business Intelligence (BI). I have supported clients from pre-sales through post-sales on REST and SOAP integrations for payments and disbursements, validating requests with Postman and supporting testing and production launches. I build Power BI and Metabase dashboards, reports, and KPIs; query and manage SQL and PostgreSQL data; and automate business rules and workflows with Retool and low-code tools. My background also includes second-level support, transaction and incident analysis, client and vendor management, and operational team leadership. I translate technical and operational needs into clear solutions for technical and non-technical audiences.',
);

const experiences = [
  Experience(role: 'Coordinador de Operaciones', company: 'Tpaga (Fintech)', period: 'Jul 2017 – Dic 2025', achievements: [
    'Acompañé a clientes desde preventa hasta postventa en integraciones de APIs REST y SOAP para pagos y dispersiones: expliqué documentación, validé solicitudes con Postman y apoyé desarrollo, pruebas y salida a producción',
    'Diseñé e implementé desde cero dashboards, reportes e indicadores (KPIs) en Power BI y Metabase para comercios y áreas internas, eliminando la dependencia de reportes manuales',
    'Automaticé reglas de negocio y procesos operativos, incluidas campañas temporales, mediante bots en Retool y herramientas low-code activados por indicadores de BI',
    'Consulté y parametricé bases de datos SQL y PostgreSQL mediante operaciones de consulta, inserción, actualización y eliminación para ajustar la plataforma y mantener la consistencia de información crítica',
    'Brindé soporte de segundo nivel al equipo de servicio al cliente (SAC), analizando usuarios bloqueados, estados y vínculos de transacciones, roles asignados y posibles reversos',
    'Administré roles y permisos, cuentas de Metabase y estados de convenios; apoyé al equipo de desarrollo en soporte y mantenimiento, revisando la estabilidad del sistema',
    'Gestioné relaciones con proveedores, clientes y aliados estratégicos, escalando y resolviendo incidentes que requerían atención más allá del soporte estándar',
    'Lideré un equipo operativo pequeño y multifuncional: planifiqué mejoras, distribuí cargas de trabajo, delegué tareas y participé en selección de personal mediante revisión de hojas de vida, entrevistas y pruebas',
    'Elaboré informes de cifras operativas para identificar oportunidades de mejora',
  ]),
  Experience(role: 'Líder de Sistemas', company: 'Persom S.A.S.', period: 'May 2017 – Jul 2017', achievements: ['Soporte integral de sistemas para el Parque Salitre Mágico, asegurando la continuidad operativa durante temporadas de alta afluencia']),
  Experience(role: 'Analista de Soporte TI', company: 'System Technology Solutions (TSS)', period: 'Jun 2016 – Abr 2017', achievements: ['Ejecución de proyectos de migración de equipos, actualizaciones de infraestructura y soporte técnico a distintas entidades y clientes de la empresa']),
];

const experiencesEn = [
  Experience(role: 'Operations Coordinator', company: 'Tpaga (Fintech)', period: 'Jul 2017 – Dec 2025', achievements: [
    'Supported clients from pre-sales through post-sales on REST and SOAP API integrations for payments and disbursements: explained documentation, validated requests with Postman, and supported development, testing, and production launches',
    'Designed and built Power BI and Metabase dashboards, reports, and KPIs for merchants and internal teams, eliminating reliance on manual reporting',
    'Automated business rules and operational workflows, including temporary campaigns, using Retool bots and low-code tools triggered by BI metrics',
    'Queried and configured SQL and PostgreSQL databases through queries, inserts, updates, and deletes to adjust platform behavior and maintain critical data consistency',
    'Provided second-level support to the customer service team, investigating blocked users, transaction statuses and links, assigned roles, and potential reversals',
    'Administered roles and permissions, Metabase accounts, and agreement statuses; supported development with system maintenance and stability reviews',
    'Managed relationships with vendors, clients, and strategic partners, escalating and resolving incidents beyond standard support',
    'Led a small, cross-functional operations team: planned improvements, allocated workloads, delegated tasks, and participated in hiring through resume reviews, interviews, and assessments',
    'Prepared operational performance reports to identify improvement opportunities',
  ]),
  Experience(role: 'Systems Lead', company: 'Persom S.A.S.', period: 'May 2017 – Jul 2017', achievements: ['Provided end-to-end systems support for Parque Salitre Mágico, ensuring operational continuity during high-traffic seasons']),
  Experience(role: 'IT Support Analyst', company: 'System Technology Solutions (TSS)', period: 'Jun 2016 – Apr 2017', achievements: ['Executed equipment migration projects, infrastructure updates, and technical support for several company clients and organizations']),
];

const education = [Education(title: 'Máster en Análisis y Visualización de Datos Aplicados', institution: 'Universitat Oberta de Catalunya', period: 'Sep 2026 – Actualidad'), Education(title: 'Ingeniería de Sistemas', institution: 'Fundación Universitaria Konrad Lorenz', period: 'Jul 2017 – Dic 2021'), Education(title: 'Técnico en Programación de Software', institution: 'SENA', period: 'Abr 2014 – Abr 2015')];
const educationEn = [Education(title: "Master's in Applied Data Analysis and Visualization", institution: 'Universitat Oberta de Catalunya', period: 'Sep 2026 – Present'), Education(title: 'Systems Engineering', institution: 'Fundación Universitaria Konrad Lorenz', period: 'Jul 2017 – Dec 2021'), Education(title: 'Software Programming Technician', institution: 'SENA', period: 'Apr 2014 – Apr 2015')];

const certifications = [Certification(name: 'Scrum Fundamentals Certified (SFC)', issuer: 'SCRUMstudy', date: 'Feb 2026'), Certification(name: 'Microsoft Azure Fundamentals (AZ-900)', issuer: 'Microsoft', date: '2026'), Certification(name: 'ITIL 4 Foundation (curso completado)', issuer: 'Udemy', date: '2026'), Certification(name: 'Elements of AI (formación)', issuer: 'University of Helsinki & MinnaLearn', date: 'Jun 2026')];
const certificationsEn = [
  Certification(name: 'Scrum Fundamentals Certified (SFC)', issuer: 'SCRUMstudy', date: 'Feb 2026'),
  Certification(name: 'Microsoft Azure Fundamentals (AZ-900)', issuer: 'Microsoft', date: '2026'),
  Certification(name: 'ITIL 4 Foundation (Course Completed)', issuer: 'Udemy', date: '2026'),
  Certification(name: 'Elements of AI (Training)', issuer: 'University of Helsinki & MinnaLearn', date: 'Jun 2026'),
];

const skillCategories = [
  SkillCategory(name: 'Análisis de datos y Business Intelligence', skills: ['Power BI', 'Metabase', 'Dashboards', 'Reportes', 'KPIs', 'SQL', 'PostgreSQL']),
  SkillCategory(name: 'Soporte de APIs e integraciones', skills: ['APIs REST', 'APIs SOAP', 'Postman', 'Integraciones de pagos', 'Soporte preventa y postventa']),
  SkillCategory(name: 'Soporte técnico e infraestructura TI', skills: ['Soporte de segundo nivel', 'Soporte a usuarios', 'Redes', 'Hardware', 'Migración de equipos', 'Infraestructura TI']),
  SkillCategory(name: 'Operaciones y automatización', skills: ['Retool', 'Herramientas low-code', 'Python', 'Reglas de negocio', 'Análisis de transacciones', 'Reversos', 'Roles y permisos', 'Gestión de proveedores']),
  SkillCategory(name: 'Cloud, metodologías y desarrollo', skills: ['Azure (AZ-900)', 'Scrum', 'ITIL 4', 'Flutter', 'Dart', 'GitHub Actions']),
  SkillCategory(name: 'Inteligencia artificial aplicada', skills: ['Groq API', 'LLM', 'Chatbots con IA', 'Automatización con IA']),
  SkillCategory(name: 'Idiomas', skills: ['Español: nativo', 'Inglés: avanzado']),
];
const skillCategoriesEn = [
  SkillCategory(name: 'Data Analytics & Business Intelligence', skills: ['Power BI', 'Metabase', 'Dashboards', 'Reports', 'KPIs', 'SQL', 'PostgreSQL']),
  SkillCategory(name: 'API & Integration Support', skills: ['REST APIs', 'SOAP APIs', 'Postman', 'Payment integrations', 'Pre-sales and post-sales support']),
  SkillCategory(name: 'Technical Support & IT Infrastructure', skills: ['Second-level support', 'User support', 'Networking', 'Hardware', 'Equipment migration', 'IT infrastructure']),
  SkillCategory(name: 'Operations & Automation', skills: ['Retool', 'Low-code tools', 'Python', 'Business rules', 'Transaction analysis', 'Reversals', 'Roles and permissions', 'Vendor management']),
  SkillCategory(name: 'Cloud, Methodologies & Development', skills: ['Azure (AZ-900)', 'Scrum', 'ITIL 4', 'Flutter', 'Dart', 'GitHub Actions']),
  SkillCategory(name: 'Applied Artificial Intelligence', skills: ['Groq API', 'LLMs', 'AI chatbots', 'AI-powered automation']),
  SkillCategory(name: 'Languages', skills: ['Spanish: Native', 'English: Advanced']),
];

const projects = [
  Project(name: 'SOS Job Hunter', description: 'Pipeline automatizado de búsqueda de empleo que recopila ofertas de Computrabajo y Elempleo, las evalúa con un modelo de lenguaje (LLM) de Groq frente al perfil profesional, filtra por salario, elimina duplicados y envía reportes diarios por correo mediante Google Apps Script. Se ejecuta automáticamente en GitHub Actions.', stack: ['Python', 'Web scraping', 'LLM', 'Groq API', 'GitHub Actions', 'Google Apps Script'], github: 'https://github.com/LuisSuarez89/job-search', icon: '🔍'),
  Project(name: 'CNSC Watcher', description: 'Monitor semanal de convocatorias de empleo público (CNSC/SIMO). Revisa automáticamente las convocatorias en desarrollo, evalúa con IA cuáles son relevantes para el perfil técnico y notifica solo cuando hay novedades.', stack: ['Python', 'Groq API', 'GitHub Actions', 'BeautifulSoup'], github: 'https://github.com/LuisSuarez89/job-search', icon: '🏛️'),
  Project(name: 'SOS Rider Colombia', description: 'Sistema de identificación de emergencia para motociclistas. Genera carnets digitales con código QR único por usuario. Al escanear el QR, muestra información médica y de contacto de emergencia. Despliegue serverless.', stack: ['Flutter', 'QR Generation', 'Serverless', 'Firebase'], github: 'https://github.com/LuisSuarez89/SOS-Rider', icon: '🏍️'),
  Project(name: 'CV Interactivo con IA', description: 'Portafolio personal desarrollado en Flutter Web y desplegado en GitHub Pages. Incluye un asistente conversacional con IA integrado mediante Groq y Cloudflare Workers, descarga del CV en PDF y una sección de proyectos.', stack: ['Flutter Web', 'Cloudflare Workers', 'Groq API', 'GitHub Actions', 'GitHub Pages'], github: 'https://github.com/LuisSuarez89/Portafolio', icon: '💼'),
];

const projectsEn = [
  Project(name: 'SOS Job Hunter', description: 'Automated job-search pipeline that collects listings from Computrabajo and Elempleo, evaluates them against a professional profile with a Groq large language model (LLM), filters by salary, removes duplicates, and sends daily email reports through Google Apps Script. It runs automatically on GitHub Actions.', stack: ['Python', 'Web scraping', 'LLM', 'Groq API', 'GitHub Actions', 'Google Apps Script'], github: 'https://github.com/LuisSuarez89/job-search', icon: '🔍'),
  Project(name: 'CNSC Watcher', description: 'Weekly public-sector job call monitor (CNSC/SIMO). It automatically reviews open calls in progress, evaluates with AI which ones are relevant to the technical profile, and notifies only when there are updates.', stack: ['Python', 'Groq API', 'GitHub Actions', 'BeautifulSoup'], github: 'https://github.com/LuisSuarez89/job-search', icon: '🏛️'),
  Project(name: 'SOS Rider Colombia', description: 'Emergency identification system for motorcyclists. It generates digital ID cards with a unique QR code per user. When the QR is scanned, it displays medical and emergency contact information. Serverless deployment.', stack: ['Flutter', 'QR Generation', 'Serverless', 'Firebase'], github: 'https://github.com/LuisSuarez89/SOS-Rider', icon: '🏍️'),
  Project(name: 'AI Interactive CV', description: 'Personal portfolio built with Flutter Web and deployed on GitHub Pages. It features an AI conversational assistant integrated through Groq and Cloudflare Workers, a downloadable PDF resume, and a projects section.', stack: ['Flutter Web', 'Cloudflare Workers', 'Groq API', 'GitHub Actions', 'GitHub Pages'], github: 'https://github.com/LuisSuarez89/Portafolio', icon: '💼'),
];

const uiTextEs = UiText(about: 'Sobre mí', experience: 'Experiencia', education: 'Educación', skills: 'Skills', projects: 'Proyectos', contact: 'Contacto', remote: 'Remoto ✓', hybrid: 'Híbrido ✓', downloadCv: 'Descargar CV', nameField: 'Nombre', emailField: 'Email', messageField: 'Mensaje', sendEmail: 'Enviar por email', githubButton: 'Ver en GitHub', mailSubject: 'Contacto desde portafolio', mailBodyName: 'Nombre', mailBodyEmail: 'Email', aiButton: 'Pregúntale a mi IA', newLabel: 'Nuevo', chatInitials: 'IA', chatTitle: 'Asistente IA de Luis', chatSubtitle: 'Responde sobre experiencia, skills y disponibilidad', chatWelcome: '¡Hola! 👋 Soy el asistente virtual de Luis Carlos.\nPuedo contarte sobre su experiencia, proyectos, stack técnico\no cómo contactarlo. ¿En qué puedo ayudarte?', chatSuggestions: ['💼 ¿Cuál es su experiencia?', '🛠️ ¿Qué stack maneja?', '📁 ¿Qué proyectos ha hecho?', '📬 ¿Cómo lo contacto?'], chatHint: 'Ej: ¿Qué sabe de Flutter, R e IA?', rateLimitMessage: 'Estás enviando mensajes muy rápido. Espera unos segundos e intenta de nuevo. 😊', invalidReplyMessage: 'No recibí una respuesta válida.', connectionErrorMessage: 'No pude conectar con el chatbot. Verifica la URL configurada en `cv_data.dart`.');
const uiTextEn = UiText(about: 'About me', experience: 'Experience', education: 'Education', skills: 'Skills', projects: 'Projects', contact: 'Contact', remote: 'Remote ✓', hybrid: 'Hybrid ✓', downloadCv: 'Download CV', nameField: 'Name', emailField: 'Email', messageField: 'Message', sendEmail: 'Send by email', githubButton: 'View on GitHub', mailSubject: 'Contact from portfolio', mailBodyName: 'Name', mailBodyEmail: 'Email', aiButton: 'Ask my AI', newLabel: 'New', chatInitials: 'AI', chatTitle: "Luis's AI Assistant", chatSubtitle: 'Answers about experience, skills, and availability', chatWelcome: "Hi! 👋 I'm Luis Carlos's virtual assistant.\nI can tell you about his experience, projects, technical stack\nor how to contact him. How can I help you?", chatSuggestions: ['💼 What is his experience?', '🛠️ What stack does he use?', '📁 What projects has he built?', '📬 How can I contact him?'], chatHint: 'E.g. What does he know about Flutter, R, and AI?', rateLimitMessage: 'You are sending messages too quickly. Wait a few seconds and try again. 😊', invalidReplyMessage: 'I did not receive a valid response.', connectionErrorMessage: 'I could not connect to the chatbot. Check the URL configured in `cv_data.dart`.');

CvContent cvContent(SiteLanguage language) => language == SiteLanguage.en ? const CvContent(personalInfo: personalInfoEn, experiences: experiencesEn, education: educationEn, certifications: certificationsEn, skillCategories: skillCategoriesEn, projects: projectsEn) : const CvContent(personalInfo: personalInfo, experiences: experiences, education: education, certifications: certifications, skillCategories: skillCategories, projects: projects);
UiText uiText(SiteLanguage language) => language == SiteLanguage.en ? uiTextEn : uiTextEs;
