import AsyncStorage from '@react-native-async-storage/async-storage';

const STORAGE_KEY = '@benchy_seen_benches';
const MAX_BENCHES = 100;

export type CachedBench = {
  id: string;
  latitude: number;
  longitude: number;
  name?: string | null;
  description?: string | null;
  created_at?: string;
  user_id?: string | null;
  is_favorite?: boolean;
  bench_type?: { id: string; name: string; icon: string | null; created_at: string } | null;
  rarity?: unknown;
  location?: unknown;
  tags?: unknown;
  image_type?: string | null;
  bench_type_id?: string | null;
  rarity_id?: string | null;
};

type CacheFile = {
  benches: CachedBench[];
};

export async function readCachedBenches(): Promise<CachedBench[]> {
  try {
    const raw = await AsyncStorage.getItem(STORAGE_KEY);
    if (!raw) return [];
    const parsed = JSON.parse(raw) as CacheFile;
    return Array.isArray(parsed.benches) ? parsed.benches : [];
  } catch (error) {
    console.warn('Saved benches could not be read.', error);
    return [];
  }
}

export async function rememberBenches(incoming: CachedBench[]): Promise<void> {
  const fresh = incoming.filter((bench) => bench?.id);
  if (fresh.length === 0) return;

  try {
    const existing = await readCachedBenches();
    const previous = new Map(existing.map((bench) => [bench.id, bench]));
    const seen = new Set<string>();
    const next: CachedBench[] = [];

    for (const bench of fresh) {
      if (seen.has(bench.id)) continue;
      seen.add(bench.id);
      const prior = previous.get(bench.id);
      next.push({
        ...prior,
        ...bench,
        is_favorite: bench.is_favorite ?? prior?.is_favorite,
      });
    }

    for (const bench of existing) {
      if (seen.has(bench.id) || next.length >= MAX_BENCHES) continue;
      seen.add(bench.id);
      next.push(bench);
    }

    await AsyncStorage.setItem(STORAGE_KEY, JSON.stringify({ benches: next.slice(0, MAX_BENCHES) }));
  } catch (error) {
    console.warn('Saved benches could not be written.', error);
  }
}
