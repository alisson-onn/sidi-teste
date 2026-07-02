-- Execute este SQL no Supabase SQL Editor
-- Supabase Dashboard → SQL Editor → New Query → Cole e clique em Run

CREATE TABLE IF NOT EXISTS users (
  id SERIAL PRIMARY KEY,
  supabase_id TEXT UNIQUE,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  role TEXT NOT NULL DEFAULT 'operacional',
  sector TEXT,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  last_signed_in TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS accidents (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  date TEXT NOT NULL,
  time TEXT,
  location TEXT,
  sector TEXT,
  employee_id TEXT,
  employee_name TEXT,
  type TEXT,
  severity TEXT NOT NULL,
  immediate_causes TEXT,
  root_causes TEXT,
  correctives TEXT,
  witnesses TEXT,
  cat_filed BOOLEAN DEFAULT FALSE,
  cat_number TEXT,
  investigation_status TEXT DEFAULT 'pendente',
  cid TEXT,
  leave_days INTEGER DEFAULT 0,
  leave_start_date TEXT,
  body_part TEXT,
  injury_nature TEXT,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

-- Índices para performance das queries de análise de acidentes
CREATE INDEX IF NOT EXISTS idx_accidents_date     ON accidents(date);
CREATE INDEX IF NOT EXISTS idx_accidents_severity ON accidents(severity);
CREATE INDEX IF NOT EXISTS idx_accidents_sector   ON accidents(sector);

CREATE TABLE IF NOT EXISTS diseases (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  cid10 TEXT NOT NULL,
  description TEXT,
  employee_id TEXT,
  employee_name TEXT,
  diagnosis_date TEXT,
  absence_start_date TEXT,
  absence_end_date TEXT,
  medical_certificate_number TEXT,
  status TEXT DEFAULT 'diagnosticada',
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS trainings (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  type TEXT,
  start_date TEXT NOT NULL,
  end_date TEXT,
  duration INTEGER,
  instructor TEXT,
  location TEXT,
  participants JSONB,
  status TEXT DEFAULT 'planejado',
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS inspections (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  type TEXT,
  date TEXT NOT NULL,
  location TEXT,
  inspector TEXT,
  findings JSONB,
  non_conformities INTEGER DEFAULT 0,
  status TEXT DEFAULT 'planejada',
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS ppps (
  id SERIAL PRIMARY KEY,
  employee_id TEXT NOT NULL,
  employee_name TEXT NOT NULL,
  position TEXT,
  department TEXT,
  start_date TEXT,
  end_date TEXT,
  hazards JSONB,
  protective_equipment JSONB,
  medical_examinations JSONB,
  status TEXT DEFAULT 'ativo',
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS investigations (
  id SERIAL PRIMARY KEY,
  accident_id INTEGER,
  title TEXT NOT NULL,
  description TEXT,
  investigation_date TEXT NOT NULL,
  investigator TEXT,
  root_causes TEXT,
  preventive_measures TEXT,
  corrective_measures TEXT,
  status TEXT DEFAULT 'aberta',
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS campaigns (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  theme TEXT,
  start_date TEXT NOT NULL,
  end_date TEXT,
  target TEXT,
  status TEXT DEFAULT 'planejada',
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS audit_logs (
  id SERIAL PRIMARY KEY,
  action TEXT NOT NULL,
  entity_type TEXT NOT NULL,
  entity_id TEXT,
  user_id INTEGER NOT NULL,
  user_name TEXT,
  description TEXT,
  changes JSONB,
  ip_address TEXT,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS employees (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  cpf TEXT NOT NULL UNIQUE,
  rg TEXT,
  birth_date TEXT,
  gender TEXT,
  phone TEXT,
  email TEXT,
  address TEXT,
  city TEXT,
  state TEXT,
  matricula TEXT,
  position TEXT,
  department TEXT,
  sector TEXT,
  work_regime TEXT,
  admission_date TEXT,
  dismissal_date TEXT,
  ghe_id INTEGER,
  status TEXT NOT NULL DEFAULT 'ativo',
  emergency_contact TEXT,
  emergency_phone TEXT,
  blood_type TEXT,
  allergies TEXT,
  observations TEXT,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS ghes (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  sector TEXT,
  department TEXT,
  activities TEXT,
  employee_count INTEGER DEFAULT 0,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS risks (
  id SERIAL PRIMARY KEY,
  ghe_id INTEGER NOT NULL,
  agent_type TEXT NOT NULL,
  agent TEXT NOT NULL,
  source TEXT,
  exposure TEXT,
  probability INTEGER NOT NULL,
  severity INTEGER NOT NULL,
  risk_level TEXT,
  control_measures TEXT,
  epc_required TEXT,
  epi_required TEXT,
  limit_value TEXT,
  aposentadoria_especial BOOLEAN DEFAULT FALSE,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS action_plans (
  id SERIAL PRIMARY KEY,
  what TEXT NOT NULL,
  why TEXT,
  who TEXT,
  "when" TEXT,
  "where" TEXT,
  how TEXT,
  how_much TEXT,
  origin_type TEXT DEFAULT 'manual',
  origin_id INTEGER,
  deadline TEXT,
  responsible TEXT,
  status TEXT DEFAULT 'aberta',
  priority TEXT DEFAULT 'media',
  evidence TEXT,
  completed_at TEXT,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS exams (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL,
  employee_name TEXT,
  exam_type TEXT NOT NULL,
  exam_date TEXT NOT NULL,
  next_exam_date TEXT,
  doctor TEXT,
  crm TEXT,
  clinic TEXT,
  result TEXT DEFAULT 'apto',
  restrictions TEXT,
  observations TEXT,
  aso_number TEXT,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS epis (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  ca TEXT,
  manufacturer TEXT,
  category TEXT,
  validity_months INTEGER,
  stock_quantity INTEGER DEFAULT 0,
  min_stock INTEGER DEFAULT 5,
  unit_cost REAL,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS epi_deliveries (
  id SERIAL PRIMARY KEY,
  epi_id INTEGER NOT NULL,
  epi_name TEXT,
  employee_id INTEGER NOT NULL,
  employee_name TEXT,
  quantity INTEGER DEFAULT 1,
  delivery_date TEXT NOT NULL,
  return_date TEXT,
  expiry_date TEXT,
  reason TEXT,
  condition TEXT DEFAULT 'novo',
  accepted BOOLEAN DEFAULT FALSE,
  accepted_at TEXT,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS pgr (
  id SERIAL PRIMARY KEY,
  company TEXT NOT NULL,
  cnpj TEXT,
  version TEXT DEFAULT '1.0',
  elaboration_date TEXT,
  next_revision_date TEXT,
  responsible_technician TEXT,
  crea TEXT,
  scope TEXT,
  methodology TEXT,
  status TEXT DEFAULT 'vigente',
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS ltcat (
  id SERIAL PRIMARY KEY,
  ghe_id INTEGER NOT NULL,
  ghe_name TEXT,
  agent TEXT NOT NULL,
  agent_type TEXT,
  exposure_level TEXT,
  limit_value TEXT,
  tech_method TEXT,
  aposentadoria_especial BOOLEAN DEFAULT FALSE,
  epc_effective BOOLEAN DEFAULT FALSE,
  observations TEXT,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS cipa_mandate (
  id SERIAL PRIMARY KEY,
  start_date TEXT NOT NULL,
  end_date TEXT NOT NULL,
  cnae TEXT,
  employee_count INTEGER,
  grau TEXT,
  elected_effective INTEGER DEFAULT 0,
  elected_alternate INTEGER DEFAULT 0,
  designated_effective INTEGER DEFAULT 0,
  designated_alternate INTEGER DEFAULT 0,
  president TEXT,
  secretary TEXT,
  status TEXT DEFAULT 'ativa',
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS cipa_meetings (
  id SERIAL PRIMARY KEY,
  mandate_id INTEGER NOT NULL,
  date TEXT NOT NULL,
  type TEXT DEFAULT 'ordinaria',
  pauta TEXT,
  ata TEXT,
  attendees TEXT,
  status TEXT DEFAULT 'agendada',
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS esocial (
  id SERIAL PRIMARY KEY,
  event_type TEXT NOT NULL,
  reference_id INTEGER,
  reference_type TEXT,
  employee_id INTEGER,
  employee_name TEXT,
  period TEXT,
  status TEXT DEFAULT 'pendente',
  receipt_number TEXT,
  xml_content TEXT,
  error_message TEXT,
  sent_at TEXT,
  processed_at TEXT,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS training_participants (
  id SERIAL PRIMARY KEY,
  training_id INTEGER NOT NULL,
  employee_id INTEGER,
  employee_name TEXT NOT NULL,
  matricula TEXT,
  sector TEXT,
  position TEXT,
  attended BOOLEAN DEFAULT FALSE,
  certificate_number TEXT,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS atestados (
  id SERIAL PRIMARY KEY,
  employee_name TEXT NOT NULL,
  matricula TEXT,
  sector TEXT NOT NULL,
  job_function TEXT,
  cid TEXT NOT NULL,
  diagnosis TEXT NOT NULL,
  care_location TEXT,
  start_date TEXT NOT NULL,
  days INTEGER NOT NULL DEFAULT 1,
  observations TEXT,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS events (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  type TEXT NOT NULL DEFAULT 'outro',
  date TEXT NOT NULL,
  time TEXT,
  end_date TEXT,
  end_time TEXT,
  location TEXT,
  description TEXT,
  responsible TEXT,
  status TEXT DEFAULT 'agendado',
  recurrence TEXT DEFAULT 'nenhuma',
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT,
  updated_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS ppp_emissions (
  id SERIAL PRIMARY KEY,
  data_emissao TEXT NOT NULL,
  funcionario TEXT NOT NULL,
  matricula TEXT,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

CREATE TABLE IF NOT EXISTS mtr_emissions (
  id SERIAL PRIMARY KEY,
  numero_mtr TEXT,
  data_emissao TEXT NOT NULL,
  user_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT NOW()::TEXT
);

SELECT 'Tabelas criadas com sucesso!' AS resultado;
