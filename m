Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761926;
	b=KN/HyjXLj4ry0ciE4ZhjW/zhSFEXakqPqmdDrJ95zLThdM07aEDWNwlENYEiI8/b+VG5
	 yX/gx7elq7I5bk1TIA25UXxLlsK7WJHCE+DZS/5Y/X1XaUF6B1550oT5nRoAfOdbQJuuD
	 cEmKb4X3ruO/22DHMhC62EbZM/YJFypsyL+8eVddUinSfbdmw0Y8AvZgro3AEi0rsE+gX
	 Oc4LNMr6Kto5MkbdW6A/QYysOYMm864JjIcw2YLHAdXARAaU0R+YR5m7cwGNOrqtuat/c
	 T/cITqR6yFz+O/SzsVN1/TIu2GKYlC0HofaTYHLz3jbdoatCQlmsZcIKaVZLj6tYzUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761926;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Oft2DoBgJQBY/5kpXT17GWQBSBgEVFmgP+JbDnA98dM=;
	b=frYNEaALX6HhMQc8asId+HEc1L+zpwK2izOCUETevIn8tNRxDc32JMQ0NbV0Ik4ZeEAX
	 XhNJsYiQ7DPaKDK2+9cGNYhO3LJwue/dnFnElvBv4WnHLLcE9fh9KdsqOpNhUMacus5ZJ
	 aJMjvYqiarIO+SxxWmaMae698x4VcM6Gc6Q33OiZBn/Aw2peFh6gBmEaFw1fSmJk8Va6n
	 r4GO6h0QzdKgm4l2TQo5hZgChUzMu28Sk0+Mi2wiEeIWHBwrNGKEp609yPT4Ii6UMtGyu
	 wJWBq2wvC1ZD8ZcQSmV5Wg4MrxSjCSfT+ACYu125voLDSHAyIyKmS0OTBO8prFKI8aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pDV2t4WK;
	arc=none smtp.remote-ip=203.205.221.235
Received: from out203-205-221-235.mail.qq.com (out203-205-221-235.mail.qq.com [203.205.221.235])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BCA606A325;
	Sun, 20 Dec 2026 10:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BCA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pDV2t4WK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797761916; bh=Oft2DoBgJQBY/5kpXT17GWQBSBgEVFmgP+JbDnA98dM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pDV2t4WK/G2Baxwcs5XtMgrT1M1OiPzDDngF1nXYz84+C+uh/3cRGWvyEcfZszYeI
	 1trNVxydoTGEUK6PABw3yE5BofDXyU8HFbFgR/G78CWtksxek+lCt3OqtfQnWgfC2Y
	 bHE7pQFppB8g6er5sfI79j8GnX7NQKMHR74zPijA=
Received: from MYJGMC.localdomain ([180.165.34.178])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 4A299E9B; Sun, 20 Dec 2026 18:18:34 +0800
X-QQ-mid: xmsmtpt1797761914td84hlq7c
Message-ID: <tencent_D8EAE82CF085426AC3F4DE2B745A0320A606@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3JuobQcYw7ST2fjO8ZNc6MeUVLycav5MYtkq4r1M1JVWBnK8o8X9G
	 7dp/F3G44qPQlmv/vJmUl8Avv/rCCHFvV93RE95DAdJApiy4vkBUKQ+jW4Syhb6qhj6YrF3IudcI
	 fUeyDaTR450eP2AzwIEPIfe2z1DVDvM9amdbcRSz0iMfqrJV/lOP1dBiejjTlepBII7fXZ1ZK5ii
	 OUC1U1HLP3qkwvoF3fkKHhfeo6U1DqfnD2Qp8dl5pWhUqT7wVQltxaaLlhqugc/+TU7yWs9BbQpM
	 ylcDaNmTIYFgd+VtjnbujkQHvvkVsHja/nmpNU8zKkGzFXYtF6D2Dt+lAX0LBQG2aeNbMr6cAn0X
	 6S0Avw2rC/65zo2WFrQSV9iyhm5HmBZfvjPqGL5tPEy3mW0yJInmfLo5xfCDGw62Q9gbmNQYMMH/
	 OHufNbaNL97LNa0LdCxtwSWlsBbn4WWJVHiC24TxlZ/c7qSmhHlxdeuzp7Vi8dJylnc2HEeDrTWN
	 3zFar3WgnXO/mELiRD2tjVr1YKClI/Zxjwl9UjnHHIOeaLc4RDqwe3K59rTHiBegmx2gupRuDtZZ
	 plri6dX+fzHSqrLrmdMeCLD0I1eAHuZVxIhMTv7WnuDNr9oBBCSqxhdgLiDRCcCl6bMf2W0PW6Jj
	 oz5oGU0zp8Z/Kq2Fvqt9OZwZrcInkzrhSJmzGw31CgKxSwk77jTT1cnXQjyqvo73qf1cwhRwBOOy
	 duOTjxfIM6Y4FXxNSxOv5RhJO2Z+FA00T1zUEHAJKTlZHtral4LHmQk1WgjT9L1mNA0wlyiXyaTh
	 F/uNazT9VT/qETVMIrgVz6W3LkjGMvxdg2TKrCmL00AD3bSWaV2Qa0rnWa/yhm6a2jKz2b7Kj6hv
	 +vQEOTwMEtN+cIvabtCjmjSoQjK2HzG8ynOeLDd12s4cEDGYmO+unN9CbrHzC9TQLA8P8n803LmO
	 eFjcs2pmQXjKi6h41DPlRCvLmeMD7ijvqoqZz/KaQr/zHtp4s7sIbwstUj9Z3ee4QkwIRRLtGVf8
	 o0loAUkDUXP5uurMGh6piBgrhBLIPdjbQKV0xLBZeR1C/hmaRtEuIkTUMhlLl4WebeKxl/o+3Esh
	 Bg7N19
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Pengji Li <wjjsn@qq.com>
To: linux-wireless@vger.kernel.org
Cc: Pengji Li <wjjsn@qq.com>,
	pkshih@realtek.com,
	johannes@sipsolutions.net,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Subject: [PATCH wireless-next v2 3/3] wifi: rtw89: Honor device tree frequency limits
Date: Sun, 20 Dec 2026 18:18:33 +0800
X-OQ-MSGID: <20261220101833.347054-1-wjjsn@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_A65A405ED59C59E58BA9D4BAE98857D3B407@qq.com>
References: <tencent_A65A405ED59C59E58BA9D4BAE98857D3B407@qq.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Both radios on the TCL T20 Pro advertise 2.4 and 5 GHz, but each has
an RF path for only one band. The driver picks a default channel before
registering the hardware, so filtering bands at registration time would
still let it tune the wrong radio to 2.4 GHz.

Allocate the per-device channel tables before creating the first channel
context. Leave capability setup until after chip discovery. Apply the
board limits with wiphy_read_of_freq_limits() and omit channels outside
the RF path rather than relying on disabled flags that a strict
regulatory hint can replace. Identify UNII-4 channels by channel number
since their array indices can now change.

Drop empty bands from both the wiphy and the driver bitmap and fail
probe if no channel remains. Use the first enabled channel for initial
setup and recovery. When correcting scan RX metadata from management
frames, only accept channels present and enabled on this device.

Signed-off-by: Pengji Li <wjjsn@qq.com>
---
 drivers/net/wireless/realtek/rtw89/core.c | 148 ++++++++++++++++------
 drivers/net/wireless/realtek/rtw89/core.h |   3 +-
 drivers/net/wireless/realtek/rtw89/regd.c |  11 +-
 3 files changed, 115 insertions(+), 47 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index a2e67167d..9a84b3549 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -80,14 +80,11 @@ static struct ieee80211_channel rtw89_channels_5ghz[] = {
 	RTW89_DEF_CHAN_5G(5785, 157),
 	RTW89_DEF_CHAN_5G(5805, 161),
 	RTW89_DEF_CHAN_5G_NO_HT40MINUS(5825, 165),
-	RTW89_DEF_CHAN_5G(5845, 169),
+	RTW89_DEF_CHAN_5G(5845, RTW89_UNII4_FIRST_CHAN),
 	RTW89_DEF_CHAN_5G(5865, 173),
 	RTW89_DEF_CHAN_5G(5885, 177),
 };
 
-static_assert(RTW89_5GHZ_UNII4_START_INDEX + RTW89_5GHZ_UNII4_CHANNEL_NUM ==
-	      ARRAY_SIZE(rtw89_channels_5ghz));
-
 static struct ieee80211_channel rtw89_channels_6ghz[] = {
 	RTW89_DEF_CHAN_6G(5955, 1),
 	RTW89_DEF_CHAN_6G(5975, 5),
@@ -401,14 +398,26 @@ static void rtw89_traffic_stats_accu(struct rtw89_dev *rtwdev,
 	}
 }
 
-static struct ieee80211_channel *rtw89_core_get_default_channel(struct rtw89_dev *rtwdev)
+static struct ieee80211_channel *
+rtw89_core_get_default_channel(struct rtw89_dev *rtwdev)
 {
-	if (test_bit(NL80211_BAND_2GHZ, rtwdev->supported_bands))
-		return &rtw89_channels_2ghz[0];
-	if (test_bit(NL80211_BAND_5GHZ, rtwdev->supported_bands))
-		return &rtw89_channels_5ghz[0];
-	if (test_bit(NL80211_BAND_6GHZ, rtwdev->supported_bands))
-		return &rtw89_channels_6ghz[0];
+	struct wiphy *wiphy = rtwdev->hw->wiphy;
+	struct ieee80211_supported_band *sband;
+	enum nl80211_band band;
+	int i;
+
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		sband = wiphy->bands[band];
+		if (!sband)
+			continue;
+
+		for (i = 0; i < sband->n_channels; i++) {
+			struct ieee80211_channel *chan = &sband->channels[i];
+
+			if (!(chan->flags & IEEE80211_CHAN_DISABLED))
+				return chan;
+		}
+	}
 
 	return NULL;
 }
@@ -3885,8 +3894,10 @@ static void rtw89_core_update_rx_freq_from_ie(struct rtw89_dev *rtwdev,
 					      struct ieee80211_rx_status *rx_status)
 {
 	struct ieee80211_mgmt *mgmt = (struct ieee80211_mgmt *)skb->data;
+	struct ieee80211_channel *channel;
+	enum nl80211_band band;
 	size_t hdr_len, ielen;
-	enum rtw89_band tmp;
+	int freq;
 	u8 *variable;
 	int chan;
 
@@ -3920,9 +3931,15 @@ static void rtw89_core_update_rx_freq_from_ie(struct rtw89_dev *rtwdev,
 	if (chan == -1)
 		return;
 
-	tmp = chan > 14 ? RTW89_BAND_5G : RTW89_BAND_2G;
-	rx_status->band = rtw89_hw_to_nl80211_band(tmp);
-	rx_status->freq = ieee80211_channel_to_frequency(chan, rx_status->band);
+	band = chan > 14 ? NL80211_BAND_5GHZ : NL80211_BAND_2GHZ;
+	freq = ieee80211_channel_to_frequency(chan, band);
+	channel = ieee80211_get_channel(rtwdev->hw->wiphy, freq);
+	if (!channel || channel->band != band ||
+	    channel->flags & IEEE80211_CHAN_DISABLED)
+		return;
+
+	rx_status->band = band;
+	rx_status->freq = freq;
 }
 
 static void rtw89_core_correct_mcc_chan(struct rtw89_dev *rtwdev,
@@ -6517,43 +6534,87 @@ rtw89_core_sband_dup(struct rtw89_dev *rtwdev,
 	return dup;
 }
 
-static int rtw89_core_set_supported_band(struct rtw89_dev *rtwdev)
+/* Build the channel tables before the first channel context is created. */
+static int rtw89_core_init_channels(struct rtw89_dev *rtwdev)
 {
-	struct ieee80211_hw *hw = rtwdev->hw;
+	static const struct ieee80211_supported_band * const bands[] = {
+		[NL80211_BAND_2GHZ] = &rtw89_sband_2ghz,
+		[NL80211_BAND_5GHZ] = &rtw89_sband_5ghz,
+		[NL80211_BAND_6GHZ] = &rtw89_sband_6ghz,
+	};
+	struct wiphy *wiphy = rtwdev->hw->wiphy;
 	struct ieee80211_supported_band *sband;
-	int ret;
+	enum nl80211_band band;
+	int i, n;
+
+	for (band = 0; band < ARRAY_SIZE(bands); band++) {
+		if (!bands[band] || !test_bit(band, rtwdev->supported_bands))
+			continue;
 
-	if (test_bit(NL80211_BAND_2GHZ, rtwdev->supported_bands)) {
-		sband = rtw89_core_sband_dup(rtwdev, &rtw89_sband_2ghz);
+		sband = rtw89_core_sband_dup(rtwdev, bands[band]);
 		if (!sband)
 			return -ENOMEM;
-		rtw89_init_ht_cap(rtwdev, &sband->ht_cap);
-		ret = rtw89_init_he_eht_cap(rtwdev, NL80211_BAND_2GHZ, sband);
-		if (ret)
-			return ret;
-		hw->wiphy->bands[NL80211_BAND_2GHZ] = sband;
+
+		wiphy->bands[band] = sband;
 	}
 
-	if (test_bit(NL80211_BAND_5GHZ, rtwdev->supported_bands)) {
-		sband = rtw89_core_sband_dup(rtwdev, &rtw89_sband_5ghz);
+	wiphy_read_of_freq_limits(wiphy);
+
+	/* A strict regulatory hint can overwrite even orig_flags. Keep
+	 * only wired channels so that it cannot restore the others.
+	 */
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		sband = wiphy->bands[band];
 		if (!sband)
-			return -ENOMEM;
-		rtw89_init_ht_cap(rtwdev, &sband->ht_cap);
-		rtw89_init_vht_cap(rtwdev, &sband->vht_cap);
-		ret = rtw89_init_he_eht_cap(rtwdev, NL80211_BAND_5GHZ, sband);
-		if (ret)
-			return ret;
-		hw->wiphy->bands[NL80211_BAND_5GHZ] = sband;
+			continue;
+
+		for (i = 0, n = 0; i < sband->n_channels; i++) {
+			struct ieee80211_channel *chan = &sband->channels[i];
+
+			if (band == NL80211_BAND_5GHZ &&
+			    !rtwdev->chip->support_unii4 &&
+			    chan->hw_value >= RTW89_UNII4_FIRST_CHAN)
+				continue;
+			if (chan->flags & IEEE80211_CHAN_DISABLED)
+				continue;
+			if (n != i)
+				sband->channels[n] = *chan;
+			n++;
+		}
+		sband->n_channels = n;
+		if (!n) {
+			clear_bit(band, rtwdev->supported_bands);
+			wiphy->bands[band] = NULL;
+		}
+	}
+
+	if (!rtw89_core_get_default_channel(rtwdev)) {
+		rtw89_err(rtwdev, "no usable channels after frequency limits\n");
+		return -EINVAL;
 	}
 
-	if (test_bit(NL80211_BAND_6GHZ, rtwdev->supported_bands)) {
-		sband = rtw89_core_sband_dup(rtwdev, &rtw89_sband_6ghz);
+	return 0;
+}
+
+static int rtw89_core_init_band_caps(struct rtw89_dev *rtwdev)
+{
+	struct wiphy *wiphy = rtwdev->hw->wiphy;
+	struct ieee80211_supported_band *sband;
+	enum nl80211_band band;
+	int ret;
+
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		sband = wiphy->bands[band];
 		if (!sband)
-			return -ENOMEM;
-		ret = rtw89_init_he_eht_cap(rtwdev, NL80211_BAND_6GHZ, sband);
+			continue;
+
+		if (band != NL80211_BAND_6GHZ)
+			rtw89_init_ht_cap(rtwdev, &sband->ht_cap);
+		if (band == NL80211_BAND_5GHZ)
+			rtw89_init_vht_cap(rtwdev, &sband->vht_cap);
+		ret = rtw89_init_he_eht_cap(rtwdev, band, sband);
 		if (ret)
 			return ret;
-		hw->wiphy->bands[NL80211_BAND_6GHZ] = sband;
 	}
 
 	return 0;
@@ -7087,6 +7148,10 @@ int rtw89_core_init(struct rtw89_dev *rtwdev)
 
 	rtw89_core_init_supported_bands(rtwdev);
 
+	ret = rtw89_core_init_channels(rtwdev);
+	if (ret)
+		return ret;
+
 	INIT_LIST_HEAD(&rtwdev->ba_list);
 	INIT_LIST_HEAD(&rtwdev->forbid_ba_list);
 	INIT_LIST_HEAD(&rtwdev->rtwvifs_list);
@@ -7684,7 +7749,7 @@ static int rtw89_core_register_hw(struct rtw89_dev *rtwdev)
 	wiphy_ext_feature_set(hw->wiphy, NL80211_EXT_FEATURE_SCAN_RANDOM_SN);
 	wiphy_ext_feature_set(hw->wiphy, NL80211_EXT_FEATURE_SET_SCAN_DWELL);
 
-	ret = rtw89_core_set_supported_band(rtwdev);
+	ret = rtw89_core_init_band_caps(rtwdev);
 	if (ret) {
 		rtw89_err(rtwdev, "failed to set supported band\n");
 		return ret;
@@ -7696,6 +7761,9 @@ static int rtw89_core_register_hw(struct rtw89_dev *rtwdev)
 		return ret;
 	}
 
+	if (!rtw89_core_get_default_channel(rtwdev))
+		return -EINVAL;
+
 	hw->wiphy->sar_capa = &rtw89_sar_capa;
 
 	ret = ieee80211_register_hw(hw);
diff --git a/drivers/net/wireless/realtek/rtw89/core.h b/drivers/net/wireless/realtek/rtw89/core.h
index 343c092c7..2d86763c3 100644
--- a/drivers/net/wireless/realtek/rtw89/core.h
+++ b/drivers/net/wireless/realtek/rtw89/core.h
@@ -7150,8 +7150,7 @@ struct rtw89_regd_learn {
 };
 
 #define RTW89_REGD_MAX_COUNTRY_NUM U8_MAX
-#define RTW89_5GHZ_UNII4_CHANNEL_NUM 3
-#define RTW89_5GHZ_UNII4_START_INDEX 25
+#define RTW89_UNII4_FIRST_CHAN 169
 
 struct rtw89_regulatory_info {
 	struct rtw89_regd_ctrl ctrl;
diff --git a/drivers/net/wireless/realtek/rtw89/regd.c b/drivers/net/wireless/realtek/rtw89/regd.c
index ba2d699f5..a87c3bc78 100644
--- a/drivers/net/wireless/realtek/rtw89/regd.c
+++ b/drivers/net/wireless/realtek/rtw89/regd.c
@@ -375,10 +375,8 @@ static void rtw89_regd_setup_unii4(struct rtw89_dev *rtwdev,
 	if (!sband)
 		return;
 
-	if (!chip->support_unii4) {
-		sband->n_channels -= RTW89_5GHZ_UNII4_CHANNEL_NUM;
+	if (!chip->support_unii4)
 		return;
-	}
 
 	if (skip_acpi_dsm)
 		return;
@@ -635,6 +633,7 @@ static void rtw89_regd_setup_6ghz(struct rtw89_dev *rtwdev, struct wiphy *wiphy)
 	}
 
 	/* automatically free data allocated by devm */
+	clear_bit(NL80211_BAND_6GHZ, rtwdev->supported_bands);
 	wiphy->bands[NL80211_BAND_6GHZ] = NULL;
 }
 
@@ -1033,8 +1032,10 @@ static void rtw89_regd_apply_policy_unii4(struct rtw89_dev *rtwdev,
 	rtw89_debug(rtwdev, RTW89_DBG_REGD, "%c%c unii-4 is blocked by policy\n",
 		    regd->alpha2[0], regd->alpha2[1]);
 
-	for (i = RTW89_5GHZ_UNII4_START_INDEX; i < sband->n_channels; i++)
-		sband->channels[i].flags |= IEEE80211_CHAN_DISABLED;
+	for (i = 0; i < sband->n_channels; i++) {
+		if (sband->channels[i].hw_value >= RTW89_UNII4_FIRST_CHAN)
+			sband->channels[i].flags |= IEEE80211_CHAN_DISABLED;
+	}
 }
 
 static bool regd_is_6ghz_blocked(struct rtw89_dev *rtwdev)
-- 
2.56.1

