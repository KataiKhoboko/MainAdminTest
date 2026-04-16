// frontend/src/features/auth/authLocalDb.ts

export type UserRole =
  | "MAIN_ADMIN"
  | "HOSPITAL_ADMIN"
  | "DOCTOR"
  | "PHARMACIST"
  | "RECEPTIONIST"
  | "LAB_STAFF"
  | "PATIENT";

export type BaseUser = {
  role: UserRole;
  userId: string; // ADMIN-3918, EMP-1001, PAT-2026-0001
  fullName: string;
  email?: string;
  phone?: string;
  hospitalId?: string;
  password: string; // demo only (later backend)
  createdAtISO: string;
};

export type PatientUser = BaseUser & {
  role: "PATIENT";
  sex: "MALE" | "FEMALE";
  age: number;
};

const LS_USERS = "hs_users_v1";

function seedUsers(): BaseUser[] {
  const now = new Date().toISOString();
  return [
    {
      role: "MAIN_ADMIN",
      userId: "MAIN-0001",
      fullName: "Main Admin",
      email: "mainadmin@healthsphere.test",
      phone: "+266 50000000",
      password: "1234",
      createdAtISO: now,
    },
    {
      role: "HOSPITAL_ADMIN",
      userId: "ADMIN-3918",
      fullName: "Thabiso",
      email: "thabiso@queenmamohato.gmail.com",
      phone: "+33 59575758",
      hospitalId: "HSP-MSR-2026-1942",
      password: "1234",
      createdAtISO: now,
    },
    {
      role: "DOCTOR",
      userId: "EMP-1001",
      fullName: "Dr. Mpho Ntloko",
      email: "mpho.ntloko@queenmamohato.org",
      phone: "+266 59001122",
      hospitalId: "HSP-MSR-2026-1942",
      password: "1234",
      createdAtISO: now,
    },
    {
      role: "PHARMACIST",
      userId: "EMP-2001",
      fullName: "Neo Thamae",
      email: "neo.thamae@queenmamohato.org",
      phone: "+266 59003344",
      hospitalId: "HSP-MSR-2026-1942",
      password: "1234",
      createdAtISO: now,
    },
    {
      role: "RECEPTIONIST",
      userId: "EMP-3001",
      fullName: "Lerato Thabane",
      email: "lerato.thabane@queenmamohato.org",
      phone: "+266 58000011",
      hospitalId: "HSP-MSR-2026-1942",
      password: "1234",
      createdAtISO: now,
    },
    {
      role: "LAB_STAFF",
      userId: "EMP-4001",
      fullName: "Khotso Molefi",
      email: "khotso.molefi@queenmamohato.org",
      phone: "+266 58000022",
      hospitalId: "HSP-MSR-2026-1942",
      password: "1234",
      createdAtISO: now,
    },
  ];
}

function loadUsers(): BaseUser[] {
  const raw = localStorage.getItem(LS_USERS);
  if (!raw) {
    const seeded = seedUsers();
    localStorage.setItem(LS_USERS, JSON.stringify(seeded));
    return seeded;
  }
  try {
    return JSON.parse(raw) as BaseUser[];
  } catch {
    const seeded = seedUsers();
    localStorage.setItem(LS_USERS, JSON.stringify(seeded));
    return seeded;
  }
}

function saveUsers(users: BaseUser[]) {
  localStorage.setItem(LS_USERS, JSON.stringify(users));
}

export function normalizePhone(p: string) {
  return p.replace(/\s+/g, "").trim();
}

export function findUserByIdentifier(identifier: string): BaseUser | null {
  const id = identifier.trim();
  if (!id) return null;

  const users = loadUsers();
  const phone = normalizePhone(id);

  const match = users.find((u) => {
    const email = (u.email || "").toLowerCase();
    const uid = (u.userId || "").toLowerCase();
    const ph = normalizePhone(u.phone || "");
    return (
      uid === id.toLowerCase() ||
      email === id.toLowerCase() ||
      (ph && phone && ph === phone)
    );
  });

  return match || null;
}

export function loginLocal(identifier: string, password: string): BaseUser | null {
  const u = findUserByIdentifier(identifier);
  if (!u) return null;
  if (u.password !== password) return null;
  return u;
}

// --- Patient ID generator: PAT-YYYY-#### ---
export function generatePatientId(): string {
  const year = new Date().getFullYear();
  const users = loadUsers().filter((u) => u.role === "PATIENT" && u.userId.startsWith(`PAT-${year}-`));
  let max = 0;
  for (const u of users) {
    const parts = u.userId.split("-");
    const n = Number(parts[2]);
    if (Number.isFinite(n)) max = Math.max(max, n);
  }
  const next = String(max + 1).padStart(4, "0");
  return `PAT-${year}-${next}`;
}

export type RegisterPatientPayload = {
  fullName: string;
  sex: "MALE" | "FEMALE";
  age: number;
  email?: string;
  phone: string;
  password: string;
};

export function registerPatientLocal(payload: RegisterPatientPayload): PatientUser {
  const users = loadUsers();

  const email = (payload.email || "").trim().toLowerCase();
  const phone = normalizePhone(payload.phone);

  // prevent duplicates (email/phone)
  const dup = users.find((u) => {
    const ue = (u.email || "").toLowerCase();
    const up = normalizePhone(u.phone || "");
    return (email && ue === email) || (phone && up === phone);
  });
  if (dup) {
    throw new Error("This email/phone is already registered.");
  }

  const now = new Date().toISOString();
  const patientId = generatePatientId();

  const patient: PatientUser = {
    role: "PATIENT",
    userId: patientId,
    fullName: payload.fullName.trim(),
    sex: payload.sex,
    age: payload.age,
    email: email || undefined,
    phone: payload.phone.trim(),
    password: payload.password,
    createdAtISO: now,
  };

  saveUsers([patient, ...users]);
  return patient;
}