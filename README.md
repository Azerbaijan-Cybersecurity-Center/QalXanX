# QalxanX 🛡️⚡️

<div align="center">
  <p><span style="font-size:1.35rem; color:#9a57ff; font-weight:700;">PierringShot Electronics™ təqdim edir</span></p>
  <p><span style="font-size:2.6rem; font-weight:900; color:#00d4ff;">QalxanX</span></p>
  <p><span style="font-size:1.1rem; color:#ff6f91;">Koordinasiyalı çox-agentli penetrasiya sınağı kollektivi · Coordinated multi-agent penetration testing collective</span></p>
  <p><strong>Author:</strong> PierringShot Electronics™ (<a href="https://github.com/pierringshot">@pierringshot</a>)</p>
</div>

<p align="center">
  <img src="readme_files/run.gif" alt="QalxanX Demo" width="460">
</p>

---

<p align="center">
  <strong>🌐 Dil / Language:</strong>
  <a href="#azerbaycan-dili">Azərbaycan dili</a> •
  <a href="#english">English</a>
</p>

---

<details open>
<summary><strong>🇦🇿 Azərbaycan Dili</strong></summary>

<a id="azerbaycan-dili"></a>

<p align="center">
  <span style="font-size:1.05rem; color:#ff6f91;">🟣 🟦 🟡</span>
  <span style="font-size:1.05rem; color:#00d4ff;"><strong>Çevik agentlər • Paralel icra • Rəngarəng hesabatlar</strong></span>
</p>

<p style="background:linear-gradient(90deg,#00d4ff,#ff6f91); color:#0b0410; padding:12px; border-radius:14px; text-align:center; font-weight:700;">
  ⚔️ QalxanX: Avtomatlaşdırılmış penetrasiya sınaqlarında çox-agentli orkestrator ⚡️
</p>

#### ⚠️ Hüquqi Xəbərdarlıq
> <span style="color:#ff4757;"><strong>QalxanX</strong> yalnız tədris, tədqiqat və sınaq məqsədləri üçün nəzərdə tutulub. İcazəsiz hədəflərə qarşı istənilən fəaliyyət qanun pozuntusudur. PierringShot Electronics™ heç bir icazəsiz istifadəyə görə məsuliyyət daşımır.</span>

#### 🚀 Sürətli Başlanğıc
1. `git clone https://github.com/pierringshot/QalxanX.git`
2. `cd QalxanX`
3. `chmod +x setup.sh`
4. `sudo ./setup.sh` — bütün fayllar `/opt/qalxanx` ünvanına köçürülür, `.venv` qurulur, asılılıqlar yüklənir və `/bin/qalxanx` üçün simvolik link yaradılır.
5. `qalxanx https://example.com` — istənilən qovluqdan çox-agentli hücum səhnəsini işə salın.

> 💡 `setup.sh` skriptini hər yeniləmə sonrası yenidən çalışdırmaq quraşdırmanı sinxron saxlayır. `rsync` mövcud deyilsə skript avtomatik `cp -a` ilə davam edir.

#### 🧠 Arxitektura Məqamları
| Modul | Rol | Paralel Davranış |
| --- | --- | --- |
| **Explorer** | Hədəf səthini xəritələyir, servis və açıq portları tapır | ✅ Fon icra |
| **Coordinator** | Agentlər arasında tapşırıqları paylayır və prioritetləşdirir | ✅ Fon icra |
| **SQLinjector** | SQLMap vasitəsilə inyeksiya cəhdlərini avtomatlaşdırır | ✅ Fon icra |
| **Reporter** | Real-time nəticələri rəngli konsol və `.txt` hesabatına çevirir | ✅ Fon icra |

- Agentlər `qalxanx` skripti tərəfindən ardıcıl, lakin paralel proseslər kimi (`&`) başladılır.
- XMPP əsasında asinxron mesajlaşma üçün SPADE kitabxanası istifadə olunur.
- `Reporter/reporter_utils.py` rəngli çıktıları saxlayır, nəticələri `reports/qalxanx_report_<timestamp>.txt` fayllarına yazır.

#### 🛠️ Quraşdırma Detalları
- `setup.sh` skriptinin mesajları iki dildə verilir (AZ | EN) və prosesləri izah edir.
- `.qalxanx` wrapper-i simvolik linkləri izləyir, `.venv` mühitini avtomatik aktivləşdirib iş bitdikdə de-aktivləşdirir.
- `requirements.txt` lokal `vendor/` qovluğundakı patch-lənmiş `.whl` paketlərini (`aioxmpp`, `pyjabber`, `pyOpenSSL`) üstün tutur.
- Əgər `requirements.txt` dəyişərsə və ya `.venv/.qalxanx_bootstrapped` silinərsə, növbəti çağırışda asılılıqlar yenidən qurulur.

#### 🌈 Konsol və Hesabat Çıxışı
- `qalxanx` işə düşərkən neon rəngli banner və istiqamətləndirici mesajlar göstərir.
- Bloklanan hər hansı proses `Ctrl + C` ilə dayandırıldıqda bütün agentlər təmiz şəkildə sonlandırılır.
- Hesabat faylları ASCII cədvəllərlə təqdim olunur və rəng kodları fayl yazılışından əvvəl təmizlənir.

#### 🧩 Konfiqurasiya və Fərdiləşmə
- XMPP hesablarını dəyişmək üçün `Coordinator`, `Explorer`, `SQLinjector`, `Reporter` skriptlərindəki giriş parametrlərini yeniləyin.
- `requirements.txt` üzərində etdiyiniz hər hansı əlavədən sonra `setup.sh` skriptini yenidən işə salın.
- `/opt/qalxanx` altındakı fayllar sizin əsas istinad nöqtənizdir; yerində dəyişiklik etmək lazımdırsa git repodakı faylları redaktə edib `setup.sh` ilə kopyalamaq ən təhlükəsiz üsuldur.

#### 🧹 Təhlükəsiz Silinmə
```bash
sudo rm -rf /opt/qalxanx
sudo rm -f /bin/qalxanx
```

</details>

---

<details>
<summary><strong>🇬🇧 English</strong></summary>

<a id="english"></a>

<p align="center">
  <span style="font-size:1.05rem; color:#00d4ff;">🟠 🟣 🔵</span>
  <span style="font-size:1.05rem; color:#ff6f91;"><strong>Synchronized agents • Parallel execution • Vivid reporting</strong></span>
</p>

<p style="background:linear-gradient(90deg,#ff6f91,#00d4ff); color:#0b0410; padding:12px; border-radius:14px; text-align:center; font-weight:700;">
  ⚔️ QalxanX: Multi-agent automation for autonomous penetration testing ⚡️
</p>

#### ⚠️ Legal Notice
> <span style="color:#ff4757;"><strong>QalxanX</strong> exists for research, education, and controlled lab use. Launching it against infrastructure without explicit authorization is illegal. PierringShot Electronics™ disclaims any liability for unlawful use.</span>

#### 🚀 Quick Start
1. `git clone https://github.com/pierringshot/QalxanX.git`
2. `cd QalxanX`
3. `chmod +x setup.sh`
4. `sudo ./setup.sh` — copies the tool into `/opt/qalxanx`, bootstraps the `.venv`, installs dependencies, and drops a `/bin/qalxanx` symlink for global access.
5. `qalxanx https://example.com` — unleash the full agent collective from any working directory.

> 💡 Re-run `setup.sh` after pulling updates to keep `/opt/qalxanx` synchronized. If `rsync` is unavailable the script seamlessly falls back to `cp -a`.

#### 🧠 Architecture Highlights
| Module | Role | Parallel Behaviour |
| --- | --- | --- |
| **Explorer** | Maps the attack surface, enumerates services and ports | ✅ Background |
| **Coordinator** | Orchestrates task assignment and prioritization between agents | ✅ Background |
| **SQLinjector** | Automates SQLMap-based exploitation attempts | ✅ Background |
| **Reporter** | Streams colourful console updates and persists `.txt` reports | ✅ Background |

- Agents are spawned by the `qalxanx` driver via background jobs (`&`) for responsive parallelism.
- SPADE provides the asynchronous XMPP messaging backbone.
- `Reporter/reporter_utils.py` keeps the colour palette tidy and writes reports to `reports/qalxanx_report_<timestamp>.txt`.

#### 🛠️ Installation Deep Dive
- `setup.sh` narrates each phase in Azerbaijani and English, so you always know what is happening.
- The `.qalxanx` wrapper resolves symlinks, activates the dedicated `.venv`, and guarantees `deactivate` runs on exit.
- `requirements.txt` is pinned to patched wheels stored under `vendor/` so Python 3.13 remains compatible.
- Touching `requirements.txt` or deleting `.venv/.qalxanx_bootstrapped` forces a clean dependency refresh on the next launch.

#### 🌈 Console & Reporting Flair
- Launching `qalxanx` paints a neon banner and guidance messages before agents roll out.
- A graceful `Ctrl + C` stops every agent process to avoid orphaned scanners or injectors.
- Generated reports use PrettyTable ASCII tables; colour escape codes are stripped before saving for clean text archives.

#### 🧩 Configuration Tips
- Swap XMPP accounts or credentials by editing the respective agent scripts inside `/opt/qalxanx`.
- After any configuration or dependency tweak, run `sudo ./setup.sh` again to redeploy cleanly.
- Treat `/opt/qalxanx` as your runtime sandbox; commit changes back to Git before redeploying to keep environments consistent.

#### 🧹 Safe Removal
```bash
sudo rm -rf /opt/qalxanx
sudo rm -f /bin/qalxanx
```

</details>

---

<p align="center">
  <strong>✨ PierringShot Electronics™ · @pierringshot · 2025 ✨</strong>
</p>
