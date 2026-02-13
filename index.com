<!doctype html>
<html lang="id" class="h-full">
 <head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Valentine Lucu Indonesia 💕</title>
  <script src="https://cdn.tailwindcss.com/3.4.17"></script>
  <script src="/_sdk/element_sdk.js"></script>
  <link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@400;500;600;700&amp;family=Comic+Neue:wght@400;700&amp;display=swap" rel="stylesheet">
  <style>
    * { font-family: 'Fredoka', 'Comic Neue', cursive; }
    
    @keyframes float {
      0%, 100% { transform: translateY(0) rotate(-2deg); }
      50% { transform: translateY(-20px) rotate(2deg); }
    }
    
    @keyframes heartbeat {
      0%, 100% { transform: scale(1); }
      25% { transform: scale(1.1); }
      50% { transform: scale(1); }
      75% { transform: scale(1.15); }
    }
    
    @keyframes shake {
      0%, 100% { transform: translateX(0); }
      25% { transform: translateX(-5px) rotate(-5deg); }
      75% { transform: translateX(5px) rotate(5deg); }
    }
    
    @keyframes confetti {
      0% { transform: translateY(0) rotate(0deg); opacity: 1; }
      100% { transform: translateY(100px) rotate(720deg); opacity: 0; }
    }
    
    @keyframes bounce-in {
      0% { transform: scale(0); opacity: 0; }
      50% { transform: scale(1.2); }
      100% { transform: scale(1); opacity: 1; }
    }
    
    @keyframes wiggle {
      0%, 100% { transform: rotate(-3deg); }
      50% { transform: rotate(3deg); }
    }
    
    .float { animation: float 3s ease-in-out infinite; }
    .heartbeat { animation: heartbeat 1.5s ease-in-out infinite; }
    .shake { animation: shake 0.5s ease-in-out; }
    .bounce-in { animation: bounce-in 0.6s ease-out; }
    .wiggle { animation: wiggle 0.3s ease-in-out infinite; }
    
    .heart-bg {
      background: linear-gradient(135deg, #ff6b9d 0%, #ff8a80 50%, #ffab91 100%);
    }
    
    .page { display: none; }
    .page.active { display: flex; }
    
    .btn-valentine {
      background: linear-gradient(135deg, #ff4081 0%, #ff6b9d 100%);
      box-shadow: 0 4px 15px rgba(255, 64, 129, 0.4);
      transition: all 0.3s ease;
    }
    
    .btn-valentine:hover {
      transform: translateY(-3px);
      box-shadow: 0 6px 20px rgba(255, 64, 129, 0.6);
    }
    
    .btn-no {
      background: linear-gradient(135deg, #78909c 0%, #90a4ae 100%);
      transition: all 0.2s ease;
    }
    
    .card-love {
      background: linear-gradient(145deg, #ffffff 0%, #fff5f8 100%);
      box-shadow: 0 10px 40px rgba(255, 107, 157, 0.3);
    }
    
    .confetti-piece {
      position: absolute;
      width: 10px;
      height: 10px;
      animation: confetti 1.5s ease-out forwards;
    }
  </style>
  <style>body { box-sizing: border-box; }</style>
  <script src="/_sdk/data_sdk.js" type="text/javascript"></script>
 </head>
 <body class="h-full overflow-auto">
  <div id="app-wrapper" class="min-h-full w-full heart-bg"><!-- Page 1: Welcome -->
   <div id="page1" class="page active flex-col items-center justify-center min-h-full p-6 text-center">
    <div class="float mb-8">
     <svg class="w-32 h-32 text-white drop-shadow-lg" viewbox="0 0 24 24" fill="currentColor"><path d="M12 21.35l-1.45-1.32C5.4 15.36 2 12.28 2 8.5 2 5.42 4.42 3 7.5 3c1.74 0 3.41.81 4.5 2.09C13.09 3.81 14.76 3 16.5 3 19.58 3 22 5.42 22 8.5c0 3.78-3.4 6.86-8.55 11.54L12 21.35z" />
     </svg>
    </div>
    <h1 id="welcome-title" class="text-4xl md:text-5xl font-bold text-white mb-4 drop-shadow-lg">Hai Sayang! 💕</h1>
    <p class="text-xl text-white/90 mb-8 max-w-md">Ada sesuatu yang mau aku sampaikan... 🙈</p><button onclick="goToPage(2)" class="btn-valentine text-white font-bold py-4 px-8 rounded-full text-xl"> Buka Yuk! 💌 </button> <!-- Floating emojis -->
    <div class="absolute top-10 left-10 text-4xl float" style="animation-delay: 0.5s;">
     💖
    </div>
    <div class="absolute top-20 right-10 text-3xl float" style="animation-delay: 1s;">
     🌹
    </div>
    <div class="absolute bottom-20 left-20 text-3xl float" style="animation-delay: 1.5s;">
     💕
    </div>
    <div class="absolute bottom-10 right-20 text-4xl float" style="animation-delay: 0.8s;">
     😍
    </div>
   </div><!-- Page 2: Gombal -->
   <div id="page2" class="page flex-col items-center justify-center min-h-full p-6 text-center">
    <div class="card-love rounded-3xl p-8 max-w-md mx-auto">
     <div class="text-6xl mb-6">
      🧀
     </div>
     <h2 class="text-2xl font-bold text-pink-600 mb-4">Gombal Dulu Ya...</h2>
     <div id="gombal-box" class="bg-pink-50 rounded-2xl p-6 mb-6">
      <p id="gombal-text" class="text-lg text-gray-700 italic">"Kamu tau gak kenapa aku suka hujan? Karena setiap tetes airnya mengingatkan aku sama kamu... basah-basahan terus di pikiranku! 🌧️💦"</p>
     </div>
     <div class="flex gap-4 justify-center flex-wrap"><button onclick="nextGombal()" class="bg-yellow-400 hover:bg-yellow-500 text-gray-800 font-bold py-3 px-6 rounded-full transition-all"> Gombal Lagi! 🤪 </button> <button onclick="goToPage(3)" class="btn-valentine text-white font-bold py-3 px-6 rounded-full"> Lanjut! → </button>
     </div>
    </div>
   </div><!-- Page 3: The Question -->
   <div id="page3" class="page flex-col items-center justify-center min-h-full p-6 text-center">
    <div class="card-love rounded-3xl p-8 max-w-md mx-auto">
     <div class="heartbeat text-6xl mb-6">
      💝
     </div>
     <h2 id="question-title" class="text-2xl font-bold text-pink-600 mb-4">Pertanyaan Serius Nih...</h2>
     <p class="text-xl text-gray-700 mb-8">Maukah kamu jadi Valentine-ku? 🥺👉👈</p>
     <div class="flex gap-4 justify-center flex-wrap"><button onclick="goToPage(4)" class="btn-valentine text-white font-bold py-4 px-8 rounded-full text-xl"> MAU! 💖 </button> <button id="btn-no" onclick="moveNoButton()" class="btn-no text-white font-bold py-4 px-8 rounded-full text-xl"> Gak Mau 😤 </button>
     </div>
     <p id="no-message" class="mt-4 text-pink-500 font-bold hidden">Eits, gak bisa kabur! 😜</p>
    </div>
   </div><!-- Page 4: Yes Response -->
   <div id="page4" class="page flex-col items-center justify-center min-h-full p-6 text-center relative overflow-hidden">
    <div id="confetti-container"></div>
    <div class="card-love rounded-3xl p-8 max-w-md mx-auto bounce-in relative z-10">
     <div class="text-6xl mb-6">
      🎉
     </div>
     <h2 class="text-3xl font-bold text-pink-600 mb-4">YEAYYYY! 🥳💕</h2>
     <p id="yes-message" class="text-xl text-gray-700 mb-6">Aku tau kamu gak bakal nolak! Kita resmi jadi pasangan Valentine sekarang!</p>
     <div class="bg-gradient-to-r from-pink-100 to-red-100 rounded-2xl p-6 mb-6">
      <p class="text-lg text-gray-700">🗓️ <strong>14 Februari</strong><br>
        Tanggal spesial kita! ❤️</p>
     </div>
     <div class="flex gap-4 justify-center flex-wrap"><button onclick="goToPage(5)" class="btn-valentine text-white font-bold py-3 px-6 rounded-full"> Lihat Janji Manis! 🍬 </button>
     </div>
    </div><!-- Floating hearts -->
    <div class="absolute inset-0 pointer-events-none">
     <div class="absolute top-5 left-5 text-4xl wiggle">
      💖
     </div>
     <div class="absolute top-10 right-10 text-3xl wiggle" style="animation-delay: 0.2s;">
      💕
     </div>
     <div class="absolute top-20 left-1/4 text-2xl wiggle" style="animation-delay: 0.4s;">
      ❤️
     </div>
     <div class="absolute bottom-20 right-1/4 text-4xl wiggle" style="animation-delay: 0.3s;">
      💗
     </div>
     <div class="absolute bottom-10 left-10 text-3xl wiggle" style="animation-delay: 0.5s;">
      💝
     </div>
    </div>
   </div><!-- Page 5: Promises -->
   <div id="page5" class="page flex-col items-center justify-center min-h-full p-6 text-center">
    <div class="card-love rounded-3xl p-8 max-w-lg mx-auto">
     <div class="text-5xl mb-6">
      📜💕
     </div>
     <h2 class="text-2xl font-bold text-pink-600 mb-6">Janji Manis Dariku:</h2>
     <div class="space-y-4 text-left">
      <div class="flex items-start gap-3 bg-pink-50 p-4 rounded-xl"><span class="text-2xl">🍕</span>
       <p class="text-gray-700">Selalu berbagi makanan (walaupun tinggal satu gigit)</p>
      </div>
      <div class="flex items-start gap-3 bg-yellow-50 p-4 rounded-xl"><span class="text-2xl">📱</span>
       <p class="text-gray-700">Balas chat dalam 5 menit (kecuali lagi tidur atau mager)</p>
      </div>
      <div class="flex items-start gap-3 bg-green-50 p-4 rounded-xl"><span class="text-2xl">🎮</span>
       <p class="text-gray-700">Ngalah kalau main game bareng (bohong deng, tetep serius)</p>
      </div>
      <div class="flex items-start gap-3 bg-purple-50 p-4 rounded-xl"><span class="text-2xl">🤗</span>
       <p class="text-gray-700">Peluk virtual setiap hari, peluk beneran kalau ketemu!</p>
      </div>
      <div class="flex items-start gap-3 bg-red-50 p-4 rounded-xl"><span class="text-2xl">❤️</span>
       <p class="text-gray-700">Sayang kamu terus... sampai kuota cinta habis (gak bakal habis kok!)</p>
      </div>
     </div><button onclick="goToPage(6)" class="btn-valentine text-white font-bold py-3 px-6 rounded-full mt-6"> Terakhir! 🎁 </button>
    </div>
   </div><!-- Page 6: Final -->
   <div id="page6" class="page flex-col items-center justify-center min-h-full p-6 text-center">
    <div class="card-love rounded-3xl p-8 max-w-md mx-auto">
     <div class="heartbeat text-6xl mb-6">
      💌
     </div>
     <h2 id="final-title" class="text-2xl font-bold text-pink-600 mb-4">Untuk Kamu yang Spesial</h2>
     <div class="bg-gradient-to-br from-pink-50 to-red-50 rounded-2xl p-6 mb-6 border-2 border-dashed border-pink-300">
      <p class="text-gray-700 leading-relaxed">Makasih udah mau jadi Valentine-ku! 🥰<br><br>
        Kamu tuh kayak WiFi, soalnya hidup aku gak bisa <em>connect</em> tanpa kamu! 📶<br><br>
        Serius deh, aku bersyukur banget punya kamu. Semoga hubungan kita langgeng ya, kayak langganan streaming yang gak pernah expired! 🎬<br><br><strong>Happy Valentine's Day! 💕</strong></p>
     </div>
     <p id="sender-signature" class="text-pink-500 font-bold text-lg mb-4">Dengan cinta, 💝</p><button onclick="goToPage(1)" class="bg-gray-200 hover:bg-gray-300 text-gray-700 font-bold py-3 px-6 rounded-full transition-all"> Ulang dari Awal 🔄 </button>
    </div>
   </div>
  </div>
  <script>
    // Default configuration
    const defaultConfig = {
      recipient_name: 'Sayang',
      sender_name: 'Aku',
      background_color: '#ff6b9d',
      text_color: '#ffffff',
      card_color: '#ffffff',
      button_color: '#ff4081',
      accent_color: '#ff8a80',
      font_family: 'Fredoka',
      font_size: 16
    };

    let config = { ...defaultConfig };
    
    // Gombal collection
    const gombalList = [
      "Kamu tau gak kenapa aku suka hujan? Karena setiap tetes airnya mengingatkan aku sama kamu... basah-basahan terus di pikiranku! 🌧️💦",
      "Kamu pasti tukang bakso ya? Soalnya kamu bikin hatiku jadi kuah... meleleh! 🍜❤️",
      "Ayah kamu pasti astronot ya? Soalnya kamu tuh kayak bintang, indah tapi susah digapai... eh tapi udah kegapai nih! ⭐",
      "Kamu kayak charger HP deh... Bikin hidup aku jadi full lagi! 🔋💕",
      "Kalau kamu jadi virus, aku rela gak pake masker. Biar kena, terus gak sembuh-sembuh! 🦠💖",
      "Kamu pasti dari planet lain ya? Soalnya makhluk sebagus kamu gak ada di bumi! 👽✨",
      "Kamu tuh kayak skincare, makin lama makin bikin aku glowing! ✨😍",
      "Aku bukan kucing, tapi aku mau 9 nyawa kalau semuanya buat kamu! 🐱💝",
      "Kamu kayak mie instan... 3 menit aja udah bikin kenyang di hati! 🍜💕",
      "Kalau cinta itu file, kamu udah bikin storage aku penuh! 📱❤️"
    ];
    
    let currentGombalIndex = 0;
    let noButtonMoves = 0;

    // Page navigation
    function goToPage(pageNum) {
      document.querySelectorAll('.page').forEach(page => {
        page.classList.remove('active');
      });
      document.getElementById('page' + pageNum).classList.add('active');
      
      if (pageNum === 4) {
        createConfetti();
      }
    }

    // Next gombal
    function nextGombal() {
      currentGombalIndex = (currentGombalIndex + 1) % gombalList.length;
      const gombalText = document.getElementById('gombal-text');
      gombalText.style.opacity = '0';
      setTimeout(() => {
        gombalText.textContent = '"' + gombalList[currentGombalIndex] + '"';
        gombalText.style.opacity = '1';
      }, 200);
    }

    // Move No button
    function moveNoButton() {
      const btn = document.getElementById('btn-no');
      const message = document.getElementById('no-message');
      noButtonMoves++;
      
      const messages = [
        "Eits, gak bisa kabur! 😜",
        "Yakin gak mau? Coba lagi dong! 🥺",
        "Kok gitu sih... 😢",
        "Pliss deh... 🙏",
        "Tombolnya nakal ya! 😂",
        "Udah deh, terima aja! 💕"
      ];
      
      message.textContent = messages[Math.min(noButtonMoves - 1, messages.length - 1)];
      message.classList.remove('hidden');
      
      const randomX = Math.random() * 100 - 50;
      const randomY = Math.random() * 50 - 25;
      btn.style.transform = `translate(${randomX}px, ${randomY}px)`;
      btn.classList.add('shake');
      
      setTimeout(() => {
        btn.classList.remove('shake');
      }, 500);
      
      if (noButtonMoves >= 5) {
        btn.textContent = "Ya udah deh, MAU! 😅";
        btn.onclick = () => goToPage(4);
        btn.classList.remove('btn-no');
        btn.classList.add('btn-valentine');
      }
    }

    // Create confetti
    function createConfetti() {
      const container = document.getElementById('confetti-container');
      container.innerHTML = '';
      const colors = ['#ff6b9d', '#ff4081', '#ffab91', '#fff176', '#81d4fa', '#b388ff'];
      const emojis = ['💖', '💕', '❤️', '💗', '💝', '✨', '🎉', '💐'];
      
      for (let i = 0; i < 30; i++) {
        const confetti = document.createElement('div');
        confetti.className = 'confetti-piece';
        confetti.style.left = Math.random() * 100 + '%';
        confetti.style.top = '-20px';
        confetti.style.animationDelay = Math.random() * 1 + 's';
        
        if (Math.random() > 0.5) {
          confetti.textContent = emojis[Math.floor(Math.random() * emojis.length)];
          confetti.style.fontSize = '20px';
        } else {
          confetti.style.backgroundColor = colors[Math.floor(Math.random() * colors.length)];
          confetti.style.borderRadius = Math.random() > 0.5 ? '50%' : '0';
        }
        
        container.appendChild(confetti);
      }
    }

    // Update UI based on config
    async function onConfigChange(cfg) {
      config = { ...defaultConfig, ...cfg };
      
      const recipientName = config.recipient_name || defaultConfig.recipient_name;
      const senderName = config.sender_name || defaultConfig.sender_name;
      
      // Update welcome title
      document.getElementById('welcome-title').textContent = `Hai ${recipientName}! 💕`;
      
      // Update final message
      document.getElementById('final-title').textContent = `Untuk ${recipientName} yang Spesial`;
      document.getElementById('sender-signature').textContent = `Dengan cinta, ${senderName} 💝`;
      
      // Update colors
      const bgColor = config.background_color || defaultConfig.background_color;
      const textColor = config.text_color || defaultConfig.text_color;
      const cardColor = config.card_color || defaultConfig.card_color;
      const buttonColor = config.button_color || defaultConfig.button_color;
      const accentColor = config.accent_color || defaultConfig.accent_color;
      
      document.getElementById('app-wrapper').style.background = `linear-gradient(135deg, ${bgColor} 0%, ${accentColor} 50%, ${accentColor} 100%)`;
      
      document.querySelectorAll('.card-love').forEach(card => {
        card.style.background = `linear-gradient(145deg, ${cardColor} 0%, #fff5f8 100%)`;
      });
      
      document.querySelectorAll('.btn-valentine').forEach(btn => {
        btn.style.background = `linear-gradient(135deg, ${buttonColor} 0%, ${bgColor} 100%)`;
      });
      
      // Update fonts
      const fontFamily = config.font_family || defaultConfig.font_family;
      const fontSize = config.font_size || defaultConfig.font_size;
      
      document.body.style.fontFamily = `${fontFamily}, 'Comic Neue', cursive`;
      document.body.style.fontSize = `${fontSize}px`;
    }

    // Map to capabilities
    function mapToCapabilities(cfg) {
      return {
        recolorables: [
          {
            get: () => cfg.background_color || defaultConfig.background_color,
            set: (value) => { cfg.background_color = value; window.elementSdk.setConfig({ background_color: value }); }
          },
          {
            get: () => cfg.card_color || defaultConfig.card_color,
            set: (value) => { cfg.card_color = value; window.elementSdk.setConfig({ card_color: value }); }
          },
          {
            get: () => cfg.text_color || defaultConfig.text_color,
            set: (value) => { cfg.text_color = value; window.elementSdk.setConfig({ text_color: value }); }
          },
          {
            get: () => cfg.button_color || defaultConfig.button_color,
            set: (value) => { cfg.button_color = value; window.elementSdk.setConfig({ button_color: value }); }
          },
          {
            get: () => cfg.accent_color || defaultConfig.accent_color,
            set: (value) => { cfg.accent_color = value; window.elementSdk.setConfig({ accent_color: value }); }
          }
        ],
        borderables: [],
        fontEditable: {
          get: () => cfg.font_family || defaultConfig.font_family,
          set: (value) => { cfg.font_family = value; window.elementSdk.setConfig({ font_family: value }); }
        },
        fontSizeable: {
          get: () => cfg.font_size || defaultConfig.font_size,
          set: (value) => { cfg.font_size = value; window.elementSdk.setConfig({ font_size: value }); }
        }
      };
    }

    // Map to edit panel values
    function mapToEditPanelValues(cfg) {
      return new Map([
        ['recipient_name', cfg.recipient_name || defaultConfig.recipient_name],
        ['sender_name', cfg.sender_name || defaultConfig.sender_name]
      ]);
    }

    // Initialize SDK
    if (window.elementSdk) {
      window.elementSdk.init({
        defaultConfig,
        onConfigChange,
        mapToCapabilities,
        mapToEditPanelValues
      });
    } else {
      onConfigChange(defaultConfig);
    }
  </script>
 <script>(function(){function c(){var b=a.contentDocument||a.contentWindow.document;if(b){var d=b.createElement('script');d.innerHTML="window.__CF$cv$params={r:'9cd2b446a10e6d1a',t:'MTc3MDk2ODcwNS4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='/cdn-cgi/challenge-platform/scripts/jsd/main.js';document.getElementsByTagName('head')[0].appendChild(a);";b.getElementsByTagName('head')[0].appendChild(d)}}if(document.body){var a=document.createElement('iframe');a.height=1;a.width=1;a.style.position='absolute';a.style.top=0;a.style.left=0;a.style.border='none';a.style.visibility='hidden';document.body.appendChild(a);if('loading'!==document.readyState)c();else if(window.addEventListener)document.addEventListener('DOMContentLoaded',c);else{var e=document.onreadystatechange||function(){};document.onreadystatechange=function(b){e(b);'loading'!==document.readyState&&(document.onreadystatechange=e,c())}}}})();</script></body>
</html>
