// Interfaz "Pepo Banned" (boot Apple + key gate + panel) construida por el
// usuario fuera de Xcode. Se embebe tal cual (recortando solo las keys de
// prueba) y corre dentro de un WKWebView — ver PepoSkinWebView.swift.
//
// "__START_MODE__" se reemplaza en tiempo de ejecucion por "boot" o "skin"
// segun que pantalla deba mostrar (ver PepoKeyGateWebView / PepoSkinOverlayView).
enum PepoSkinHTML {
    static let source = #"""
<!DOCTYPE html>
<html lang="es" class="dark">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
  <title>EXTERNAL // ios 27 // Pepo Banned</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
  <script>
    tailwind.config = {
      darkMode: 'class',
      theme: {
        extend: {
          fontFamily: {
            sans: ['Inter', 'sans-serif'],
            mono: ['JetBrains Mono', 'monospace'],
          },
          colors: {
            crimson: {
              400: '#ff4d5e',
              500: '#ff2a3c',
              600: '#e11d48',
              700: '#be123c',
              900: '#4c0519',
              950: '#24050b',
            },
            obsidian: {
              950: '#060709',
              900: '#0d0e12',
              850: '#13151c',
              800: '#191c24',
              700: '#242834',
            }
          }
        }
      }
    }
  </script>
  <style>
    * {
      box-sizing: border-box;
      -webkit-tap-highlight-color: transparent;
    }
    body {
      background-color: #030304;
      color: #f4f4f5;
      font-family: 'Inter', sans-serif;
      margin: 0;
      padding: 0;
      overflow-x: hidden;
    }
    ::-webkit-scrollbar {
      width: 4px;
      height: 4px;
    }
    ::-webkit-scrollbar-track {
      background: rgba(255, 255, 255, 0.02);
    }
    ::-webkit-scrollbar-thumb {
      background: rgba(255, 42, 60, 0.35);
      border-radius: 9999px;
    }
    .no-scrollbar::-webkit-scrollbar {
      display: none;
    }
    .no-scrollbar {
      -ms-overflow-style: none;
      scrollbar-width: none;
    }
    .glow-red {
      box-shadow: 0 0 24px rgba(255, 42, 60, 0.36);
    }
    .glow-red-soft {
      box-shadow: 0 0 16px rgba(255, 42, 60, 0.18);
    }
    .glow-white {
      box-shadow: 0 0 22px rgba(255, 255, 255, 0.25);
    }
    .glow-white-soft {
      box-shadow: 0 0 14px rgba(255, 255, 255, 0.14);
    }
    .glow-purple-soft {
      box-shadow: 0 0 18px rgba(139, 92, 246, 0.32);
    }
    .glow-orange-soft {
      box-shadow: 0 0 18px rgba(249, 115, 22, 0.32);
    }
    .glass-card {
      background: linear-gradient(180deg, rgba(21, 23, 30, 0.95) 0%, rgba(13, 14, 19, 0.98) 100%);
      border: 1px solid rgba(255, 255, 255, 0.075);
    }
    .glass-subcard {
      background: rgba(9, 10, 14, 0.85);
      border: 1px solid rgba(255, 255, 255, 0.055);
    }
    @keyframes appleBootFadeOut {
      0% { opacity: 1; }
      100% { opacity: 0; pointer-events: none; }
    }
    .boot-fade-out {
      animation: appleBootFadeOut 0.45s ease forwards;
    }
  </style>
</head>
<body class="min-h-screen flex justify-center bg-[#020203] selection:bg-crimson-500 selection:text-white">

  <!-- CONTENEDOR PRINCIPAL ESTILO APP MÓVIL -->
  <div id="app-shell" class="relative w-full max-w-[440px] min-h-screen bg-obsidian-950 border-x border-white/[0.06] flex flex-col justify-between overflow-hidden shadow-2xl">

    <!-- =====================================================================
         PANTALLA 0: APPLE BOOT SCREEN (CARGA INICIAL ANTES DE KEY GATE)
         ===================================================================== -->
    <section id="apple-boot-screen" class="fixed inset-0 z-[60] bg-black flex flex-col items-center justify-center select-none">
      <div class="flex flex-col items-center justify-center w-full max-w-[260px] px-6">
        <!-- Logotipo oficial de Apple en blanco puro -->
        <svg class="h-[72px] w-auto text-white mb-10" viewBox="0 0 384 512" fill="currentColor" aria-label="Apple Logo" role="img">
          <path d="M318.7 268.7c-.2-36.7 16.4-64.4 50-84.8-18.8-26.9-47.2-41.7-84.7-44.6-35.5-2.8-74.3 20.7-88.5 20.7-15 0-49.4-19.7-76.4-19.7C63.3 141.2 4 184.8 4 273.5q0 39.3 14.4 81.2c12.8 36.7 59 126.7 107.2 125.2 25.2-.6 43-17.9 75.8-17.9 31.8 0 48.3 17.9 76.4 17.9 48.6-.7 90.4-82.5 102.6-119.3-65.2-30.7-61.7-90-61.7-91.9zm-56.6-164.2c27.3-32.4 24.8-61.9 24-72.5-24.1 1.4-52 16.4-67.9 34.9-17.5 19.8-27.8 44.3-25.6 71.9 26.1 2 49.9-11.4 69.5-34.3z"/>
        </svg>

        <!-- Barra de progreso horizontal delgada -->
        <div class="w-40 h-[3px] bg-[#2a2a2a] rounded-full overflow-hidden">
          <div id="apple-boot-bar" class="h-full w-0 bg-white rounded-full transition-all duration-75 ease-linear"></div>
        </div>
      </div>
    </section>

    <!-- =====================================================================
         PANTALLA 1: INTERFAZ DE KEY / DESBLOQUEO (KEY GATE)
         ===================================================================== -->
    <section id="key-gate-screen" class="hidden fixed inset-0 z-50 flex items-center justify-center bg-[#040406]/95 backdrop-blur-xl p-4">
      <div class="w-full max-w-[400px] glass-card rounded-3xl p-6 border border-crimson-500/35 shadow-[0_0_55px_rgba(255,42,60,0.18)] relative overflow-hidden">
        <!-- Acentos ambientales -->
        <div class="absolute -top-24 -right-24 w-48 h-48 bg-crimson-500/15 rounded-full blur-3xl pointer-events-none"></div>
        <div class="absolute -bottom-24 -left-24 w-48 h-48 bg-white/5 rounded-full blur-3xl pointer-events-none"></div>

        <!-- === AQUÍ VA TU INTERFAZ DE KEYS PERSONALIZADA === -->
        <!-- Puedes reemplazar el contenido interno de #custom-key-ui-slot con tu propia UI de Keys.
             Cuando tu interfaz valide una key, simplemente llama a: window.unlockMainInterface(keyUsada) -->
        <div id="custom-key-ui-slot" class="relative z-10">
          <div class="flex items-center justify-between mb-6">
            <div class="flex items-center gap-3">
              <div class="w-11 h-11 rounded-2xl bg-crimson-500/15 border border-crimson-500/45 flex items-center justify-center text-crimson-500 glow-red-soft">
                <svg class="w-6 h-6" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4">
                  <path d="M4 9c5-2 11-2 16 0" stroke-linecap="round"/>
                  <path d="M6 13c4-1.5 8-1.5 12 0" stroke-linecap="round"/>
                  <path d="M8 17c2.5-1 5.5-1 8 0" stroke-linecap="round"/>
                </svg>
              </div>
              <div>
                <h1 class="text-base font-black tracking-[0.2em] text-white">EXTERNAL</h1>
                <p class="text-[11px] font-mono text-crimson-400">ios 27 // Pepo Banned</p>
              </div>
            </div>
            <span class="px-2.5 py-1 rounded-full text-[10px] font-mono font-bold tracking-wider bg-white text-black">
              KEY GATE
            </span>
          </div>

          <div class="mb-5">
            <h2 class="text-lg font-extrabold text-white tracking-tight">Verificación de Licencia</h2>
            <p class="text-xs text-zinc-400 mt-1 leading-relaxed">
              Introduce tu key de acceso para entrar al panel <span class="text-white font-semibold">Pepo Banned</span>.
            </p>
          </div>

          <div class="space-y-3">
            <div>
              <label for="key-input" class="block text-[10px] font-mono uppercase tracking-widest text-zinc-400 mb-1.5">
                ACCESS KEY
              </label>
              <div class="relative">
                <input
                  id="key-input"
                  type="text"
                  placeholder="PEPO-2026-VIP"
                  autocomplete="off"
                  class="w-full bg-obsidian-900/95 border border-white/15 focus:border-crimson-500 focus:ring-2 focus:ring-crimson-500/20 rounded-2xl px-4 py-3.5 text-sm font-mono text-white placeholder-zinc-600 outline-none transition uppercase"
                />
              </div>
            </div>

            <div id="key-feedback" class="hidden text-xs font-mono px-3 py-2 rounded-xl border"></div>

            <button
              id="key-unlock-btn"
              type="button"
              onclick="validateKeyInput()"
              class="w-full py-3.5 px-4 rounded-2xl bg-gradient-to-r from-crimson-600 to-crimson-500 hover:from-crimson-500 hover:to-crimson-400 active:scale-[0.99] text-white font-black text-sm tracking-wider uppercase glow-red transition flex items-center justify-center gap-2 cursor-pointer disabled:cursor-not-allowed"
            >
              <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4">
                <rect x="3" y="11" width="18" height="11" rx="2"/>
                <path d="M7 11V7a5 5 0 0 1 9.9-1"/>
              </svg>
              <span data-btn-label>DESBLOQUEAR PANEL</span>
            </button>
          </div>
        </div>
        <!-- === FIN ZONA DE INTERFAZ DE KEYS PERSONALIZADA === -->
      </div>
    </section>

    <!-- =====================================================================
         PANTALLA 2: APLICACIÓN PRINCIPAL (4 PESTAÑAS + SETTINGS MODAL)
         ===================================================================== -->
    <div id="main-panel" class="hidden flex-1 flex flex-col pb-24">

      <!-- =====================================
           PESTAÑA 1: STAGE
           ===================================== -->
      <main id="tab-stage" class="tab-view flex-1 flex flex-col px-4 pt-4 space-y-3.5">
        <!-- Header Global -->
        <header class="flex items-center justify-between">
          <div class="flex items-center gap-3">
            <div class="w-11 h-11 rounded-2xl bg-crimson-500/15 border border-crimson-500/45 flex items-center justify-center text-crimson-500 glow-red-soft">
              <svg class="w-6 h-6" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4">
                <path d="M4 9c5-2 11-2 16 0" stroke-linecap="round"/>
                <path d="M6 13c4-1.5 8-1.5 12 0" stroke-linecap="round"/>
                <path d="M8 17c2.5-1 5.5-1 8 0" stroke-linecap="round"/>
              </svg>
            </div>
            <div>
              <h1 class="text-base font-black tracking-[0.22em] text-white leading-tight">EXTERNAL</h1>
              <p class="text-xs font-mono text-crimson-400 font-medium">ios 27 // Pepo Banned</p>
            </div>
          </div>
          <button onclick="openSettings()" aria-label="Settings" class="w-11 h-11 rounded-2xl glass-card hover:border-white/25 flex items-center justify-center text-zinc-300 hover:text-white transition active:scale-95 cursor-pointer">
            <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <circle cx="12" cy="12" r="3"/>
              <path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 1 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 1 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 1 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9c.26.604.852.997 1.51 1H21a2 2 0 1 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z"/>
            </svg>
          </button>
        </header>

        <!-- Visor 3D del Personaje + Botones Flotantes BODY (Rojo) / WEAPON (Blanco) -->
        <div class="relative h-[265px] rounded-3xl bg-gradient-to-b from-obsidian-900/45 via-obsidian-900/15 to-transparent border border-white/[0.04] flex items-center justify-center overflow-hidden select-none">
          <div id="stage-aura" class="absolute left-1/3 top-1/2 -translate-x-1/2 -translate-y-1/2 w-44 h-44 rounded-full bg-crimson-500/20 blur-3xl transition-colors duration-500"></div>

          <!-- Canvas 3D Rotable -->
          <canvas id="character-canvas" class="w-full h-full cursor-grab active:cursor-grabbing"></canvas>

          <!-- Botones Flotantes Apilados a la Derecha -->
          <div class="absolute right-3 top-1/2 -translate-y-1/2 flex flex-col gap-2.5 z-10">
            <!-- BODY (Rojo cuando activo) -->
            <button
              id="float-btn-body"
              onclick="selectStageSlot('BODY')"
              class="w-[144px] p-2.5 rounded-2xl bg-gradient-to-r from-crimson-600 to-crimson-500 text-white border border-crimson-400/50 glow-red flex items-center gap-2.5 text-left transition-all cursor-pointer"
            >
              <div class="w-8 h-8 rounded-xl bg-black/25 flex items-center justify-center shrink-0">
                <svg class="w-4 h-4" viewBox="0 0 24 24" fill="currentColor">
                  <circle cx="12" cy="5" r="2.5"/>
                  <path d="M16 9H8a1 1 0 0 0-1 1v5h2v6h6v-6h2v-5a1 1 0 0 0-1-1z"/>
                </svg>
              </div>
              <div class="min-w-0">
                <div class="text-xs font-black tracking-wider leading-none">BODY</div>
                <div id="float-sub-body" class="text-[9px] font-mono uppercase opacity-90 mt-1 truncate">NORMAL</div>
              </div>
            </button>

            <!-- WEAPON (Blanco cuando activo) -->
            <button
              id="float-btn-weapon"
              onclick="selectStageSlot('WEAPON')"
              class="w-[144px] p-2.5 rounded-2xl glass-card hover:border-white/30 text-zinc-200 flex items-center gap-2.5 text-left transition-all cursor-pointer"
            >
              <div class="w-8 h-8 rounded-xl bg-white/10 text-white flex items-center justify-center shrink-0">
                <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
                  <circle cx="12" cy="12" r="7"/>
                  <line x1="12" y1="2" x2="12" y2="6"/>
                  <line x1="12" y1="18" x2="12" y2="22"/>
                  <line x1="2" y1="12" x2="6" y2="12"/>
                  <line x1="18" y1="12" x2="22" y2="12"/>
                </svg>
              </div>
              <div class="min-w-0">
                <div class="text-xs font-black tracking-wider leading-none">WEAPON</div>
                <div id="float-sub-weapon" class="text-[9px] font-mono uppercase text-zinc-400 mt-1 truncate">NORMAL</div>
              </div>
            </button>
          </div>
        </div>

        <!-- Bottom Sheet / Panel Inferior de Control -->
        <div class="glass-card rounded-3xl p-4 space-y-3.5 border border-white/[0.08]">
          <!-- Selector Superior Dividido BODY / WEAPON -->
          <div class="grid grid-cols-2 gap-2.5">
            <button
              id="card-slot-body"
              onclick="selectStageSlot('BODY')"
              class="p-3 rounded-2xl bg-gradient-to-r from-crimson-600 to-crimson-500 text-white border border-crimson-400/50 glow-red-soft flex items-center justify-between text-left transition cursor-pointer"
            >
              <div class="flex items-center gap-2">
                <svg class="w-4 h-4 shrink-0" viewBox="0 0 24 24" fill="currentColor">
                  <circle cx="12" cy="5" r="2.5"/>
                  <path d="M16 9H8a1 1 0 0 0-1 1v5h2v6h6v-6h2v-5a1 1 0 0 0-1-1z"/>
                </svg>
                <div>
                  <div class="text-[11px] font-black tracking-wider">BODY</div>
                  <div id="slot-status-body" class="text-[9px] font-mono opacity-90">READY</div>
                </div>
              </div>
              <span class="w-2 h-2 rounded-full bg-white"></span>
            </button>

            <button
              id="card-slot-weapon"
              onclick="selectStageSlot('WEAPON')"
              class="p-3 rounded-2xl bg-obsidian-900/90 border border-white/10 text-zinc-300 flex items-center justify-between text-left transition cursor-pointer"
            >
              <div class="flex items-center gap-2">
                <svg class="w-4 h-4 text-white shrink-0" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
                  <circle cx="12" cy="12" r="7"/>
                  <circle cx="12" cy="12" r="2"/>
                </svg>
                <div>
                  <div class="text-[11px] font-black tracking-wider">WEAPON</div>
                  <div id="slot-status-weapon" class="text-[9px] font-mono text-zinc-400">READY</div>
                </div>
              </div>
              <span class="w-2 h-2 rounded-full bg-zinc-600"></span>
            </button>
          </div>

          <!-- ACTIVE PAYLOAD Header -->
          <div class="flex items-center justify-between">
            <div>
              <div class="text-[10px] font-mono tracking-[0.16em] text-zinc-500 uppercase">ACTIVE PAYLOAD</div>
              <div id="active-payload-title" class="text-lg font-black tracking-wide text-white mt-0.5">PECHO · NORMAL</div>
            </div>
            <span id="armed-badge" class="px-3 py-1.5 rounded-xl bg-crimson-500/15 border border-crimson-500/40 text-crimson-400 text-[11px] font-mono font-bold tracking-wider">
              • ARMED
            </span>
          </div>

          <!-- Fila de 3 Métricas: SIZE / DIGEST / SLOT -->
          <div class="grid grid-cols-3 gap-2 py-2.5 px-3 rounded-2xl bg-obsidian-950/80 border border-white/[0.05]">
            <div>
              <div class="text-[9px] font-mono text-zinc-500 uppercase">SIZE</div>
              <div id="payload-size" class="text-xs font-mono font-bold text-zinc-200 mt-0.5">46 KB</div>
            </div>
            <div>
              <div class="text-[9px] font-mono text-zinc-500 uppercase">DIGEST</div>
              <div id="payload-digest" class="text-xs font-mono font-bold text-zinc-200 mt-0.5">501CFB64</div>
            </div>
            <div>
              <div class="text-[9px] font-mono text-zinc-500 uppercase">SLOT</div>
              <div id="payload-slot" class="text-xs font-mono font-bold text-crimson-400 mt-0.5">BODY</div>
            </div>
          </div>

          <!-- Carrusel Horizontal Deslizable de Payloads -->
          <div id="payload-chips-container" class="flex items-center gap-2 overflow-x-auto no-scrollbar py-0.5">
            <!-- Generado por JS -->
          </div>

          <!-- Botón Principal INJECT / RE-INJECT + Restore (↩) -->
          <div class="flex items-center gap-2.5 pt-0.5">
            <button
              id="btn-stage-inject"
              onclick="triggerStageInject()"
              class="flex-1 py-3.5 px-4 rounded-2xl bg-gradient-to-r from-crimson-600 to-crimson-500 hover:from-crimson-500 hover:to-crimson-400 active:scale-[0.99] text-white glow-red flex items-center justify-between transition cursor-pointer"
            >
              <div class="flex items-center gap-3">
                <svg class="w-5 h-5 fill-current" viewBox="0 0 24 24">
                  <path d="M13 2L3 14h7l-1 8 10-12h-7l1-8z"/>
                </svg>
                <div class="text-left">
                  <div id="inject-btn-label" class="text-sm font-black tracking-wider leading-none">INJECT</div>
                  <div id="inject-target-sub" class="text-[11px] font-mono opacity-90 mt-1">BODY → Free Fire</div>
                </div>
              </div>
              <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4">
                <path d="M7 17L17 7M7 7h10v10" stroke-linecap="round" stroke-linejoin="round"/>
              </svg>
            </button>

            <button
              onclick="triggerStageRestore()"
              title="Restaurar slot"
              class="w-14 h-[54px] rounded-2xl bg-obsidian-900 hover:bg-obsidian-800 border border-white/10 flex items-center justify-center text-zinc-300 hover:text-white active:scale-95 transition cursor-pointer"
            >
              <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
                <path d="M9 14L4 9l5-5" stroke-linecap="round" stroke-linejoin="round"/>
                <path d="M4 9h10.5a5.5 5.5 0 0 1 5.5 5.5v0a5.5 5.5 0 0 1-5.5 5.5H11" stroke-linecap="round"/>
              </svg>
            </button>
          </div>
        </div>
      </main>

      <!-- =====================================
           PESTAÑA 2: ARSENAL (PATCH STUDIO)
           ===================================== -->
      <main id="tab-arsenal" class="tab-view hidden flex-1 flex flex-col px-4 pt-4 space-y-5">
        <!-- Header Patch Studio -->
        <header class="flex items-center justify-between">
          <div class="flex items-center gap-3">
            <div class="w-11 h-11 rounded-2xl bg-crimson-500/15 border border-crimson-500/45 flex items-center justify-center text-crimson-500 glow-red-soft">
              <svg class="w-6 h-6" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4">
                <path d="M4 9c5-2 11-2 16 0" stroke-linecap="round"/>
                <path d="M6 13c4-1.5 8-1.5 12 0" stroke-linecap="round"/>
                <path d="M8 17c2.5-1 5.5-1 8 0" stroke-linecap="round"/>
              </svg>
            </div>
            <div>
              <h1 class="text-base font-black tracking-[0.16em] text-white leading-tight">PATCH STUDIO</h1>
              <p class="text-[11px] font-mono text-zinc-400">FREE FIRE MAX · MOD</p>
            </div>
          </div>
          <div class="flex items-center gap-2">
            <button onclick="showToast('Catálogo sincronizado')" class="w-9 h-9 rounded-full glass-card flex items-center justify-center text-crimson-400 text-xs cursor-pointer">●</button>
            <button onclick="showToast('Recargando módulos...')" class="w-9 h-9 rounded-full glass-card flex items-center justify-center text-zinc-300 text-xs cursor-pointer">↻</button>
            <button onclick="openSettings()" class="w-9 h-9 rounded-full glass-card flex items-center justify-center text-zinc-300 cursor-pointer">
              <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M4 6h16M4 12h16M4 18h16" stroke-linecap="round"/>
              </svg>
            </button>
          </div>
        </header>

        <!-- Tarjeta CONTROL DE PARCHES con Nodos Orbitales y Líneas Punteadas -->
        <div class="glass-card rounded-3xl p-4 relative overflow-hidden">
          <div class="flex items-center gap-2 text-xs font-black tracking-wider text-zinc-200 uppercase mb-2">
            <span class="w-2 h-2 rounded-full bg-crimson-500"></span>
            CONTROL DE PARCHES
          </div>

          <div class="relative h-[230px] flex items-center justify-center select-none">
            <!-- Líneas orbitales y punteadas SVG -->
            <svg class="absolute inset-0 w-full h-full pointer-events-none" viewBox="0 0 360 230" fill="none">
              <circle cx="180" cy="115" r="82" stroke="rgba(255,255,255,0.06)" stroke-dasharray="4 4"/>
              <line x1="180" y1="36" x2="180" y2="75" stroke="rgba(249,115,22,0.45)" stroke-dasharray="3 3"/>
              <line x1="255" y1="88" x2="210" y2="96" stroke="rgba(255,255,255,0.45)" stroke-dasharray="3 3"/>
              <line x1="105" y1="115" x2="152" y2="115" stroke="rgba(255,42,60,0.55)" stroke-dasharray="3 3"/>
              <line x1="180" y1="194" x2="180" y2="155" stroke="rgba(168,85,247,0.45)" stroke-dasharray="3 3"/>
            </svg>

            <!-- Personaje Táctico Central -->
            <svg class="h-48 w-36 relative z-10 overflow-visible" viewBox="0 0 120 200" fill="none">
              <ellipse cx="60" cy="186" rx="34" ry="7" fill="rgba(255,42,60,0.2)"/>
              <path d="M48 16L44 4L54 14M72 16L76 4L66 14" stroke="#ff2a3c" stroke-width="2.2" stroke-linecap="round"/>
              <circle cx="60" cy="28" r="13" fill="#171a24" stroke="#475569" stroke-width="2"/>
              <path d="M54 27h4M62 27h4" stroke="#ffffff" stroke-width="2" stroke-linecap="round"/>
              <path d="M40 46h40l6 46H34l6-46z" fill="#141720" stroke="#3f3f46" stroke-width="2"/>
              <path d="M38 48L22 92l8 4 10-34M82 48l16 44-8 4-10-34" fill="#141720" stroke="#3f3f46" stroke-width="2"/>
              <path d="M42 92l-4 82h14l8-56 8 56h14l-4-82" fill="#141720" stroke="#3f3f46" stroke-width="2"/>
              <!-- Marcador animado: se mueve/agranda según la opción (pecho, cuello, drag, balas mágicas) -->
              <rect id="arsenal-marker" x="48" y="56" width="24" height="22" rx="0" fill="#ff2a3c" fill-opacity="0.2" stroke="#ff2a3c" stroke-width="1.6" style="filter: drop-shadow(0 0 4px rgba(255,42,60,0.7))"/>
            </svg>

            <!-- 4 Nodos Orbitales Interactivos -->
            <button onclick="armOrbitalPatch('DRAG')" class="z-20 absolute top-2 left-1/2 -translate-x-1/2 px-3 py-1.5 rounded-full bg-obsidian-950/95 border border-orange-500/40 hover:border-orange-400 text-[11px] font-bold text-white flex items-center gap-1.5 shadow-lg cursor-pointer transition active:scale-95">
              <span class="w-4 h-4 rounded-full bg-orange-500/20 text-orange-400 flex items-center justify-center text-[9px]">↑</span>
              DRAG ›
            </button>

            <button onclick="armOrbitalPatch('CUELLO')" class="z-20 absolute top-14 right-2 px-3 py-1.5 rounded-full bg-obsidian-950/95 border border-white/30 hover:border-white text-[11px] font-bold text-white flex items-center gap-1.5 shadow-lg cursor-pointer transition active:scale-95">
              <span class="w-4 h-4 rounded-full bg-white/15 text-white flex items-center justify-center text-[9px]">⌖</span>
              CUELLO ›
            </button>

            <button onclick="armOrbitalPatch('PECHO')" class="z-20 absolute top-24 left-2 px-3 py-1.5 rounded-full bg-crimson-950/95 border border-crimson-500/60 hover:border-crimson-400 text-[11px] font-bold text-white flex items-center gap-1.5 shadow-lg glow-red-soft cursor-pointer transition active:scale-95">
              <span class="w-4 h-4 rounded-full bg-crimson-500/30 text-crimson-400 flex items-center justify-center text-[9px]">🛡</span>
              PECHO ›
            </button>

            <button onclick="armOrbitalPatch('BALAS MÁGICAS')" class="z-20 absolute bottom-2 left-1/2 -translate-x-1/2 px-3.5 py-1.5 rounded-full bg-obsidian-950/95 border border-purple-500/40 hover:border-purple-400 text-[11px] font-bold text-white flex items-center gap-1.5 shadow-lg cursor-pointer transition active:scale-95">
              <span class="w-4 h-4 rounded-full bg-purple-500/20 text-purple-400 flex items-center justify-center text-[9px]">✦</span>
              BALAS MÁGICAS ›
            </button>
          </div>

          <div class="flex items-center justify-between pt-2.5 border-t border-white/[0.06] text-[11px] font-mono">
            <span class="text-white font-bold flex items-center gap-1.5">
              <span>⛶</span> PARCHES
            </span>
            <span class="text-zinc-400 flex items-center gap-1.5">
              <span>((•))</span> ANTENA
            </span>
          </div>
        </div>

        <!-- Categorías de Parches (VISUALES 1 / NORMAL 4 / ANTENA 4) -->
        <div>
          <h2 class="text-sm font-black tracking-wider text-white uppercase">CATEGORÍAS DE PARCHES</h2>
          <p class="text-[11px] font-mono text-zinc-500 mt-0.5 mb-3">ELIGE UN TIPO DE MÓDULO</p>
          <div class="grid grid-cols-3 gap-2">
            <button onclick="setArsenalCategory('VISUALES')" id="cat-VISUALES" class="cat-btn p-3 rounded-2xl glass-card text-left flex items-center justify-between transition cursor-pointer">
              <span class="text-[10px] font-bold text-zinc-400">VISUALES</span>
              <span class="px-1.5 py-0.5 rounded-md bg-white/5 text-[10px] font-mono text-zinc-400">1</span>
            </button>
            <button onclick="setArsenalCategory('NORMAL')" id="cat-NORMAL" class="cat-btn p-3 rounded-2xl bg-white/10 border border-white/60 text-left flex items-center justify-between transition cursor-pointer glow-white-soft">
              <span class="text-[10px] font-bold text-white">NORMAL</span>
              <span class="px-1.5 py-0.5 rounded-md bg-white text-black text-[10px] font-mono font-bold">4</span>
            </button>
            <button onclick="setArsenalCategory('ANTENA')" id="cat-ANTENA" class="cat-btn p-3 rounded-2xl glass-card text-left flex items-center justify-between transition cursor-pointer">
              <span class="text-[10px] font-bold text-zinc-400">ANTENA</span>
              <span class="px-1.5 py-0.5 rounded-md bg-white/5 text-[10px] font-mono text-zinc-400">4</span>
            </button>
          </div>
        </div>

        <!-- Biblioteca de Parches -->
        <div>
          <h2 class="text-sm font-black tracking-wider text-white uppercase">BIBLIOTECA DE PARCHES</h2>
          <p class="text-[11px] font-mono text-zinc-500 mt-0.5 mb-3">SELECCIONAR · ACTIVAR · RESTAURAR</p>

          <div id="arsenal-patch-list" class="space-y-2.5">
            <!-- Renderizado dinámicamente -->
          </div>

          <p class="mt-4 text-[11px] font-mono text-zinc-500 leading-relaxed flex items-start gap-2">
            <span class="text-crimson-500 mt-0.5">🛡</span>
            Payload digests are checked before and after every write. A tampered package is rejected, never half-applied.
          </p>
        </div>
      </main>

      <!-- =====================================
           PESTAÑA 3: STATS (EXTERNAL INTEL)
           ===================================== -->
      <main id="tab-stats" class="tab-view hidden flex-1 flex flex-col px-4 pt-4 space-y-4">
        <!-- Header Stats -->
        <header class="flex items-center justify-between">
          <div>
            <div class="text-[10px] font-mono tracking-[0.2em] text-zinc-500">EXTERNAL INTEL</div>
            <h1 class="text-2xl font-black tracking-wider text-white">STATS</h1>
          </div>
          <div class="text-right">
            <div class="text-2xl font-black text-purple-400 leading-none">71</div>
            <div class="text-[9px] font-mono tracking-widest text-zinc-500 mt-1">LEVEL</div>
          </div>
        </header>

        <!-- Buscador Free Fire UID -->
        <div class="glass-card rounded-3xl p-4 space-y-3">
          <div class="flex items-center justify-between text-[10px] font-mono">
            <span class="text-zinc-400 tracking-wider">FREE FIRE UID</span>
            <button onclick="resetUidInput()" class="text-crimson-400 font-bold hover:underline cursor-pointer">REMOVE</button>
          </div>
          <div class="flex gap-2">
            <div class="flex-1 flex items-center bg-obsidian-950 border border-white/10 rounded-2xl px-3.5">
              <span class="text-zinc-500 font-mono mr-2">#</span>
              <input id="ff-uid-input" type="text" value="817837121" class="w-full bg-transparent py-3 font-mono font-bold text-white text-sm outline-none" />
            </div>
            <button onclick="loadPlayerStats()" class="px-5 rounded-2xl bg-white hover:bg-zinc-200 text-black font-black text-xs tracking-wider uppercase transition active:scale-95 cursor-pointer">
              LOAD
            </button>
          </div>
          <div class="flex items-center gap-2 text-[11px] font-mono text-crimson-400">
            <span>●</span> REMEMBERED · <span id="uid-remembered-label">817837121</span>
          </div>
        </div>

        <!-- Tarjeta Perfil @SoySinfo_ff -->
        <div class="glass-card rounded-3xl p-4 flex items-center justify-between">
          <div class="flex items-center gap-3.5">
            <div class="w-14 h-14 rounded-2xl bg-gradient-to-br from-zinc-700 to-zinc-900 border border-white/15 flex items-center justify-center text-2xl font-black text-white shadow-inner">
              S
            </div>
            <div>
              <h2 id="player-name" class="text-base font-black text-white">@SoySinfo_ff</h2>
              <p id="player-uid-sub" class="text-xs font-mono text-zinc-400">UID 817837121</p>
              <div class="flex items-center gap-2.5 mt-1 text-[11px] font-mono">
                <span class="text-zinc-300 font-bold">LV 71</span>
                <span class="text-crimson-400">♥ 8,998</span>
                <span class="px-1.5 py-0.5 rounded bg-white/10 text-[9px] text-zinc-300">US</span>
              </div>
            </div>
          </div>
          <div class="flex flex-col gap-2">
            <button onclick="copyUidText()" title="Copiar UID" class="w-8 h-8 rounded-full bg-white/5 hover:bg-white/10 flex items-center justify-center text-zinc-300 text-xs cursor-pointer">⧉</button>
            <button onclick="showToast('Perfil fijado en memoria')" class="w-8 h-8 rounded-full bg-white/5 hover:bg-white/10 flex items-center justify-center text-zinc-400 text-xs cursor-pointer">✕</button>
          </div>
        </div>

        <!-- Nivel / EXP / Likes -->
        <div class="grid grid-cols-3 gap-2">
          <div class="glass-card rounded-2xl p-3">
            <div class="text-[9px] font-mono text-zinc-500">★ NIVEL</div>
            <div class="text-lg font-black text-white mt-1">71</div>
          </div>
          <div class="glass-card rounded-2xl p-3">
            <div class="text-[9px] font-mono text-zinc-500">⚡ EXP</div>
            <div class="text-xs font-black text-white mt-1.5">3,116,838 <span class="text-[9px] font-normal text-zinc-500">EXP</span></div>
          </div>
          <div class="glass-card rounded-2xl p-3">
            <div class="text-[9px] font-mono text-crimson-400">♥ LIKES</div>
            <div class="text-lg font-black text-white mt-1">8,998</div>
          </div>
        </div>

        <!-- Battle Royale & Clash Squad -->
        <div class="grid grid-cols-2 gap-2.5">
          <div class="glass-card rounded-3xl p-4 text-center space-y-2">
            <div class="text-[10px] font-mono tracking-wider text-zinc-400">BATTLE ROYALE</div>
            <div class="w-11 h-11 mx-auto rounded-2xl bg-amber-700/25 border border-amber-600/40 flex items-center justify-center text-amber-500 font-black text-lg">I</div>
            <div class="text-xs font-black tracking-wider text-white">BRONZE I</div>
            <div class="pt-2 border-t border-white/[0.06] space-y-1 text-[10px] font-mono">
              <div class="flex justify-between"><span class="text-zinc-500">PUNTOS</span><span class="text-zinc-200">1,000 points</span></div>
              <div class="flex justify-between"><span class="text-zinc-500">RANGO</span><span class="text-zinc-200">Bronze I</span></div>
              <div class="flex justify-between"><span class="text-zinc-500">PICO</span><span class="text-zinc-200"># 1,000</span></div>
            </div>
          </div>

          <div class="glass-card rounded-3xl p-4 text-center space-y-2">
            <div class="text-[10px] font-mono tracking-wider text-zinc-400">CLASH SQUAD</div>
            <div class="w-11 h-11 mx-auto rounded-2xl bg-amber-700/25 border border-amber-600/40 flex items-center justify-center text-amber-500 font-black text-lg">I</div>
            <div class="text-xs font-black tracking-wider text-white">BRONZE I</div>
            <div class="pt-2 border-t border-white/[0.06] space-y-1 text-[10px] font-mono">
              <div class="flex justify-between"><span class="text-zinc-500">PUNTOS</span><span class="text-zinc-200">0 stars</span></div>
              <div class="flex justify-between"><span class="text-zinc-500">RANGO</span><span class="text-zinc-200">Bronze I</span></div>
              <div class="flex justify-between"><span class="text-zinc-500">PICO</span><span class="text-zinc-200">0 stars</span></div>
            </div>
          </div>
        </div>

        <!-- Tabla CUENTA -->
        <div class="glass-card rounded-3xl p-4">
          <div class="text-[11px] font-mono font-bold text-zinc-300 mb-3 flex items-center gap-2">
            <span class="text-purple-400">👤</span> CUENTA
          </div>
          <div class="divide-y divide-white/[0.05] text-[11px] font-mono">
            <div class="py-2 flex justify-between gap-2"><span class="text-zinc-500">Account created</span><span class="text-zinc-200 font-bold text-right">March 17, 2019, 19:44:00 UTC</span></div>
            <div class="py-2 flex justify-between gap-2"><span class="text-zinc-500">Last login</span><span class="text-zinc-200 font-bold text-right">April 12, 2022, 06:37:40 UTC</span></div>
            <div class="py-2 flex justify-between gap-2"><span class="text-zinc-500">Account age</span><span class="text-zinc-200 font-bold text-right">7 years, 8 months and 8 days</span></div>
            <div class="py-2 flex justify-between"><span class="text-zinc-500">Game version</span><span class="text-zinc-200 font-bold">Not provided</span></div>
            <div class="py-2 flex justify-between"><span class="text-zinc-500">Season</span><span class="text-zinc-200 font-bold">54</span></div>
            <div class="py-2 flex justify-between"><span class="text-zinc-500">Badges</span><span class="text-zinc-200 font-bold">0</span></div>
            <div class="py-2 flex justify-between"><span class="text-zinc-500">Prime</span><span class="text-zinc-200 font-bold">Level 1</span></div>
            <div class="py-2 flex justify-between"><span class="text-zinc-500">Elite Pass</span><span class="text-zinc-200 font-bold">No</span></div>
            <div class="py-2 flex justify-between"><span class="text-zinc-500">Emulator</span><span class="text-zinc-200 font-bold">No</span></div>
            <div class="py-2 flex justify-between"><span class="text-zinc-500">Account type</span><span class="text-zinc-200 font-bold">1</span></div>
          </div>
        </div>

        <!-- Tabla INDICADORES -->
        <div class="glass-card rounded-3xl p-4">
          <div class="text-[11px] font-mono font-bold text-zinc-300 mb-3 flex items-center gap-2">
            <span class="text-crimson-400">◈</span> INDICADORES
          </div>
          <div class="divide-y divide-white/[0.05] text-[11px] font-mono">
            <div class="py-2 flex justify-between"><span class="text-zinc-500">Clan</span><span class="text-zinc-200 font-bold">Not provided</span></div>
            <div class="py-2 flex justify-between"><span class="text-zinc-500">Clan ID</span><span class="text-zinc-200 font-bold">Not provided</span></div>
            <div class="py-2 flex justify-between"><span class="text-zinc-500">Clan badge</span><span class="text-zinc-200 font-bold">Not provided</span></div>
            <div class="py-2 flex justify-between"><span class="text-zinc-500">Championship team</span><span class="text-zinc-200 font-bold">Yazmin</span></div>
            <div class="py-2 flex justify-between"><span class="text-zinc-500">Team ID</span><span class="text-zinc-200 font-bold">200541822</span></div>
            <div class="py-2 flex justify-between"><span class="text-zinc-500">Team members</span><span class="text-zinc-200 font-bold">3</span></div>
          </div>
        </div>

        <!-- Conjunto Equipado (6 items) -->
        <div class="glass-card rounded-3xl p-4">
          <div class="flex items-center justify-between text-[11px] font-mono mb-3">
            <span class="font-bold text-zinc-300">👕 CONJUNTO EQUIPADO</span>
            <span class="text-purple-400 font-bold">6</span>
          </div>
          <div class="grid grid-cols-2 gap-2.5 text-xs">
            <div class="p-2.5 rounded-2xl glass-subcard flex items-center gap-2.5">
              <div class="w-9 h-9 rounded-xl bg-purple-500/15 text-purple-300 flex items-center justify-center font-bold">🎭</div>
              <div class="min-w-0">
                <div class="font-bold text-white truncate">Beach Bandana</div>
                <div class="text-[9px] font-mono text-purple-400">PELO · EPIC</div>
              </div>
            </div>
            <div class="p-2.5 rounded-2xl glass-subcard flex items-center gap-2.5">
              <div class="w-9 h-9 rounded-xl bg-zinc-500/15 text-zinc-300 flex items-center justify-center font-bold">🎨</div>
              <div class="min-w-0">
                <div class="font-bold text-white truncate">Facepaint pr...</div>
                <div class="text-[9px] font-mono text-zinc-400">ROSTRO · COMMON</div>
              </div>
            </div>
            <div class="p-2.5 rounded-2xl glass-subcard flex items-center gap-2.5">
              <div class="w-9 h-9 rounded-xl bg-amber-500/15 text-amber-300 flex items-center justify-center font-bold">🧥</div>
              <div class="min-w-0">
                <div class="font-bold text-white truncate">Arctic Blue</div>
                <div class="text-[9px] font-mono text-amber-400">MÁSCARA · LEGENDARY</div>
              </div>
            </div>
            <div class="p-2.5 rounded-2xl glass-subcard flex items-center gap-2.5">
              <div class="w-9 h-9 rounded-xl bg-white/10 text-white flex items-center justify-center font-bold">👕</div>
              <div class="min-w-0">
                <div class="font-bold text-white truncate">Chrono Top S...</div>
                <div class="text-[9px] font-mono text-zinc-300">TORSO · RARE</div>
              </div>
            </div>
            <div class="p-2.5 rounded-2xl glass-subcard flex items-center gap-2.5">
              <div class="w-9 h-9 rounded-xl bg-white/10 text-white flex items-center justify-center font-bold">👖</div>
              <div class="min-w-0">
                <div class="font-bold text-white truncate">Survivor Pants</div>
                <div class="text-[9px] font-mono text-zinc-300">PIERNAS · RARE</div>
              </div>
            </div>
            <div class="p-2.5 rounded-2xl glass-subcard flex items-center gap-2.5">
              <div class="w-9 h-9 rounded-xl bg-purple-500/15 text-purple-300 flex items-center justify-center font-bold">👟</div>
              <div class="min-w-0">
                <div class="font-bold text-white truncate">Dunk Master</div>
                <div class="text-[9px] font-mono text-purple-400">CALZADO · EPIC</div>
              </div>
            </div>
          </div>
        </div>

        <!-- Arsenal Completo (35 Armas) -->
        <div class="glass-card rounded-3xl p-4 space-y-3">
          <div class="flex items-center justify-between text-[11px] font-mono">
            <span class="font-bold text-zinc-300">⌖ ARSENAL</span>
            <span class="text-purple-400 font-bold">35 ARMAS</span>
          </div>
          <div id="stats-weapons-grid" class="space-y-3">
            <!-- Generado desde JS con las 35 armas exactas -->
          </div>
          <div class="pt-3 border-t border-white/[0.06] flex items-center justify-between text-[10px] font-mono text-zinc-500">
            <span>ACTUALIZADO 17:37 · RELAY PÚBLICO</span>
            <button onclick="loadPlayerStats()" class="text-white font-bold hover:underline cursor-pointer">ACTUALIZAR</button>
          </div>
        </div>
      </main>

      <!-- =====================================
           PESTAÑA 4: CORE (WRITE PATH)
           ===================================== -->
      <main id="tab-core" class="tab-view hidden flex-1 flex flex-col px-4 pt-4 space-y-4">
        <header class="flex items-center justify-between">
          <div>
            <div class="text-[10px] font-mono tracking-[0.2em] text-zinc-500">WRITE PATH</div>
            <h1 class="text-2xl font-black tracking-wider text-white">CORE</h1>
          </div>
          <span class="text-[11px] font-mono text-orange-400 font-bold">WORSE_QUERY CHAIN</span>
        </header>

        <p class="text-xs text-zinc-400 leading-relaxed">
          One file per slot. The engine backs up the original, writes the payload atomically and re-reads the digest before it reports success.
        </p>

        <!-- ACCESS Card -->
        <div class="glass-card rounded-3xl p-4 space-y-3">
          <div class="flex items-center justify-between">
            <span class="text-[10px] font-mono text-zinc-500">ACCESS</span>
            <span class="px-2.5 py-0.5 rounded-full bg-crimson-500/15 border border-crimson-500/40 text-crimson-400 text-[10px] font-mono font-bold">• OPEN</span>
          </div>
          <div class="flex items-center justify-between gap-2">
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 rounded-2xl bg-crimson-500/15 text-crimson-400 flex items-center justify-center">🔓</div>
              <div>
                <div class="text-sm font-bold text-white">App Group sandbox grant</div>
                <div class="text-[11px] font-mono text-zinc-500">iOS 27.2.0 · 24B119</div>
              </div>
            </div>
            <button onclick="appendCoreLog('access: App Group sandbox grant verified (OPEN)')" class="px-3.5 py-2 rounded-xl bg-crimson-500 hover:bg-crimson-400 text-white font-mono font-bold text-xs transition cursor-pointer">
              RUN
            </button>
          </div>
        </div>

        <!-- TARGET Card -->
        <div class="glass-card rounded-3xl p-4 space-y-2.5">
          <div class="flex items-center justify-between">
            <span class="text-[10px] font-mono text-zinc-500">TARGET</span>
            <span class="px-2.5 py-0.5 rounded-full bg-crimson-500/15 border border-crimson-500/40 text-crimson-400 text-[10px] font-mono font-bold">• FOUND</span>
          </div>
          <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-2xl bg-crimson-500/15 text-crimson-400 flex items-center justify-center">⌖</div>
            <div>
              <div class="text-sm font-bold text-white">Free Fire</div>
              <div class="text-[11px] font-mono text-zinc-400">com.dts.freefireth</div>
            </div>
          </div>
          <div class="p-2.5 rounded-xl bg-obsidian-950/90 border border-white/[0.05] text-[10px] font-mono text-zinc-400 break-all">
            /private/var/mobile/Containers/Data/Application/4244BEEC-F61C-4AE8-8BD1-0CD2E258AE6B
          </div>
        </div>

        <!-- LOADOUT Section -->
        <div class="space-y-2.5">
          <div class="flex items-center justify-between">
            <span class="text-xs font-black tracking-wider text-white">LOADOUT</span>
            <span id="core-live-count" class="text-[11px] font-mono text-zinc-400">0/2 LIVE</span>
          </div>

          <div class="glass-card rounded-2xl p-3.5 flex items-center justify-between">
            <div class="flex items-center gap-3">
              <div class="w-9 h-9 rounded-xl bg-crimson-500/15 text-crimson-400 flex items-center justify-center">🧍</div>
              <div>
                <div class="text-[9px] font-mono text-zinc-500">BODY</div>
                <div id="core-body-name" class="text-xs font-bold text-white">PECHO · NORMAL</div>
              </div>
            </div>
            <div class="flex items-center gap-2">
              <span id="core-body-badge" class="px-2.5 py-1 rounded-lg bg-crimson-500/15 text-[10px] font-mono text-crimson-400">• ARMED</span>
              <span class="w-7 h-7 rounded-lg bg-crimson-500 text-white flex items-center justify-center text-xs font-bold">↗</span>
            </div>
          </div>

          <div class="glass-card rounded-2xl p-3.5 flex items-center justify-between">
            <div class="flex items-center gap-3">
              <div class="w-9 h-9 rounded-xl bg-white/10 text-white flex items-center justify-center">⌖</div>
              <div>
                <div class="text-[9px] font-mono text-zinc-500">WEAPON</div>
                <div id="core-weapon-name" class="text-xs font-bold text-white">HOLOGRAMA ARMAS</div>
              </div>
            </div>
            <div class="flex items-center gap-2">
              <span id="core-weapon-badge" class="px-2.5 py-1 rounded-lg bg-white/10 text-[10px] font-mono text-white">• READY</span>
              <span class="w-7 h-7 rounded-lg bg-white text-black flex items-center justify-center text-xs font-bold">↗</span>
            </div>
          </div>

          <div class="flex gap-2">
            <button onclick="triggerCoreLoadoutInject()" class="flex-1 py-3.5 px-4 rounded-2xl bg-gradient-to-r from-crimson-600 to-crimson-500 hover:from-crimson-500 hover:to-crimson-400 text-white glow-red flex items-center justify-between transition cursor-pointer">
              <div class="flex items-center gap-2.5">
                <span>⚡</span>
                <div class="text-left">
                  <div class="text-xs font-black tracking-wider">INJECT LOADOUT</div>
                  <div class="text-[10px] font-mono opacity-85">2 slot → Free Fire</div>
                </div>
              </div>
              <span>↗</span>
            </button>
            <button onclick="triggerStageRestore()" class="w-14 rounded-2xl glass-card flex items-center justify-center text-zinc-300 cursor-pointer">↩</button>
          </div>
        </div>

        <!-- CONSOLE Logs -->
        <div class="space-y-2">
          <div class="flex items-center justify-between">
            <div class="flex items-center gap-2">
              <span class="text-xs font-black tracking-wider text-white">CONSOLE</span>
              <button onclick="runCoreDiagnose()" class="px-2 py-0.5 rounded-md bg-white/10 border border-white/25 text-[10px] font-mono text-white cursor-pointer">DIAGNOSE</button>
            </div>
            <span id="console-lines-count" class="text-[10px] font-mono text-zinc-500">16 LINES</span>
          </div>
          <div id="core-console-box" class="glass-card rounded-2xl p-3.5 h-44 overflow-y-auto font-mono text-[10px] space-y-1 text-zinc-300">
            <!-- Logs inyectados por JS -->
          </div>
        </div>

        <!-- JOURNAL -->
        <div class="space-y-2">
          <div class="flex items-center justify-between">
            <span class="text-xs font-black tracking-wider text-white">JOURNAL</span>
            <span id="journal-records-count" class="text-[10px] font-mono text-zinc-500">0 RECORDS</span>
          </div>
          <div class="glass-card rounded-2xl p-4 flex items-center gap-3 text-xs text-zinc-400">
            <span>🕒</span>
            <span>Every write lands here with its backup path, so a restore is one tap.</span>
          </div>
        </div>
      </main>

    </div>

    <!-- =====================================================================
         BARRA DE NAVEGACIÓN INFERIOR FLOTANTE (4 PESTAÑAS)
         ===================================================================== -->
    <nav id="bottom-nav" class="hidden fixed bottom-3 left-1/2 -translate-x-1/2 w-[calc(100%-28px)] max-w-[412px] z-30 bg-obsidian-900/95 backdrop-blur-xl border border-white/10 rounded-3xl p-1.5 shadow-2xl flex items-center justify-between">
      <button onclick="switchTab('stage')" id="nav-stage" class="nav-btn flex-1 py-2.5 px-3 rounded-2xl bg-gradient-to-r from-crimson-600 to-crimson-500 text-white font-extrabold text-[11px] tracking-wider flex items-center justify-center gap-2 glow-red-soft transition cursor-pointer">
        <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
          <path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/>
        </svg>
        <span class="nav-label">STAGE</span>
      </button>

      <button onclick="switchTab('arsenal')" id="nav-arsenal" class="nav-btn py-2.5 px-3.5 rounded-2xl text-zinc-400 hover:text-white font-extrabold text-[11px] tracking-wider flex items-center justify-center gap-2 transition cursor-pointer">
        <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
          <rect x="3" y="3" width="7" height="7" rx="1.5"/>
          <rect x="14" y="3" width="7" height="7" rx="1.5"/>
          <rect x="14" y="14" width="7" height="7" rx="1.5"/>
          <rect x="3" y="14" width="7" height="7" rx="1.5"/>
        </svg>
        <span class="nav-label hidden">ARSENAL</span>
      </button>

      <button onclick="switchTab('stats')" id="nav-stats" class="nav-btn py-2.5 px-3.5 rounded-2xl text-zinc-400 hover:text-white font-extrabold text-[11px] tracking-wider flex items-center justify-center gap-2 transition cursor-pointer">
        <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
          <line x1="18" y1="20" x2="18" y2="10"/>
          <line x1="12" y1="20" x2="12" y2="4"/>
          <line x1="6" y1="20" x2="6" y2="14"/>
        </svg>
        <span class="nav-label hidden">STATS</span>
      </button>

      <button onclick="switchTab('core')" id="nav-core" class="nav-btn py-2.5 px-3.5 rounded-2xl text-zinc-400 hover:text-white font-extrabold text-[11px] tracking-wider flex items-center justify-center gap-2 transition cursor-pointer">
        <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
          <polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/>
        </svg>
        <span class="nav-label hidden">CORE</span>
      </button>
    </nav>

    <!-- =====================================================================
         MODAL COMPLETO DE SETTINGS (SYSTEM / SETTINGS)
         ===================================================================== -->
    <div id="settings-modal" class="hidden fixed inset-0 z-40 bg-black/85 backdrop-blur-md flex justify-center overflow-y-auto p-3">
      <div class="w-full max-w-[420px] bg-obsidian-900 border border-white/10 rounded-3xl p-4 my-auto space-y-4 shadow-2xl">
        <!-- Header Modal -->
        <div class="flex items-center justify-between">
          <div>
            <div class="text-[10px] font-mono tracking-widest text-zinc-500">SYSTEM</div>
            <h2 class="text-xl font-black tracking-wider text-white">SETTINGS</h2>
          </div>
          <button onclick="closeSettings()" class="w-10 h-10 rounded-full bg-white/5 hover:bg-white/10 flex items-center justify-center text-zinc-300 cursor-pointer">✕</button>
        </div>

        <!-- 1. LICENCE -->
        <div class="glass-card rounded-3xl p-4 space-y-3">
          <div class="flex items-center justify-between">
            <span class="text-[10px] font-mono text-zinc-500">LICENCE</span>
            <span class="px-2.5 py-0.5 rounded-full bg-crimson-500/15 border border-crimson-500/40 text-crimson-400 text-[10px] font-mono font-bold">• ACTIVE</span>
          </div>

          <div class="flex items-center justify-between bg-obsidian-950/90 border border-white/[0.06] rounded-2xl px-3.5 py-2.5">
            <div class="flex items-center gap-2.5">
              <span class="text-crimson-400">🔑</span>
              <span id="settings-licence-display" class="text-xs font-mono font-bold text-white">EXT-••••••••-FFB832</span>
            </div>
            <button onclick="toggleShowLicence()" id="btn-show-licence" class="text-[11px] font-mono text-zinc-400 hover:text-white cursor-pointer">show</button>
          </div>

          <div class="grid grid-cols-2 gap-2">
            <button onclick="showToast('Licencia sincronizada · GLOBAL')" class="py-2.5 rounded-xl bg-crimson-500/15 border border-crimson-500/40 text-crimson-400 font-mono font-bold text-xs flex items-center justify-center gap-1.5 cursor-pointer">
              ↻ refresh
            </button>
            <button onclick="lockBackToKeyGate()" class="py-2.5 rounded-xl bg-rose-950/70 border border-rose-500/35 text-rose-400 font-mono font-bold text-xs flex items-center justify-center gap-1.5 cursor-pointer">
              🗑 remove
            </button>
          </div>

          <div class="divide-y divide-white/[0.05] text-[11px] font-mono pt-1">
            <div class="py-1.5 flex justify-between"><span class="text-zinc-500">PLAN</span><span class="text-white font-bold">GLOBAL</span></div>
            <div class="py-1.5 flex justify-between"><span class="text-zinc-500">EXPIRES</span><span class="text-white font-bold">2026-12-09</span></div>
            <div class="py-1.5 flex justify-between"><span class="text-zinc-500">DEVICE</span><span class="text-white font-bold">13215FED</span></div>
            <div class="py-1.5 flex justify-between"><span class="text-zinc-500">API</span><span class="text-crimson-400 font-bold">ONLINE</span></div>
          </div>
        </div>

        <!-- 2. SECURITY -->
        <div class="glass-card rounded-3xl p-4 space-y-3">
          <div class="flex items-center justify-between">
            <span class="text-[10px] font-mono text-zinc-500">SECURITY</span>
            <span class="px-2.5 py-0.5 rounded-full bg-white/10 border border-white/25 text-white text-[10px] font-mono font-bold">• READY</span>
          </div>
          <p class="text-[11px] text-zinc-400 leading-relaxed">
            App Attest proves this build is Apple-signed and bound to this device. The key lives in the Secure Enclave; the server keeps only the public half and a counter.
          </p>
          <div class="grid grid-cols-2 gap-2">
            <button onclick="showToast('✓ App Attest verificado en Secure Enclave')" class="py-2.5 rounded-xl bg-white/10 border border-white/25 text-white font-mono font-bold text-xs cursor-pointer">
              ✓ attest
            </button>
            <button onclick="showToast('Mostrando registros de attestation')" class="py-2.5 rounded-xl glass-subcard text-zinc-300 font-mono font-bold text-xs cursor-pointer">
              ⏱ logs
            </button>
          </div>
        </div>

        <!-- 3. VOICE -->
        <div class="glass-card rounded-3xl p-4 space-y-3">
          <div class="flex items-center justify-between">
            <span class="text-[10px] font-mono text-zinc-500">VOICE</span>
            <span id="voice-status-badge" class="px-2.5 py-0.5 rounded-full bg-crimson-500/15 text-crimson-400 text-[10px] font-mono font-bold">• ACTIVATED</span>
          </div>
          <div class="flex items-center justify-between">
            <div class="flex items-center gap-3">
              <div class="w-9 h-9 rounded-xl bg-purple-500/15 text-purple-400 flex items-center justify-center">🔊</div>
              <div>
                <div class="text-xs font-bold text-white">Activated voices</div>
                <div class="text-[10px] font-mono text-zinc-500">patchActivated · patchDeactiv...</div>
              </div>
            </div>
            <button onclick="toggleVoiceSwitch()" id="voice-switch" class="w-12 h-7 rounded-full bg-purple-500 p-1 transition flex items-center cursor-pointer">
              <span id="voice-knob" class="w-5 h-5 rounded-full bg-white transition-transform translate-x-5"></span>
            </button>
          </div>
          <p class="text-[10px] text-zinc-500 leading-relaxed">
            Plays the sealed PatchActivated and PatchDeactivated voice lines on commit and restore. On-device only.
          </p>
          <div class="grid grid-cols-2 gap-2">
            <button onclick="playVoiceFeedback('Opción activada')" class="py-2 rounded-xl bg-purple-500/15 border border-purple-500/35 text-purple-300 font-mono text-xs font-bold cursor-pointer">
              ▶ activated
            </button>
            <button onclick="playVoiceFeedback('Opción desactivada')" class="py-2 rounded-xl glass-subcard text-zinc-300 font-mono text-xs font-bold cursor-pointer">
              ▶ deactivated
            </button>
          </div>
        </div>

        <!-- 4. FEED (9 ON DISK) -->
        <div class="glass-card rounded-3xl p-4 space-y-3">
          <div class="flex items-center justify-between">
            <span class="text-[10px] font-mono text-zinc-500">FEED</span>
            <span class="px-2.5 py-0.5 rounded-full bg-white/10 border border-white/25 text-white text-[10px] font-mono font-bold">• 9 ON DISK</span>
          </div>
          <div class="divide-y divide-white/[0.05] text-[11px] font-mono">
            <div class="py-1.5 flex justify-between"><span class="text-zinc-500">SIGNED</span><span class="text-white font-bold">9 packages</span></div>
            <div class="py-1.5 flex justify-between"><span class="text-zinc-500">PROGRESS</span><span class="text-white font-bold">9 packages</span></div>
            <div class="py-1.5 flex justify-between"><span class="text-zinc-500">KEY</span><span class="text-zinc-300 font-bold">D30/m+qA8L9Ykf...</span></div>
            <div class="py-1.5 flex justify-between"><span class="text-zinc-500">REMOTE</span><span class="text-crimson-400 font-bold">enabled</span></div>
          </div>
          <div class="grid grid-cols-2 gap-2">
            <button onclick="showToast('9 paquetes verificados en disco')" class="py-2.5 rounded-xl bg-white/10 hover:bg-white/15 text-white font-mono text-xs font-bold cursor-pointer">↻ sync</button>
            <button onclick="showToast('Caché temporal purgada')" class="py-2.5 rounded-xl bg-rose-950/60 border border-rose-500/35 text-rose-400 font-mono text-xs font-bold cursor-pointer">🗑 purge</button>
          </div>
          <div class="space-y-1 text-[10px] font-mono text-zinc-400 bg-obsidian-950/90 p-3 rounded-2xl">
            <div class="flex justify-between"><span>ANTENA-BALAS-MAGICAS</span><span class="text-zinc-500">362B7107D4CC · 47 KB</span></div>
            <div class="flex justify-between"><span>NORMAL-BALAS-MAGICAS</span><span class="text-zinc-500">BF866EE6D66A · 47 KB</span></div>
            <div class="flex justify-between"><span>ANTENA-CUELLO</span><span class="text-zinc-500">7CDA0DD4EC6C · 47 KB</span></div>
            <div class="flex justify-between"><span>NORMAL-CUELLO</span><span class="text-zinc-500">E7A6227BA623 · 47 KB</span></div>
            <div class="flex justify-between"><span>ANTENA-DRAG</span><span class="text-zinc-500">773E2B531437 · 47 KB</span></div>
            <div class="flex justify-between"><span>NORMAL-DRAG</span><span class="text-zinc-500">3DFC899C56C9 · 47 KB</span></div>
            <div class="flex justify-between"><span>ANTENA-PECHO</span><span class="text-zinc-500">F6AD4BDFBBE7 · 47 KB</span></div>
            <div class="flex justify-between"><span>NORMAL-PECHO</span><span class="text-crimson-400">21E47B87B84E · 47 KB</span></div>
            <div class="flex justify-between"><span>HOLOGRAMA-ARMAS</span><span class="text-white">FF3A3951A09C · 1.5 MB</span></div>
          </div>
        </div>

        <!-- 5. REMOTE -->
        <div class="glass-card rounded-3xl p-4 space-y-2">
          <div class="flex items-center justify-between text-[10px] font-mono">
            <span class="text-zinc-500">REMOTE</span>
            <button onclick="showToast('Estado remoto actualizado')" class="text-white font-bold cursor-pointer">refresh</button>
          </div>
          <div class="divide-y divide-white/[0.05] text-[11px] font-mono">
            <div class="py-1.5 flex justify-between"><span class="text-zinc-500">MAINTENANCE</span><span class="text-white font-bold">off</span></div>
            <div class="py-1.5 flex justify-between"><span class="text-zinc-500">MIN BUILD</span><span class="text-white font-bold">1.0</span></div>
            <div class="py-1.5 flex justify-between"><span class="text-zinc-500">ATTEST GATE</span><span class="text-white font-bold">optional</span></div>
            <div class="py-1.5 flex justify-between"><span class="text-zinc-500">INJECT DATE</span><span class="text-crimson-400 font-bold">open</span></div>
          </div>
        </div>

        <!-- 6. LOG (23 lines) -->
        <div class="glass-card rounded-3xl p-4 space-y-3">
          <div class="flex items-center justify-between text-[10px] font-mono">
            <span class="text-zinc-500">LOG</span>
            <span class="text-zinc-400">23 lines</span>
          </div>
          <div id="settings-log-box" class="bg-obsidian-950/90 border border-white/[0.05] rounded-2xl p-3 h-36 overflow-y-auto font-mono text-[10px] space-y-1 text-zinc-400">
            <div>17:37:18  core: 9 payloads · 4 normal · 4 antena · 1 visual</div>
            <div>17:37:18  core: 2 slot(s) — BODY, WEAPON</div>
            <div>17:37:18  engine: bookmark link</div>
            <div>17:37:18  access: worse_query · App Group sandbox grant</div>
            <div>17:37:18  access: sandbox open</div>
            <div>17:37:24  probe: com.dts.freefireth — /private/var/mobile/...</div>
            <div>17:37:24  verify: 0/2 slots live</div>
            <div>17:37:24  security: device 13215FED</div>
            <div>17:37:24  session: offline grace</div>
          </div>
          <div class="grid grid-cols-2 gap-2">
            <button onclick="showToast('Logs subidos al relay')" class="py-2.5 rounded-xl bg-white/10 border border-white/25 text-white font-mono text-xs font-bold cursor-pointer">↑ upload</button>
            <button onclick="document.getElementById('settings-log-box').innerHTML=''; showToast('Logs limpiados')" class="py-2.5 rounded-xl glass-subcard text-zinc-300 font-mono text-xs font-bold cursor-pointer">🗑 clear</button>
          </div>
        </div>
      </div>
    </div>

    <!-- TOAST FLOTANTE DE NOTIFICACIONES (ESTILO VIDEO) -->
    <div id="toast-banner" class="fixed top-4 left-1/2 -translate-x-1/2 z-50 pointer-events-none opacity-0 -translate-y-2 transition-all duration-300">
      <div class="px-4 py-2.5 rounded-2xl bg-obsidian-900/95 border border-crimson-500/50 text-white text-xs font-mono font-bold shadow-2xl flex items-center gap-2 glow-red-soft">
        <span id="toast-icon" class="w-4 h-4 rounded-full bg-crimson-500 text-white flex items-center justify-center text-[10px]">✓</span>
        <span id="toast-text">Listo</span>
      </div>
    </div>

  </div>

  <script>
    // =========================================================================
    // AUDIOS PERSONALIZADOS (incrustados en base64, el HTML sigue siendo un solo archivo)
    // =========================================================================
    const SOUNDS = {};
    Object.values(SOUNDS).forEach(a => { a.preload = 'auto'; });

    function playSound(name) {
      const a = SOUNDS[name];
      if (!a) return Promise.resolve();
      Object.values(SOUNDS).forEach(o => { if (o !== a) { o.pause(); } });
      a.currentTime = 0;
      const p = a.play();
      return p && p.catch ? p : Promise.resolve();
    }

    // Sonido de arranque: suena al completarse la barra de Apple.
    // Si el navegador bloquea el autoplay, se reproduce en el primer toque/clic.
    function playBootSound() {
      playSound('boot').catch(() => {
        const unlock = () => {
          ['pointerdown', 'keydown', 'touchstart'].forEach(ev => window.removeEventListener(ev, unlock));
          playSound('boot').catch(() => {});
        };
        ['pointerdown', 'keydown', 'touchstart'].forEach(ev => window.addEventListener(ev, unlock, { once: true }));
      });
    }

    // =========================================================================
    // 0. SECUENCIA DE ARRANQUE APPLE BOOT SCREEN -> KEY GATE
    // =========================================================================
    function startAppleBootSequence() {
      const bar = document.getElementById('apple-boot-bar');
      const bootScreen = document.getElementById('apple-boot-screen');
      const keyGate = document.getElementById('key-gate-screen');

      let progress = 0;
      const interval = setInterval(() => {
        progress += Math.random() * 9 + 4;
        if (progress >= 100) {
          progress = 100;
          bar.style.width = '100%';
          clearInterval(interval);
          playBootSound();
          setTimeout(() => {
            bootScreen.classList.add('boot-fade-out');
            setTimeout(() => {
              bootScreen.classList.add('hidden');
              keyGate.classList.remove('hidden');
            }, 420);
          }, 320);
        } else {
          bar.style.width = progress + '%';
        }
      }, 95);
    }

    // =========================================================================
    // 1. KEY GATE LOGIC — la key SIEMPRE se valida contra el bot de Telegram
    // a traves del puente nativo (Swift llama a KeyVerifier/KeyGateStore, que
    // habla con /api/app/verify). Este archivo nunca decide si una key es
    // valida; solo pide la verificacion y pinta la respuesta.
    // =========================================================================
    let currentActiveKey = 'EXT-••••••••-FFB832';
    let showFullKey = false;
    let keyCheckInFlight = false;

    function setKeyChecking(isChecking) {
      keyCheckInFlight = isChecking;
      const btn = document.getElementById('key-unlock-btn');
      if (!btn) return;
      btn.disabled = isChecking;
      btn.classList.toggle('opacity-60', isChecking);
      btn.querySelector('[data-btn-label]').textContent = isChecking ? 'VERIFICANDO…' : 'DESBLOQUEAR PANEL';
    }

    function validateKeyInput() {
      if (keyCheckInFlight) return;
      const raw = (document.getElementById('key-input').value || '').trim().toUpperCase();
      const feedback = document.getElementById('key-feedback');

      if (!raw) {
        feedback.textContent = '⚠ Ingresa una key para continuar.';
        feedback.className = 'text-xs font-mono px-3 py-2 rounded-xl border border-amber-500/40 bg-amber-500/10 text-amber-300 block';
        return;
      }

      feedback.classList.add('hidden');
      setKeyChecking(true);

      if (window.webkit && window.webkit.messageHandlers && window.webkit.messageHandlers.keyGate) {
        window.webkit.messageHandlers.keyGate.postMessage({ action: 'verify', key: raw });
      } else {
        // Sin puente nativo (p.ej. previsualizando el HTML suelto en un navegador)
        // no hay forma de hablar con el bot real: se avisa en vez de fingir un OK.
        setKeyChecking(false);
        feedback.textContent = '✕ Puente nativo no disponible; no se puede verificar.';
        feedback.className = 'text-xs font-mono px-3 py-2 rounded-xl border border-rose-500/50 bg-rose-500/15 text-rose-300 block';
      }
    }

    // Llamado desde Swift (KeyGateStore) con el resultado real del bot.
    window.onKeyResult = function(ok, message, maskedKey) {
      setKeyChecking(false);
      const feedback = document.getElementById('key-feedback');
      if (ok) {
        if (maskedKey) currentActiveKey = maskedKey;
        updateLicenceDisplay();
        feedback.textContent = '✓ Key verificada por el servidor.';
        feedback.className = 'text-xs font-mono px-3 py-2 rounded-xl border border-crimson-500/50 bg-crimson-500/15 text-crimson-300 block';
        // La transicion a la pantalla "versiones soportadas" la maneja la app
        // nativa en cuanto detecta el desbloqueo; aqui no mostramos main-panel.
      } else {
        feedback.textContent = '✕ ' + (message || 'Key invalida.');
        feedback.className = 'text-xs font-mono px-3 py-2 rounded-xl border border-rose-500/50 bg-rose-500/15 text-rose-300 block';
      }
    };

    // Revela el panel principal (pestañas + nav inferior) por encima de la
    // interfaz original de la app. No vuelve a tocar la key gate.
    window.unlockMainInterface = function(maskedKey) {
      if (maskedKey) { currentActiveKey = maskedKey; updateLicenceDisplay(); }
      document.getElementById('apple-boot-screen').classList.add('hidden');
      document.getElementById('key-gate-screen').classList.add('hidden');
      document.getElementById('main-panel').classList.remove('hidden');
      document.getElementById('bottom-nav').classList.remove('hidden');
      resizeCharacterCanvas();
    };

    // Boton "remove" de ajustes: pide a Swift que borre la key guardada
    // (KeyGateStore.reset) y vuelva a mostrar la key gate real.
    function lockBackToKeyGate() {
      closeSettings();
      if (window.webkit && window.webkit.messageHandlers && window.webkit.messageHandlers.keyGate) {
        window.webkit.messageHandlers.keyGate.postMessage({ action: 'logout' });
      }
    }

    // =========================================================================
    // 2. DATOS DEL PANEL (PAYLOADS, PARCHES, 35 ARMAS Y LOGS)
    // =========================================================================
    const PAYLOADS = [
      { id: 'balas-magicas', chip: 'BALAS MAGICAS...', title: 'BALAS MAGICAS', slot: 'BODY', size: '46 KB', digest: 'BF866EE6', injected: false },
      { id: 'cuello-antena', chip: 'CUELLO - ANTE...', title: 'CUELLO · ANTENA', slot: 'BODY', size: '47 KB', digest: '7CDA0DD4', injected: false },
      { id: 'cuello-normal', chip: 'CUELLO - NORM...', title: 'CUELLO · NORMAL', slot: 'BODY', size: '47 KB', digest: 'E7A6227B', injected: false },
      { id: 'drag-antena', chip: 'DRAG - ANTENA', title: 'DRAG · ANTENA', slot: 'BODY', size: '47 KB', digest: '773E2B53', injected: false },
      { id: 'drag-normal', chip: 'DRAG - NORMAL', title: 'DRAG · NORMAL', slot: 'BODY', size: '47 KB', digest: '3DFC899C', injected: false },
      { id: 'pecho-antena', chip: 'PECHO - ANTENA', title: 'PECHO · ANTENA', slot: 'BODY', size: '46 KB', digest: 'E776A11A', injected: false },
      { id: 'pecho-normal', chip: 'PECHO - NORMAL', title: 'PECHO · NORMAL', slot: 'BODY', size: '46 KB', digest: '501CFB64', injected: false },
      { id: 'holograma-armas', chip: 'HOLOGRAMA A...', title: 'HOLOGRAMA ARMAS', slot: 'WEAPON', size: '1.5 MB', digest: 'FF3A3951', injected: false },
    ];

    let activeSlot = 'BODY';
    let hologramOn = false;   // false = AK-47 blanco · true = AK-47 rojo (holograma)
    let selectedBodyPayload = PAYLOADS[6];   // PECHO - NORMAL
    let selectedWeaponPayload = PAYLOADS[7]; // HOLOGRAMA ARMAS
    let currentArsenalCat = 'NORMAL';

    const ARSENAL_LIBRARY = {
      VISUALES: [
        { key: 'holograma', name: 'HOLOGRAMA ARMAS', type: 'VISUAL', size: '1.5 MB', active: true, injected: false, color: 'text-white', icon: '⌖' }
      ],
      NORMAL: [
        { key: 'balas', name: 'BALAS MAGICAS', type: 'NORMAL', size: '46 KB', active: false, injected: false, color: 'text-purple-400', icon: '✦' },
        { key: 'cuello', name: 'CUELLO', type: 'NORMAL', size: '46 KB', active: false, injected: false, color: 'text-white', icon: '⌖' },
        { key: 'drag', name: 'DRAG', type: 'NORMAL', size: '46 KB', active: false, injected: false, color: 'text-orange-400', icon: '↑' },
        { key: 'pecho', name: 'PECHO', type: 'NORMAL', size: '46 KB', active: true, injected: false, color: 'text-crimson-400', icon: '🛡' },
      ],
      ANTENA: [
        { key: 'balas-a', name: 'BALAS MAGICAS', type: 'ANTENA', size: '47 KB', active: false, injected: false, color: 'text-purple-400', icon: '✦' },
        { key: 'cuello-a', name: 'CUELLO', type: 'ANTENA', size: '47 KB', active: false, injected: false, color: 'text-white', icon: '⌖' },
        { key: 'drag-a', name: 'DRAG', type: 'ANTENA', size: '47 KB', active: false, injected: false, color: 'text-orange-400', icon: '↑' },
        { key: 'pecho-a', name: 'PECHO', type: 'ANTENA', size: '47 KB', active: true, injected: false, color: 'text-crimson-400', icon: '🛡' },
      ]
    };

    const WEAPONS_35 = [
      {
        category: 'FUSIL DE ASALTO',
        items: [
          { name: 'M4A1', s1: 56, s2: 57, s3: 65 },
          { name: 'AK47', s1: 68, s2: 57, s3: 65 },
          { name: 'SCAR', s1: 55, s2: 56, s3: 70 },
          { name: 'AUG', s1: 49, s2: 60, s3: 62 },
          { name: 'FAMAS', s1: 54, s2: 55, s3: 68 },
          { name: 'XM8', s1: 52, s2: 55, s3: 58 },
          { name: 'AN94', s1: 55, s2: 48, s3: 66 },
          { name: 'PARAFAL', s1: 60, s2: 55, s3: 68 },
          { name: 'GROZA', s1: 55, s2: 63, s3: 55 },
        ]
      },
      {
        category: 'FUSIL DE TIRADOR',
        items: [
          { name: 'M14', s1: 66, s2: 39, s3: 85 },
          { name: 'SKS', s1: 65, s2: 34, s3: 82 },
          { name: 'WOODPECKER', s1: 72, s2: 40, s3: 78 },
          { name: 'SVD', s1: 80, s2: 45, s3: 80 },
        ]
      },
      {
        category: 'SUBFUSIL',
        items: [
          { name: 'MP40', s1: 46, s2: 83, s3: 25 },
          { name: 'UMP', s1: 48, s2: 75, s3: 48 },
          { name: 'MP5', s1: 45, s2: 79, s3: 38 },
          { name: 'VECTOR', s1: 40, s2: 92, s3: 20 },
          { name: 'P90', s1: 46, s2: 80, s3: 42 },
          { name: 'THOMPSON', s1: 50, s2: 71, s3: 45 },
          { name: 'MAC10', s1: 46, s2: 80, s3: 28 },
        ]
      },
      {
        category: 'ESCOPETA',
        items: [
          { name: 'M1014', s1: 94, s2: 46, s3: 20 },
          { name: 'M1887', s1: 100, s2: 52, s3: 22 },
          { name: 'SPAS12', s1: 96, s2: 43, s3: 24 },
        ]
      },
      {
        category: 'RIFLE DE FRANCOTIRADOR',
        items: [
          { name: 'KAR98K', s1: 90, s2: 26, s3: 90 },
          { name: 'AWM', s1: 100, s2: 24, s3: 95 },
          { name: 'M82B', s1: 240, s2: 20, s3: 98 },
        ]
      },
      {
        category: 'AMETRALLADORA',
        items: [
          { name: 'M60', s1: 55, s2: 48, s3: 70 },
          { name: 'M249', s1: 50, s2: 50, s3: 65 },
        ]
      },
      {
        category: 'PISTOLA',
        items: [
          { name: 'DEAGLE', s1: 78, s2: 22, s3: 55 },
          { name: 'USP', s1: 48, s2: 26, s3: 45 },
          { name: 'G18', s1: 34, s2: 60, s3: 35 },
        ]
      },
      {
        category: 'LANZADOR',
        items: [
          { name: 'MGL140', s1: 150, s2: 30, s3: 40 },
          { name: 'RPG7', s1: 300, s2: 15, s3: 60 },
          { name: 'FLAMETHROWER', s1: 30, s2: 90, s3: 15 },
          { name: 'PLASMA', s1: 50, s2: 55, s3: 45 },
        ]
      }
    ];

    const CONSOLE_LOGS = [
      '17:37:18  core: 9 payloads · 4 normal · 4 antena · 1 visual',
      '17:37:18  core: 2 slot(s) — BODY, WEAPON',
      '17:37:18  engine: bookmark link',
      '17:37:18  access: worse_query · App Group sandbox grant',
      '17:37:18  access: sandbox open',
      '17:37:24  probe: com.dts.freefireth — /private/var/mobile/Containers/Data/Application/4244BEEC',
      '17:37:24  verify: 0/2 slots live',
      '17:37:24  container: LaunchServices 27.2c · 1140 container(s)',
      '17:37:26  target: /private/var/mobile/Containers/Data/Application/4244BEEC',
      '17:37:26  verify: 0/2 slots live',
      '17:38:09  inject: HOLOGRAMA ARMAS → WEAPON',
      '17:38:09  ok: HOLOGRAMA ARMAS wrote 1 file(s)',
      '17:38:16  restore: HOLOGRAMA ARMAS @ 17:38:16',
      '17:38:16  ok: original files back in place'
    ];

    // =========================================================================
    // 3. NAVEGACIÓN INFERIOR CON COLORES EXACTOS POR PESTAÑA
    // =========================================================================
    function switchTab(tabId) {
      document.querySelectorAll('.tab-view').forEach(el => el.classList.add('hidden'));
      document.getElementById(`tab-${tabId}`).classList.remove('hidden');

      document.querySelectorAll('.nav-btn').forEach(btn => {
        btn.className = 'nav-btn py-2.5 px-3.5 rounded-2xl text-zinc-400 hover:text-white font-extrabold text-[11px] tracking-wider flex items-center justify-center gap-2 transition cursor-pointer';
        const lbl = btn.querySelector('.nav-label');
        if (lbl) lbl.classList.add('hidden');
      });

      const activeStyles = {
        stage: 'bg-gradient-to-r from-crimson-600 to-crimson-500 text-white glow-red-soft',
        arsenal: 'bg-white text-black glow-white-soft',
        stats: 'bg-gradient-to-r from-violet-600 to-purple-500 text-white glow-purple-soft',
        core: 'bg-gradient-to-r from-orange-600 to-amber-500 text-white glow-orange-soft'
      };

      const activeBtn = document.getElementById(`nav-${tabId}`);
      activeBtn.className = `nav-btn flex-1 py-2.5 px-3 rounded-2xl ${activeStyles[tabId]} font-extrabold text-[11px] tracking-wider flex items-center justify-center gap-2 transition cursor-pointer`;
      const activeLbl = activeBtn.querySelector('.nav-label');
      if (activeLbl) activeLbl.classList.remove('hidden');

      if (tabId === 'stage') resizeCharacterCanvas();
      window.scrollTo({ top: 0, behavior: 'smooth' });
    }

    // =========================================================================
    // 4. LÓGICA DE STAGE (ROJO PARA BODY, BLANCO PARA WEAPON)
    // =========================================================================
    function selectStageSlot(slot) {
      activeSlot = slot;
      const isBody = slot === 'BODY';
      const current = isBody ? selectedBodyPayload : selectedWeaponPayload;

      const floatBody = document.getElementById('float-btn-body');
      const floatWeapon = document.getElementById('float-btn-weapon');
      const cardBody = document.getElementById('card-slot-body');
      const cardWeapon = document.getElementById('card-slot-weapon');
      const injectBtn = document.getElementById('btn-stage-inject');
      const armedBadge = document.getElementById('armed-badge');

      if (isBody) {
        floatBody.className = 'w-[144px] p-2.5 rounded-2xl bg-gradient-to-r from-crimson-600 to-crimson-500 text-white border border-crimson-400/50 glow-red flex items-center gap-2.5 text-left transition-all cursor-pointer';
        floatWeapon.className = 'w-[144px] p-2.5 rounded-2xl glass-card hover:border-white/30 text-zinc-200 flex items-center gap-2.5 text-left transition-all cursor-pointer';

        cardBody.className = 'p-3 rounded-2xl bg-gradient-to-r from-crimson-600 to-crimson-500 text-white border border-crimson-400/50 glow-red-soft flex items-center justify-between text-left transition cursor-pointer';
        cardWeapon.className = 'p-3 rounded-2xl bg-obsidian-900/90 border border-white/10 text-zinc-300 flex items-center justify-between text-left transition cursor-pointer';

        injectBtn.className = 'flex-1 py-3.5 px-4 rounded-2xl bg-gradient-to-r from-crimson-600 to-crimson-500 hover:from-crimson-500 hover:to-crimson-400 active:scale-[0.99] text-white glow-red flex items-center justify-between transition cursor-pointer';
        armedBadge.className = 'px-3 py-1.5 rounded-xl bg-crimson-500/15 border border-crimson-500/40 text-crimson-400 text-[11px] font-mono font-bold tracking-wider';
        document.getElementById('payload-slot').className = 'text-xs font-mono font-bold text-crimson-400 mt-0.5';
        document.getElementById('stage-aura').className = 'absolute left-1/3 top-1/2 -translate-x-1/2 -translate-y-1/2 w-44 h-44 rounded-full bg-crimson-500/20 blur-3xl transition-colors duration-500';
      } else {
        floatWeapon.className = 'w-[144px] p-2.5 rounded-2xl bg-white text-black border border-white glow-white flex items-center gap-2.5 text-left transition-all cursor-pointer';
        floatBody.className = 'w-[144px] p-2.5 rounded-2xl glass-card hover:border-crimson-500/40 text-zinc-200 flex items-center gap-2.5 text-left transition-all cursor-pointer';

        cardWeapon.className = 'p-3 rounded-2xl bg-white text-black border border-white glow-white-soft flex items-center justify-between text-left transition cursor-pointer';
        cardBody.className = 'p-3 rounded-2xl bg-obsidian-900/90 border border-white/10 text-zinc-300 flex items-center justify-between text-left transition cursor-pointer';

        injectBtn.className = 'flex-1 py-3.5 px-4 rounded-2xl bg-white hover:bg-zinc-100 active:scale-[0.99] text-black glow-white flex items-center justify-between transition cursor-pointer';
        armedBadge.className = 'px-3 py-1.5 rounded-xl bg-white/15 border border-white/40 text-white text-[11px] font-mono font-bold tracking-wider';
        document.getElementById('payload-slot').className = 'text-xs font-mono font-bold text-white mt-0.5';
        document.getElementById('stage-aura').className = 'absolute left-1/3 top-1/2 -translate-x-1/2 -translate-y-1/2 w-44 h-44 rounded-full bg-white/15 blur-3xl transition-colors duration-500';
      }

      document.getElementById('active-payload-title').textContent = current.title;
      document.getElementById('payload-size').textContent = current.size;
      document.getElementById('payload-digest').textContent = current.digest;
      document.getElementById('payload-slot').textContent = current.slot;
      document.getElementById('inject-target-sub').textContent = `${slot} → Free Fire`;

      if (current.injected) {
        armedBadge.textContent = '• LIVE';
        document.getElementById('inject-btn-label').textContent = 'RE-INJECT';
      } else {
        armedBadge.textContent = '• ARMED';
        document.getElementById('inject-btn-label').textContent = 'INJECT';
      }

      renderPayloadChips();
    }

    function renderPayloadChips() {
      const container = document.getElementById('payload-chips-container');
      const filtered = PAYLOADS.filter(p => p.slot === activeSlot);
      const current = activeSlot === 'BODY' ? selectedBodyPayload : selectedWeaponPayload;

      container.innerHTML = filtered.map(p => {
        const isSelected = p.id === current.id;
        const activeStyle = activeSlot === 'BODY'
          ? 'bg-crimson-500 text-white border-crimson-400 glow-red-soft'
          : 'bg-white text-black border-white glow-white-soft';
        const idleStyle = 'bg-obsidian-900/90 text-zinc-300 border-white/10 hover:border-white/25';

        return `
          <button
            onclick="choosePayload('${p.id}')"
            class="shrink-0 px-3.5 py-2.5 rounded-xl border text-[11px] font-mono font-bold tracking-wide flex items-center gap-2 transition cursor-pointer ${isSelected ? activeStyle : idleStyle}"
          >
            <span>${p.slot === 'BODY' ? '🧍' : '⌖'}</span>
            <span>${p.chip}</span>
          </button>
        `;
      }).join('');
    }

    function choosePayload(id) {
      const found = PAYLOADS.find(p => p.id === id);
      if (!found) return;
      if (found.id === 'holograma-armas') hologramOn = !hologramOn;
      if (found.slot === 'BODY') {
        selectedBodyPayload = found;
        document.getElementById('core-body-name').textContent = found.title;
        document.getElementById('float-sub-body').textContent = found.title.includes('ANTENA') ? 'ANTENA FIX' : 'NORMAL';
      } else {
        selectedWeaponPayload = found;
        document.getElementById('core-weapon-name').textContent = found.title;
      }
      selectStageSlot(found.slot);
      showToast(found.id === 'holograma-armas' ? (hologramOn ? '✓ Holograma activado' : 'Holograma desactivado') : `✓ ${found.title} armed`);
    }

    function triggerStageInject() {
      const current = activeSlot === 'BODY' ? selectedBodyPayload : selectedWeaponPayload;
      current.injected = true;
      if (current.id === 'holograma-armas') hologramOn = true;
      selectStageSlot(activeSlot);

      if (activeSlot === 'BODY') {
        document.getElementById('slot-status-body').textContent = 'LIVE';
      } else {
        document.getElementById('slot-status-weapon').textContent = 'LIVE';
      }

      const liveTotal = (selectedBodyPayload.injected ? 1 : 0) + (selectedWeaponPayload.injected ? 1 : 0);
      document.getElementById('core-live-count').textContent = `${liveTotal}/2 LIVE`;
      appendCoreLog(`inject: ${current.title} → ${current.slot}`);
      appendCoreLog(`ok: ${current.title} wrote 1 file(s)`);
      showToast(`✓ ${current.title} injected`);
      playVoiceFeedback('Opción activada');
    }

    function triggerStageRestore() {
      const current = activeSlot === 'BODY' ? selectedBodyPayload : selectedWeaponPayload;
      if (current.id === 'holograma-armas') hologramOn = false;
      if (!current.injected) {
        showToast('⚠ Nothing to restore');
        return;
      }
      current.injected = false;
      selectStageSlot(activeSlot);

      if (activeSlot === 'BODY') {
        document.getElementById('slot-status-body').textContent = 'READY';
      } else {
        document.getElementById('slot-status-weapon').textContent = 'READY';
      }

      const liveTotal = (selectedBodyPayload.injected ? 1 : 0) + (selectedWeaponPayload.injected ? 1 : 0);
      document.getElementById('core-live-count').textContent = `${liveTotal}/2 LIVE`;
      appendCoreLog(`restore: ${current.title} → original files back in place`);
      showToast(`✓ Restored ${current.title}`);
      playVoiceFeedback('Opción desactivada');
    }

    // =========================================================================
    // 5. VISOR 3D INTERACTIVO EN CANVAS (motor 3D propio, sin librerías)
    //    - Arrastra a izquierda/derecha para girar el avatar.
    //    - El marcador (cuadro/círculo) se mueve según la opción elegida:
    //      BALAS MAGICAS → círculo grande que cubre todo el avatar
    //      CUELLO        → cuadro entre los hombros
    //      DRAG          → cuadro en la cabeza
    //      PECHO         → cuadro en el pecho
    // =========================================================================
    const canvas = document.getElementById('character-canvas');
    const ctx = canvas.getContext('2d');
    canvas.style.touchAction = 'none';
    let charAngle = 0.45;
    let isDraggingChar = false;
    let lastPointerX = 0;
    let angleVelocity = 0;
    let lastInteraction = -1e9;
    let lastFrameTime = performance.now();

    const VIEW_PITCH = 0.24;   // inclinación de cámara (se ve la plataforma desde arriba)
    const CAM_DIST = 520;      // perspectiva suave

    function resizeCharacterCanvas() {
      const parent = canvas.parentElement;
      if (!parent) return;
      const dpr = window.devicePixelRatio || 1;
      canvas.width = parent.clientWidth * dpr;
      canvas.height = parent.clientHeight * dpr;
      ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    }

    canvas.addEventListener('pointerdown', (e) => {
      isDraggingChar = true;
      lastPointerX = e.clientX;
      angleVelocity = 0;
      lastInteraction = performance.now();
      try { canvas.setPointerCapture(e.pointerId); } catch (err) {}
    });
    window.addEventListener('pointermove', (e) => {
      if (!isDraggingChar) return;
      const dx = e.clientX - lastPointerX;
      lastPointerX = e.clientX;
      const delta = dx * 0.013;
      charAngle += delta;
      angleVelocity = Math.max(-0.2, Math.min(0.2, delta));
      lastInteraction = performance.now();
    });
    function endCharDrag() {
      if (!isDraggingChar) return;
      isDraggingChar = false;
      lastInteraction = performance.now();
    }
    window.addEventListener('pointerup', endCharDrag);
    window.addEventListener('pointercancel', endCharDrag);

    // ---------- Matemática 3D ----------
    function viewXf(p, a) {
      const c = Math.cos(a), s = Math.sin(a);
      const x = p[0] * c + p[2] * s;
      const z1 = -p[0] * s + p[2] * c;
      const ct = Math.cos(VIEW_PITCH), st = Math.sin(VIEW_PITCH);
      return [x, p[1] * ct - z1 * st, p[1] * st + z1 * ct];
    }
    function projectPt(p, cx, cy) {
      const k = CAM_DIST / (CAM_DIST - p[2]);
      return [cx + p[0] * k, cy - p[1] * k, k];
    }
    const BOX_FACES = [
      { n: [0, 0, 1],  v: [[-1,-1, 1],[ 1,-1, 1],[ 1, 1, 1],[-1, 1, 1]] },
      { n: [0, 0, -1], v: [[ 1,-1,-1],[-1,-1,-1],[-1, 1,-1],[ 1, 1,-1]] },
      { n: [1, 0, 0],  v: [[ 1,-1, 1],[ 1,-1,-1],[ 1, 1,-1],[ 1, 1, 1]] },
      { n: [-1, 0, 0], v: [[-1,-1,-1],[-1,-1, 1],[-1, 1, 1],[-1, 1,-1]] },
      { n: [0, 1, 0],  v: [[-1, 1, 1],[ 1, 1, 1],[ 1, 1,-1],[-1, 1,-1]] },
      { n: [0, -1, 0], v: [[-1,-1,-1],[ 1,-1,-1],[ 1,-1, 1],[-1,-1, 1]] },
    ];
    function boxFaces(c, h, a, cx, cy) {
      return BOX_FACES.map(f => {
        const n = viewXf(f.n, a);
        const p3 = f.v.map(v => viewXf([c[0] + v[0] * h[0], c[1] + v[1] * h[1], c[2] + v[2] * h[2]], a));
        const mid = [0, 0, 0];
        p3.forEach(p => { mid[0] += p[0] / 4; mid[1] += p[1] / 4; mid[2] += p[2] / 4; });
        const facing = n[0] * (0 - mid[0]) + n[1] * (0 - mid[1]) + n[2] * (CAM_DIST - mid[2]);
        return { n, facing, z: mid[2], pts: p3.map(p => projectPt(p, cx, cy)) };
      });
    }
    const LIGHT = (() => { const l = [-0.45, 0.65, 0.62]; const m = Math.hypot(l[0], l[1], l[2]); return l.map(v => v / m); })();
    function shadeColor(rgb, n) {
      const lam = Math.max(0, n[0] * LIGHT[0] + n[1] * LIGHT[1] + n[2] * LIGHT[2]);
      const f = 0.8 + 1.1 * lam;
      return `rgb(${Math.min(255, rgb[0] * f) | 0},${Math.min(255, rgb[1] * f) | 0},${Math.min(255, rgb[2] * f) | 0})`;
    }
    function polyPath(pts) {
      ctx.beginPath();
      pts.forEach((p, i) => (i ? ctx.lineTo(p[0], p[1]) : ctx.moveTo(p[0], p[1])));
      ctx.closePath();
    }

    // ---------- Marcador rojo/blanco ----------
    const MARKER_TARGETS = {
      pecho:  { y: 11, hx: 11, hy: 11, hz: 13, sphere: 0 },
      cuello: { y: 37, hx: 19, hy: 6,  hz: 13, sphere: 0 },
      drag:   { y: 54, hx: 19, hy: 19, hz: 19, sphere: 0 },
      balas:  { y: 0,  hx: 40, hy: 90, hz: 30, sphere: 1 },
    };
    const markerState = Object.assign({}, MARKER_TARGETS.pecho);

    function currentMarkerKey() {
      if (activeSlot !== 'BODY') return 'pecho';
      const id = (selectedBodyPayload && selectedBodyPayload.id) || '';
      if (id.startsWith('balas')) return 'balas';
      if (id.startsWith('cuello')) return 'cuello';
      if (id.startsWith('drag')) return 'drag';
      return 'pecho';
    }


    // ---------- AK-47 3D (perfil extruido, mismo motor que el avatar) ----------
    const gunRect = (x0, y0, x1, y1) => [[x0, y0], [x1, y0], [x1, y1], [x0, y1]];
    const GUN_PARTS = [
      { poly: [[-42, 6], [-80, 2], [-80, -14], [-42, -6]], hz: 5 },        // culata
      { poly: gunRect(-44, -8, 14, 10), hz: 6 },                           // caja del cerrojo
      { poly: gunRect(-44, 10, 10, 13.5), hz: 5 },                         // tapa superior
      { poly: [[-6, -8], [-18, -8], [-26, -32], [-16, -32]], hz: 4.5 },    // empuñadura
      { poly: gunRect(-3, -12, 14, -8), hz: 1.6 },                         // guardamonte
      { poly: [[2, -8], [16, -8], [24, -32], [10, -32]], hz: 5 },          // cargador (1)
      { poly: [[10, -32], [24, -32], [38, -48], [25, -48]], hz: 5 },       // cargador (2)
      { poly: gunRect(14, -4, 48, 7), hz: 5.5 },                           // guardamanos inferior
      { poly: gunRect(14, 7, 46, 12), hz: 4.5 },                           // guardamanos superior
      { poly: gunRect(46, -2, 54, 13), hz: 3.2 },                          // bloque de gas
      { poly: gunRect(48, 2.2, 78, 5.8), hz: 1.8 },                        // cañón
      { poly: gunRect(72, 1, 80, 7), hz: 3 },                              // freno de boca
      { poly: gunRect(56, 5.8, 63, 10), hz: 2.4 },                         // base de la mira
      { poly: gunRect(58.5, 10, 60.5, 18), hz: 1.2 },                      // punto de mira
      { poly: gunRect(0, 13.5, 12, 16.5), hz: 3 },                         // alza trasera
      { poly: gunRect(-8, 4, -2, 7), hz: 1.5, zc: 7.5 },                   // palanca de carga
      { poly: gunRect(-34, -1, -6, 0.8), hz: 0.7, zc: 6.7 },               // selector de fuego
    ];
    GUN_PARTS.forEach(p => {
      let area = 0;
      for (let i = 0; i < p.poly.length; i++) {
        const q = p.poly[i], r = p.poly[(i + 1) % p.poly.length];
        area += q[0] * r[1] - r[0] * q[1];
      }
      if (area < 0) p.poly.reverse();   // orientación antihoraria para calcular normales
      p.zc = p.zc || 0;
      const xs = p.poly.map(v => v[0]), ys = p.poly.map(v => v[1]);
      p.cx = (Math.min(...xs) + Math.max(...xs)) / 2;
      p.cy = (Math.min(...ys) + Math.max(...ys)) / 2;
    });

    function gunPartFaces(part, a, cx, cy, S, offY) {
      const poly = part.poly, n = poly.length, zc = part.zc, hz = part.hz;
      const V = (x, y, z) => viewXf([x * S, y * S + offY, z * S], a);
      const mk = (norm, verts3) => {
        const nn = viewXf(norm, a);
        const mid = [0, 0, 0];
        verts3.forEach(p => { mid[0] += p[0] / verts3.length; mid[1] += p[1] / verts3.length; mid[2] += p[2] / verts3.length; });
        const facing = nn[0] * (0 - mid[0]) + nn[1] * (0 - mid[1]) + nn[2] * (CAM_DIST - mid[2]);
        return { n: nn, facing, z: mid[2], pts: verts3.map(p => projectPt(p, cx, cy)) };
      };
      const faces = [];
      faces.push(mk([0, 0, 1], poly.map(v => V(v[0], v[1], zc + hz))));
      faces.push(mk([0, 0, -1], poly.slice().reverse().map(v => V(v[0], v[1], zc - hz))));
      for (let i = 0; i < n; i++) {
        const p = poly[i], q = poly[(i + 1) % n];
        const dx = q[0] - p[0], dy = q[1] - p[1], len = Math.hypot(dx, dy) || 1;
        faces.push(mk([dy / len, -dx / len, 0], [V(p[0], p[1], zc + hz), V(q[0], q[1], zc + hz), V(q[0], q[1], zc - hz), V(p[0], p[1], zc - hz)]));
      }
      return faces;
    }

    let weaponMix = 0;   // 0 = avatar · 1 = arma
    let holoMix = 0;     // 0 = blanco · 1 = rojo (holograma)

    function drawGun(a, cx, cy, now) {
      const S = 1.25 * (0.9 + 0.1 * weaponMix);
      const offY = 6 + Math.sin(now / 650) * 3;
      const lerp = (u, v) => u + (v - u) * holoMix;
      const base = [lerp(238, 255), lerp(241, 40), lerp(248, 58)];
      const edge = `rgb(${lerp(141, 255) | 0},${lerp(151, 120) | 0},${lerp(171, 132) | 0})`;
      ctx.save();
      ctx.globalAlpha = weaponMix;
      ctx.lineJoin = 'round';
      if (holoMix > 0.02) {
        ctx.shadowColor = `rgba(255, 42, 60, ${holoMix})`;
        ctx.shadowBlur = 12 * holoMix;
      }
      GUN_PARTS
        .map(p => ({ p, z: viewXf([p.cx * S, p.cy * S + offY, p.zc * S], a)[2] + p.hz * 0.01 }))
        .sort((u, v) => u.z - v.z)
        .forEach(({ p }) => {
          gunPartFaces(p, a, cx, cy, S, offY)
            .filter(f => f.facing > 0)
            .sort((u, v) => u.z - v.z)
            .forEach(f => {
              const lam = Math.max(0, f.n[0] * LIGHT[0] + f.n[1] * LIGHT[1] + f.n[2] * LIGHT[2]);
              const k = 0.8 + 0.3 * lam;
              polyPath(f.pts);
              ctx.fillStyle = `rgb(${Math.min(255, base[0] * k) | 0},${Math.min(255, base[1] * k) | 0},${Math.min(255, base[2] * k) | 0})`;
              ctx.fill();
              ctx.strokeStyle = edge;
              ctx.lineWidth = 1;
              ctx.stroke();
            });
        });
      ctx.restore();
    }

    function draw3DCharacter() {
      const now = performance.now();
      const dt = Math.min(0.05, (now - lastFrameTime) / 1000);
      lastFrameTime = now;
      const w = canvas.clientWidth;
      const h = canvas.clientHeight;

      if (w > 0 && h > 0) {
        // Giro: inercia al soltar + auto-giro suave tras unos segundos sin tocar
        if (isDraggingChar) {
          angleVelocity *= 0.8;
        } else {
          charAngle += angleVelocity * dt * 60;
          angleVelocity *= Math.pow(0.92, dt * 60);
          if (Math.abs(angleVelocity) < 0.002 && now - lastInteraction > 3500) charAngle += 0.48 * dt;
        }
        const a = charAngle;

        // Animación suave del marcador hacia su destino
        const tgt = MARKER_TARGETS[currentMarkerKey()];
        const kk = 1 - Math.exp(-dt * 9);
        ['y', 'hx', 'hy', 'hz', 'sphere'].forEach(k => { markerState[k] += (tgt[k] - markerState[k]) * kk; });

        // Transición avatar ⇄ arma y color del holograma
        weaponMix += ((activeSlot === 'WEAPON' ? 1 : 0) - weaponMix) * kk;
        holoMix += ((hologramOn ? 1 : 0) - holoMix) * kk;
        const avA = 1 - weaponMix;
        const isBody = activeSlot === 'BODY';
        const redAcc = isBody || hologramOn;
        const accent = redAcc ? '#ff2a3c' : '#ffffff';
        const accentRgb = redAcc ? '255,42,60' : '255,255,255';
        const cx = w * 0.34;
        const cy = h * 0.54;

        ctx.clearRect(0, 0, w, h);
        ctx.save();
        ctx.lineJoin = 'round';

        // Plataforma con anillo (rota con las marcas)
        const pc = projectPt(viewXf([0, -84, 0], a), cx, cy);
        const rx = 54 * pc[2], ry = 54 * Math.sin(VIEW_PITCH) * pc[2];
        ctx.beginPath();
        ctx.ellipse(pc[0], pc[1], rx, ry, 0, 0, Math.PI * 2);
        ctx.fillStyle = redAcc ? 'rgba(255, 42, 60, 0.16)' : 'rgba(255, 255, 255, 0.12)';
        ctx.fill();
        ctx.strokeStyle = accent;
        ctx.lineWidth = 1.4;
        ctx.stroke();
        for (let i = 0; i < 6; i++) {
          const t = a + i * Math.PI / 3;
          const x1 = Math.cos(t), y1 = Math.sin(t);
          ctx.beginPath();
          ctx.moveTo(pc[0] + x1 * rx * 0.88, pc[1] + y1 * ry * 0.88);
          ctx.lineTo(pc[0] + x1 * rx * 1.06, pc[1] + y1 * ry * 1.06);
          ctx.globalAlpha = 0.45 + 0.4 * Math.max(0, y1);
          ctx.stroke();
        }
        ctx.globalAlpha = 1;

        if (avA > 0.01) {
        ctx.globalAlpha = avA;
        // Cajas del marcador (caras traseras primero, delanteras al final)
        const boxAlpha = Math.max(0, 1 - markerState.sphere * 1.4);
        const mFaces = boxAlpha > 0.02
          ? boxFaces([0, markerState.y, 0], [markerState.hx, markerState.hy, markerState.hz], a, cx, cy)
          : [];
        mFaces.filter(f => f.facing <= 0).sort((p, q) => p.z - q.z).forEach(f => {
          polyPath(f.pts);
          ctx.fillStyle = `rgba(${accentRgb}, ${0.07 * boxAlpha})`;
          ctx.fill();
          ctx.strokeStyle = `rgba(${accentRgb}, ${0.35 * boxAlpha})`;
          ctx.lineWidth = 1;
          ctx.stroke();
        });

        // Partes del cuerpo (ordenadas por profundidad)
        const parts = [];
        const addBox = (c, hh, rgb, stroke) => {
          parts.push({
            z: viewXf(c, a)[2],
            draw: () => {
              boxFaces(c, hh, a, cx, cy).filter(f => f.facing > 0).sort((p, q) => p.z - q.z).forEach(f => {
                polyPath(f.pts);
                ctx.fillStyle = shadeColor(rgb, f.n);
                ctx.fill();
                ctx.strokeStyle = stroke;
                ctx.lineWidth = 1.5;
                ctx.stroke();
              });
            }
          });
        };
        addBox([-10.5, -48, 0], [6.5, 32, 6.5], [19, 23, 34], '#2e3648');   // pierna izq
        addBox([10.5, -48, 0],  [6.5, 32, 6.5], [19, 23, 34], '#2e3648');   // pierna der
        addBox([0, 8, 0],       [18, 26, 10],   [25, 30, 44], '#3b455b');   // torso
        addBox([-24, 8, 0],     [5, 22, 5],     [20, 25, 37], '#334155');   // brazo izq
        addBox([24, 8, 0],      [5, 22, 5],     [20, 25, 37], '#334155');   // brazo der

        // Cabeza (esfera) + orejas tácticas + visor
        parts.push({
          z: viewXf([0, 52, 0], a)[2],
          draw: () => {
            const hc = projectPt(viewXf([0, 52, 0], a), cx, cy);
            const r = 15 * hc[2];
            const g = ctx.createRadialGradient(hc[0] - r * 0.35, hc[1] - r * 0.4, r * 0.1, hc[0], hc[1], r);
            g.addColorStop(0, '#2b3446');
            g.addColorStop(1, '#10141d');
            ctx.beginPath();
            ctx.arc(hc[0], hc[1], r, 0, Math.PI * 2);
            ctx.fillStyle = g;
            ctx.fill();
            ctx.strokeStyle = '#475569';
            ctx.lineWidth = 1.5;
            ctx.stroke();

            [-1, 1].forEach(sd => {
              const pts = [[sd * 9, 64, 0], [sd * 14, 82, 0], [sd * 3, 66, 0]].map(p => projectPt(viewXf(p, a), cx, cy));
              ctx.beginPath();
              ctx.moveTo(pts[0][0], pts[0][1]);
              ctx.lineTo(pts[1][0], pts[1][1]);
              ctx.lineTo(pts[2][0], pts[2][1]);
              ctx.strokeStyle = accent;
              ctx.lineWidth = 2;
              ctx.stroke();
            });

            // Visor: dos barras sobre la superficie frontal de la esfera
            [[-8, -2], [2, 8]].forEach(([x0, x1]) => {
              const corners = [[x0, 55], [x1, 55], [x1, 52], [x0, 52]].map(([x, y]) => {
                const zz = Math.sqrt(Math.max(0, 225 - x * x - (y - 52) * (y - 52)));
                return [x, y, zz];
              });
              const midP = viewXf([(x0 + x1) / 2, 53.5, Math.sqrt(Math.max(0, 225 - ((x0 + x1) / 2) ** 2 - 2.25))], a);
              const nrm = viewXf([(x0 + x1) / 2, 1.5, Math.sqrt(Math.max(0, 225 - ((x0 + x1) / 2) ** 2 - 2.25))], a);
              if (nrm[2] > 1) {
                const pp = corners.map(c3 => projectPt(viewXf(c3, a), cx, cy));
                polyPath(pp);
                ctx.fillStyle = accent;
                ctx.shadowColor = accent;
                ctx.shadowBlur = 10;
                ctx.fill();
                ctx.shadowBlur = 0;
              }
            });
          }
        });

        parts.sort((p, q) => p.z - q.z).forEach(p => p.draw());

        // Caras delanteras del marcador (cuadro)
        mFaces.filter(f => f.facing > 0).sort((p, q) => p.z - q.z).forEach(f => {
          polyPath(f.pts);
          ctx.fillStyle = `rgba(${accentRgb}, ${0.22 * boxAlpha})`;
          ctx.fill();
          ctx.shadowColor = accent;
          ctx.shadowBlur = 10 * boxAlpha;
          ctx.strokeStyle = `rgba(${accentRgb}, ${boxAlpha})`;
          ctx.lineWidth = 1.7;
          ctx.stroke();
          ctx.shadowBlur = 0;
        });

        // Círculo grande (BALAS MAGICAS): cubre todo el avatar
        if (markerState.sphere > 0.02) {
          const mc = projectPt(viewXf([0, markerState.y, 0], a), cx, cy);
          const R = Math.max(4, markerState.sphere * 98);
          const s = markerState.sphere;
          const grad = ctx.createRadialGradient(mc[0], mc[1], R * 0.2, mc[0], mc[1], R);
          grad.addColorStop(0, `rgba(${accentRgb}, ${0.04 * s})`);
          grad.addColorStop(1, `rgba(${accentRgb}, ${0.2 * s})`);
          ctx.beginPath();
          ctx.arc(mc[0], mc[1], R, 0, Math.PI * 2);
          ctx.fillStyle = grad;
          ctx.fill();
          ctx.shadowColor = accent;
          ctx.shadowBlur = 14 * s;
          ctx.strokeStyle = `rgba(${accentRgb}, ${s})`;
          ctx.lineWidth = 2;
          ctx.stroke();
          ctx.shadowBlur = 0;
          ctx.beginPath();
          ctx.arc(mc[0], mc[1], R * 0.92, 0, Math.PI * 2);
          ctx.setLineDash([5, 7]);
          ctx.lineDashOffset = -a * 30;
          ctx.strokeStyle = `rgba(${accentRgb}, ${0.55 * s})`;
          ctx.lineWidth = 1;
          ctx.stroke();
          ctx.setLineDash([]);
        }
        ctx.globalAlpha = 1;
        }
        if (weaponMix > 0.01) drawGun(a, cx, cy, now);
        ctx.restore();
      }
      requestAnimationFrame(draw3DCharacter);
    }

    // =========================================================================
    // 6. ARSENAL (PATCH STUDIO), STATS Y CORE
    // =========================================================================
    // Marcador del avatar de ARSENAL (el avatar SVG queda quieto; solo el cuadro se mueve)
    const ARSENAL_MARKER_TARGETS = {
      pecho:  { x: 48,  y: 56, w: 24,  h: 22,  rx: 0,  fo: 0.2 },
      cuello: { x: 46,  y: 40, w: 28,  h: 12,  rx: 0,  fo: 0.2 },
      drag:   { x: 45,  y: 13, w: 30,  h: 30,  rx: 0,  fo: 0.2 },
      balas:  { x: -38, y: 0,  w: 196, h: 196, rx: 98, fo: 0.13 },
    };
    const arsenalMarkerState = Object.assign({}, ARSENAL_MARKER_TARGETS.pecho);
    let arsenalMarkerLast = performance.now();

    function bodyPartKey() {
      const id = (selectedBodyPayload && selectedBodyPayload.id) || '';
      if (id.startsWith('balas')) return 'balas';
      if (id.startsWith('cuello')) return 'cuello';
      if (id.startsWith('drag')) return 'drag';
      return 'pecho';
    }

    function tickArsenalMarker() {
      const now = performance.now();
      const dt = Math.min(0.05, (now - arsenalMarkerLast) / 1000);
      arsenalMarkerLast = now;
      const el = document.getElementById('arsenal-marker');
      if (el) {
        const tgt = ARSENAL_MARKER_TARGETS[bodyPartKey()];
        const k = 1 - Math.exp(-dt * 9);
        const st = arsenalMarkerState;
        ['x', 'y', 'w', 'h', 'rx', 'fo'].forEach(p => { st[p] += (tgt[p] - st[p]) * k; });
        el.setAttribute('x', st.x.toFixed(2));
        el.setAttribute('y', st.y.toFixed(2));
        el.setAttribute('width', st.w.toFixed(2));
        el.setAttribute('height', st.h.toFixed(2));
        el.setAttribute('rx', st.rx.toFixed(2));
        el.setAttribute('fill-opacity', st.fo.toFixed(3));
      }
      requestAnimationFrame(tickArsenalMarker);
    }

    // Elige la parte del cuerpo (Stage y Arsenal comparten esta selección)
    function setBodyPart(base, antena) {
      const id = base === 'balas' ? 'balas-magicas' : `${base}-${antena ? 'antena' : 'normal'}`;
      const found = PAYLOADS.find(p => p.id === id);
      if (!found) return;
      selectedBodyPayload = found;
      document.getElementById('core-body-name').textContent = found.title;
      document.getElementById('float-sub-body').textContent = found.title.includes('ANTENA') ? 'ANTENA FIX' : 'NORMAL';
      selectStageSlot(activeSlot);
    }

    function armOrbitalPatch(name) {
      const map = { 'DRAG': 'drag', 'CUELLO': 'cuello', 'PECHO': 'pecho', 'BALAS MÁGICAS': 'balas' };
      if (map[name]) setBodyPart(map[name], currentArsenalCat === 'ANTENA');
      showToast(`✓ ${name} armed`);
    }

    function setArsenalCategory(cat) {
      currentArsenalCat = cat;
      ['VISUALES', 'NORMAL', 'ANTENA'].forEach(c => {
        const btn = document.getElementById(`cat-${c}`);
        if (c === cat) {
          btn.className = 'cat-btn p-3 rounded-2xl bg-white/10 border border-white/60 text-left flex items-center justify-between transition cursor-pointer glow-white-soft';
          btn.children[0].className = 'text-[10px] font-bold text-white';
          btn.children[1].className = 'px-1.5 py-0.5 rounded-md bg-white text-black text-[10px] font-mono font-bold';
        } else {
          btn.className = 'cat-btn p-3 rounded-2xl glass-card text-left flex items-center justify-between transition cursor-pointer';
          btn.children[0].className = 'text-[10px] font-bold text-zinc-400';
          btn.children[1].className = 'px-1.5 py-0.5 rounded-md bg-white/5 text-[10px] font-mono text-zinc-400';
        }
      });
      renderArsenalList();
    }

    function renderArsenalList() {
      const container = document.getElementById('arsenal-patch-list');
      const items = ARSENAL_LIBRARY[currentArsenalCat] || [];

      container.innerHTML = items.map((p, idx) => {
        const badgeText = p.injected ? 'LIVE' : (p.active ? 'ARMED' : 'READY');
        const badgeClass = p.injected
          ? 'bg-crimson-500/20 text-crimson-400 border border-crimson-500/40'
          : (p.active ? 'bg-white/15 text-white border border-white/30' : 'text-zinc-500');

        return `
          <div class="glass-card rounded-3xl p-4 space-y-3 transition ${p.active ? 'border-white/35' : ''}">
            <div class="flex items-center justify-between">
              <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-xl bg-white/5 ${p.color} flex items-center justify-center text-base font-bold">
                  ${p.icon}
                </div>
                <div>
                  <div class="text-xs font-black tracking-wider text-white">${p.name}</div>
                  <div class="text-[10px] font-mono text-zinc-400 mt-0.5">
                    ${p.type} · ${p.size} · <span class="${p.active ? 'text-white font-bold' : ''}">${badgeText}</span>
                  </div>
                </div>
              </div>

              ${currentArsenalCat === 'VISUALES'
                ? `<span class="px-2.5 py-1 rounded-lg text-[10px] font-mono font-bold ${badgeClass}">${badgeText}</span>`
                : `<button onclick="toggleArsenalItem(${idx})" class="w-12 h-7 rounded-full p-1 transition flex items-center cursor-pointer ${p.active ? 'bg-crimson-500 glow-red-soft' : 'bg-zinc-800'}">
                     <span class="w-5 h-5 rounded-full bg-white transition-transform ${p.active ? 'translate-x-5' : 'translate-x-0'}"></span>
                   </button>`
              }
            </div>

            ${p.active ? `
              <div class="grid grid-cols-2 gap-2.5 pt-1">
                <button onclick="injectArsenalItem(${idx})" class="py-3 rounded-2xl bg-white hover:bg-zinc-100 text-black font-black text-xs tracking-widest uppercase transition active:scale-95 cursor-pointer">
                  INJECT
                </button>
                <button onclick="restoreArsenalItem(${idx})" class="py-3 rounded-2xl glass-subcard hover:border-white/25 text-zinc-300 font-bold text-xs tracking-widest uppercase transition active:scale-95 cursor-pointer">
                  RESTORE
                </button>
              </div>
            ` : ''}
          </div>
        `;
      }).join('');
    }

    function toggleArsenalItem(idx) {
      const item = ARSENAL_LIBRARY[currentArsenalCat][idx];
      item.active = !item.active;
      renderArsenalList();
      if (item.active) {
        syncBodyPayloadFromArsenal(item);
        showToast(`✓ ${item.name} armed`);
      }
    }

    // Al armar una opción en Arsenal, el avatar mueve su marcador igual que en el Stage
    function syncBodyPayloadFromArsenal(item) {
      const base = String(item.key || '').replace(/-a$/, '');
      if (['balas', 'cuello', 'drag', 'pecho'].includes(base)) setBodyPart(base, /-a$/.test(item.key));
    }

    function injectArsenalItem(idx) {
      const item = ARSENAL_LIBRARY[currentArsenalCat][idx];
      item.injected = true;
      if (item.key === 'holograma') hologramOn = true;
      renderArsenalList();
      appendCoreLog(`inject: ${item.name} (${item.type}) → OK`);
      showToast(`✓ ${item.name} injected`);
      playVoiceFeedback('Opción activada');
    }

    function restoreArsenalItem(idx) {
      const item = ARSENAL_LIBRARY[currentArsenalCat][idx];
      if (!item.injected) {
        showToast('⚠ Nothing to restore');
        return;
      }
      item.injected = false;
      if (item.key === 'holograma') hologramOn = false;
      renderArsenalList();
      appendCoreLog(`restore: ${item.name} → restored`);
      showToast(`✓ Restored ${item.name}`);
      playVoiceFeedback('Opción desactivada');
    }

    function renderStatsWeapons() {
      const container = document.getElementById('stats-weapons-grid');
      container.innerHTML = WEAPONS_35.map(group => `
        <div class="space-y-2">
          <div class="text-[10px] font-mono text-zinc-500 tracking-wider">${group.category}</div>
          <div class="grid grid-cols-2 gap-2">
            ${group.items.map(w => `
              <div class="p-2.5 rounded-2xl glass-subcard">
                <div class="text-xs font-black text-white">${w.name}</div>
                <div class="flex items-center gap-2.5 mt-1 text-[10px] font-mono text-zinc-400">
                  <span>↓${w.s1}</span>
                  <span>▲${w.s2}</span>
                  <span>⌖${w.s3}</span>
                </div>
              </div>
            `).join('')}
          </div>
        </div>
      `).join('');
    }

    function loadPlayerStats() {
      const val = document.getElementById('ff-uid-input').value.trim() || '817837121';
      document.getElementById('uid-remembered-label').textContent = val;
      document.getElementById('player-uid-sub').textContent = `UID ${val}`;
      showToast(`✓ Perfil UID ${val} actualizado`);
    }

    function resetUidInput() {
      document.getElementById('ff-uid-input').value = '';
      showToast('UID limpiado');
    }

    function copyUidText() {
      const uid = document.getElementById('ff-uid-input').value.trim() || '817837121';
      const temp = document.createElement('input');
      temp.value = uid;
      document.body.appendChild(temp);
      temp.select();
      document.execCommand('copy');
      document.body.removeChild(temp);
      showToast(`✓ UID ${uid} copiado`);
    }

    function renderCoreLogs() {
      const box = document.getElementById('core-console-box');
      box.innerHTML = CONSOLE_LOGS.map(line => {
        const isOk = line.includes('ok:') || line.includes('verify:');
        const isWarn = line.includes('inject:') || line.includes('restore:');
        const color = isOk ? 'text-crimson-400' : (isWarn ? 'text-orange-400' : 'text-zinc-400');
        return `<div class="${color} leading-relaxed">${line}</div>`;
      }).join('');
      document.getElementById('console-lines-count').textContent = `${CONSOLE_LOGS.length} LINES`;
      box.scrollTop = box.scrollHeight;
    }

    function appendCoreLog(msg) {
      const ts = new Date().toTimeString().split(' ')[0];
      CONSOLE_LOGS.push(`${ts}  ${msg}`);
      renderCoreLogs();
    }

    function triggerCoreLoadoutInject() {
      selectedBodyPayload.injected = true;
      selectedWeaponPayload.injected = true;
      if (selectedWeaponPayload.id === 'holograma-armas') hologramOn = true;
      document.getElementById('core-live-count').textContent = '2/2 LIVE';
      document.getElementById('journal-records-count').textContent = '2 RECORDS';
      appendCoreLog(`inject: ${selectedBodyPayload.title} + ${selectedWeaponPayload.title}`);
      appendCoreLog('verify: 2/2 slots live');
      showToast('✓ Loadout completo (2/2) inyectado');
      playVoiceFeedback('Opción activada');
    }

    function runCoreDiagnose() {
      appendCoreLog('diagnose: App Group & entitlements OK (Pepo Banned)');
      showToast('✓ Diagnóstico completado sin errores');
    }

    // =========================================================================
    // 7. SETTINGS MODAL, VOZ SINTETIZADA Y TOASTS
    // =========================================================================
    let voiceEnabled = true;

    function openSettings() {
      document.getElementById('settings-modal').classList.remove('hidden');
    }
    function closeSettings() {
      document.getElementById('settings-modal').classList.add('hidden');
    }
    function updateLicenceDisplay() {
      const el = document.getElementById('settings-licence-display');
      el.textContent = showFullKey ? currentActiveKey : 'EXT-••••••••-FFB832';
    }
    function toggleShowLicence() {
      showFullKey = !showFullKey;
      document.getElementById('btn-show-licence').textContent = showFullKey ? 'hide' : 'show';
      updateLicenceDisplay();
    }
    function toggleVoiceSwitch() {
      voiceEnabled = !voiceEnabled;
      const sw = document.getElementById('voice-switch');
      const knob = document.getElementById('voice-knob');
      const badge = document.getElementById('voice-status-badge');
      if (voiceEnabled) {
        sw.className = 'w-12 h-7 rounded-full bg-purple-500 p-1 transition flex items-center cursor-pointer';
        knob.className = 'w-5 h-5 rounded-full bg-white transition-transform translate-x-5';
        badge.textContent = '• ACTIVATED';
        badge.className = 'px-2.5 py-0.5 rounded-full bg-crimson-500/15 text-crimson-400 text-[10px] font-mono font-bold';
      } else {
        sw.className = 'w-12 h-7 rounded-full bg-zinc-800 p-1 transition flex items-center cursor-pointer';
        knob.className = 'w-5 h-5 rounded-full bg-white transition-transform translate-x-0';
        badge.textContent = '• MUTED';
        badge.className = 'px-2.5 py-0.5 rounded-full bg-white/5 text-zinc-400 text-[10px] font-mono';
      }
    }

    function playVoiceFeedback(phrase) {
      if (!voiceEnabled) return;
      try {
        const key = /desactiv/i.test(phrase) ? 'off' : 'on';
        playSound(key).catch(() => {});
      } catch (e) {}
    }

    let toastTimer = null;
    function showToast(msg) {
      const banner = document.getElementById('toast-banner');
      document.getElementById('toast-text').textContent = msg;
      banner.classList.remove('opacity-0', '-translate-y-2');
      clearTimeout(toastTimer);
      toastTimer = setTimeout(() => {
        banner.classList.add('opacity-0', '-translate-y-2');
      }, 2200);
    }

    document.getElementById('key-input').addEventListener('keydown', (e) => {
      if (e.key === 'Enter') validateKeyInput();
    });

    window.addEventListener('resize', resizeCharacterCanvas);

    const START_MODE = "__START_MODE__"; // "boot" | "skin" — inyectado por Swift

    window.onload = function() {
      if (START_MODE === 'skin') {
        document.getElementById('apple-boot-screen').classList.add('hidden');
        document.getElementById('key-gate-screen').classList.add('hidden');
        document.getElementById('main-panel').classList.remove('hidden');
        document.getElementById('bottom-nav').classList.remove('hidden');
      } else {
        startAppleBootSequence();
      }
      selectStageSlot('BODY');
      renderArsenalList();
      renderStatsWeapons();
      renderCoreLogs();
      resizeCharacterCanvas();
      draw3DCharacter();
      tickArsenalMarker();
    };
  </script>
</body>
</html>
"""#
}
