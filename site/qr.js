// Draws a QR-shaped grid that changes a few times a second, the way the
// app's sending screen does. It is an illustration: it encodes nothing.
(function () {
  var svg = document.getElementById('qr');
  if (!svg) return;
  var N = 25;
  var NS = 'http://www.w3.org/2000/svg';
  var dynamic = document.createElementNS(NS, 'g');
  svg.appendChild(dynamic);

  function inFinder(x, y) {
    var near = function (a, b) { return a >= b && a < b + 8; };
    return (near(x, 0) && near(y, 0)) || (near(x, N - 8) && near(y, 0)) || (near(x, 0) && near(y, N - 8));
  }

  function rect(parent, x, y, w, h) {
    var r = document.createElementNS(NS, 'rect');
    r.setAttribute('x', x + 2);
    r.setAttribute('y', y + 2);
    r.setAttribute('width', w);
    r.setAttribute('height', h);
    parent.appendChild(r);
  }

  [[0, 0], [N - 7, 0], [0, N - 7]].forEach(function (p) {
    var g = document.createElementNS(NS, 'g');
    rect(g, p[0], p[1], 7, 1); rect(g, p[0], p[1] + 6, 7, 1);
    rect(g, p[0], p[1] + 1, 1, 5); rect(g, p[0] + 6, p[1] + 1, 1, 5);
    rect(g, p[0] + 2, p[1] + 2, 3, 3);
    svg.insertBefore(g, dynamic);
  });

  function draw() {
    while (dynamic.firstChild) dynamic.removeChild(dynamic.firstChild);
    for (var y = 0; y < N; y++) {
      for (var x = 0; x < N; x++) {
        if (!inFinder(x, y) && Math.random() < 0.48) rect(dynamic, x, y, 1, 1);
      }
    }
  }

  draw();
  var still = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  if (!still) setInterval(draw, 220);
})();
