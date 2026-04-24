// ─── Stats Counter Animation ──────────────────────────
function initCounterAnimation() {
  const stats = document.querySelectorAll('.stat-value');
  if (!stats.length) return;
  
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        const target = entry.target;
        const countTo = parseFloat(target.getAttribute('data-count'));
        const duration = 2000;
        const startTime = performance.now();
        
        function updateCount(currentTime) {
          const elapsedTime = currentTime - startTime;
          const progress = Math.min(elapsedTime / duration, 1);
          const easeProgress = 1 - Math.pow(2, -10 * progress);
          let currentValue = easeProgress * countTo;
          
          if (countTo === 99.9) {
            target.innerText = `%${currentValue.toFixed(1)}`;
          } else if (countTo >= 1000) {
            target.innerText = `${Math.floor(currentValue / 1000)}K+`;
          } else if (countTo === 24) {
            target.innerText = `7/${Math.floor(currentValue)}`;
          } else {
            target.innerText = `${Math.floor(currentValue)}+`;
          }
          
          if (progress < 1) {
            requestAnimationFrame(updateCount);
          } else {
            if (countTo === 99.9) target.innerText = '%99.9';
            else if (countTo >= 1000) target.innerText = '100K+';
            else if (countTo === 24) target.innerText = '7/24';
            else target.innerText = `${countTo}+`;
          }
        }
        
        requestAnimationFrame(updateCount);
        observer.unobserve(target);
      }
    });
  }, { threshold: 0 });
  
  stats.forEach(stat => observer.observe(stat));
}

document.addEventListener('DOMContentLoaded', () => {
    initCounterAnimation();
    
    // Pricing Toggle (Monthly / Yearly)
    const toggleSwitch = document.getElementById('hostingToggle');
    if (toggleSwitch) {
        toggleSwitch.addEventListener('click', () => {
            const isYearly = toggleSwitch.classList.toggle('yearly');
            const currency = localStorage.getItem('currency') || 'TRY';
            const rate = 32.5;
            
            document.querySelectorAll('.price-display').forEach(el => {
                if (!el.hasAttribute('data-yearly-try')) return;

                const priceTry = parseFloat(el.getAttribute('data-price-try'));
                const priceUsd = parseFloat(el.getAttribute('data-price-usd'));
                const yearlyTry = parseFloat(el.getAttribute('data-yearly-try'));
                const yearlyUsd = parseFloat(el.getAttribute('data-yearly-usd'));

                if(isYearly) {
                    if(currency === 'TRY') {
                        el.innerHTML = `₺${yearlyTry.toLocaleString('tr-TR')} <span>/yıl</span>`;
                    } else {
                        const usd = yearlyUsd || (yearlyTry / rate);
                        el.innerHTML = `$${usd.toLocaleString('en-US', {minimumFractionDigits: 2, maximumFractionDigits:2})} <span>/yr</span>`;
                    }
                } else {
                    if(currency === 'TRY') {
                        el.innerHTML = `₺${priceTry.toLocaleString('tr-TR')} <span>/ay</span>`;
                    } else {
                        const usd = priceUsd || (priceTry / rate);
                        el.innerHTML = `$${usd.toLocaleString('en-US', {minimumFractionDigits: 2, maximumFractionDigits:2})} <span>/mo</span>`;
                    }
                }
            });
            
            const monthlyLabel = document.getElementById('monthlyLabel');
            const yearlyLabel = document.getElementById('yearlyLabel');
            if(monthlyLabel && yearlyLabel) {
                 if(isYearly) {
                     monthlyLabel.style.color = 'var(--text-muted)';
                     yearlyLabel.style.color = 'var(--text-main)';
                 } else {
                     monthlyLabel.style.color = 'var(--text-main)';
                     yearlyLabel.style.color = 'var(--text-muted)';
                 }
            }
        });
    }
});
