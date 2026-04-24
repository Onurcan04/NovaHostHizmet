(function () {
  'use strict';

  function initHeaderScroll() {
    var header = document.getElementById('site-header');
    if (!header) {
      return;
    }

    function onScroll() {
      header.classList.toggle('scrolled', window.scrollY > 10);
    }

    onScroll();
    window.addEventListener('scroll', onScroll, { passive: true });
  }

  function initCounterAnimation() {
    var stats = document.querySelectorAll('.stat-value');
    if (!stats.length || !('IntersectionObserver' in window)) {
      return;
    }

    var observer = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (!entry.isIntersecting) {
          return;
        }

        var target = entry.target;
        var countTo = parseFloat(target.getAttribute('data-count'));
        var duration = 1800;
        var startTime = performance.now();

        function updateCount(currentTime) {
          var elapsedTime = currentTime - startTime;
          var progress = Math.min(elapsedTime / duration, 1);
          var easeProgress = 1 - Math.pow(2, -10 * progress);
          var currentValue = easeProgress * countTo;

          if (countTo === 99.9) {
            target.innerText = '%' + currentValue.toFixed(1);
          } else if (countTo >= 1000) {
            target.innerText = Math.floor(currentValue / 1000) + 'K+';
          } else if (countTo === 24) {
            target.innerText = '7/' + Math.floor(currentValue);
          } else {
            target.innerText = Math.floor(currentValue) + '+';
          }

          if (progress < 1) {
            requestAnimationFrame(updateCount);
          } else if (countTo === 99.9) {
            target.innerText = '%99.9';
          } else if (countTo >= 1000) {
            target.innerText = '100K+';
          } else if (countTo === 24) {
            target.innerText = '7/24';
          } else {
            target.innerText = countTo + '+';
          }
        }

        requestAnimationFrame(updateCount);
        observer.unobserve(target);
      });
    }, { threshold: 0.1 });

    stats.forEach(function (stat) {
      observer.observe(stat);
    });
  }

  document.addEventListener('DOMContentLoaded', function () {
    initHeaderScroll();
    initCounterAnimation();
  });
})();

