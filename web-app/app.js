(function () {
  "use strict";

  const STORAGE_KEYS = {
    users: "photora_users_v1",
    session: "photora_session_v1",
    chats: "photora_chats_v1"
  };

  // ==================== DOM HELPERS ====================
  const $ = (id) => document.getElementById(id);

  const authView = $("auth-view");
  const appView = $("app-view");
  const authAlert = $("auth-alert");
  const loginPanel = $("login-panel");
  const signupPanel = $("signup-panel");
  const forgotPanel = $("forgot-panel");
  const googleModal = $("google-modal");

  const topicsSidebar = $("topics-sidebar");
  const sidebarBackdrop = $("sidebar-backdrop");
  const topicsList = $("topics-list");
  const topicSearch = $("topic-search");
  const chatMessages = $("chat-messages");
  const quickChips = $("quick-chips");
  const chatForm = $("chat-form");
  const chatInput = $("chat-input");

  const quizBody = $("quiz-body");
  const quizScoreBadge = $("quiz-score-badge");

  let currentUser = null;
  let quizIndex = 0;
  let quizScore = 0;
  let quizAnswered = false;

  // ==================== STORAGE ====================
  function loadJSON(key, fallback) {
    try {
      const raw = localStorage.getItem(key);
      return raw ? JSON.parse(raw) : fallback;
    } catch {
      return fallback;
    }
  }

  function saveJSON(key, value) {
    try {
      localStorage.setItem(key, JSON.stringify(value));
    } catch {
      // Ignore quota errors in restricted browsing modes
    }
  }

  function getUsers() {
    return loadJSON(STORAGE_KEYS.users, []);
  }

  function saveUsers(users) {
    saveJSON(STORAGE_KEYS.users, users);
  }

  function getChatHistory(email) {
    const all = loadJSON(STORAGE_KEYS.chats, {});
    return all[email] || [];
  }

  function saveChatHistory(email, messages) {
    const all = loadJSON(STORAGE_KEYS.chats, {});
    all[email] = messages.slice(-60);
    saveJSON(STORAGE_KEYS.chats, all);
  }

  function getInitials(name) {
    return (name || "U")
      .trim()
      .split(/\s+/)
      .slice(0, 2)
      .map((part) => part[0].toUpperCase())
      .join("");
  }

  function validEmail(email) {
    return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
  }

  function formatTime() {
    return new Date().toLocaleTimeString([], { hour: "2-digit", minute: "2-digit" });
  }

  // ==================== AUTH UI ====================
  function showAlert(message, type = "error") {
    authAlert.textContent = message;
    authAlert.className = `alert ${type}`;
  }

  function clearAlert() {
    authAlert.textContent = "";
    authAlert.className = "alert hidden";
  }

  function switchAuthPanel(target) {
    clearAlert();
    loginPanel.classList.toggle("hidden", target !== "login");
    signupPanel.classList.toggle("hidden", target !== "signup");
    forgotPanel.classList.toggle("hidden", target !== "forgot");
  }

  document.querySelectorAll("[data-switch]").forEach((btn) => {
    btn.addEventListener("click", () => switchAuthPanel(btn.dataset.switch));
  });

  document.querySelectorAll(".toggle-pw").forEach((btn) => {
    btn.addEventListener("click", () => {
      const input = $(btn.dataset.target);
      const isHidden = input.type === "password";
      input.type = isHidden ? "text" : "password";
      btn.textContent = isHidden ? "Hide" : "Show";
    });
  });

  function enterApp(user, remember = true) {
    currentUser = user;
    if (remember) {
      saveJSON(STORAGE_KEYS.session, user);
    } else {
      sessionStorage.setItem(STORAGE_KEYS.session, JSON.stringify(user));
      localStorage.removeItem(STORAGE_KEYS.session);
    }

    $("user-name").textContent = user.name;
    $("user-avatar").textContent = getInitials(user.name);

    authView.classList.add("hidden");
    appView.classList.remove("hidden");

    renderTopics();
    renderQuickChips();
    loadUserMessages();
    renderQuizQuestion();
    setTimeout(() => chatInput.focus(), 100);
  }

  // Login form
  $("login-form").addEventListener("submit", (e) => {
    e.preventDefault();
    clearAlert();

    const email = $("login-email").value.trim().toLowerCase();
    const password = $("login-password").value;
    const remember = $("remember-me").checked;

    if (!validEmail(email)) {
      return showAlert("Please enter a valid email address.");
    }
    if (password.length < 6) {
      return showAlert("Password must be at least 6 characters.");
    }

    const users = getUsers();
    const found = users.find((u) => u.email === email);

    if (!found) {
      return showAlert("No account found with this email. Click 'Create account' to sign up.");
    }
    if (found.provider === "google" && !found.password) {
      return showAlert("This account uses Google Login. Please click 'Continue with Google'.");
    }
    if (found.password !== password) {
      return showAlert("Incorrect password. Try again or use 'Forgot password?'.");
    }

    enterApp({ name: found.name, email: found.email, provider: "email" }, remember);
  });

  // Signup form
  $("signup-form").addEventListener("submit", (e) => {
    e.preventDefault();
    clearAlert();

    const name = $("signup-name").value.trim();
    const email = $("signup-email").value.trim().toLowerCase();
    const password = $("signup-password").value;
    const confirm = $("signup-confirm").value;

    if (name.length < 2) {
      return showAlert("Please enter your full name.");
    }
    if (!validEmail(email)) {
      return showAlert("Please enter a valid email address.");
    }
    if (password.length < 6) {
      return showAlert("Password must be at least 6 characters.");
    }
    if (password !== confirm) {
      return showAlert("Passwords do not match.");
    }

    const users = getUsers();
    if (users.some((u) => u.email === email)) {
      return showAlert("An account with this email already exists. Please log in.");
    }

    const newUser = { name, email, password, provider: "email" };
    users.push(newUser);
    saveUsers(users);

    $("signup-form").reset();
    enterApp({ name, email, provider: "email" }, true);
  });

  // Forgot password form
  $("forgot-form").addEventListener("submit", (e) => {
    e.preventDefault();
    clearAlert();

    const email = $("forgot-email").value.trim().toLowerCase();
    const newPassword = $("forgot-new-pw").value;

    if (!validEmail(email)) {
      return showAlert("Please enter a valid email address.");
    }
    if (newPassword.length < 6) {
      return showAlert("New password must be at least 6 characters.");
    }

    const users = getUsers();
    const idx = users.findIndex((u) => u.email === email);
    if (idx === -1) {
      return showAlert("No local account found for that email. Try 'Create account' first.");
    }

    users[idx].password = newPassword;
    users[idx].provider = "email";
    saveUsers(users);

    $("forgot-form").reset();
    switchAuthPanel("login");
    $("login-email").value = email;
    showAlert("Password updated! You can now log in with your new password.", "success");
  });

  // Google Demo Login modal
  function closeGoogleModal() {
    googleModal.classList.add("hidden");
  }

  $("google-login-btn").addEventListener("click", () => {
    googleModal.classList.remove("hidden");
  });

  googleModal.querySelectorAll("[data-close-modal]").forEach((el) => {
    el.addEventListener("click", closeGoogleModal);
  });

  function signInWithGoogleDemo(name, email) {
    const cleanEmail = email.trim().toLowerCase();
    const users = getUsers();
    if (!users.some((u) => u.email === cleanEmail)) {
      users.push({ name, email: cleanEmail, provider: "google" });
      saveUsers(users);
    }
    closeGoogleModal();
    enterApp({ name, email: cleanEmail, provider: "google" }, true);
  }

  googleModal.querySelectorAll(".google-account-btn").forEach((btn) => {
    btn.addEventListener("click", () => {
      signInWithGoogleDemo(btn.dataset.gName, btn.dataset.gEmail);
    });
  });

  $("google-custom-form").addEventListener("submit", (e) => {
    e.preventDefault();
    const email = $("google-custom-email").value.trim().toLowerCase();
    if (!validEmail(email)) {
      $("google-custom-email").focus();
      return;
    }
    const nameGuess = email
      .split("@")[0]
      .replace(/[._-]+/g, " ")
      .replace(/\b\w/g, (c) => c.toUpperCase());
    $("google-custom-email").value = "";
    signInWithGoogleDemo(nameGuess || "Google User", email);
  });

  // Logout
  $("logout-btn").addEventListener("click", () => {
    localStorage.removeItem(STORAGE_KEYS.session);
    sessionStorage.removeItem(STORAGE_KEYS.session);
    currentUser = null;
    appView.classList.add("hidden");
    authView.classList.remove("hidden");
    switchAuthPanel("login");
    $("login-password").value = "";
  });

  // ==================== TABS & SIDEBAR ====================
  document.querySelectorAll(".tab-btn").forEach((btn) => {
    btn.addEventListener("click", () => {
      const tab = btn.dataset.tab;
      document.querySelectorAll(".tab-btn").forEach((b) => {
        const active = b.dataset.tab === tab;
        b.classList.toggle("active", active);
        b.setAttribute("aria-selected", String(active));
      });
      $("chat-section").classList.toggle("hidden", tab !== "chat");
      $("quiz-section").classList.toggle("hidden", tab !== "quiz");
      closeSidebar();
    });
  });

  function openSidebar() {
    topicsSidebar.classList.add("open");
    sidebarBackdrop.classList.remove("hidden");
  }

  function closeSidebar() {
    topicsSidebar.classList.remove("open");
    sidebarBackdrop.classList.add("hidden");
  }

  $("menu-btn").addEventListener("click", openSidebar);
  $("close-sidebar-btn").addEventListener("click", closeSidebar);
  sidebarBackdrop.addEventListener("click", closeSidebar);

  function renderTopics(filter = "") {
    const q = filter.trim().toLowerCase();
    const filtered = window.PHOTORA_TOPICS.filter(
      (t) =>
        !q ||
        t.title.toLowerCase().includes(q) ||
        t.subtitle.toLowerCase().includes(q) ||
        t.keywords.some((k) => k.includes(q))
    );

    topicsList.innerHTML = "";
    if (!filtered.length) {
      const empty = document.createElement("p");
      empty.style.cssText = "font-size:0.84rem;color:#64748b;padding:8px;";
      empty.textContent = "No matching topics.";
      topicsList.appendChild(empty);
      return;
    }

    for (const topic of filtered) {
      const btn = document.createElement("button");
      btn.type = "button";
      btn.className = "topic-item";
      const strong = document.createElement("strong");
      strong.textContent = topic.title;
      const small = document.createElement("small");
      small.textContent = topic.subtitle;
      btn.append(strong, small);
      btn.addEventListener("click", () => {
        // Switch back to chat tab
        document.querySelector('[data-tab="chat"]').click();
        closeSidebar();
        askQuestion(topic.sample);
      });
      topicsList.appendChild(btn);
    }
  }

  topicSearch.addEventListener("input", () => renderTopics(topicSearch.value));

  function renderQuickChips() {
    quickChips.innerHTML = "";
    for (const q of window.PHOTORA_STARTERS) {
      const chip = document.createElement("button");
      chip.type = "button";
      chip.className = "chip";
      chip.textContent = q;
      chip.addEventListener("click", () => askQuestion(q));
      quickChips.appendChild(chip);
    }
  }

  // ==================== CHAT ENGINE ====================
  function scrollToBottom() {
    chatMessages.scrollTop = chatMessages.scrollHeight;
  }

  function createMessageEl(msg) {
    const row = document.createElement("div");
    row.className = `msg ${msg.role}`;

    const avatar = document.createElement("div");
    avatar.className = "msg-avatar";
    avatar.textContent = msg.role === "user" ? getInitials(currentUser?.name || "U") : "AI";

    const wrap = document.createElement("div");
    const bubble = document.createElement("div");
    bubble.className = "msg-bubble";

    if (msg.role === "user") {
      bubble.textContent = msg.text;
    } else {
      const answer = msg.answer;
      const heading = document.createElement("h4");
      heading.textContent = answer.title;
      bubble.appendChild(heading);

      const summary = document.createElement("p");
      summary.textContent = answer.summary;
      bubble.appendChild(summary);

      if (answer.points && answer.points.length) {
        const ul = document.createElement("ul");
        for (const pt of answer.points) {
          const li = document.createElement("li");
          li.textContent = pt;
          ul.appendChild(li);
        }
        bubble.appendChild(ul);
      }

      if (answer.law) {
        const tag = document.createElement("span");
        tag.className = "law-tag";
        tag.textContent = answer.law;
        bubble.appendChild(tag);
      }
    }

    const meta = document.createElement("div");
    meta.className = "msg-meta";
    const timeEl = document.createElement("span");
    timeEl.textContent = msg.time || formatTime();
    meta.appendChild(timeEl);

    if (msg.role === "bot") {
      const copyBtn = document.createElement("button");
      copyBtn.type = "button";
      copyBtn.className = "copy-btn";
      copyBtn.textContent = "Copy";
      copyBtn.addEventListener("click", () => {
        const a = msg.answer;
        const plain = [
          a.title,
          a.summary,
          ...(a.points || []).map((p) => `• ${p}`),
          a.law ? `Ref: ${a.law}` : ""
        ]
          .filter(Boolean)
          .join("\n");
        navigator.clipboard?.writeText(plain).then(() => {
          copyBtn.textContent = "Copied!";
          setTimeout(() => (copyBtn.textContent = "Copy"), 1500);
        });
      });
      meta.appendChild(copyBtn);
    }

    wrap.append(bubble, meta);
    row.append(avatar, wrap);
    return row;
  }

  function showTyping() {
    const row = document.createElement("div");
    row.className = "msg bot";
    row.id = "typing-row";
    row.innerHTML = `
      <div class="msg-avatar">AI</div>
      <div class="msg-bubble">
        <div class="typing" aria-label="Thinking">
          <span></span><span></span><span></span>
        </div>
      </div>
    `;
    chatMessages.appendChild(row);
    scrollToBottom();
  }

  function hideTyping() {
    const el = $("typing-row");
    if (el) el.remove();
  }

  function appendAndSave(msg) {
    chatMessages.appendChild(createMessageEl(msg));
    scrollToBottom();
    if (currentUser) {
      const history = getChatHistory(currentUser.email);
      history.push(msg);
      saveChatHistory(currentUser.email, history);
    }
  }

  function getWelcomeMessage() {
    const firstName = (currentUser?.name || "there").split(/\s+/)[0];
    return {
      role: "bot",
      time: formatTime(),
      answer: {
        title: `Hi ${firstName}! Ask me about photography laws`,
        summary: "I explain Indian photography rules, privacy, consent, copyright, drones, and safety in simple language. Pick a quick topic or type your own question below.",
        points: [
          "Public places, street photography & privacy rights",
          "Malls, railways, metro, airports & police rules",
          "Copyright ownership, model releases & children's privacy"
        ],
        law: "Photora AI · Prompts 1-24 Knowledge Base"
      }
    };
  }

  function loadUserMessages() {
    chatMessages.innerHTML = "";
    const history = getChatHistory(currentUser.email);
    if (!history.length) {
      const welcome = getWelcomeMessage();
      appendAndSave(welcome);
      return;
    }
    for (const msg of history) {
      chatMessages.appendChild(createMessageEl(msg));
    }
    scrollToBottom();
  }

  function askQuestion(text) {
    const cleaned = text.trim();
    if (!cleaned) return;

    appendAndSave({ role: "user", text: cleaned, time: formatTime() });
    chatInput.value = "";
    showTyping();

    setTimeout(() => {
      hideTyping();
      const answer = window.answerPhotoraQuestion(cleaned);
      appendAndSave({ role: "bot", answer, time: formatTime() });
    }, 380);
  }

  chatForm.addEventListener("submit", (e) => {
    e.preventDefault();
    askQuestion(chatInput.value);
  });

  $("clear-chat-btn").addEventListener("click", () => {
    if (!currentUser) return;
    saveChatHistory(currentUser.email, []);
    loadUserMessages();
    closeSidebar();
  });

  // ==================== QUIZ CONTROLLER ====================
  function updateScoreBadge() {
    const answeredCount = Math.min(quizIndex + (quizAnswered ? 1 : 0), window.PHOTORA_QUIZ.length);
    quizScoreBadge.textContent = `Score: ${quizScore} / ${answeredCount}`;
  }

  function renderQuizQuestion() {
    const questions = window.PHOTORA_QUIZ;
    quizAnswered = false;

    if (quizIndex >= questions.length) {
      quizScoreBadge.textContent = `Final: ${quizScore} / ${questions.length}`;
      quizBody.innerHTML = "";

      const progress = document.createElement("div");
      progress.className = "quiz-progress";
      progress.textContent = "Quiz Completed";

      const title = document.createElement("div");
      title.className = "quiz-question";
      const pct = Math.round((quizScore / questions.length) * 100);
      title.textContent = `You scored ${quizScore} out of ${questions.length} (${pct}%)`;

      const msg = document.createElement("div");
      msg.className = "quiz-explain";
      msg.textContent =
        pct >= 80
          ? "Awesome! You have strong legal awareness for shooting safely in India."
          : pct >= 50
            ? "Good job! Review the Quick Topics in AI Chat to brush up on any missed laws."
            : "Great start — explore the Quick Topics in AI Chat and try again!";

      const actions = document.createElement("div");
      actions.className = "quiz-actions";
      const retryBtn = document.createElement("button");
      retryBtn.type = "button";
      retryBtn.className = "btn btn-primary";
      retryBtn.textContent = "Restart Quiz";
      retryBtn.addEventListener("click", () => {
        quizIndex = 0;
        quizScore = 0;
        renderQuizQuestion();
      });
      actions.appendChild(retryBtn);

      quizBody.append(progress, title, msg, actions);
      return;
    }

    const item = questions[quizIndex];
    updateScoreBadge();
    quizBody.innerHTML = "";

    const progress = document.createElement("div");
    progress.className = "quiz-progress";
    progress.textContent = `Question ${quizIndex + 1} of ${questions.length}`;

    const qEl = document.createElement("div");
    qEl.className = "quiz-question";
    qEl.textContent = item.q;

    const optionsWrap = document.createElement("div");
    optionsWrap.className = "quiz-options";

    const explainEl = document.createElement("div");
    explainEl.className = "quiz-explain hidden";

    const actions = document.createElement("div");
    actions.className = "quiz-actions";
    const nextBtn = document.createElement("button");
    nextBtn.type = "button";
    nextBtn.className = "btn btn-primary hidden";
    nextBtn.textContent = quizIndex === questions.length - 1 ? "See Final Score" : "Next Question";
    nextBtn.addEventListener("click", () => {
      quizIndex += 1;
      renderQuizQuestion();
    });
    actions.appendChild(nextBtn);

    item.options.forEach((optText, i) => {
      const btn = document.createElement("button");
      btn.type = "button";
      btn.className = "quiz-opt";
      btn.textContent = optText;
      btn.addEventListener("click", () => {
        if (quizAnswered) return;
        quizAnswered = true;
        if (i === item.answer) {
          quizScore += 1;
          btn.classList.add("correct");
        } else {
          btn.classList.add("wrong");
          optionsWrap.children[item.answer].classList.add("correct");
        }
        Array.from(optionsWrap.children).forEach((b) => (b.disabled = true));
        explainEl.textContent = item.explain;
        explainEl.classList.remove("hidden");
        nextBtn.classList.remove("hidden");
        updateScoreBadge();
      });
      optionsWrap.appendChild(btn);
    });

    quizBody.append(progress, qEl, optionsWrap, explainEl, actions);
  }

  // ==================== BOOTSTRAP ====================
  const savedLocal = loadJSON(STORAGE_KEYS.session, null);
  let savedSession = savedLocal;
  if (!savedSession) {
    try {
      const raw = sessionStorage.getItem(STORAGE_KEYS.session);
      savedSession = raw ? JSON.parse(raw) : null;
    } catch {
      savedSession = null;
    }
  }

  if (savedSession && savedSession.email) {
    enterApp(savedSession, Boolean(savedLocal));
  }
})();
