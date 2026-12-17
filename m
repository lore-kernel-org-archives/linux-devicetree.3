Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529656;
	b=yiB1WxzFVwLxw4zILzcf0KA4SJqNdoZTFzob7sl3rJ4fJ7DXAomgdw0csbn6HbqMoiWO
	 RPy3Wjscjh6WJageCP7in4sjSvMYZMJvNG6FJvFFV13x8o9EOVPopTrgvWDaM1I5SVRHt
	 X5An+3aTg/sjKaLCj+7qiXh+2I2vrJMD5Byd7mS+tyPOogDIWm60nsXyARM0+7eSO6v2f
	 YRiEcpDS7RFSCGot7CJOLJjVkjUxsnQgQxgbAr04zukKd8F+L0OIrGX49SLMlEZER/7E3
	 XxJsHxTa/abzXzq03XtHrax8+Vkm/Dh8zKuU+b7e1TU6RDAyqh0kgQS/G+zdyJy2jSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529656;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ixO0PgBDu05ycKIOTu6nDZaf3sLpCYglWDvYf2NkJg=;
	b=E8jGgpICtGtXNx8oa2cImVsfBnDIPZpbzZJ3XamVXPkQxGlhRTCSE4rSnGkIqGRSFotq
	 JKVk2I1NU8/HPlqRKnGl1S9SJHSHKrP4dLx5y8dsNm5JbBYGdPKxJR2xDJXQXoGYqAXk3
	 bsmWiM6ILt3PQPGj/NlOHLvvH/+jy2lNSxDkdTcwNuP0+d5NjUqGUII25W9TGNBjYyu5K
	 L9cTA7Z5IhpQcxOh3im27TXjP0K9gFVooDcnome/qqtzZkVR/wnXD3NFVNe842/OEi8mg
	 SyxykOfO3ZGgxt9hUCL2MVL6/3OdCYQYmR+XBS0rMXcJjMSHwhAetp/63UmEjGA2Hkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOeKXIxB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F98C606A689;
	Thu, 17 Dec 2026 17:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOeKXIxB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797529656;
	b=inf+c0jX6WFGLtFDBlazbsypayl8e8YBZXvElad0K6jlHp6C3P2trOydfcW4z81DN13f
	 G707Vy147AN9csj4kZRqR9Y14FctuidHDHmOeFizPGZD+DbQm91A0rxPz3WpmuJqQ0j17
	 b77rDSrKuQhP4n7PSfpHzQr6LvOYCQffPiIXa4L52EbmiW3kVjUlxbVIHgWyGF+O2QnpZ
	 OuZVNWQJPSWghKNIGvEIN0JG22A3P6J+mbbGMelEzMYUSyCi5S8VP5ZPzz0+D3lCEuihf
	 uiEX+WpfZ29fD83L5tkmezdwkFjvonL9s7GFJElXFsJGDa8Xrd5oSmRsDjMJJlcFdLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529656;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ixO0PgBDu05ycKIOTu6nDZaf3sLpCYglWDvYf2NkJg=;
	b=grvcPa+638aM4L9L84dJXXkZriZ25lv5+3ca9bgq0mEBxz4t6oiPpRwBne9bq3PnMPsj
	 f+c5W/B5rWKAN3ldIzATyXSuYzl3fiuTg0eNotsBL5WEEA+vQYY22QVfbHLEk+Awb5njY
	 XyQgeazn0s2WEJ3ZJAH+5OgZhgLOjNrO5nLnKRWeI85a5I9r64NBeQEVgXjRw20+JCLxq
	 GRMPvPGXTgFJaZADpsQmh8k/NZNGINVflhn8BrXLTFuuN5QCNAlI+UwWyAlNUEm92Et3O
	 KX72dqhHerIYmTm9MLWQdjuL10s+bT+dx5CTBK2kb0+5LwVomyxw0Ix9Tw5k0DvQO7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CCDC41F000DA;
	Thu, 17 Dec 2026 17:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529656;
	bh=9ixO0PgBDu05ycKIOTu6nDZaf3sLpCYglWDvYf2NkJg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eOeKXIxBy3DhQ+fq5RyDwPRy8OLkVAiJk+bYv0CaDKH3emS6VgGotk95q5KBGFrbk
	 8Kh4vC7jSNI/22rRVRWjO0vTscv2uN6Ue+EUiRTElUspMF+Z9gL0I1hWaSm7her8lo
	 JDtInkIOZijmA8IeJBCACEy7ILIMJ6Aaa/4C8L1L4iyt7mXIzK5pRwmrP9N2qvsKbt
	 ml1QwMdgTwrjBRa+8liJM3+SVVHlnPXcywGX1TNL9wbojmd4StFGn2wu1Fl4eNOf8Z
	 1oC2Pqa4KI3q0eGJ5BBcmUyvCZ80BMXQoFv09BjHy7h5R47rQOS0NxWYCBcnTMw/nz
	 TQ0syimEXLlkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C84B4119A;
	Thu, 17 Dec 2026 17:47:35 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 11:47:36 -0600
Subject: [PATCH RFC ath-next v2 3/3] wifi: ath12k: do not register a band
 without a usable channel
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-ath12k-of-freq-limit-v2-3-8aedc1cd6c90@gmail.com>
References: <20261217-b4-ath12k-of-freq-limit-v2-0-8aedc1cd6c90@gmail.com>
In-Reply-To: <20261217-b4-ath12k-of-freq-limit-v2-0-8aedc1cd6c90@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 devicetree@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797529653; l=4278;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=3nPCj8lk6bEdYXBXfU32ObcJLLq3Rxh4iL0ONvY6RG0=;
 b=6i4IF/1AH7d65L/sGYddjuIzVt3LSr9j3vNNPXh1HzhohgBxnGkVl2ZLDU1GivBXKsnCGUW7+
 A1oobdt1JR5BE4556hrhZJ+IyvrJK12jeIDd2NwRodj4fBCJmg2ilRs
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

A band can have every channel disabled when the wiphy is registered:
with the previous patch, when the ieee80211-freq-limit of the device
excludes the band. Channels that are disabled at registration keep
IEEE80211_CHAN_DISABLED in orig_flags, so no regulatory update brings
them back, but the band is still announced, and user space works with
it. On an IPQ5332 access point, OpenWrt's first-boot setup takes the
highest band a radio lists, and it configured the card that the DT
limits to 2.4 GHz for 6 GHz.

Leave such a band out of the wiphy, as mt76 does in
mt76_check_sband(). The channel array stays in ar->mac.sbands, which
is where it is freed from. The readers of wiphy->bands[] in ath12k
either check for NULL (the survey dump, freq_to_idx(), the scan
channel list, the RX status paths) or take the band from the channel
of a vif, which cannot be in a band that is not registered.

A wiphy needs a band, though. A device whose firmware has no MLO
registers a wiphy per pdev, and the property can leave one pdev no
channel at all, as a dual-MAC QCN9274 limited to 5 GHz does with its
6 GHz pdev. wiphy_register() refuses a wiphy without a band, and
ath12k_mac_register() then unregisters the other wiphys of the group.
So when no band of a wiphy has a usable channel, keep its bands and
warn. The radio registers and does nothing, as such a radio does on
the drivers that call wiphy_read_of_freq_limits().

This is done before the driver decides on SINGLE_SCAN_ON_ALL_BANDS, so
a single radio whose firmware announces three bands and whose DT
leaves it one no longer sets that flag.

Tested on that access point with the previous patch. Its dual-MAC
card, limited to <5170000 5835000>, registers one wiphy with band 2
only, and its 6 GHz radio reports no frequency range. With MLO turned
off by a module parameter added for the test only, the card registers
two wiphys: the 6 GHz one keeps its band with every channel disabled,
and the driver warns once. With v1 of this patch, wiphy_register()
warned and returned -EINVAL there, and both wiphys of the card were
gone. The card limited to 2.4 GHz lists band 1 only.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 36 +++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 0f187d586fae3..9a7d470bbf3d5 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -15183,6 +15183,40 @@ static int ath12k_mac_setup_register(struct ath12k *ar,
 	return 0;
 }
 
+/* A band can be left without a usable channel, as when the device's
+ * ieee80211-freq-limit excludes it. Channels that are disabled at
+ * registration stay disabled, so do not register such a band. A wiphy
+ * needs a band, though: when the limit leaves no band of the wiphy a
+ * channel, as it can for one pdev of a device that registers a wiphy per
+ * pdev, keep them, so that this wiphy and the others of the group still
+ * register.
+ */
+static void ath12k_mac_drop_unusable_bands(struct ath12k_hw *ah)
+{
+	struct wiphy *wiphy = ah->hw->wiphy;
+	enum nl80211_band band;
+	bool usable = false;
+
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		if (wiphy->bands[band] &&
+		    ath12k_mac_band_usable(wiphy->bands[band]))
+			usable = true;
+	}
+
+	if (!usable) {
+		ath12k_warn(ath12k_ah_to_ar(ah, 0)->ab,
+			    "no band of %s has a usable channel\n",
+			    wiphy_name(wiphy));
+		return;
+	}
+
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		if (wiphy->bands[band] &&
+		    !ath12k_mac_band_usable(wiphy->bands[band]))
+			wiphy->bands[band] = NULL;
+	}
+}
+
 static int ath12k_mac_hw_register(struct ath12k_hw *ah)
 {
 	struct ieee80211_hw *hw = ah->hw;
@@ -15257,6 +15291,8 @@ static int ath12k_mac_hw_register(struct ath12k_hw *ah)
 		mbssid_max_interfaces += TARGET_NUM_VDEVS(ar->ab);
 	}
 
+	ath12k_mac_drop_unusable_bands(ah);
+
 	wiphy->available_antennas_rx = antennas_rx;
 	wiphy->available_antennas_tx = antennas_tx;
 

-- 
2.43.0


