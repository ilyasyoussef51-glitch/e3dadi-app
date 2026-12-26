const express = require('express');
const cors = require('cors');
const multer = require('multer');
const fs = require('fs');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 4000;

app.use(cors());
app.use(express.json({ limit: '10mb' }));
app.use(express.static(path.join(__dirname, 'public')));

const uploadsDir = path.join(__dirname, 'uploads');
if (!fs.existsSync(uploadsDir)) fs.mkdirSync(uploadsDir, { recursive: true });
app.use('/uploads', express.static(uploadsDir));

const storage = multer.diskStorage({
  destination: (_, __, cb) => cb(null, uploadsDir),
  filename: (_, file, cb) => cb(null, `${Date.now()}_${file.originalname}`),
});
const upload = multer({ storage });

const dbFile = path.join(__dirname, 'data.json');

function loadData() {
  if (fs.existsSync(dbFile)) {
    return JSON.parse(fs.readFileSync(dbFile, 'utf8'));
  }
  const initial = {
    levels: [
      { id: '1ac', name_ar: 'الأولى إعدادي', short_name: '1 إعدادي', order_index: 1 },
      { id: '2ac', name_ar: 'الثانية إعدادي', short_name: '2 إعدادي', order_index: 2 },
      { id: '3ac', name_ar: 'الثالثة إعدادي', short_name: '3 إعدادي', order_index: 3 },
    ],
    subjects: [
      { id: '3ac_math', level_id: '3ac', name_ar: 'الرياضيات', name_fr: 'Mathématiques' },
      { id: '3ac_physics', level_id: '3ac', name_ar: 'الفيزياء والكيمياء', name_fr: 'Physique-Chimie' },
      { id: '3ac_arabic', level_id: '3ac', name_ar: 'اللغة العربية', name_fr: 'Langue Arabe' },
      { id: '3ac_svt', level_id: '3ac', name_ar: 'علوم الحياة والأرض', name_fr: 'SVT' },
    ],
    lessons: [],
    exercises: [],
    exams: [],
    pdfs: [],
    users: [
      { id: 'u1', name: 'سلمى العمراني', level: '3ac', isPremium: false, joinedAt: '2026-09-15' },
      { id: 'u2', name: 'يوسف بنعلي', level: '2ac', isPremium: true, joinedAt: '2026-10-01' },
      { id: 'u3', name: 'آية المنصوري', level: '1ac', isPremium: false, joinedAt: '2026-10-12' },
    ],
    notifications: [],
    glossaryTerms: [],
    videos: [],
    mindMaps: [],
    stats: {
      totalDownloads: 342,
      activeStudentsToday: 128,
      quizzesCompleted: 519,
    },
  };
  fs.writeFileSync(dbFile, JSON.stringify(initial, null, 2));
  return initial;
}

function saveData(data) {
  fs.writeFileSync(dbFile, JSON.stringify(data, null, 2));
}

// Sync endpoint for mobile app
app.get('/api/sync', (req, res) => {
  const data = loadData();
  res.json({
    levels: data.levels || [],
    subjects: data.subjects || [],
    lessons: data.lessons || [],
    exercises: data.exercises || [],
    exams: data.exams || [],
    notifications: data.notifications || [],
    glossaryTerms: data.glossaryTerms || [],
    videos: data.videos || [],
    mindMaps: data.mindMaps || [],
  });
});

// Stats & Dashboard overview
app.get('/api/stats', (req, res) => {
  const data = loadData();
  res.json({
    levelsCount: data.levels.length,
    subjectsCount: data.subjects.length,
    lessonsCount: data.lessons.length,
    exercisesCount: data.exercises.length,
    examsCount: data.exams.length,
    usersCount: data.users.length,
    pdfsCount: data.pdfs.length,
    notificationsCount: data.notifications.length,
    ...data.stats,
  });
});

// Generic CRUD helpers
app.get('/api/all', (req, res) => res.json(loadData()));

app.post('/api/levels', (req, res) => {
  const data = loadData();
  const level = { id: req.body.id || `lvl_${Date.now()}`, ...req.body };
  data.levels.push(level);
  saveData(data);
  res.status(201).json(level);
});

app.post('/api/subjects', (req, res) => {
  const data = loadData();
  const subject = { id: req.body.id || `subj_${Date.now()}`, ...req.body };
  data.subjects.push(subject);
  saveData(data);
  res.status(201).json(subject);
});

app.post('/api/lessons', (req, res) => {
  const data = loadData();
  const lesson = {
    id: `lesson_${Date.now()}`,
    level_id: req.body.level_id || '3ac',
    subject_id: req.body.subject_id || '3ac_math',
    term: Number(req.body.term || 1),
    unit_title: req.body.unit_title || 'وحدة جديدة',
    title: req.body.title,
    summary: req.body.summary || '',
    explanation: req.body.explanation || '',
    rules_json: JSON.stringify(req.body.rules || []),
    examples_json: JSON.stringify(req.body.examples || []),
    tables_json: '[]',
    comprehension_json: '[]',
    keywords_json: JSON.stringify(req.body.keywords || []),
    is_coming_soon: 0,
    created_at: new Date().toISOString().slice(0, 10),
  };
  data.lessons.push(lesson);
  saveData(data);
  res.status(201).json(lesson);
});

app.delete('/api/lessons/:id', (req, res) => {
  const data = loadData();
  data.lessons = data.lessons.filter((l) => l.id !== req.params.id);
  saveData(data);
  res.json({ ok: true });
});

app.post('/api/exams', (req, res) => {
  const data = loadData();
  const exam = {
    id: `exam_${Date.now()}`,
    level_id: req.body.level_id || '3ac',
    subject_id: req.body.subject_id || '3ac_math',
    category: req.body.category || 'fard_1',
    term: Number(req.body.term || 1),
    academic_year: req.body.academic_year || '2025-2026',
    duration_minutes: Number(req.body.duration_minutes || 60),
    title: req.body.title,
    questions_json: JSON.stringify(req.body.questions || []),
    grading_scale: req.body.grading_scale || '20/20',
    model_correction: req.body.model_correction || '',
    views_count: 0,
  };
  data.exams.push(exam);
  saveData(data);
  res.status(201).json(exam);
});

app.delete('/api/exams/:id', (req, res) => {
  const data = loadData();
  data.exams = data.exams.filter((e) => e.id !== req.params.id);
  saveData(data);
  res.json({ ok: true });
});

app.post('/api/notifications', (req, res) => {
  const data = loadData();
  const notif = {
    id: `notif_${Date.now()}`,
    title: req.body.title,
    body: req.body.body,
    type: req.body.type || 'reminder',
    is_read: 0,
    created_at: new Date().toISOString().slice(0, 10),
  };
  data.notifications.unshift(notif);
  saveData(data);
  res.status(201).json(notif);
});

app.post('/api/upload-pdf', upload.single('pdf'), (req, res) => {
  if (!req.file) return res.status(400).json({ error: 'لم يتم إرسال ملف PDF' });
  const data = loadData();
  const entry = {
    id: `pdf_${Date.now()}`,
    title: req.body.title || req.file.originalname,
    url: `/uploads/${req.file.filename}`,
    uploadedAt: new Date().toISOString().slice(0, 10),
  };
  data.pdfs.push(entry);
  saveData(data);
  res.status(201).json(entry);
});

// Encyclopedia endpoints: Glossary, Videos, Mind Maps
app.post('/api/glossary', (req, res) => {
  const data = loadData();
  data.glossaryTerms = data.glossaryTerms || [];
  const term = {
    id: `gl_${Date.now()}`,
    level_id: req.body.level_id || '3ac',
    subject_id: req.body.subject_id || '3ac_math',
    term_ar: req.body.term_ar,
    term_fr: req.body.term_fr || '',
    term_en: req.body.term_en || '',
    definition_ar: req.body.definition_ar || '',
    example: req.body.example || '',
  };
  data.glossaryTerms.push(term);
  saveData(data);
  res.status(201).json(term);
});

app.post('/api/videos', (req, res) => {
  const data = loadData();
  data.videos = data.videos || [];
  const video = {
    id: `vid_${Date.now()}`,
    level_id: req.body.level_id || '3ac',
    subject_id: req.body.subject_id || '3ac_math',
    lesson_id: req.body.lesson_id || '',
    title: req.body.title,
    source_name: req.body.source_name || 'TelmidTICE',
    duration: req.body.duration || '',
    url: req.body.url || '',
    notes: req.body.notes || '',
    is_official: req.body.is_official === false ? 0 : 1,
  };
  data.videos.push(video);
  saveData(data);
  res.status(201).json(video);
});

app.post('/api/mindmaps', (req, res) => {
  const data = loadData();
  data.mindMaps = data.mindMaps || [];
  const mm = {
    id: `mm_${Date.now()}`,
    level_id: req.body.level_id || '3ac',
    subject_id: req.body.subject_id || '3ac_math',
    lesson_id: req.body.lesson_id || '',
    title: req.body.title,
    central_topic: req.body.central_topic || '',
    branches_json: JSON.stringify(req.body.branches || []),
  };
  data.mindMaps.push(mm);
  saveData(data);
  res.status(201).json(mm);
});

// AI Tutor endpoint
app.post('/api/ai/ask', (req, res) => {
  const { prompt = '', levelId = '3ac', language = 'ar' } = req.body;
  const reply =
    language === 'fr'
      ? `👨‍🏫 [Serveur E3DADI - ${levelId}] Réponse pédagogique pour : "${prompt}". Vérifiez la règle principale puis appliquez étape par étape.`
      : `👨‍🏫 [خادم إعدادي - ${levelId}] أهلاً بك! بخصوص سؤالك: "${prompt}"، تذكّر دائماً البدء بتحديد المعطيات والقاعدة المناسبة ثم التطبيق خطوة بخطوة.`;
  res.json({ reply });
});

app.listen(PORT, () => {
  console.log(`E3DADI Backend & Admin Dashboard running on http://localhost:${PORT}`);
});
