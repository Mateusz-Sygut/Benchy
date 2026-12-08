import React from 'react';
import { Text, View } from 'react-native';
import { useTranslation } from 'react-i18next';
import { useThemedStyles } from '../../hooks/useThemedStyles';

type OfflineDataBannerProps = {
  floating?: boolean;
};

export const OfflineDataBanner = ({ floating = false }: OfflineDataBannerProps) => {
  const { t } = useTranslation();
  const { screen: screenStyles } = useThemedStyles();

  return (
    <View style={floating ? screenStyles.mapOfflineBanner : screenStyles.listOfflineBanner}>
      <Text style={floating ? screenStyles.mapOfflineBannerText : screenStyles.listOfflineBannerText}>
        {t('offline.cached')}
      </Text>
    </View>
  );
};
