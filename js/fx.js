// Rosácea Litúrgica: vitral procedural em WebGL (three.js) que se tinge com a cor do
// tempo litúrgico, com poeira de luz flutuando à frente, como na nave de uma igreja.
// GSAP orquestra a "floração" na abertura e a troca de cor quando a liturgia muda.

import { reducedMotion } from './util.js';

const THREE_URL = 'https://cdn.jsdelivr.net/npm/three@0.160.0/build/three.module.js';

export const PALETAS = {
  verde: ['#2f8a57', '#1d4f7a', '#d9b54a'],
  roxo: ['#6a3d9a', '#24356c', '#c99b3c'],
  branco: ['#f3e6c3', '#c59a33', '#3d6c9f'],
  vermelho: ['#b3261e', '#d6942a', '#283d78'],
  rosa: ['#d27aa0', '#7b4590', '#e8c36a'],
};

const VERT = /* glsl */ `
varying vec2 vUv;
void main(){ vUv = uv; gl_Position = projectionMatrix * modelViewMatrix * vec4(position,1.0); }`;

const FRAG = /* glsl */ `
precision highp float;
varying vec2 vUv;
uniform float uTime, uBloom, uDark;
uniform vec3 uA, uB, uC, uLead;
const float PI = 3.14159265;
float h1(float n){ return fract(sin(n*12.9898)*43758.5453); }
float h2(vec2 p){ return fract(sin(dot(p, vec2(127.1,311.7)))*43758.5453); }
float ln(float d, float w){ return 1.0 - smoothstep(w, w + 0.0065, abs(d)); }

void main(){
  vec2 p = vUv * 2.0 - 1.0;
  float r = length(p);
  if (r > 1.0) discard;
  float rot = uTime * 0.018;
  float a = atan(p.y, p.x) + rot + PI * 4.0;
  float N = 12.0, sec = 2.0 * PI / N;
  float k = floor(a / sec);
  float f = mod(a, sec) / sec - 0.5;
  float r0 = 0.17, r1 = 0.47, r2 = 0.745, r3 = 0.915;
  vec3 col; float lead = 0.0; float id = 0.0;

  lead = max(lead, ln(r - r0, 0.007));
  lead = max(lead, ln(r - r1, 0.010));
  lead = max(lead, ln(r - r2, 0.010));
  lead = max(lead, ln(r - r3, 0.013));

  if (r < r0) {
    float fl = 0.5 + 0.5 * cos(6.0 * (atan(p.y, p.x) - rot * 2.0));
    float pet = r / r0 - (0.32 + 0.58 * fl);
    col = pet < 0.0 ? mix(uC, vec3(1.0, 0.95, 0.78), 0.35) : uA * 1.05;
    lead = max(lead, ln(pet * r0, 0.005));
    lead = max(lead, ln(r - 0.045, 0.005));
    if (r < 0.045) col = vec3(1.0, 0.94, 0.72);
    id = 0.5;
  } else if (r < r1) {
    float t = (r - r0) / (r1 - r0);
    float w = 0.47 * pow(sin(PI * clamp(t * 1.05, 0.0, 1.0)), 0.65);
    float ins = abs(f) - w;
    id = k + (ins < 0.0 ? 0.0 : 30.0);
    col = ins < 0.0 ? mix(uA, uC, 0.12 + 0.22 * h1(k)) : mix(uB, uB * 0.62, h1(k + 3.0));
    lead = max(lead, ln(ins * r * sec, 0.0045));
    lead = max(lead, ln(f * r * sec, 0.0028) * step(ins, 0.0) * step(0.22, t) * step(t, 0.8));
    lead = max(lead, ln((abs(f) - 0.5) * r * sec, 0.004) * step(0.0, ins));
  } else if (r < r2) {
    float rm = (r1 + r2) * 0.5;
    vec2 l = vec2(r - rm, f * r * sec);
    float d = length(l);
    float rad = 0.112;
    float q = 0.62 + 0.38 * cos(4.0 * atan(l.y, l.x));
    if (d < rad) {
      bool core = d < rad * 0.6 * q;
      col = core ? mix(uC, vec3(1.0, 0.92, 0.7), 0.2) : mix(uA, uB, 0.25 + 0.3 * h1(k + 7.0));
      lead = max(lead, ln(d - rad * 0.6 * q, 0.0045));
      id = k + (core ? 60.0 : 90.0);
    } else {
      col = mix(uB * 0.7, uA * 0.55, h1(k + 11.0) * 0.5);
      lead = max(lead, ln((abs(f) - 0.5) * r * sec, 0.004));
      id = k + 120.0;
    }
    lead = max(lead, ln(d - rad, 0.006));
  } else if (r < r3) {
    float s2 = sec * 0.5;
    float k2 = floor(a / s2);
    float f2 = mod(a, s2) / s2 - 0.5;
    float m3 = mod(k2, 3.0);
    col = m3 < 0.5 ? uC : m3 < 1.5 ? uA : uB;
    col *= 0.85 + 0.2 * h1(k2);
    lead = max(lead, ln((abs(f2) - 0.5) * r * s2, 0.004));
    id = k2 + 200.0;
  } else {
    float notch = step(0.5, fract((a / (2.0 * PI)) * 72.0));
    col = mix(vec3(0.42, 0.27, 0.14), vec3(0.50, 0.34, 0.19), notch * 0.4);
    col *= mix(1.0, 0.75, uDark);
    id = -1.0;
  }

  // luz atravessando o vidro: cintilação lenta por peça + textura de vidro soprado
  if (id >= 0.0) {
    float shimmer = 0.5 + 0.5 * sin(uTime * 0.55 + h1(id) * 6.2831 + r * 3.0);
    float grain = 0.9 + 0.1 * h2(floor(vUv * 220.0));
    float glow = exp(-r * 2.6);
    col *= (0.78 + 0.32 * shimmer) * grain;
    col += uC * glow * (0.18 + 0.25 * uDark);
    col *= mix(1.0, 1.25, uDark);
  }
  col = mix(col, uLead, lead);

  float reveal = 1.0 - smoothstep(uBloom * 1.06 - 0.07, uBloom * 1.06, r);
  float alpha = reveal * (id < 0.0 ? 0.9 : 0.96);
  gl_FragColor = vec4(col, alpha);
}`;

const DUST_VERT = /* glsl */ `
uniform float uTime, uPR;
attribute float aSeed;
varying float vA;
void main(){
  vec3 p = position;
  p.y = mod(p.y + uTime * (0.03 + aSeed * 0.05) + 1.6, 3.2) - 1.6;
  p.x += sin(uTime * 0.3 + aSeed * 20.0) * 0.06;
  vec4 mv = modelViewMatrix * vec4(p, 1.0);
  gl_Position = projectionMatrix * mv;
  gl_PointSize = (2.0 + aSeed * 5.0) * uPR * (3.0 / -mv.z);
  vA = 0.25 + 0.6 * fract(aSeed * 7.3);
}`;
const DUST_FRAG = /* glsl */ `
uniform vec3 uCol;
varying float vA;
void main(){
  float d = length(gl_PointCoord - 0.5);
  float a = smoothstep(0.5, 0.0, d) * vA;
  gl_FragColor = vec4(uCol, a);
}`;

/**
 * Monta a rosácea num <canvas>. Retorna { definirCor(cor, tema), florescer(), destruir() }.
 * Se WebGL não estiver disponível, marca o contêiner com .sem-gl (há um fallback em CSS).
 */
export async function montarRosacea(canvas, { cor = 'verde', tema = 'pergaminho' } = {}) {
  let THREE;
  try {
    THREE = await import(THREE_URL);
  } catch {
    canvas.parentElement.classList.add('sem-gl');
    return fallbackAPI(canvas);
  }
  let renderer;
  try {
    renderer = new THREE.WebGLRenderer({ canvas, antialias: true, alpha: true, powerPreference: 'low-power' });
  } catch {
    canvas.parentElement.classList.add('sem-gl');
    return fallbackAPI(canvas);
  }
  const PR = Math.min(window.devicePixelRatio || 1, 2);
  renderer.setPixelRatio(PR);
  const scene = new THREE.Scene();
  const camera = new THREE.PerspectiveCamera(32, 1, 0.1, 20);
  camera.position.set(0, 0, 3.9);

  const [a, b, c] = PALETAS[cor] || PALETAS.verde;
  const U = {
    uTime: { value: 0 },
    uBloom: { value: reducedMotion() ? 1 : 0 },
    uDark: { value: tema === 'pergaminho' ? 0 : 1 },
    uA: { value: new THREE.Color(a) },
    uB: { value: new THREE.Color(b) },
    uC: { value: new THREE.Color(c) },
    uLead: { value: new THREE.Color(tema === 'pergaminho' ? '#3b2414' : '#0a0705') },
  };
  const group = new THREE.Group();
  scene.add(group);
  const glass = new THREE.Mesh(new THREE.PlaneGeometry(2, 2, 1, 1), new THREE.ShaderMaterial({ vertexShader: VERT, fragmentShader: FRAG, uniforms: U, transparent: true }));
  group.add(glass);

  // Poeira de luz
  const COUNT = 260;
  const pos = new Float32Array(COUNT * 3);
  const seed = new Float32Array(COUNT);
  for (let i = 0; i < COUNT; i++) {
    pos[i * 3] = (Math.random() - 0.5) * 2.8;
    pos[i * 3 + 1] = (Math.random() - 0.5) * 3.2;
    pos[i * 3 + 2] = 0.2 + Math.random() * 1.6;
    seed[i] = Math.random();
  }
  const g = new THREE.BufferGeometry();
  g.setAttribute('position', new THREE.BufferAttribute(pos, 3));
  g.setAttribute('aSeed', new THREE.BufferAttribute(seed, 1));
  const DU = { uTime: U.uTime, uPR: { value: PR }, uCol: { value: new THREE.Color(tema === 'pergaminho' ? '#b8892b' : '#ffe2a6') } };
  const dust = new THREE.Points(g, new THREE.ShaderMaterial({ vertexShader: DUST_VERT, fragmentShader: DUST_FRAG, uniforms: DU, transparent: true, depthWrite: false, blending: tema === 'pergaminho' ? THREE.NormalBlending : THREE.AdditiveBlending }));
  scene.add(dust);

  // Inclinação suave seguindo o dedo/mouse
  const alvo = { x: 0, y: 0 };
  const onMove = (e) => {
    const p = e.touches ? e.touches[0] : e;
    alvo.y = (p.clientX / innerWidth - 0.5) * 0.5;
    alvo.x = (p.clientY / innerHeight - 0.5) * 0.35;
    loop();
  };
  addEventListener('pointermove', onMove, { passive: true });

  const resize = () => {
    const w = canvas.clientWidth, h = canvas.clientHeight;
    if (!w || !h) return;
    renderer.setSize(w, h, false);
    camera.aspect = w / h;
    camera.updateProjectionMatrix();
  };
  const ro = new ResizeObserver(resize);
  ro.observe(canvas);
  resize();

  let visivel = true, raf = 0, idleTimer = 0, destruido = false, animando = false;
  const t0 = performance.now();
  const io = new IntersectionObserver(([en]) => { visivel = en.isIntersecting; if (visivel) loop(); }, { threshold: 0 });
  io.observe(canvas);
  const estatico = reducedMotion();
  function loop() {
    if (destruido) return;
    cancelAnimationFrame(raf);
    clearTimeout(idleTimer);
    const frame = () => {
      if (destruido || !visivel || document.hidden) return;
      U.uTime.value = estatico ? 8 : (performance.now() - t0) / 1000;
      const dx = alvo.y - group.rotation.y, dy = alvo.x - group.rotation.x;
      group.rotation.y += dx * 0.05;
      group.rotation.x += dy * 0.05;
      renderer.render(scene, camera);
      if (estatico) return;
      // Parada: com a rotação assentada e nada animando, o brilho segue
      // a 4 quadros/s em vez de 60 — a rosácea parada não precisa
      // renderizar sem parar, e o celular agradece na bateria.
      if (Math.abs(dx) > 0.0005 || Math.abs(dy) > 0.0005 || animando) raf = requestAnimationFrame(frame);
      else idleTimer = setTimeout(frame, 250);
    };
    frame();
  }
  document.addEventListener('visibilitychange', loop);
  loop();

  const gsap = window.gsap;
  return {
    florescer() {
      if (!gsap || reducedMotion()) { U.uBloom.value = 1; loop(); return; }
      animando = true;
      gsap.fromTo(U.uBloom, { value: 0 }, { value: 1, duration: 2.4, ease: 'power2.inOut', onUpdate: () => estatico && loop() });
      gsap.fromTo(group.rotation, { z: -0.5 }, { z: 0, duration: 2.6, ease: 'power3.out', onComplete: () => { animando = false; loop(); } });
    },
    definirCor(novaCor, novoTema) {
      const [na, nb, nc] = PALETAS[novaCor] || PALETAS.verde;
      const dark = novoTema && novoTema !== 'pergaminho' ? 1 : 0;
      animando = !!(gsap && !reducedMotion());
      const to = (col, hex) => { const t = new THREE.Color(hex); return gsap ? gsap.to(col, { r: t.r, g: t.g, b: t.b, duration: 1.2, ease: 'sine.inOut' }) : col.set(hex); };
      to(U.uA.value, na); to(U.uB.value, nb); to(U.uC.value, nc);
      if (novoTema) {
        U.uLead.value.set(dark ? '#0a0705' : '#3b2414');
        DU.uCol.value.set(dark ? '#ffe2a6' : '#b8892b');
        dust.material.blending = dark ? THREE.AdditiveBlending : THREE.NormalBlending;
        dust.material.needsUpdate = true;
        gsap ? gsap.to(U.uDark, { value: dark, duration: 0.8 }) : (U.uDark.value = dark);
      }
      if (gsap && !reducedMotion()) gsap.fromTo(group.rotation, { z: group.rotation.z - 0.35 }, { z: 0, duration: 1.6, ease: 'power3.out', onComplete: () => { animando = false; loop(); } });
      loop();
    },
    destruir() {
      destruido = true;
      cancelAnimationFrame(raf);
      clearTimeout(idleTimer);
      removeEventListener('pointermove', onMove);
      document.removeEventListener('visibilitychange', loop);
      ro.disconnect(); io.disconnect();
      renderer.dispose();
    },
  };
}

function fallbackAPI(canvas) {
  const box = canvas.parentElement;
  return {
    florescer() {},
    definirCor(cor) { box.dataset.cor = cor; },
    destruir() {},
  };
}
