/* ═══════════════════════════════════════════════
   NOVAHOST — Dashboard JavaScript
   Handles: Settings, Toast, Password, Navigation
═══════════════════════════════════════════════ */

const Dashboard = (() => {
  'use strict';

  // ─── Toast Notification ────────────────────────
  function toast(msg, type = 'success') {
    const el = document.getElementById('dashToast');
    if (!el) return;

    const icons = {
      success: `<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg>`,
      error: `<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>`,
      info: `<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>`
    };

    el.className = `dash-toast dash-toast--${type} dash-toast--show`;
    el.innerHTML = `${icons[type] || icons.info} <span>${msg}</span>`;

    clearTimeout(el._timer);
    el._timer = setTimeout(() => {
      el.classList.remove('dash-toast--show');
    }, 3200);
  }

  // ─── Save Profile ──────────────────────────────
  function saveProfile() {
    const firstName = document.getElementById('firstName')?.value.trim();
    const email = document.getElementById('email')?.value.trim();

    if (!firstName) { toast('Ad alanı boş bırakılamaz.', 'error'); return; }
    if (!email || !email.includes('@')) { toast('Geçerli bir e-posta girin.', 'error'); return; }

    const btn = document.getElementById('saveProfileBtn');
    if (btn) { btn.disabled = true; btn.textContent = 'Kaydediliyor…'; }

    setTimeout(() => {
      toast('Kişisel bilgileriniz güncellendi.');
      if (btn) {
        btn.disabled = false;
        btn.innerHTML = `<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg> Değişiklikleri Kaydet`;
      }
    }, 800);
  }

  // ─── Change Password ───────────────────────────
  function changePassword() {
    const current = document.getElementById('currentPass')?.value;
    const newP = document.getElementById('newPass')?.value;
    const confirm = document.getElementById('newPassConfirm')?.value;

    if (!current) { toast('Mevcut şifrenizi girin.', 'error'); return; }
    if (newP.length < 8) { toast('Yeni şifre en az 8 karakter olmalıdır.', 'error'); return; }
    if (newP !== confirm) { toast('Yeni şifreler birbirini tutmuyor.', 'error'); return; }

    setTimeout(() => {
      toast('Şifreniz başarıyla güncellendi.');
      document.getElementById('currentPass').value = '';
      document.getElementById('newPass').value = '';
      document.getElementById('newPassConfirm').value = '';
      const strengthEl = document.getElementById('passwordStrength');
      if (strengthEl) strengthEl.style.display = 'none';
    }, 600);
  }

  // ─── Password Strength Checker ────────────────
  function checkPasswordStrength(val) {
    const wrap = document.getElementById('passwordStrength');
    const fill = document.getElementById('strengthFill');
    const label = document.getElementById('strengthLabel');
    if (!wrap || !fill || !label) return;

    if (!val) { wrap.style.display = 'none'; return; }
    wrap.style.display = 'flex';

    let score = 0;
    if (val.length >= 8) score++;
    if (val.length >= 12) score++;
    if (/[A-Z]/.test(val)) score++;
    if (/[0-9]/.test(val)) score++;
    if (/[^A-Za-z0-9]/.test(val)) score++;

    const levels = [
      { pct: '20%', color: '#ef4444', text: 'Çok Zayıf' },
      { pct: '40%', color: '#f97316', text: 'Zayıf' },
      { pct: '60%', color: '#eab308', text: 'Orta' },
      { pct: '80%', color: '#22c55e', text: 'Güçlü' },
      { pct: '100%', color: '#10b981', text: 'Çok Güçlü' },
    ];
    const lvl = levels[Math.min(score - 1, 4)] || levels[0];
    fill.style.width = lvl.pct;
    fill.style.background = lvl.color;
    label.textContent = lvl.text;
    label.style.color = lvl.color;
  }

  // ─── Toggle Password Visibility ────────────────
  function togglePassword(id, btn) {
    const input = document.getElementById(id);
    if (!input) return;
    const isHidden = input.type === 'password';
    input.type = isHidden ? 'text' : 'password';
    btn.style.opacity = isHidden ? '1' : '0.5';
  }

  // ─── Save Notifications ────────────────────────
  function saveNotifications() {
    const prefs = {};
    ['notif1', 'notif2', 'notif3', 'notif4'].forEach(id => {
      const el = document.getElementById(id);
      if (el) prefs[id] = el.checked;
    });
    localStorage.setItem('notif_prefs', JSON.stringify(prefs));
    toast('Bildirim tercihleriniz kaydedildi.');
  }

  // ─── Save Billing ──────────────────────────────
  function saveBilling() {
    const address = document.getElementById('invoiceAddress')?.value.trim();
    if (!address) { toast('Fatura adresi boş bırakılamaz.', 'error'); return; }
    setTimeout(() => toast('Fatura bilgileriniz güncellendi.'), 400);
  }

  // ─── Delete Account ────────────────────────────
  function deleteAccount() {
    const confirmed = window.confirm(
      'Bu işlem geri alınamaz!\n\nHesabınızı kalıcı olarak silmek istediğinizden emin misiniz?'
    );
    if (confirmed) {
      toast('İşlem için lütfen destek ekibimizle iletişime geçin.', 'info');
    }
  }

  // ─── Settings Sidebar Highlight on Scroll ─────
  function initSettingsSidebar() {
    const links = document.querySelectorAll('.settings-nav-link[data-section]');
    const sections = [];
    links.forEach(link => {
      const sec = document.getElementById(link.dataset.section);
      if (sec) sections.push({ link, sec });
      link.addEventListener('click', e => {
        e.preventDefault();
        const target = document.getElementById(link.dataset.section);
        if (target) target.scrollIntoView({ behavior: 'smooth', block: 'start' });
      });
    });

    if (!sections.length) return;

    const observer = new IntersectionObserver(entries => {
      entries.forEach(entry => {
        const match = sections.find(s => s.sec === entry.target);
        if (match) {
          match.link.classList.toggle('active', entry.isIntersecting);
        }
      });
    }, { rootMargin: '-20% 0px -70% 0px' });

    sections.forEach(({ sec }) => observer.observe(sec));
  }

  // ─── Automatic Navigation Highlighting ────────
  function initNavigation() {
    const currentPath = window.location.pathname.split('/').pop() || 'dashboard.html';
    const navLinks = document.querySelectorAll('.dash-nav-link');
    navLinks.forEach(link => {
      const linkPath = link.getAttribute('href');
      if (linkPath === currentPath) {
        link.classList.add('active');
      } else {
        link.classList.remove('active');
      }
    });
  }

  // ─── Init ──────────────────────────────────────
  document.addEventListener('DOMContentLoaded', () => {
    initNavigation();
    initSettingsSidebar();
    loadNotifPrefs();
  });

  return {
    saveProfile,
    changePassword,
    checkPasswordStrength,
    togglePassword,
    saveNotifications,
    saveBilling,
    deleteAccount,
    toast,
  };
})();
