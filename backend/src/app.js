import cookieParser from 'cookie-parser';
import cors from 'cors';
import dotenv from 'dotenv';
import express from 'express';
import auditRoutes from './routes/audit.routes.js';
import authRoutes from './routes/auth.routes.js';
import dashboardRoutes from './routes/dashboard.routes.js';
import orgRoutes from './routes/org.routes.js';
import submissionRoutes from './routes/submission.routes.js';
import templateRoutes from './routes/template.routes.js';
import { requireAuth } from './middleware/auth.js';
import { auditLogger } from './middleware/auditLogger.js';
import logger from './utils/logger.js';
import reportRoutes from "./routes/report.routes.js";
dotenv.config();

const app = express();
const port = Number(process.env.PORT || 4000);

function getAllowedOrigins() {
  const configuredOrigins = (process.env.CORS_ORIGIN || process.env.FRONTEND_URL || 'http://localhost:5173')
    .split(',')
    .map((origin) => origin.trim())
    .filter(Boolean)
    .flatMap((origin) => (origin.startsWith('http://') || origin.startsWith('https://') ? [origin] : [`https://${origin}`, `http://${origin}`]));

  return [...new Set([...configuredOrigins, 'http://localhost:5173', 'http://localhost:5174'])];
}

app.use(
  cors({
    origin(origin, callback) {
      const isRenderFrontend = /^https:\/\/wise-survey-frontend(-[a-z0-9]+)?\.onrender\.com$/i.test(origin || '');
      if (!origin || getAllowedOrigins().includes(origin) || isRenderFrontend) {
        return callback(null, true);
      }

      return callback(new Error(`Origin ${origin} is not allowed by CORS.`));
    },
    credentials: true,
  })
);
app.use(express.json({ limit: '5mb' }));
app.use(cookieParser());
app.use(auditLogger);
app.use(express.json());
app.get('/', (_req, res) => {
  res.json({ data: { message: 'WISE Backend Running' } });
});

app.get('/health', (_req, res) => {
  res.json({ ok: true });
});

app.get('/api/health', (_req, res) => {
  res.json({ ok: true });
});

app.use('/auth', authRoutes);
app.use('/orgs', requireAuth, orgRoutes);
app.use('/templates', requireAuth, templateRoutes);
app.use('/submissions', requireAuth, submissionRoutes);
app.use('/dashboard', requireAuth, dashboardRoutes);
app.use('/audit', requireAuth, auditRoutes);

app.use('/api/auth', authRoutes);
app.use('/api/orgs', requireAuth, orgRoutes);
app.use('/api/templates', requireAuth, templateRoutes);
app.use('/api/submissions', requireAuth, submissionRoutes);
app.use('/api/dashboard', requireAuth, dashboardRoutes);
app.use('/api/audit', requireAuth, auditRoutes);
app.use('/api/audit-log', requireAuth, auditRoutes);
app.use('/api/reports', requireAuth, reportRoutes);
app.use((req, res) => {
  res.status(404).json({ error: { code: 'NOT_FOUND', message: 'The requested endpoint was not found.' } });
});

app.use((error, req, res, next) => {
  logger.error({ err: error, path: req.originalUrl }, 'Request failed');
  res.status(error.status || 500).json({
    error: {
      code: error.code || 'SERVER_ERROR',
      message: error.message || 'Internal server error.',
    },
  });
});

app.listen(port, () => {
  logger.info({ port }, 'WISE backend listening');
});

export default app;
