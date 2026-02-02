# Retribusi Bau-Bau

> Sistem Manajemen Pajak dan Retribusi Daerah - Kota Bau-Bau

## 📦 Repositories

Sistem ini terdiri dari 4 repository utama:

### 1. 🔧 [retribusi-api](https://github.com/muhdanfyan/retribusi-api)
**Backend API - Laravel 11**
- REST API untuk semua services
- Authentication & Authorization
- Database management
- Business logic layer

**Tech Stack:**
- Laravel 11
- MySQL
- JWT Authentication
- RESTful API

**Live:** https://api.sipanda.online

---

### 2. 👨‍💼 [retribusi-admin](https://github.com/muhdanfyan/retribusi-admin)
**Admin Dashboard - React + TypeScript**
- User management
- OPD registration
- Billing & payments
- Reporting & analytics

**Tech Stack:**
- React 18 + TypeScript
- Vite
- TailwindCSS
- Lucide Icons

**Live:** https://admin.sipanda.online

---

### 3. 👮 [retribusi-petugas](https://github.com/muhdanfyan/retribusi-petugas)
**Petugas Portal - React + TypeScript**
- Field officer interface
- Billing management
- Payment processing
- Mobile-optimized UI

**Tech Stack:**
- React 18 + TypeScript
- Vite
- TailwindCSS
- Lucide Icons

**Live:** https://petugas.sipanda.online

---

### 4. 📱 [retribusi-mobile](https://github.com/muhdanfyan/retribusi-mobile)
**Taxpayer Mobile App - React**
- Taxpayer self-service
- Payment history
- Bill inquiry
- Profile management

**Tech Stack:**
- React 18
- Vite
- TailwindCSS
- PWA-ready

**Live:** https://sipanda.online

---

## 🏗️ Architecture

```mermaid
graph TB
    A[Mobile App] -->|HTTPS| E[API Backend]
    B[Admin Dashboard] -->|HTTPS| E
    C[Petugas Portal] -->|HTTPS| E
    E -->|Query| F[MySQL Database]
    E -->|Auth| G[JWT]
    
    subgraph Frontend
        A
        B
        C
    end
    
    subgraph Backend
        E
        F
        G
    end
```

---

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- PHP 8.2+
- MySQL 8.0+
- Composer

### Clone All Repositories
```bash
# Clone all repos
git clone https://github.com/muhdanfyan/retribusi-api.git
git clone https://github.com/muhdanfyan/retribusi-admin.git
git clone https://github.com/muhdanfyan/retribusi-petugas.git
git clone https://github.com/muhdanfyan/retribusi-mobile.git
```

### Run Locally

**1. API Backend**
```bash
cd retribusi-api
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate --seed
php artisan serve --port=8000
```

**2. Admin Dashboard**
```bash
cd retribusi-admin
npm install
npm run dev -- --port=5174
```

**3. Petugas Portal**
```bash
cd retribusi-petugas
npm install
npm run dev -- --port=5173
```

**4. Mobile App**
```bash
cd retribusi-mobile
npm install
npm run dev -- --port=5175
```

---

## 📊 Project Status

### ✅ Completed Features (Week of Jan 27 - Feb 2, 2026)

#### Latest (Feb 2, 2026)
- [x] Password visibility toggle (18 fields across all frontends)
- [x] Intelligent sync workflow
- [x] NIK/NIP field size fix (16→50 chars)

#### Feb 1, 2026
- [x] Global diction: "Pajak dan Retribusi"
- [x] User management with NIK + Phone
- [x] Import 27 petugas data

#### Jan 31, 2026
- [x] Billing searchable dropdowns
- [x] Payment confirmation modal
- [x] Taxpayer CRUD improvements

#### Jan 30, 2026
- [x] Data objek pajak documentation
- [x] 2026 video reviews import

#### Jan 29, 2026
- [x] Multi-repo synchronization
- [x] Auth context refactoring

---

## 🛠️ Development Workflow

### Branching Strategy
- `main` - Production
- `dev` - Development
- `feature/*` - Feature branches

### Sync All Repos
```bash
# Using intelligent sync workflow
cd retribusi-admin
./.agent/workflows/sync.md
```

---

## 🌐 Deployment

### VPS Production
- **Server:** 157.10.252.74
- **User:** sipanda
- **Services:** Nginx, PHP-FPM, MySQL

### URLs
| Service | URL |
|---------|-----|
| API | https://api.sipanda.online |
| Admin | https://admin.sipanda.online |
| Petugas | https://petugas.sipanda.online |
| Mobile | https://sipanda.online |
| phpMyAdmin | http://157.10.252.74:8080 |

---

## 📈 Statistics

| Metric | Count |
|--------|-------|
| Total Repositories | 4 |
| Total Commits (this week) | 30+ |
| Files Modified | 100+ |
| Lines of Code | 50,000+ |
| Database Tables | 20+ |
| API Endpoints | 50+ |

---

## 👥 Team

- **Developer:** Muhdan Fyan Syah Sofian
- **Organization:** Bappenda Kota Bau-Bau
- **Client:** Pemerintah Kota Bau-Bau

---

## 📝 License

Proprietary - © 2026 Pemerintah Kota Bau-Bau

---

## 📞 Contact

- **Email:** muhdanfyan@gmail.com
- **GitHub:** [@muhdanfyan](https://github.com/muhdanfyan)
