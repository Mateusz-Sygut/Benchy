import React, { useState, useEffect, useCallback } from 'react';
import {
  View,
  Text,
  FlatList,
  TouchableOpacity,
  RefreshControl,
  StatusBar,
  TextInput,
} from 'react-native';
import { LinearGradient } from 'expo-linear-gradient';
import { Ionicons } from '@expo/vector-icons';
import { useTranslation } from 'react-i18next';
import { useNavigation, useFocusEffect } from '@react-navigation/native';
import { useAuth } from '../contexts/AuthContext';
import { BenchTypeIcon } from '../components/common/BenchTypeIcon';
import supabase from '../lib/supabase';
import { Bench } from '../types/database';
import { useThemedStyles } from '../hooks/useThemedStyles';
import { readCachedBenches, rememberBenches } from '../lib/benchCache';
import { useReloadWhenOnline } from '../hooks/useOnline';
import { OfflineDataBanner } from '../components/common/OfflineDataBanner';

const FavoritesScreen = () => {
  const navigation = useNavigation<any>();
  const { user } = useAuth();
  const [benches, setBenches] = useState<Bench[]>([]);
  const [filteredBenches, setFilteredBenches] = useState<Bench[]>([]);
  const [loading, setLoading] = useState(false);
  const [showingCache, setShowingCache] = useState(false);
  const [searchQuery, setSearchQuery] = useState('');
  const { t } = useTranslation();
  const { screen: screenStyles, theme } = useThemedStyles();

  const loadFavorites = useCallback(async () => {
    if (!user) {
      setBenches([]);
      setFilteredBenches([]);
      setShowingCache(false);
      return;
    }

    setLoading(true);
    try {
      const { data, error } = await supabase
        .from('favorites')
        .select('created_at, benches(*, bench_type:bench_type_id(id, name, icon, created_at))')
        .eq('user_id', user.id)
        .order('created_at', { ascending: false });

      if (error) throw error;

      const favoriteBenches = (data ?? [])
        .map((row: { benches: Bench | null }) => row.benches)
        .filter((bench): bench is Bench => bench != null)
        .map((bench) => ({ ...bench, is_favorite: true }));

      setBenches(favoriteBenches);
      setFilteredBenches(favoriteBenches);
      setShowingCache(false);
      await rememberBenches(favoriteBenches);
    } catch (error) {
      console.error('Error loading favorites:', error);
      const cached = (await readCachedBenches()).filter((bench) => bench.is_favorite);
      setBenches(cached as Bench[]);
      setFilteredBenches(cached as Bench[]);
      setShowingCache(cached.length > 0);
    } finally {
      setLoading(false);
    }
  }, [user]);

  useFocusEffect(
    useCallback(() => {
      loadFavorites();
    }, [loadFavorites])
  );

  useReloadWhenOnline(loadFavorites);

  useEffect(() => {
    if (!searchQuery.trim()) {
      setFilteredBenches(benches);
      return;
    }

    const query = searchQuery.toLowerCase();
    const filtered = benches.filter(
      (bench) =>
        (bench.name && bench.name.toLowerCase().includes(query)) ||
        (bench.description && bench.description.toLowerCase().includes(query)) ||
        bench.latitude.toString().includes(query) ||
        bench.longitude.toString().includes(query)
    );
    setFilteredBenches(filtered);
  }, [benches, searchQuery]);

  const clearSearch = () => {
    setSearchQuery('');
  };

  const navigateToMapWithBench = (bench: Bench) => {
    navigation.navigate('Map', {
      focusBench: {
        latitude: bench.latitude,
        longitude: bench.longitude,
        name: bench.name,
      },
    });
  };

  const renderBenchItem = ({ item }: { item: Bench }) => (
    <TouchableOpacity
      style={screenStyles.benchListBenchCard}
      onPress={() => navigation.navigate('BenchDetails', { benchId: item.id })}
    >
      <TouchableOpacity
        style={screenStyles.benchListBenchIconContainer}
        onPress={() => navigateToMapWithBench(item)}
      >
        <BenchTypeIcon
          typeName={item.bench_type?.name ?? item.image_type}
          emojiFallback={item.bench_type?.icon}
          size={28}
        />
      </TouchableOpacity>

      <View style={screenStyles.benchListBenchContent}>
        <Text style={screenStyles.benchListBenchDescription} numberOfLines={2}>
          {item.description || t('bench.noDescription')}
        </Text>

        <View style={screenStyles.benchListBenchMeta}>
          <Ionicons name="heart" size={14} color={theme.error} />
        </View>

        <Text style={screenStyles.benchListLocationText}>
          📍 {item.latitude.toFixed(4)}, {item.longitude.toFixed(4)}
        </Text>
      </View>

      <Ionicons name="chevron-forward" size={20} color="#ccc" />
    </TouchableOpacity>
  );

  const renderSearchBar = () => (
    <View style={screenStyles.benchListSearchContainer}>
      <View style={screenStyles.benchListSearchInputContainer}>
        <Ionicons
          name="search"
          size={20}
          color={theme.text.secondary}
          style={screenStyles.benchListSearchIcon}
        />
        <TextInput
          style={screenStyles.benchListSearchInput}
          placeholder={t('benchList.searchPlaceholder')}
          placeholderTextColor={theme.text.secondary}
          value={searchQuery}
          onChangeText={setSearchQuery}
        />
        {searchQuery.length > 0 && (
          <TouchableOpacity
            onPress={clearSearch}
            style={screenStyles.benchListSearchClearButton}
          >
            <Ionicons name="close" size={16} color={theme.text.secondary} />
          </TouchableOpacity>
        )}
      </View>
    </View>
  );

  const renderEmptyState = () => (
    <View style={screenStyles.benchListEmptyContainer}>
      <LinearGradient
        colors={[theme.gradient.light, theme.gradient.lighter]}
        style={screenStyles.benchListEmptyGradient}
      >
        <View style={screenStyles.benchListEmptyIconContainer}>
          <Ionicons name="heart-outline" size={64} color={theme.primary[900]} />
        </View>
        <Text style={screenStyles.benchListEmptyTitle}>{t('favorites.noFavorites')}</Text>
        <Text style={screenStyles.benchListEmptyText}>{t('favorites.noFavoritesText')}</Text>
      </LinearGradient>
    </View>
  );

  return (
    <>
      <StatusBar barStyle="dark-content" />
      <View style={screenStyles.benchListContainer}>
        {renderSearchBar()}
        {showingCache && <OfflineDataBanner />}
        <FlatList
          data={filteredBenches}
          renderItem={renderBenchItem}
          keyExtractor={(item) => item.id}
          refreshControl={
            <RefreshControl
              refreshing={loading}
              onRefresh={loadFavorites}
              colors={[theme.primary[900]]}
              tintColor={theme.primary[900]}
            />
          }
          ListEmptyComponent={
            filteredBenches.length === 0 ? () => renderEmptyState() : undefined
          }
          contentContainerStyle={
            filteredBenches.length === 0
              ? screenStyles.benchListEmptyContentContainer
              : screenStyles.benchListListContent
          }
          showsVerticalScrollIndicator={false}
        />
      </View>
    </>
  );
};

export default FavoritesScreen;
