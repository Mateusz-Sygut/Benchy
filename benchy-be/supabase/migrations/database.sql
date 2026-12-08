DO $$ 
BEGIN
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'benches') THEN
        DELETE FROM public.benches;
    END IF;
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'favorites') THEN
        DELETE FROM public.favorites;
    END IF;
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'user_achievements') THEN
        DELETE FROM public.user_achievements;
    END IF;
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'user_titles') THEN
        DELETE FROM public.user_titles;
    END IF;
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'user_profiles') THEN
        DELETE FROM public.user_profiles;
    END IF;
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'users') THEN
        DELETE FROM public.users;
    END IF;
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'rarity') THEN
        DELETE FROM public.rarity;
    END IF;
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'bench_types') THEN
        DELETE FROM public.bench_types;
    END IF;
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'locations') THEN
        DELETE FROM public.locations;
    END IF;
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'tags') THEN
        DELETE FROM public.tags;
    END IF;
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'achievements') THEN
        DELETE FROM public.achievements;
    END IF;
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'titles') THEN
        DELETE FROM public.titles;
    END IF;
END $$;

CREATE TABLE IF NOT EXISTS public.rarity (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT UNIQUE NOT NULL,
    level INTEGER UNIQUE NOT NULL,
    color TEXT NOT NULL,
    description TEXT NOT NULL,
    rarity_level INTEGER NOT NULL DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.bench_types (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT UNIQUE NOT NULL,
    icon TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.locations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT UNIQUE NOT NULL,
    icon TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.tags (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT UNIQUE NOT NULL,
    category TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email TEXT UNIQUE NOT NULL,
    username TEXT UNIQUE NOT NULL,
    avatar_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.user_profiles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    display_name TEXT,
    bio TEXT,
    level INTEGER DEFAULT 1,
    experience_points INTEGER DEFAULT 0,
    selected_title_id UUID,
    avatar_url TEXT,
    total_benches_created INTEGER DEFAULT 0,
    total_time_spent INTEGER DEFAULT 0,
    total_favorites INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'display_name') THEN
        ALTER TABLE public.user_profiles ADD COLUMN display_name TEXT;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'bio') THEN
        ALTER TABLE public.user_profiles ADD COLUMN bio TEXT;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'level') THEN
        ALTER TABLE public.user_profiles ADD COLUMN level INTEGER DEFAULT 1;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'experience_points') THEN
        ALTER TABLE public.user_profiles ADD COLUMN experience_points INTEGER DEFAULT 0;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'selected_title_id') THEN
        ALTER TABLE public.user_profiles ADD COLUMN selected_title_id UUID;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'avatar_url') THEN
        ALTER TABLE public.user_profiles ADD COLUMN avatar_url TEXT;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'total_benches_created') THEN
        ALTER TABLE public.user_profiles ADD COLUMN total_benches_created INTEGER DEFAULT 0;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'total_time_spent') THEN
        ALTER TABLE public.user_profiles ADD COLUMN total_time_spent INTEGER DEFAULT 0;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'total_favorites') THEN
        ALTER TABLE public.user_profiles ADD COLUMN total_favorites INTEGER DEFAULT 0;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'current_streak') THEN
        ALTER TABLE public.user_profiles ADD COLUMN current_streak INTEGER DEFAULT 0;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'longest_streak') THEN
        ALTER TABLE public.user_profiles ADD COLUMN longest_streak INTEGER DEFAULT 0;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'last_login_date') THEN
        ALTER TABLE public.user_profiles ADD COLUMN last_login_date DATE;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'total_sit_sessions') THEN
        ALTER TABLE public.user_profiles ADD COLUMN total_sit_sessions INTEGER DEFAULT 0;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'total_sit_minutes') THEN
        ALTER TABLE public.user_profiles ADD COLUMN total_sit_minutes INTEGER DEFAULT 0;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'longest_sit_minutes') THEN
        ALTER TABLE public.user_profiles ADD COLUMN longest_sit_minutes INTEGER DEFAULT 0;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'user_profiles' AND column_name = 'total_messages_left') THEN
        ALTER TABLE public.user_profiles ADD COLUMN total_messages_left INTEGER DEFAULT 0;
    END IF;
END $$;

CREATE TABLE IF NOT EXISTS public.sit_sessions (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
    bench_id UUID REFERENCES public.benches(id) ON DELETE CASCADE NOT NULL,
    started_at TIMESTAMPTZ NOT NULL,
    ended_at TIMESTAMPTZ NOT NULL,
    duration_seconds INTEGER NOT NULL CHECK (duration_seconds >= 0),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.benches (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    description TEXT,
    latitude DECIMAL(10, 8) NOT NULL,
    longitude DECIMAL(11, 8) NOT NULL,
    image_type TEXT,
    image_url TEXT,
    user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    rarity_id UUID REFERENCES public.rarity(id),
    bench_type_id UUID REFERENCES public.bench_types(id),
    location_id UUID REFERENCES public.locations(id),
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'benches' AND column_name = 'name') THEN
        ALTER TABLE public.benches ADD COLUMN name TEXT DEFAULT 'Unnamed Bench';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'benches' AND column_name = 'description') THEN
        ALTER TABLE public.benches ADD COLUMN description TEXT;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'benches' AND column_name = 'image_type') THEN
        ALTER TABLE public.benches ADD COLUMN image_type TEXT;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'benches' AND column_name = 'image_url') THEN
        ALTER TABLE public.benches ADD COLUMN image_url TEXT;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'benches' AND column_name = 'tags') THEN
        ALTER TABLE public.benches ADD COLUMN tags TEXT[];
    END IF;
END $$;

CREATE TABLE IF NOT EXISTS public.favorites (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    bench_id UUID REFERENCES public.benches(id) ON DELETE CASCADE,
    user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(bench_id, user_id)
);

CREATE TABLE IF NOT EXISTS public.bench_messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    bench_id UUID NOT NULL REFERENCES public.benches(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    template_id TEXT NOT NULL,
    word_id TEXT,
    conjunction_id TEXT,
    template2_id TEXT,
    word2_id TEXT,
    gesture_id TEXT,
    praise_count INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (bench_id, user_id)
);

CREATE TABLE IF NOT EXISTS public.bench_message_praises (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    message_id UUID NOT NULL REFERENCES public.bench_messages(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (message_id, user_id)
);

CREATE TABLE IF NOT EXISTS public.achievements (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT UNIQUE NOT NULL,
    description TEXT NOT NULL,
    icon TEXT NOT NULL,
    points INTEGER NOT NULL,
    category TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'achievements' AND column_name = 'points') THEN
        ALTER TABLE public.achievements ADD COLUMN points INTEGER DEFAULT 0;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'achievements' AND column_name = 'category') THEN
        ALTER TABLE public.achievements ADD COLUMN category TEXT DEFAULT 'general';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'achievements' AND column_name = 'requirement_type') THEN
        ALTER TABLE public.achievements ADD COLUMN requirement_type TEXT DEFAULT 'count';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'achievements' AND column_name = 'requirement_value') THEN
        ALTER TABLE public.achievements ADD COLUMN requirement_value INTEGER DEFAULT 1;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'achievements' AND column_name = 'requirement_target') THEN
        ALTER TABLE public.achievements ADD COLUMN requirement_target TEXT DEFAULT 'benches';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'achievements' AND column_name = 'token_tier') THEN
        ALTER TABLE public.achievements ADD COLUMN token_tier INTEGER DEFAULT 1;
    END IF;
END $$;

CREATE TABLE IF NOT EXISTS public.user_achievements (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    achievement_id UUID REFERENCES public.achievements(id) ON DELETE CASCADE,
    unlocked_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, achievement_id)
);

CREATE TABLE IF NOT EXISTS public.titles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT UNIQUE NOT NULL,
    description TEXT NOT NULL,
    icon TEXT NOT NULL,
    rarity_level INTEGER NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'titles' AND column_name = 'icon') THEN
        ALTER TABLE public.titles ADD COLUMN icon TEXT DEFAULT '🏆';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'titles' AND column_name = 'rarity_level') THEN
        ALTER TABLE public.titles ADD COLUMN rarity_level INTEGER DEFAULT 1;
    END IF;
END $$;

CREATE TABLE IF NOT EXISTS public.user_titles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    title_id UUID REFERENCES public.titles(id) ON DELETE CASCADE,
    unlocked_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, title_id)
);

INSERT INTO public.rarity (name, level, color, description) VALUES
('common', 1, '#808080', 'rarity.common.description'),
('normal', 2, '#00FF00', 'rarity.normal.description'),
('rare', 3, '#0080FF', 'rarity.rare.description'),
('unique', 4, '#FF8000', 'rarity.unique.description'),
('anomalous', 5, '#FF0080', 'rarity.anomalous.description')
ON CONFLICT (name) DO NOTHING;

INSERT INTO public.bench_types (name, icon) VALUES
('metal', '🛋️'),
('wooden', '🪑'),
('stone', '🗿'),
('designer', '✨'),
('park', '🌳')
ON CONFLICT (name) DO NOTHING;

INSERT INTO public.locations (name, icon) VALUES
('park', '🌳'),
('city', '🏙️'),
('forest', '🌲'),
('water', '🌊')
ON CONFLICT (name) DO NOTHING;

INSERT INTO public.tags (name, category) VALUES
('peaceful', 'atmosphere'),
('loud', 'atmosphere'),
('warm', 'temperature'),
('cold', 'temperature'),
('covered', 'protection'),
('open', 'protection'),
('scenic', 'location'),
('central', 'location'),
('remote', 'location'),
('accessible', 'accessibility'),
('inaccessible', 'accessibility')
ON CONFLICT (name) DO NOTHING;

INSERT INTO public.achievements (name, description, icon, points, category, requirement_type, requirement_value, requirement_target, token_tier) VALUES
('firstBench', 'achievements.firstBench.description', '🪑', 10, 'bench', 'bench_count', 1, 'benches', 1),
('collector', 'achievements.collector.description', '📚', 50, 'bench', 'bench_count', 10, 'benches', 2),
('expert', 'achievements.expert.description', '🏆', 200, 'bench', 'bench_count', 50, 'benches', 3),
('master', 'achievements.master.description', '👑', 500, 'bench', 'bench_count', 100, 'benches', 4),
('favorite', 'achievements.favorite.description', '❤️', 30, 'favorite', 'favorite_count', 10, 'favorites', 1),
('connoisseur', 'achievements.connoisseur.description', '💎', 150, 'favorite', 'favorite_count', 50, 'favorites', 2),
('specialist', 'achievements.specialist.description', '🎯', 400, 'favorite', 'favorite_count', 100, 'favorites', 3),
('streak3', 'achievements.streak3.description', '🔥', 15, 'streak', 'login_streak', 3, 'logins', 1),
('streak7', 'achievements.streak7.description', '🔥', 40, 'streak', 'login_streak', 7, 'logins', 2),
('streak30', 'achievements.streak30.description', '🌟', 150, 'streak', 'login_streak', 30, 'logins', 3),
('sitter', 'achievements.sitter.description', '🪑', 20, 'sit', 'sit_minutes', 30, 'minutes', 1),
('benchPhilosopher', 'achievements.benchPhilosopher.description', '🤔', 75, 'sit', 'sit_minutes', 120, 'minutes', 2),
('firstSit', 'achievements.firstSit.description', '🧘', 15, 'sit', 'sit_count', 1, 'sits', 1),
('lingerer', 'achievements.lingerer.description', '🍃', 25, 'sit', 'sit_session', 5, 'minutes', 1),
('contemplator', 'achievements.contemplator.description', '🌅', 50, 'sit', 'sit_session', 15, 'minutes', 2),
('firstMessage', 'achievements.firstMessage.description', '✉️', 15, 'message', 'message_count', 1, 'messages', 1),
('messenger', 'achievements.messenger.description', '📜', 25, 'message', 'message_count', 10, 'messages', 1),
('chronicler', 'achievements.chronicler.description', '📖', 100, 'message', 'message_count', 50, 'messages', 2),
('herald', 'achievements.herald.description', '📯', 250, 'message', 'message_count', 100, 'messages', 3)
ON CONFLICT (name) DO NOTHING;

INSERT INTO public.titles (name, description, icon, rarity_level) VALUES
('novice', 'titles.novice.description', '🌱', 1),
('benchUser', 'titles.benchUser.description', '🪑', 2),
('collector', 'titles.collector.description', '📚', 3),
('expert', 'titles.expert.description', '🏆', 4),
('master', 'titles.master.description', '👑', 5),
('legend', 'titles.legend.description', '🌟', 6)
ON CONFLICT (name) DO NOTHING;

CREATE TABLE IF NOT EXISTS public.user_push_tokens (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    provider TEXT NOT NULL CHECK (provider IN ('expo', 'fcm', 'apns')),
    token TEXT NOT NULL,
    platform TEXT,
    locale TEXT,
    time_zone TEXT,
    enabled BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (user_id, provider, token)
);

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_schema = 'public' AND table_name = 'user_push_tokens' AND column_name = 'time_zone'
    ) THEN
        ALTER TABLE public.user_push_tokens ADD COLUMN time_zone TEXT;
    END IF;
END $$;

CREATE TABLE IF NOT EXISTS public.notification_dispatches (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    template_id TEXT NOT NULL,
    sent_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_notification_dispatches_user_sent
    ON public.notification_dispatches (user_id, sent_at DESC);

ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.benches ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.favorites ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.bench_messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.bench_message_praises ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.sit_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_achievements ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_titles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_push_tokens ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notification_dispatches ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Users can read all users" ON public.users;
DROP POLICY IF EXISTS "Users can update own profile" ON public.users;
DROP POLICY IF EXISTS "User profiles can be read by all" ON public.user_profiles;
DROP POLICY IF EXISTS "Users can update own user profile" ON public.user_profiles;
DROP POLICY IF EXISTS "Users can insert own user profile" ON public.user_profiles;
DROP POLICY IF EXISTS "Benches can be read by all" ON public.benches;
DROP POLICY IF EXISTS "Users can insert own benches" ON public.benches;
DROP POLICY IF EXISTS "Users can update own benches" ON public.benches;
DROP POLICY IF EXISTS "System can update average rating" ON public.benches;
DROP POLICY IF EXISTS "Authenticated users can update benches" ON public.benches;
DROP POLICY IF EXISTS "Users can delete own benches" ON public.benches;
DROP POLICY IF EXISTS "Favorites can be read by all" ON public.favorites;
DROP POLICY IF EXISTS "Users can insert own favorites" ON public.favorites;
DROP POLICY IF EXISTS "Users can delete own favorites" ON public.favorites;
DROP POLICY IF EXISTS "Sit sessions can be read by owner" ON public.sit_sessions;
DROP POLICY IF EXISTS "Users can insert own sit sessions" ON public.sit_sessions;
DROP POLICY IF EXISTS "Users can delete own sit sessions" ON public.sit_sessions;
DROP POLICY IF EXISTS "User achievements can be read by all" ON public.user_achievements;
DROP POLICY IF EXISTS "Users can insert own achievements" ON public.user_achievements;
DROP POLICY IF EXISTS "User titles can be read by all" ON public.user_titles;
DROP POLICY IF EXISTS "Users can insert own titles" ON public.user_titles;
DROP POLICY IF EXISTS "Users can read own push tokens" ON public.user_push_tokens;
DROP POLICY IF EXISTS "Users can insert own push tokens" ON public.user_push_tokens;
DROP POLICY IF EXISTS "Users can update own push tokens" ON public.user_push_tokens;
DROP POLICY IF EXISTS "Users can delete own push tokens" ON public.user_push_tokens;

CREATE POLICY "Users can read all users" ON public.users
    FOR SELECT USING (true);

CREATE POLICY "Users can update own profile" ON public.users
    FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "User profiles can be read by all" ON public.user_profiles
    FOR SELECT USING (true);

CREATE POLICY "Users can update own user profile" ON public.user_profiles
    FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own user profile" ON public.user_profiles
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Benches can be read by all" ON public.benches
    FOR SELECT USING (true);

CREATE POLICY "Users can insert own benches" ON public.benches
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own benches" ON public.benches
    FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Authenticated users can update benches" ON public.benches
    FOR UPDATE USING (true);

CREATE POLICY "Users can delete own benches" ON public.benches
    FOR DELETE USING (auth.uid() = user_id);

CREATE POLICY "Favorites can be read by all" ON public.favorites
    FOR SELECT USING (true);

CREATE POLICY "Users can insert own favorites" ON public.favorites
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own favorites" ON public.favorites
    FOR DELETE USING (auth.uid() = user_id);

CREATE POLICY "Bench messages can be read by all" ON public.bench_messages
    FOR SELECT USING (true);

CREATE POLICY "Users can insert own bench messages" ON public.bench_messages
    FOR INSERT WITH CHECK (
        auth.uid() = user_id
        AND EXISTS (
            SELECT 1 FROM public.sit_sessions s
            WHERE s.user_id = auth.uid()
              AND s.bench_id = bench_messages.bench_id
              AND s.duration_seconds >= 120
        )
    );

CREATE POLICY "Users can update own bench messages" ON public.bench_messages
    FOR UPDATE USING (auth.uid() = user_id)
    WITH CHECK (
        auth.uid() = user_id
        AND EXISTS (
            SELECT 1 FROM public.sit_sessions s
            WHERE s.user_id = auth.uid()
              AND s.bench_id = bench_messages.bench_id
              AND s.duration_seconds >= 120
        )
    );

CREATE POLICY "Users can delete own bench messages" ON public.bench_messages
    FOR DELETE USING (auth.uid() = user_id);

CREATE POLICY "Message praises can be read by all" ON public.bench_message_praises
    FOR SELECT USING (true);

CREATE POLICY "Users can praise others messages" ON public.bench_message_praises
    FOR INSERT WITH CHECK (
        auth.uid() = user_id
        AND NOT EXISTS (
            SELECT 1 FROM public.bench_messages m
            WHERE m.id = message_id AND m.user_id = auth.uid()
        )
    );

CREATE POLICY "Users can remove own praise" ON public.bench_message_praises
    FOR DELETE USING (auth.uid() = user_id);

CREATE POLICY "Sit sessions can be read by owner" ON public.sit_sessions
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own sit sessions" ON public.sit_sessions
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own sit sessions" ON public.sit_sessions
    FOR DELETE USING (auth.uid() = user_id);

CREATE POLICY "User achievements can be read by all" ON public.user_achievements
    FOR SELECT USING (true);

CREATE POLICY "Users can insert own achievements" ON public.user_achievements
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "User titles can be read by all" ON public.user_titles
    FOR SELECT USING (true);

CREATE POLICY "Users can insert own titles" ON public.user_titles
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can read own push tokens" ON public.user_push_tokens
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own push tokens" ON public.user_push_tokens
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own push tokens" ON public.user_push_tokens
    FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own push tokens" ON public.user_push_tokens
    FOR DELETE USING (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_benches_user_id ON public.benches(user_id);
CREATE INDEX IF NOT EXISTS idx_benches_rarity_id ON public.benches(rarity_id);
CREATE INDEX IF NOT EXISTS idx_benches_bench_type_id ON public.benches(bench_type_id);
CREATE INDEX IF NOT EXISTS idx_benches_location_id ON public.benches(location_id);
CREATE INDEX IF NOT EXISTS idx_benches_created_at ON public.benches(created_at);
CREATE INDEX IF NOT EXISTS idx_favorites_bench_id ON public.favorites(bench_id);
CREATE INDEX IF NOT EXISTS idx_favorites_user_id ON public.favorites(user_id);
CREATE INDEX IF NOT EXISTS idx_user_achievements_user_id ON public.user_achievements(user_id);
CREATE INDEX IF NOT EXISTS idx_user_achievements_achievement_id ON public.user_achievements(achievement_id);
CREATE INDEX IF NOT EXISTS idx_user_titles_user_id ON public.user_titles(user_id);
CREATE INDEX IF NOT EXISTS idx_user_titles_title_id ON public.user_titles(title_id);

DROP FUNCTION IF EXISTS update_updated_at_column() CASCADE;

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON public.users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_user_profiles_updated_at BEFORE UPDATE ON public.user_profiles
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_benches_updated_at BEFORE UPDATE ON public.benches
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_bench_messages_updated_at ON public.bench_messages;
CREATE TRIGGER update_bench_messages_updated_at
    BEFORE UPDATE ON public.bench_messages
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE OR REPLACE FUNCTION public.sync_message_praise_count()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    target UUID;
BEGIN
    IF TG_OP = 'DELETE' THEN
        target := OLD.message_id;
    ELSE
        target := NEW.message_id;
    END IF;

    UPDATE public.bench_messages
    SET praise_count = (
        SELECT COUNT(*) FROM public.bench_message_praises WHERE message_id = target
    )
    WHERE id = target;

    RETURN COALESCE(NEW, OLD);
END;
$$;

DROP TRIGGER IF EXISTS sync_message_praise_count ON public.bench_message_praises;
CREATE TRIGGER sync_message_praise_count
    AFTER INSERT OR DELETE ON public.bench_message_praises
    FOR EACH ROW EXECUTE FUNCTION public.sync_message_praise_count();

DROP FUNCTION IF EXISTS calculate_smart_rarity() CASCADE;
DROP FUNCTION IF EXISTS set_smart_rarity() CASCADE;

CREATE OR REPLACE FUNCTION calculate_smart_rarity()
RETURNS TEXT AS $$
DECLARE
    normal_count INTEGER;
    rare_count INTEGER;
    unique_count INTEGER;
    common_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO normal_count FROM public.benches WHERE rarity_id = (SELECT id FROM public.rarity WHERE name = 'normal');
    SELECT COUNT(*) INTO rare_count FROM public.benches WHERE rarity_id = (SELECT id FROM public.rarity WHERE name = 'rare');
    SELECT COUNT(*) INTO unique_count FROM public.benches WHERE rarity_id = (SELECT id FROM public.rarity WHERE name = 'unique');
    SELECT COUNT(*) INTO common_count FROM public.benches WHERE rarity_id = (SELECT id FROM public.rarity WHERE name = 'common');

    IF normal_count + rare_count + unique_count + common_count = 0 THEN
        RETURN 'normal';
    END IF;

    IF rare_count = unique_count AND rare_count > 0 THEN
        RETURN 'anomalous';
    END IF;

    IF (unique_count > 0 AND (unique_count >= CEIL(1.5 * common_count) OR unique_count >= CEIL(1.5 * normal_count))) THEN
        RETURN 'unique';
    END IF;

    IF (rare_count > 0 AND (rare_count >= CEIL(1.2 * common_count) OR rare_count >= CEIL(1.2 * normal_count))) THEN
        RETURN 'rare';
    END IF;

    IF common_count > normal_count THEN
        RETURN 'common';
    END IF;

    RETURN 'normal';
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION set_smart_rarity()
RETURNS TRIGGER AS $$
DECLARE
    rarity_name TEXT;
    rarity_id UUID;
BEGIN
    rarity_name := calculate_smart_rarity();
    
    SELECT id INTO rarity_id FROM public.rarity WHERE name = rarity_name;
    
    NEW.rarity_id := rarity_id;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER set_smart_rarity_trigger
    BEFORE INSERT ON public.benches
    FOR EACH ROW
    EXECUTE FUNCTION set_smart_rarity();

DROP VIEW IF EXISTS public.bench_details;
CREATE VIEW public.bench_details
WITH (security_invoker = on)
AS
SELECT 
    b.id,
    b.name,
    b.description,
    b.latitude,
    b.longitude,
    b.image_type,
    b.image_url,
    b.user_id,
    b.rarity_id,
    b.bench_type_id,
    b.location_id,
    b.tags,
    b.created_at,
    b.updated_at,
    r.name as rarity_name,
    r.level as rarity_level,
    r.color as rarity_color,
    r.description as rarity_description,
    bt.name as bench_type_name,
    bt.icon as bench_type_icon,
    l.name as location_name,
    l.icon as location_icon,
    u.username,
    u.avatar_url,
    up.display_name,
    up.level as user_level,
    up.experience_points,
    CASE WHEN f.id IS NOT NULL THEN true ELSE false END as is_favorite
FROM public.benches b
LEFT JOIN public.rarity r ON b.rarity_id = r.id
LEFT JOIN public.bench_types bt ON b.bench_type_id = bt.id
LEFT JOIN public.locations l ON b.location_id = l.id
LEFT JOIN public.users u ON b.user_id = u.id
LEFT JOIN public.user_profiles up ON u.id = up.user_id
LEFT JOIN public.favorites f ON b.id = f.bench_id AND f.user_id = auth.uid();

GRANT USAGE ON SCHEMA public TO anon, authenticated;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO anon, authenticated;
GRANT INSERT, UPDATE, DELETE ON public.benches TO authenticated;
GRANT INSERT, UPDATE, DELETE ON public.favorites TO authenticated;
GRANT INSERT, UPDATE, DELETE ON public.bench_messages TO authenticated;
GRANT INSERT, DELETE ON public.bench_message_praises TO authenticated;
GRANT INSERT, DELETE ON public.sit_sessions TO authenticated;
GRANT INSERT, UPDATE, DELETE ON public.user_profiles TO authenticated;
GRANT INSERT, UPDATE, DELETE ON public.user_achievements TO authenticated;
GRANT INSERT, UPDATE, DELETE ON public.user_titles TO authenticated;
GRANT INSERT, UPDATE, DELETE ON public.user_push_tokens TO authenticated;

CREATE OR REPLACE FUNCTION public.handle_new_auth_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.users (id, email, username)
  VALUES (
    NEW.id,
    NEW.email,
    COALESCE(NEW.raw_user_meta_data->>'username', split_part(NEW.email, '@', 1))
  )
  ON CONFLICT (id) DO NOTHING;

  INSERT INTO public.user_profiles (user_id, total_benches_created, total_time_spent)
  SELECT NEW.id, 0, 0
  WHERE NOT EXISTS (SELECT 1 FROM public.user_profiles WHERE user_id = NEW.id);

  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER SET search_path = public;

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_auth_user();

CREATE OR REPLACE FUNCTION public.update_user_total_favorites()
RETURNS TRIGGER AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    UPDATE public.user_profiles SET total_favorites = total_favorites + 1 WHERE user_id = NEW.user_id;
  ELSIF TG_OP = 'DELETE' THEN
    UPDATE public.user_profiles SET total_favorites = GREATEST(0, total_favorites - 1) WHERE user_id = OLD.user_id;
  END IF;
  RETURN COALESCE(NEW, OLD);
END;
$$ LANGUAGE plpgsql SECURITY DEFINER SET search_path = public;

DROP TRIGGER IF EXISTS on_favorites_change ON public.favorites;
CREATE TRIGGER on_favorites_change
  AFTER INSERT OR DELETE ON public.favorites
  FOR EACH ROW EXECUTE FUNCTION public.update_user_total_favorites();