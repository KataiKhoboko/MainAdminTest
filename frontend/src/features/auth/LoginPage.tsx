import React, { useState, useEffect } from "react";
import RegisterPatient from "./RegisterPatient";
import { loginFirestore, type DbUser } from "./authFirestoreDb";
import { db } from "../../firebase/firebase";
import { doc, onSnapshot } from "firebase/firestore";
import { User, Lock, Eye, EyeOff, Building2, HeartPulse, ShieldPlus, Stethoscope, Globe2, ShieldAlert, Activity, Syringe, ExternalLink, Radio, PlayCircle, Newspaper, Mic2, ChevronLeft, ChevronRight, Droplets, ThermometerSun, Wind, Siren, Sparkles } from "lucide-react";

type SessionUser = {
  role:
    | "MAIN_ADMIN"
    | "HOSPITAL_ADMIN"
    | "DOCTOR"
    | "PHARMACIST"
    | "RECEPTIONIST"
    | "LAB_STAFF"
    | "PATIENT";
  userId: string;
  hospitalId?: string;
  fullName?: string;
};

type Props = {
  onLogin: (payload: SessionUser) => void;
};

type PublicHealthCategory = "OUTBREAKS" | "AWARENESS" | "ROUTINES" | "VACCINATION";

type PublicHealthItem = {
  id: string;
  category: PublicHealthCategory;
  title: string;
  summary: string;
  sourceLabel: string;
  sourceUrl: string;
  sourceDateLabel: string;
};

type LiveWhoFeedItem = {
  title: string;
  summary: string;
  sourceLabel: string;
  sourceUrl: string;
  imageUrl?: string;
  mediaType?: "VIDEO" | "AUDIO";
};

type PublicHomepageSettings = {
  enabled: boolean;
  showBreakingNews: boolean;
  showTopStories: boolean;
  showHealthMedia: boolean;
  showUtilityRail: boolean;
  allowImages: boolean;
  allowVideos: boolean;
  allowedCategories: PublicHealthCategory[];
};

type StoryVisual = {
  gradient: string;
  badge: string;
};

const PUBLIC_HEALTH_INFO: PublicHealthItem[] = [
  {
    id: "who-don",
    category: "OUTBREAKS",
    title: "Disease outbreak updates",
    summary:
      "Follow WHO Disease Outbreak News for confirmed or potential public health events of international concern.",
    sourceLabel: "WHO Disease Outbreak News",
    sourceUrl: "https://www.who.int/emergencies/disease-outbreak-news",
    sourceDateLabel: "WHO outbreak updates",
  },
  {
    id: "who-covid",
    category: "OUTBREAKS",
    title: "COVID-19 information",
    summary:
      "See WHO guidance on symptoms, prevention, vaccination, and when to seek medical attention for COVID-19.",
    sourceLabel: "WHO Coronavirus Topic",
    sourceUrl: "https://www.who.int/health-topics/coronavirus",
    sourceDateLabel: "WHO health topic",
  },
  {
    id: "who-ipc",
    category: "AWARENESS",
    title: "Infection prevention and control",
    summary:
      "WHO explains practical infection prevention measures that protect patients, visitors, and health workers.",
    sourceLabel: "WHO IPC Overview",
    sourceUrl: "https://www.who.int/health-topics/infection-prevention-and-control",
    sourceDateLabel: "WHO health topic",
  },
  {
    id: "who-hand-hygiene",
    category: "AWARENESS",
    title: "Hand hygiene guidance",
    summary:
      "Clean hands are one of the strongest infection-control steps in hospitals and community settings.",
    sourceLabel: "WHO Hand Hygiene",
    sourceUrl: "https://www.who.int/teams/integrated-health-services/infection-prevention-control/hand-hygiene",
    sourceDateLabel: "WHO guidance hub",
  },
  {
    id: "who-diet",
    category: "ROUTINES",
    title: "Healthy diet routines",
    summary:
      "WHO recommends balanced eating patterns built on adequacy, balance, moderation, and diversity.",
    sourceLabel: "WHO Healthy Diet",
    sourceUrl: "https://www.who.int/news-room/fact-sheets/detail/healthy-diet",
    sourceDateLabel: "Updated 26 January 2026",
  },
  {
    id: "who-activity",
    category: "ROUTINES",
    title: "Physical activity habits",
    summary:
      "WHO notes that any amount of physical activity is better than none and supports physical and mental health.",
    sourceLabel: "WHO Physical Activity",
    sourceUrl: "https://www.who.int/news-room/fact-sheets/detail/physical-activity",
    sourceDateLabel: "Updated 26 June 2024",
  },
  {
    id: "who-vaccines",
    category: "VACCINATION",
    title: "Vaccines and immunization",
    summary:
      "WHO describes immunization as one of the best health investments and a key tool for outbreak prevention.",
    sourceLabel: "WHO Vaccines and Immunization",
    sourceUrl: "https://www.who.int/health-topics/vaccines-and-immunization",
    sourceDateLabel: "WHO health topic",
  },
  {
    id: "who-vaccination-qa",
    category: "VACCINATION",
    title: "What vaccination means",
    summary:
      "WHO explains how vaccines work and why they safely build protection before exposure to disease.",
    sourceLabel: "WHO Vaccination Q&A",
    sourceUrl: "https://www.who.int/news-room/questions-and-answers/item/vaccines-and-immunization-what-is-vaccination",
    sourceDateLabel: "Updated 22 October 2025",
  },
];

const HEALTH_MEDIA_FEATURES = [
  {
    id: "science-in-5",
    title: "Science in 5",
    summary: "Short WHO expert video and audio explainers on urgent health topics and everyday health questions.",
    sourceLabel: "WHO Science in 5",
    sourceUrl: "https://www.who.int/podcasts/series/science-in-5",
    accent: "#4ade80",
    icon: PlayCircle,
  },
  {
    id: "who-podcasts",
    title: "WHO Podcasts",
    summary: "Health stories, expert interviews, and public health updates in official WHO podcast series.",
    sourceLabel: "WHO Podcasts",
    sourceUrl: "https://www.who.int/podcasts",
    accent: "#f59e0b",
    icon: Mic2,
  },
  {
    id: "press-conferences",
    title: "Live Press Conferences",
    summary: "Watch official WHO press conference recordings and follow major health announcements as they happen.",
    sourceLabel: "WHO Newsroom",
    sourceUrl: "https://www.who.int/news-room",
    accent: "#38bdf8",
    icon: Radio,
  },
];

const STORY_VISUALS: StoryVisual[] = [
  {
    gradient: "linear-gradient(135deg, rgba(220,38,38,0.84), rgba(15,23,42,0.58)), radial-gradient(circle at 30% 20%, rgba(255,255,255,0.28), transparent 28%)",
    badge: "Outbreak watch",
  },
  {
    gradient: "linear-gradient(135deg, rgba(14,165,233,0.84), rgba(15,23,42,0.6)), radial-gradient(circle at 70% 22%, rgba(255,255,255,0.24), transparent 24%)",
    badge: "Prevention",
  },
  {
    gradient: "linear-gradient(135deg, rgba(16,185,129,0.84), rgba(15,23,42,0.62)), radial-gradient(circle at 20% 18%, rgba(255,255,255,0.22), transparent 25%)",
    badge: "Healthy routine",
  },
  {
    gradient: "linear-gradient(135deg, rgba(249,115,22,0.82), rgba(15,23,42,0.62)), radial-gradient(circle at 75% 25%, rgba(255,255,255,0.24), transparent 22%)",
    badge: "Vaccination",
  },
];

const HEALTH_TIPS = [
  "Wash hands before touching patients and after leaving care areas.",
  "Keep indoor spaces ventilated when respiratory illness is rising.",
  "Stay hydrated and limit heat exposure during hot afternoons.",
  "Follow vaccination schedules and seek advice early when symptoms worsen.",
];

const DEFAULT_PUBLIC_HOMEPAGE_SETTINGS: PublicHomepageSettings = {
  enabled: true,
  showBreakingNews: true,
  showTopStories: true,
  showHealthMedia: true,
  showUtilityRail: true,
  allowImages: true,
  allowVideos: true,
  allowedCategories: ["OUTBREAKS", "AWARENESS", "ROUTINES", "VACCINATION"],
};

const LoginPage: React.FC<Props> = ({ onLogin }) => {
  const [showRegister, setShowRegister] = useState(false);
  const [identifier, setIdentifier] = useState("");
  const [password, setPassword] = useState("");
  const [showPassword, setShowPassword] = useState(false);
  const [focused, setFocused] = useState<"id" | "pass" | null>(null);
  const [mounted, setMounted] = useState(false);
  const [isCompact, setIsCompact] = useState(false);
  const [isPhone, setIsPhone] = useState(false);
  const [healthCategory, setHealthCategory] = useState<PublicHealthCategory>("OUTBREAKS");
  const [liveHealthItems, setLiveHealthItems] = useState<LiveWhoFeedItem[]>([]);
  const [breakingNewsItems, setBreakingNewsItems] = useState<LiveWhoFeedItem[]>([]);
  const [mediaItems, setMediaItems] = useState<LiveWhoFeedItem[]>([]);
  const [featuredStoryIndex, setFeaturedStoryIndex] = useState(0);
  const [publicHomepageSettings, setPublicHomepageSettings] = useState<PublicHomepageSettings>(
    DEFAULT_PUBLIC_HOMEPAGE_SETTINGS
  );
  const [loadingHealthFeed, setLoadingHealthFeed] = useState(false);
  const [loadingBreakingNews, setLoadingBreakingNews] = useState(false);
  const [loadingMedia, setLoadingMedia] = useState(false);
  const [healthFeedError, setHealthFeedError] = useState("");
  const [breakingNewsError, setBreakingNewsError] = useState("");
  const [mediaError, setMediaError] = useState("");

  const allowedCategoryOptions = publicHomepageSettings.allowedCategories.length > 0
    ? publicHomepageSettings.allowedCategories
    : DEFAULT_PUBLIC_HOMEPAGE_SETTINGS.allowedCategories;
  const currentHealthCategory = allowedCategoryOptions.includes(healthCategory)
    ? healthCategory
    : allowedCategoryOptions[0];

  const [err, setErr] = useState("");
  const [loading, setLoading] = useState(false);

  useEffect(() => {
    setMounted(true); // entrance animation
  }, []);

  useEffect(() => {
    const unsubscribe = onSnapshot(
      doc(db, "app_settings", "main_admin"),
      (snapshot) => {
        const next = snapshot.data() as { publicHomepage?: Partial<PublicHomepageSettings> } | undefined;
        setPublicHomepageSettings({
          ...DEFAULT_PUBLIC_HOMEPAGE_SETTINGS,
          ...(next?.publicHomepage || {}),
          allowedCategories:
            next?.publicHomepage?.allowedCategories && next.publicHomepage.allowedCategories.length > 0
              ? next.publicHomepage.allowedCategories
              : DEFAULT_PUBLIC_HOMEPAGE_SETTINGS.allowedCategories,
        });
      },
      () => {
        setPublicHomepageSettings(DEFAULT_PUBLIC_HOMEPAGE_SETTINGS);
      }
    );

    return () => unsubscribe();
  }, []);

  useEffect(() => {
    let cancelled = false;

    const loadWhoFeed = async () => {
      setLoadingHealthFeed(true);
      setHealthFeedError("");

      try {
        const response = await fetch(
          `http://localhost:8000/public-health/who-feed?category=${encodeURIComponent(currentHealthCategory)}`
        );

        if (!response.ok) {
          throw new Error(`WHO feed request failed with status ${response.status}`);
        }

        const payload = await response.json();
        if (!cancelled) {
          setLiveHealthItems(Array.isArray(payload?.items) ? payload.items : []);
        }
      } catch (e: any) {
        if (!cancelled) {
          setLiveHealthItems([]);
          setHealthFeedError(e?.message || "Unable to load live WHO updates right now.");
        }
      } finally {
        if (!cancelled) {
          setLoadingHealthFeed(false);
        }
      }
    };

    void loadWhoFeed();

    return () => {
      cancelled = true;
    };
  }, [currentHealthCategory]);

  useEffect(() => {
    let cancelled = false;

    const loadBreakingNews = async () => {
      setLoadingBreakingNews(true);
      setBreakingNewsError("");

      try {
        const response = await fetch("http://localhost:8000/public-health/who-feed?category=OUTBREAKS");
        if (!response.ok) {
          throw new Error(`Breaking news request failed with status ${response.status}`);
        }

        const payload = await response.json();
        if (!cancelled) {
          setBreakingNewsItems(Array.isArray(payload?.items) ? payload.items.slice(0, 4) : []);
        }
      } catch (e: any) {
        if (!cancelled) {
          setBreakingNewsItems([]);
          setBreakingNewsError(e?.message || "Unable to load breaking health news.");
        }
      } finally {
        if (!cancelled) {
          setLoadingBreakingNews(false);
        }
      }
    };

    void loadBreakingNews();

    return () => {
      cancelled = true;
    };
  }, []);

  useEffect(() => {
    let cancelled = false;

    const loadWhoMedia = async () => {
      setLoadingMedia(true);
      setMediaError("");

      try {
        const response = await fetch("http://localhost:8000/public-health/who-media");
        if (!response.ok) {
          throw new Error(`WHO media request failed with status ${response.status}`);
        }

        const payload = await response.json();
        if (!cancelled) {
          setMediaItems(Array.isArray(payload?.items) ? payload.items : []);
        }
      } catch (e: any) {
        if (!cancelled) {
          setMediaItems([]);
          setMediaError(e?.message || "Unable to load WHO media right now.");
        }
      } finally {
        if (!cancelled) {
          setLoadingMedia(false);
        }
      }
    };

    void loadWhoMedia();

    return () => {
      cancelled = true;
    };
  }, []);

  const fallbackHealthInfoItems = PUBLIC_HEALTH_INFO.filter((item) => item.category === currentHealthCategory);
  const safeFeaturedIndex =
    breakingNewsItems.length === 0 ? 0 : Math.min(featuredStoryIndex, breakingNewsItems.length - 1);
  const featuredBreakingStory = breakingNewsItems[safeFeaturedIndex] || null;
  const supportingBreakingStories = breakingNewsItems.filter((_, index) => index !== safeFeaturedIndex).slice(0, 2);
  const topStories = (liveHealthItems.length > 0
    ? liveHealthItems
    : fallbackHealthInfoItems.map((item) => ({
        title: item.title,
        summary: item.summary,
        sourceLabel: item.sourceLabel,
        sourceUrl: item.sourceUrl,
        imageUrl: "",
      }))
  ).slice(0, 4);
  const alertStories = (breakingNewsItems.length > 0 ? breakingNewsItems : topStories).slice(0, 3);
  const currentTip = HEALTH_TIPS[safeFeaturedIndex % HEALTH_TIPS.length];
  const visibleMediaItems = mediaItems.length > 0
    ? mediaItems
    : HEALTH_MEDIA_FEATURES.map((feature) => ({
        title: feature.title,
        summary: feature.summary,
        sourceLabel: feature.sourceLabel,
        sourceUrl: feature.sourceUrl,
        imageUrl: "",
        mediaType: "VIDEO" as const,
      }));

  useEffect(() => {
    if (breakingNewsItems.length <= 1) return;

    const timer = window.setInterval(() => {
      setFeaturedStoryIndex((current) => (current + 1) % breakingNewsItems.length);
    }, 6000);

    return () => window.clearInterval(timer);
  }, [breakingNewsItems]);

  useEffect(() => {
    setFeaturedStoryIndex(0);
  }, [breakingNewsItems.length]);

  useEffect(() => {
    const updateLayout = () => {
      setIsCompact(window.innerWidth <= 980);
      setIsPhone(window.innerWidth <= 640);
    };

    updateLayout();
    window.addEventListener("resize", updateLayout);
    return () => window.removeEventListener("resize", updateLayout);
  }, []);

  useEffect(() => {
    if (!allowedCategoryOptions.includes(healthCategory)) {
      setHealthCategory(allowedCategoryOptions[0]);
    }
  }, [allowedCategoryOptions, healthCategory]);

  const handleUserLogin = (user: DbUser) => {
    onLogin({
      role: user.role,
      userId: user.userId,
      hospitalId: user.hospitalId || "",
      fullName: user.fullName || "",
    });
  };

  const submit = async () => {
    setErr("");
    setLoading(true);

    try {
      if (!identifier.trim()) return setErr("Identifier is required.");
      if (!password.trim()) return setErr("Password is required.");

      const user = await loginFirestore(identifier.trim(), password.trim());
      if (!user) return setErr("User not found OR wrong password.");

      handleUserLogin(user);
    } catch (e: any) {
      setErr(e?.message || "Login failed.");
    } finally {
      setLoading(false);
    }
  };

  if (showRegister) {
    return (
      <RegisterPatient
        onBackToLogin={() => setShowRegister(false)}
        onRegistered={(user) =>
          onLogin({
            role: user.role,
            userId: user.userId,
            fullName: user.fullName,
          })
        }
      />
    );
  }

  return (
    <div style={styles.page}>
      <div
        style={{
          ...styles.container,
          ...(isCompact ? styles.containerCompact : {}),
          transform: mounted ? "scale(1)" : "scale(0.95)",
          opacity: mounted ? 1 : 0,
        }}
      >
        {/* LEFT */}
        <div style={{ ...styles.card, ...(isCompact ? styles.cardCompact : {}), ...(isPhone ? styles.cardPhone : {}) }}>
          <div style={{ ...styles.logo, ...(isPhone ? styles.logoPhone : {}) }}>Health-Sphere</div>
          <div style={{ ...styles.sub, ...(isPhone ? styles.subPhone : {}) }}>Secure Login Portal</div>

          {err && <div style={styles.error}>{err}</div>}

          {/* ID */}
          <div
            style={{
              ...styles.inputWrapper,
              ...(focused === "id" ? styles.inputFocus : {}),
            }}
          >
            <User size={18} style={styles.icon} />
            <input
              style={styles.input}
              value={identifier}
              onChange={(e) => setIdentifier(e.target.value)}
              placeholder="ID / Email / Phone"
              onFocus={() => setFocused("id")}
              onBlur={() => setFocused(null)}
            />
          </div>

          {/* PASSWORD */}
          <div
            style={{
              ...styles.inputWrapper,
              ...(focused === "pass" ? styles.inputFocus : {}),
            }}
          >
            <Lock size={18} style={styles.icon} />
            <input
              style={styles.input}
              type={showPassword ? "text" : "password"}
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              placeholder="Password"
              onFocus={() => setFocused("pass")}
              onBlur={() => setFocused(null)}
              onKeyDown={(e) => e.key === "Enter" && submit()}
            />
            <span
              style={styles.eye}
              onClick={() => setShowPassword(!showPassword)}
            >
              {showPassword ? <EyeOff size={18} /> : <Eye size={18} />}
            </span>
          </div>

          <button
            style={styles.primaryBtn}
            onClick={submit}
            disabled={loading}
          >
            {loading ? "Logging in..." : "Login"}
          </button>

          <div style={{ ...styles.registerRow, ...(isPhone ? styles.registerRowPhone : {}) }}>
            <span style={styles.registerText}>New patient?</span>
            <button
              style={styles.linkBtn}
              onClick={() => setShowRegister(true)}
            >
              Register
            </button>
          </div>
        </div>

        {/* RIGHT */}
        <div style={{ ...styles.rightPanel, ...(isCompact ? styles.rightPanelCompact : {}) }}>
          <div style={styles.glowOrb} />
          <div style={styles.panelPattern} />
          <div style={styles.rightContent}>
            <div style={styles.heroBadge}>
              <Building2 size={16} />
              Smart Hospital Access
            </div>
            <div style={styles.welcome}>Welcome to Health-Sphere</div>
            <div style={styles.heroText}>
              Secure access for doctors, pharmacists, receptionists, laboratory staff, administrators, and patients.
            </div>

            {publicHomepageSettings.enabled ? (
            <div style={{ ...styles.contentDeck, ...(isCompact ? styles.contentDeckCompact : {}) }}>
            <div style={styles.newsroomShell}>
              {publicHomepageSettings.showBreakingNews ? (
              <div style={styles.breakingPanel}>
                <div style={styles.sectionRibbon}>
                  <Newspaper size={14} />
                  Breaking Health News
                </div>
                <div style={styles.breakingLead}>
                  A Phoenix-style content home, but focused on verified health updates before anyone logs in.
                </div>
                {loadingBreakingNews ? (
                  <div style={styles.feedNotice}>Loading breaking WHO health news...</div>
                ) : featuredBreakingStory ? (
                  <div style={styles.breakingLayout}>
                    <a
                      href={featuredBreakingStory.sourceUrl}
                      target="_blank"
                      rel="noreferrer"
                      style={styles.featuredBreakingCard}
                    >
                      <div
                        style={{
                          ...styles.featuredBreakingVisual,
                          background: publicHomepageSettings.allowImages && featuredBreakingStory.imageUrl
                            ? `linear-gradient(180deg, rgba(15,23,42,0.18), rgba(15,23,42,0.48)), url("${featuredBreakingStory.imageUrl}") center/cover`
                            : STORY_VISUALS[safeFeaturedIndex % STORY_VISUALS.length].gradient,
                        }}
                      >
                        <div style={styles.featuredBreakingBadge}>
                          {STORY_VISUALS[safeFeaturedIndex % STORY_VISUALS.length].badge}
                        </div>
                        <div style={styles.featuredBreakingRefresh}>Live WHO</div>
                      </div>
                      <div style={styles.featuredBreakingBody}>
                        <div style={styles.featuredBreakingMeta}>
                          {featuredBreakingStory.sourceLabel} • Live update
                        </div>
                        <div style={styles.featuredBreakingTitle}>{featuredBreakingStory.title}</div>
                        <div style={styles.featuredBreakingSummary}>{featuredBreakingStory.summary}</div>
                        <div style={styles.sliderControls}>
                          <button
                            type="button"
                            style={styles.sliderArrow}
                            onClick={(e) => {
                              e.preventDefault();
                              e.stopPropagation();
                              setFeaturedStoryIndex((current) =>
                                current === 0 ? Math.max(0, breakingNewsItems.length - 1) : current - 1
                              );
                            }}
                          >
                            <ChevronLeft size={16} />
                          </button>
                          <div style={styles.sliderDots}>
                            {breakingNewsItems.map((_, index) => (
                              <span
                                key={index}
                                style={{
                                  ...styles.sliderDot,
                                  ...(index === safeFeaturedIndex ? styles.sliderDotActive : {}),
                                }}
                              />
                            ))}
                          </div>
                          <button
                            type="button"
                            style={styles.sliderArrow}
                            onClick={(e) => {
                              e.preventDefault();
                              e.stopPropagation();
                              setFeaturedStoryIndex((current) => (current + 1) % Math.max(1, breakingNewsItems.length));
                            }}
                          >
                            <ChevronRight size={16} />
                          </button>
                        </div>
                        <div style={styles.featuredBreakingLink}>
                          Open story
                          <ExternalLink size={14} />
                        </div>
                      </div>
                    </a>

                    <div style={{ ...styles.breakingBottomRow, ...(isCompact ? styles.breakingBottomRowCompact : {}) }}>
                      <div style={styles.supportingStoriesColumn}>
                        {supportingBreakingStories.map((item, index) => (
                          <a
                            key={`${item.sourceUrl}-${index}`}
                            href={item.sourceUrl}
                            target="_blank"
                            rel="noreferrer"
                            style={styles.supportingStoryCard}
                          >
                            {publicHomepageSettings.allowImages ? (
                              <div
                                style={{
                                  ...styles.storyThumb,
                                  background: item.imageUrl
                                    ? `linear-gradient(180deg, rgba(15,23,42,0.12), rgba(15,23,42,0.32)), url("${item.imageUrl}") center/cover`
                                    : STORY_VISUALS[(index + safeFeaturedIndex + 1) % STORY_VISUALS.length].gradient,
                                }}
                              >
                                <span style={styles.storyThumbBadge}>
                                  {STORY_VISUALS[(index + safeFeaturedIndex + 1) % STORY_VISUALS.length].badge}
                                </span>
                              </div>
                            ) : null}
                            <div style={styles.supportingStoryMeta}>
                              {item.sourceLabel} • {index === 0 ? "Trending" : "Latest"}
                            </div>
                            <div style={styles.supportingStoryTitle}>{item.title}</div>
                            <div style={styles.supportingStoryLink}>
                              Read more
                              <ExternalLink size={13} />
                            </div>
                          </a>
                        ))}
                      </div>

                      {publicHomepageSettings.showTopStories ? (
                      <div style={styles.topStoriesPanel}>
                        <div style={styles.topStoriesTitle}>Top stories</div>
                        <div style={styles.topStoriesList}>
                          {topStories.map((item, index) => (
                            <a
                              key={`${item.sourceUrl}-${index}`}
                              href={item.sourceUrl}
                              target="_blank"
                              rel="noreferrer"
                              style={styles.topStoryItem}
                            >
                              <div style={styles.topStoryBullet}></div>
                              <div style={styles.topStoryTextWrap}>
                                <div style={styles.topStoryMeta}>{item.sourceLabel}</div>
                                <div style={styles.topStoryText}>{item.title}</div>
                              </div>
                            </a>
                          ))}
                        </div>
                      </div>
                      ) : null}
                    </div>
                  </div>
                ) : (
                  <div style={styles.feedWarning}>
                    {breakingNewsError || "Breaking health news is unavailable right now."}
                  </div>
                )}
              </div>
              ) : null}

              {publicHomepageSettings.showHealthMedia && publicHomepageSettings.allowVideos ? (
              <div style={styles.mediaPanel}>
                <div style={styles.sectionRibbon}>
                  <PlayCircle size={14} />
                  Trending Health Media
                </div>
                {loadingMedia ? <div style={styles.feedNotice}>Loading WHO media...</div> : null}
                {mediaError && visibleMediaItems.length === 0 ? <div style={styles.feedWarning}>{mediaError}</div> : null}
                <div style={{ ...styles.mediaGrid, ...(isCompact ? styles.mediaGridCompact : {}), ...(isPhone ? styles.mediaGridPhone : {}) }}>
                  {visibleMediaItems.map((feature, index) => {
                    const fallbackCard = HEALTH_MEDIA_FEATURES[index % HEALTH_MEDIA_FEATURES.length];
                    const Icon = feature.mediaType === "AUDIO" ? Mic2 : fallbackCard.icon;
                    const mediaImage = publicHomepageSettings.allowImages ? feature.imageUrl : "";
                    return (
                      <a
                        key={`${feature.sourceUrl}-${index}`}
                        href={feature.sourceUrl}
                        target="_blank"
                        rel="noreferrer"
                        style={{
                          ...styles.mediaCard,
                          boxShadow: `0 18px 38px ${fallbackCard.accent}22`,
                        }}
                      >
                        {mediaImage ? (
                          <div
                            style={{
                              ...styles.mediaPreviewImage,
                              backgroundImage: `linear-gradient(180deg, rgba(15,23,42,0.08), rgba(15,23,42,0.35)), url("${mediaImage}")`,
                            }}
                          >
                            <div
                              style={{
                                ...styles.mediaIconWrap,
                                background: `${fallbackCard.accent}22`,
                                borderColor: `${fallbackCard.accent}66`,
                              }}
                            >
                              <Icon size={18} />
                            </div>
                          </div>
                        ) : (
                          <div
                            style={{
                              ...styles.mediaIconWrap,
                              background: `${fallbackCard.accent}22`,
                              borderColor: `${fallbackCard.accent}66`,
                            }}
                          >
                            <Icon size={18} />
                          </div>
                        )}
                        <div style={styles.mediaTitle}>{feature.title}</div>
                        <div style={styles.mediaSummary}>{feature.summary}</div>
                        <div style={styles.mediaLink}>
                          {feature.sourceLabel}
                          <ExternalLink size={13} />
                        </div>
                      </a>
                    );
                  })}
                </div>
              </div>
              ) : null}
            </div>

            {publicHomepageSettings.showUtilityRail ? (
            <div style={{ ...styles.utilityRail, ...(isCompact ? styles.utilityRailCompact : {}) }}>
              <div style={styles.utilityCardPrimary}>
                <div style={styles.utilityCityRow}>
                  <div style={styles.sectionRibbon}>
                    <HeartPulse size={14} />
                    Public Health Conditions
                  </div>
                  <div style={styles.utilitySmallMeta}>Updated now</div>
                </div>
                <div style={styles.conditionHero}>
                  <div style={styles.conditionTempWrap}>
                    <ThermometerSun size={28} />
                    <div style={styles.conditionTemp}>Health Watch</div>
                  </div>
                  <div style={styles.conditionHeadline}>High prevention value today</div>
                  <div style={styles.conditionSub}>
                    Focus on hydration, hand hygiene, ventilation, and staying alert for respiratory symptoms.
                  </div>
                </div>
                <div style={styles.conditionGrid}>
                  <div style={styles.conditionCell}>
                    <Droplets size={16} />
                    <div style={styles.conditionCellLabel}>Hygiene</div>
                    <div style={styles.conditionCellValue}>Strong</div>
                  </div>
                  <div style={styles.conditionCell}>
                    <Wind size={16} />
                    <div style={styles.conditionCellLabel}>Ventilation</div>
                    <div style={styles.conditionCellValue}>Important</div>
                  </div>
                  <div style={styles.conditionCell}>
                    <Syringe size={16} />
                    <div style={styles.conditionCellLabel}>Vaccines</div>
                    <div style={styles.conditionCellValue}>Keep current</div>
                  </div>
                  <div style={styles.conditionCell}>
                    <ShieldAlert size={16} />
                    <div style={styles.conditionCellLabel}>Risk</div>
                    <div style={styles.conditionCellValue}>Monitor</div>
                  </div>
                </div>
              </div>

              <div style={styles.utilityCard}>
                <div style={styles.utilityCardTitle}>
                  <Siren size={15} />
                  Alerts
                </div>
                <div style={styles.alertList}>
                  {alertStories.map((item, index) => (
                    <a
                      key={`${item.sourceUrl}-alert-${index}`}
                      href={item.sourceUrl}
                      target="_blank"
                      rel="noreferrer"
                      style={styles.alertItem}
                    >
                      <span style={styles.alertDot}></span>
                      <span style={styles.alertText}>{item.title}</span>
                    </a>
                  ))}
                </div>
              </div>

              <div style={styles.utilityCard}>
                <div style={styles.utilityCardTitle}>
                  <Sparkles size={15} />
                  Health Tips
                </div>
                <div style={styles.tipHero}>{currentTip}</div>
                <div style={styles.tipList}>
                  {HEALTH_TIPS.map((tip, index) => (
                    <div key={index} style={styles.tipItem}>
                      <span style={styles.tipNumber}>0{index + 1}</span>
                      <span style={styles.tipText}>{tip}</span>
                    </div>
                  ))}
                </div>
              </div>
            </div>
            ) : null}
            </div>
            ) : null}

            {publicHomepageSettings.enabled ? (
            <div style={styles.publicHealthBoard}>
              <div style={styles.publicHealthHeader}>
                <div style={styles.publicHealthBadge}>
                  <Globe2 size={15} />
                  Public Health Information
                </div>
                <div style={styles.publicHealthSub}>
                  Choose what health information appears before login. The system loads live WHO items first and falls back to curated WHO references if the feed is unavailable.
                </div>
              </div>

              <div style={styles.categoryRow}>
                {allowedCategoryOptions.map((category) => (
                  <button
                    key={category}
                    style={currentHealthCategory === category ? styles.categoryChipActive : styles.categoryChip}
                    onClick={() => setHealthCategory(category)}
                  >
                    {category === "OUTBREAKS" ? <ShieldAlert size={14} /> : null}
                    {category === "AWARENESS" ? <HeartPulse size={14} /> : null}
                    {category === "ROUTINES" ? <Activity size={14} /> : null}
                    {category === "VACCINATION" ? <Syringe size={14} /> : null}
                    {category === "OUTBREAKS" ? "Outbreaks" : null}
                    {category === "AWARENESS" ? "Awareness" : null}
                    {category === "ROUTINES" ? "Healthy Routines" : null}
                    {category === "VACCINATION" ? "Vaccination" : null}
                  </button>
                ))}
              </div>

              <div style={styles.infoFeed}>
                {loadingHealthFeed ? (
                  <div style={styles.feedNotice}>Loading live WHO information...</div>
                ) : null}

                {healthFeedError ? (
                  <div style={styles.feedWarning}>
                    Live WHO feed is temporarily unavailable. Showing trusted WHO backup links instead.
                  </div>
                ) : null}

                {liveHealthItems.length > 0
                  ? liveHealthItems.map((item, index) => (
                      <div key={`${item.sourceUrl}-${index}`} style={styles.infoCard}>
                        <div style={styles.infoCardTitle}>{item.title}</div>
                        <div style={styles.infoCardBody}>{item.summary}</div>
                        <div style={styles.infoMetaRow}>
                          <span style={styles.infoMetaPill}>Live WHO feed</span>
                          <span style={styles.infoMetaPill}>{item.sourceLabel}</span>
                        </div>
                        <a
                          href={item.sourceUrl}
                          target="_blank"
                          rel="noreferrer"
                          style={styles.infoLink}
                        >
                          Read from WHO
                          <ExternalLink size={14} />
                        </a>
                      </div>
                    ))
                  : fallbackHealthInfoItems.map((item) => (
                      <div key={item.id} style={styles.infoCard}>
                        <div style={styles.infoCardTitle}>{item.title}</div>
                        <div style={styles.infoCardBody}>{item.summary}</div>
                        <div style={styles.infoMetaRow}>
                          <span style={styles.infoMetaPill}>{item.sourceDateLabel}</span>
                          <span style={styles.infoMetaPill}>{item.sourceLabel}</span>
                        </div>
                        <a
                          href={item.sourceUrl}
                          target="_blank"
                          rel="noreferrer"
                          style={styles.infoLink}
                        >
                          Read from WHO
                          <ExternalLink size={14} />
                        </a>
                      </div>
                    ))}
              </div>
            </div>
            ) : null}

            <div style={{ ...styles.iconGrid, ...(isPhone ? styles.iconGridPhone : {}), ...(isCompact ? styles.iconGridCompact : {}) }}>
              <div style={styles.iconCard}>
                <HeartPulse size={28} />
                <div style={styles.iconTitle}>Clinical Care</div>
                <div style={styles.iconSub}>Patient-first workflows</div>
              </div>
              <div style={styles.iconCard}>
                <ShieldPlus size={28} />
                <div style={styles.iconTitle}>Secure Access</div>
                <div style={styles.iconSub}>Protected hospital records</div>
              </div>
              <div style={styles.iconCard}>
                <Stethoscope size={28} />
                <div style={styles.iconTitle}>Hospital Teams</div>
                <div style={styles.iconSub}>Connected departments</div>
              </div>
            </div>

            <div style={styles.heroFooter}>
              <span style={styles.footerDot}></span>
              Presentable hospital management, all in one place
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

const styles: Record<string, React.CSSProperties> = {
  page: {
    minHeight: "100vh",
    display: "flex",
    alignItems: "center",
    justifyContent: "center",
    background:
      "radial-gradient(circle at 12% 16%, rgba(37, 211, 102, 0.16), transparent 22%), radial-gradient(circle at 84% 22%, rgba(74, 144, 226, 0.2), transparent 24%), linear-gradient(135deg, #eef7fb 0%, #dfeefa 48%, #d9f6f0 100%)",
    fontFamily:
      "'Trebuchet MS', 'Segoe UI', Roboto, system-ui, sans-serif",
  },

  container: {
    display: "flex",
    width: "1060px",
    maxWidth: "95%",
    minHeight: "620px",
    borderRadius: 28,
    overflow: "hidden",
    transition: "all 0.6s ease",
    boxShadow: "0 34px 90px rgba(30, 41, 59, 0.18)",
    border: "1px solid rgba(255,255,255,0.7)",
  },
  containerCompact: {
    flexDirection: "column",
    minHeight: "auto",
  },

  card: {
    flex: 1,
    padding: 48,
    background: "rgba(247, 252, 255, 0.9)",
    backdropFilter: "blur(18px)",
    color: "#10233f",
    display: "flex",
    flexDirection: "column",
    justifyContent: "center",
  },
  cardCompact: {
    padding: 28,
  },
  cardPhone: {
    padding: 22,
  },

  logo: {
    fontSize: 31,
    fontWeight: 900,
    marginBottom: 6,
    color: "#143b64",
    letterSpacing: "-0.03em",
  },
  logoPhone: {
    fontSize: 26,
  },

  sub: {
    fontSize: 14,
    color: "#5a708b",
    marginBottom: 24,
    fontWeight: 700,
  },
  subPhone: {
    fontSize: 13,
  },

  inputWrapper: {
    position: "relative",
    marginTop: 14,
    borderRadius: 16,
    transition: "all 0.3s ease",
    background: "white",
    border: "1px solid #d6e4f0",
    boxShadow: "0 10px 24px rgba(116, 142, 170, 0.08)",
  },

  inputFocus: {
    boxShadow: "0 0 0 4px rgba(74, 144, 226, 0.12), 0 14px 30px rgba(74, 144, 226, 0.14)",
    border: "1px solid #74a9e8",
  },

  icon: {
    position: "absolute",
    left: 12,
    top: "50%",
    transform: "translateY(-50%)",
    color: "#2f7fc9",
    opacity: 0.95,
  },

  eye: {
    position: "absolute",
    right: 12,
    top: "50%",
    transform: "translateY(-50%)",
    cursor: "pointer",
    color: "#2f7fc9",
  },

  input: {
    width: "100%",
    padding: "15px 42px 15px 40px",
    borderRadius: 16,
    border: "none",
    outline: "none",
    background: "transparent",
    color: "#16324f",
    fontSize: 14,
    fontWeight: 700,
  },

  primaryBtn: {
    marginTop: 24,
    padding: 15,
    borderRadius: 16,
    border: "none",
    cursor: "pointer",
    fontWeight: 800,
    background: "linear-gradient(135deg, #1678d8, #1eb7a6)",
    color: "white",
    transition: "all 0.3s ease",
    boxShadow: "0 16px 28px rgba(22, 120, 216, 0.24)",
  },

  registerRow: {
    marginTop: 18,
    display: "flex",
    justifyContent: "space-between",
  },
  registerRowPhone: {
    gap: 10,
    flexDirection: "column",
    alignItems: "flex-start",
  },

  registerText: { color: "#6b7d90", fontWeight: 700 },

  linkBtn: {
    background: "none",
    border: "none",
    color: "#1277d3",
    cursor: "pointer",
    fontWeight: 800,
  },

  error: {
    marginTop: 10,
    padding: 12,
    borderRadius: 12,
    background: "#fff1f2",
    color: "#b42318",
    border: "1px solid #fecdd3",
    fontWeight: 700,
  },

  rightPanel: {
    flex: 1,
    background: "linear-gradient(160deg, #12355c 0%, #0d4f76 46%, #0e7c86 100%)",
    display: "flex",
    alignItems: "center",
    justifyContent: "center",
    position: "relative",
    padding: 40,
    overflow: "hidden",
  },
  rightPanelCompact: {
    minHeight: 360,
    padding: 28,
  },

  welcome: {
    fontSize: 36,
    lineHeight: 1.05,
    fontWeight: 900,
    color: "white",
    zIndex: 2,
  },

  glowOrb: {
    position: "absolute",
    width: 360,
    height: 360,
    borderRadius: "50%",
    background: "radial-gradient(circle, rgba(255,255,255,0.2), transparent 62%)",
    filter: "blur(70px)",
    animation: "pulse 6s infinite alternate",
    top: -80,
    right: -40,
  },

  panelPattern: {
    position: "absolute",
    inset: 0,
    backgroundImage:
      "linear-gradient(rgba(255,255,255,0.06) 1px, transparent 1px), linear-gradient(90deg, rgba(255,255,255,0.06) 1px, transparent 1px)",
    backgroundSize: "34px 34px",
    opacity: 0.35,
  },

  rightContent: {
    position: "relative",
    zIndex: 2,
    display: "grid",
    gap: 18,
    width: "100%",
    maxWidth: 1120,
  },
  contentDeck: {
    display: "grid",
    gridTemplateColumns: "minmax(0, 1.75fr) minmax(280px, 0.9fr)",
    gap: 18,
    alignItems: "start",
  },
  contentDeckCompact: {
    gridTemplateColumns: "1fr",
  },

  heroBadge: {
    display: "inline-flex",
    alignItems: "center",
    gap: 8,
    width: "fit-content",
    padding: "8px 12px",
    borderRadius: 999,
    background: "rgba(255,255,255,0.14)",
    border: "1px solid rgba(255,255,255,0.22)",
    color: "white",
    fontSize: 12,
    fontWeight: 800,
    letterSpacing: "0.04em",
    textTransform: "uppercase",
  },

  heroText: {
    color: "rgba(255,255,255,0.82)",
    fontSize: 15,
    lineHeight: 1.7,
    fontWeight: 600,
    maxWidth: 360,
  },

  publicHealthBoard: {
    marginTop: 6,
    display: "grid",
    gap: 12,
    padding: 18,
    borderRadius: 22,
    background: "rgba(7, 22, 41, 0.22)",
    border: "1px solid rgba(255,255,255,0.16)",
    boxShadow: "0 18px 42px rgba(4, 18, 37, 0.16)",
    backdropFilter: "blur(12px)",
  },
  newsroomShell: {
    display: "grid",
    gap: 14,
  },
  utilityRail: {
    display: "grid",
    gap: 14,
  },
  utilityRailCompact: {
    gridTemplateColumns: "1fr",
  },
  breakingPanel: {
    display: "grid",
    gap: 12,
    padding: 18,
    borderRadius: 22,
    background: "rgba(7, 22, 41, 0.26)",
    border: "1px solid rgba(255,255,255,0.14)",
  },
  mediaPanel: {
    display: "grid",
    gap: 12,
    padding: 18,
    borderRadius: 22,
    background: "rgba(7, 22, 41, 0.22)",
    border: "1px solid rgba(255,255,255,0.14)",
  },
  sectionRibbon: {
    display: "inline-flex",
    alignItems: "center",
    gap: 8,
    width: "fit-content",
    padding: "7px 11px",
    borderRadius: 999,
    background: "rgba(255,255,255,0.1)",
    border: "1px solid rgba(255,255,255,0.16)",
    color: "white",
    fontSize: 12,
    fontWeight: 800,
    textTransform: "uppercase",
    letterSpacing: "0.04em",
  },
  breakingLead: {
    color: "rgba(255,255,255,0.8)",
    fontSize: 13,
    lineHeight: 1.6,
    fontWeight: 600,
  },
  breakingLayout: {
    display: "grid",
    gap: 12,
  },
  breakingList: {
    display: "grid",
    gap: 10,
  },
  featuredBreakingCard: {
    display: "grid",
    overflow: "hidden",
    borderRadius: 22,
    background: "rgba(255,255,255,0.08)",
    border: "1px solid rgba(255,255,255,0.14)",
    textDecoration: "none",
    color: "white",
  },
  featuredBreakingVisual: {
    minHeight: 170,
    padding: 18,
    display: "flex",
    justifyContent: "space-between",
    alignItems: "flex-start",
    backgroundBlendMode: "screen, normal",
  },
  featuredBreakingBadge: {
    display: "inline-flex",
    alignItems: "center",
    padding: "8px 12px",
    borderRadius: 999,
    background: "rgba(220,38,38,0.88)",
    color: "white",
    fontSize: 12,
    fontWeight: 900,
    letterSpacing: "0.04em",
    textTransform: "uppercase",
  },
  featuredBreakingRefresh: {
    display: "inline-flex",
    alignItems: "center",
    padding: "8px 14px",
    borderRadius: 999,
    background: "rgba(14, 165, 233, 0.88)",
    color: "white",
    fontSize: 12,
    fontWeight: 800,
  },
  featuredBreakingBody: {
    display: "grid",
    gap: 10,
    padding: 18,
    background: "linear-gradient(180deg, rgba(9,16,29,0.1), rgba(9,16,29,0.9))",
  },
  featuredBreakingMeta: {
    color: "rgba(255,255,255,0.74)",
    fontSize: 12,
    fontWeight: 700,
  },
  featuredBreakingTitle: {
    color: "white",
    fontSize: 31,
    lineHeight: 1.15,
    fontWeight: 900,
    letterSpacing: "-0.03em",
  },
  featuredBreakingSummary: {
    color: "rgba(255,255,255,0.8)",
    fontSize: 14,
    lineHeight: 1.7,
    fontWeight: 600,
  },
  featuredBreakingLink: {
    display: "inline-flex",
    alignItems: "center",
    gap: 8,
    color: "#b8ffdb",
    fontSize: 13,
    fontWeight: 800,
  },
  sliderControls: {
    display: "flex",
    alignItems: "center",
    gap: 10,
  },
  sliderArrow: {
    width: 34,
    height: 34,
    borderRadius: 999,
    border: "1px solid rgba(255,255,255,0.18)",
    background: "rgba(255,255,255,0.08)",
    color: "white",
    display: "inline-flex",
    alignItems: "center",
    justifyContent: "center",
    cursor: "pointer",
  },
  sliderDots: {
    display: "flex",
    gap: 6,
    alignItems: "center",
  },
  sliderDot: {
    width: 8,
    height: 8,
    borderRadius: 999,
    background: "rgba(255,255,255,0.28)",
  },
  sliderDotActive: {
    width: 22,
    background: "white",
  },
  breakingBottomRow: {
    display: "grid",
    gridTemplateColumns: "1.2fr 1fr",
    gap: 12,
  },
  breakingBottomRowCompact: {
    gridTemplateColumns: "1fr",
  },
  supportingStoriesColumn: {
    display: "grid",
    gap: 12,
  },
  supportingStoryCard: {
    display: "grid",
    gap: 8,
    padding: 16,
    borderRadius: 18,
    background: "rgba(255,255,255,0.1)",
    border: "1px solid rgba(255,255,255,0.15)",
    textDecoration: "none",
    color: "white",
    minHeight: 110,
  },
  storyThumb: {
    minHeight: 92,
    borderRadius: 14,
    padding: 10,
    display: "flex",
    alignItems: "flex-start",
  },
  storyThumbBadge: {
    display: "inline-flex",
    padding: "6px 10px",
    borderRadius: 999,
    background: "rgba(15,23,42,0.44)",
    border: "1px solid rgba(255,255,255,0.16)",
    color: "white",
    fontSize: 11,
    fontWeight: 800,
    textTransform: "uppercase",
    letterSpacing: "0.04em",
  },
  supportingStoryMeta: {
    color: "rgba(255,255,255,0.72)",
    fontSize: 12,
    fontWeight: 700,
  },
  supportingStoryTitle: {
    color: "white",
    fontSize: 15,
    lineHeight: 1.45,
    fontWeight: 900,
  },
  supportingStoryLink: {
    display: "inline-flex",
    alignItems: "center",
    gap: 7,
    color: "#c8ffe5",
    fontSize: 12,
    fontWeight: 800,
  },
  topStoriesPanel: {
    display: "grid",
    gap: 12,
    padding: 16,
    borderRadius: 18,
    background: "rgba(255,255,255,0.1)",
    border: "1px solid rgba(255,255,255,0.15)",
  },
  topStoriesTitle: {
    color: "white",
    fontSize: 18,
    fontWeight: 900,
  },
  topStoriesList: {
    display: "grid",
    gap: 10,
  },
  topStoryItem: {
    display: "grid",
    gridTemplateColumns: "10px 1fr",
    gap: 10,
    textDecoration: "none",
    color: "white",
    alignItems: "start",
  },
  topStoryBullet: {
    width: 8,
    height: 8,
    borderRadius: "50%",
    background: "#fb923c",
    marginTop: 6,
    boxShadow: "0 0 0 5px rgba(251,146,60,0.12)",
  },
  topStoryTextWrap: {
    display: "grid",
    gap: 4,
  },
  topStoryMeta: {
    color: "rgba(255,255,255,0.68)",
    fontSize: 11,
    fontWeight: 700,
  },
  topStoryText: {
    color: "white",
    fontSize: 13,
    lineHeight: 1.55,
    fontWeight: 800,
  },
  breakingCard: {
    display: "grid",
    gridTemplateColumns: "42px 1fr",
    gap: 12,
    padding: 14,
    borderRadius: 18,
    background: "rgba(255,255,255,0.1)",
    border: "1px solid rgba(255,255,255,0.15)",
    color: "white",
    textDecoration: "none",
  },
  breakingIndex: {
    width: 42,
    height: 42,
    borderRadius: 14,
    display: "inline-flex",
    alignItems: "center",
    justifyContent: "center",
    background: "linear-gradient(135deg, rgba(22,120,216,0.32), rgba(30,183,166,0.36))",
    border: "1px solid rgba(255,255,255,0.14)",
    fontWeight: 900,
    fontSize: 14,
  },
  breakingContent: {
    display: "grid",
    gap: 6,
  },
  breakingTitle: {
    fontSize: 14,
    fontWeight: 900,
    color: "white",
    lineHeight: 1.45,
  },
  breakingSummary: {
    fontSize: 12,
    color: "rgba(255,255,255,0.76)",
    lineHeight: 1.6,
    fontWeight: 600,
  },
  breakingSource: {
    display: "inline-flex",
    alignItems: "center",
    gap: 7,
    color: "#b8ffdb",
    fontSize: 12,
    fontWeight: 800,
  },
  mediaGrid: {
    display: "grid",
    gridTemplateColumns: "repeat(3, minmax(0, 1fr))",
    gap: 12,
  },
  mediaGridCompact: {
    gridTemplateColumns: "repeat(2, minmax(0, 1fr))",
  },
  mediaGridPhone: {
    gridTemplateColumns: "1fr",
  },
  mediaCard: {
    display: "grid",
    gap: 10,
    padding: 16,
    borderRadius: 18,
    background: "rgba(255,255,255,0.1)",
    border: "1px solid rgba(255,255,255,0.16)",
    textDecoration: "none",
    color: "white",
    minHeight: 170,
  },
  mediaPreviewImage: {
    minHeight: 104,
    borderRadius: 14,
    backgroundSize: "cover",
    backgroundPosition: "center",
    display: "flex",
    alignItems: "flex-start",
    justifyContent: "flex-start",
    padding: 10,
  },
  mediaIconWrap: {
    width: 38,
    height: 38,
    borderRadius: 12,
    display: "inline-flex",
    alignItems: "center",
    justifyContent: "center",
    border: "1px solid rgba(255,255,255,0.2)",
    color: "white",
  },
  mediaTitle: {
    fontSize: 14,
    fontWeight: 900,
    color: "white",
  },
  mediaSummary: {
    fontSize: 12,
    color: "rgba(255,255,255,0.76)",
    lineHeight: 1.6,
    fontWeight: 600,
  },
  mediaLink: {
    display: "inline-flex",
    alignItems: "center",
    gap: 7,
    color: "#d9ffef",
    fontSize: 12,
    fontWeight: 800,
  },
  utilityCardPrimary: {
    display: "grid",
    gap: 14,
    padding: 18,
    borderRadius: 22,
    background: "linear-gradient(160deg, rgba(14,97,176,0.92), rgba(17,116,166,0.92))",
    border: "1px solid rgba(255,255,255,0.14)",
    boxShadow: "0 22px 46px rgba(7, 22, 41, 0.22)",
  },
  utilityCityRow: {
    display: "flex",
    justifyContent: "space-between",
    gap: 10,
    alignItems: "center",
    flexWrap: "wrap",
  },
  utilitySmallMeta: {
    color: "rgba(255,255,255,0.78)",
    fontSize: 12,
    fontWeight: 700,
  },
  conditionHero: {
    display: "grid",
    gap: 6,
    color: "white",
  },
  conditionTempWrap: {
    display: "flex",
    alignItems: "center",
    gap: 10,
  },
  conditionTemp: {
    fontSize: 28,
    fontWeight: 900,
    letterSpacing: "-0.03em",
  },
  conditionHeadline: {
    fontSize: 16,
    fontWeight: 900,
  },
  conditionSub: {
    fontSize: 13,
    lineHeight: 1.6,
    color: "rgba(255,255,255,0.84)",
    fontWeight: 600,
  },
  conditionGrid: {
    display: "grid",
    gridTemplateColumns: "repeat(2, minmax(0, 1fr))",
    gap: 10,
  },
  conditionCell: {
    display: "grid",
    gap: 5,
    padding: 12,
    borderRadius: 14,
    background: "rgba(255,255,255,0.1)",
    border: "1px solid rgba(255,255,255,0.14)",
    color: "white",
  },
  conditionCellLabel: {
    fontSize: 11,
    color: "rgba(255,255,255,0.74)",
    fontWeight: 700,
    textTransform: "uppercase",
    letterSpacing: "0.04em",
  },
  conditionCellValue: {
    fontSize: 14,
    fontWeight: 900,
  },
  utilityCard: {
    display: "grid",
    gap: 12,
    padding: 18,
    borderRadius: 22,
    background: "rgba(255,255,255,0.1)",
    border: "1px solid rgba(255,255,255,0.14)",
  },
  utilityCardTitle: {
    display: "inline-flex",
    alignItems: "center",
    gap: 8,
    color: "white",
    fontSize: 16,
    fontWeight: 900,
  },
  alertList: {
    display: "grid",
    gap: 10,
  },
  alertItem: {
    display: "grid",
    gridTemplateColumns: "10px 1fr",
    gap: 10,
    textDecoration: "none",
    color: "white",
    alignItems: "start",
  },
  alertDot: {
    width: 8,
    height: 8,
    borderRadius: 999,
    background: "#f97316",
    marginTop: 6,
    boxShadow: "0 0 0 5px rgba(249,115,22,0.14)",
  },
  alertText: {
    fontSize: 13,
    lineHeight: 1.55,
    fontWeight: 800,
    color: "white",
  },
  tipHero: {
    padding: 14,
    borderRadius: 16,
    background: "rgba(255,255,255,0.08)",
    border: "1px solid rgba(255,255,255,0.14)",
    color: "white",
    fontSize: 14,
    lineHeight: 1.65,
    fontWeight: 800,
  },
  tipList: {
    display: "grid",
    gap: 10,
  },
  tipItem: {
    display: "grid",
    gridTemplateColumns: "32px 1fr",
    gap: 10,
    alignItems: "start",
  },
  tipNumber: {
    width: 32,
    height: 32,
    borderRadius: 12,
    display: "inline-flex",
    alignItems: "center",
    justifyContent: "center",
    background: "rgba(16,185,129,0.16)",
    border: "1px solid rgba(16,185,129,0.32)",
    color: "#d9ffef",
    fontSize: 12,
    fontWeight: 900,
  },
  tipText: {
    color: "rgba(255,255,255,0.82)",
    fontSize: 13,
    lineHeight: 1.6,
    fontWeight: 700,
  },
  publicHealthHeader: {
    display: "grid",
    gap: 8,
  },
  publicHealthBadge: {
    display: "inline-flex",
    alignItems: "center",
    gap: 8,
    width: "fit-content",
    padding: "7px 12px",
    borderRadius: 999,
    background: "rgba(255,255,255,0.12)",
    border: "1px solid rgba(255,255,255,0.18)",
    color: "white",
    fontSize: 12,
    fontWeight: 800,
  },
  publicHealthSub: {
    color: "rgba(255,255,255,0.78)",
    fontSize: 13,
    lineHeight: 1.6,
    fontWeight: 600,
  },
  categoryRow: {
    display: "flex",
    flexWrap: "wrap",
    gap: 10,
  },
  categoryChip: {
    display: "inline-flex",
    alignItems: "center",
    gap: 7,
    padding: "9px 12px",
    borderRadius: 999,
    border: "1px solid rgba(255,255,255,0.18)",
    background: "rgba(255,255,255,0.08)",
    color: "white",
    cursor: "pointer",
    fontSize: 12,
    fontWeight: 800,
  },
  categoryChipActive: {
    display: "inline-flex",
    alignItems: "center",
    gap: 7,
    padding: "9px 12px",
    borderRadius: 999,
    border: "1px solid rgba(141, 243, 196, 0.5)",
    background: "linear-gradient(135deg, rgba(22,120,216,0.34), rgba(30,183,166,0.36))",
    color: "white",
    cursor: "pointer",
    fontSize: 12,
    fontWeight: 800,
    boxShadow: "0 10px 24px rgba(14, 124, 134, 0.18)",
  },
  infoFeed: {
    display: "grid",
    gap: 12,
  },
  infoCard: {
    display: "grid",
    gap: 10,
    padding: 16,
    borderRadius: 18,
    background: "rgba(255,255,255,0.11)",
    border: "1px solid rgba(255,255,255,0.16)",
  },
  infoCardTitle: {
    color: "white",
    fontSize: 15,
    fontWeight: 900,
  },
  infoCardBody: {
    color: "rgba(255,255,255,0.82)",
    fontSize: 13,
    lineHeight: 1.65,
    fontWeight: 600,
  },
  infoMetaRow: {
    display: "flex",
    flexWrap: "wrap",
    gap: 8,
  },
  infoMetaPill: {
    padding: "5px 9px",
    borderRadius: 999,
    background: "rgba(255,255,255,0.1)",
    border: "1px solid rgba(255,255,255,0.14)",
    color: "rgba(255,255,255,0.78)",
    fontSize: 11,
    fontWeight: 700,
  },
  infoLink: {
    display: "inline-flex",
    alignItems: "center",
    gap: 8,
    width: "fit-content",
    color: "#b8ffdb",
    fontSize: 13,
    fontWeight: 800,
    textDecoration: "none",
  },
  feedNotice: {
    padding: "12px 14px",
    borderRadius: 14,
    background: "rgba(255,255,255,0.1)",
    border: "1px solid rgba(255,255,255,0.16)",
    color: "white",
    fontSize: 13,
    fontWeight: 700,
  },
  feedWarning: {
    padding: "12px 14px",
    borderRadius: 14,
    background: "rgba(255, 228, 171, 0.14)",
    border: "1px solid rgba(255, 228, 171, 0.26)",
    color: "#fff0c8",
    fontSize: 13,
    fontWeight: 700,
  },

  iconGrid: {
    display: "grid",
    gridTemplateColumns: "repeat(3, minmax(0, 1fr))",
    gap: 14,
    marginTop: 8,
  },
  iconGridCompact: {
    gridTemplateColumns: "repeat(3, minmax(0, 1fr))",
  },
  iconGridPhone: {
    gridTemplateColumns: "1fr",
  },

  iconCard: {
    minHeight: 128,
    borderRadius: 20,
    padding: 16,
    background: "rgba(255,255,255,0.12)",
    border: "1px solid rgba(255,255,255,0.18)",
    color: "white",
    display: "grid",
    alignContent: "start",
    gap: 10,
    boxShadow: "0 18px 36px rgba(4, 18, 37, 0.18)",
    backdropFilter: "blur(12px)",
  },

  iconTitle: {
    fontSize: 14,
    fontWeight: 800,
  },

  iconSub: {
    fontSize: 12,
    color: "rgba(255,255,255,0.74)",
    lineHeight: 1.5,
    fontWeight: 600,
  },

  heroFooter: {
    marginTop: 6,
    display: "inline-flex",
    alignItems: "center",
    gap: 10,
    color: "rgba(255,255,255,0.86)",
    fontSize: 13,
    fontWeight: 700,
  },

  footerDot: {
    width: 10,
    height: 10,
    borderRadius: "50%",
    background: "#87f3c3",
    boxShadow: "0 0 0 6px rgba(135,243,195,0.16)",
  },
};

export default LoginPage;
