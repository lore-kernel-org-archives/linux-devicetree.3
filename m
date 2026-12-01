Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114395;
	b=yAC26k2cNPn7tDEmIpLNliQ7foGOaSR5GDk6JmMTMcyelX+ZsRadRztfJ8o4yyyMD6f6
	 1M7raRxveBlJ+vH5/h/SQ0ar/Eg+aBM1IL0WvmW2ALMQx1FKTg9ssvvs6MGLQMki2Q+I1
	 22xmHg7sGc9cz9jEPHfuLrSvBFlfV34NXUhdX+fUQBFX8Aj0C6R/l1ZJF83ui38niUOMA
	 bK5Eq1ucJ+NJT5tBbsAIj/C79odv/UpeexuQ7XDjwIrkfYuc8aNDpos6qqvT14DSkvLoJ
	 GXpvMnz6YOdKMFEqfoM56x2+6u9EG9K74mYiP7ZWybMdk0FXll8hzbKuE34xAIjV/nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ipQwjq+wR7hgW0I4uNgrgdKIqdWol++ZqUMQ3IHdSqw=;
	b=yq+lPoizVKi/lRjwKbY80qy8/en2hnQT/b+UrphmFQKiPinxtzl1DCFZy4PlwkNTCEVL
	 NqrwRmtWRaAjpp5okhP4TTP3Hu9uZFgE5AmqIoplBIZuEhToKmhCkfANejWwUuNlfwe6/
	 aKgcz1GyFYR+6nQCuQdoyEATeH2tAapCrpcZ1PBIkydWrctp+VruCp7WO/507GFYcjIk8
	 TvMQcuq35WgzcWKSnTSRow6BL0R8G41zbh8OCzGO2hyjjnzhQjDFTXHtvy7LutVy8v9CD
	 mFs7WGtKk2QlsunRY7zwgVmw6LC30q0WXff4IptbZiupw8C0DSs7WJa7eMCdlohtZeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RUdFdzcq;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B21A606A6BE
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B21A606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RUdFdzcq
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so616385f8f.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114394; x=1796719194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ipQwjq+wR7hgW0I4uNgrgdKIqdWol++ZqUMQ3IHdSqw=;
        b=RUdFdzcqSnQ/3ggi8Jnb9cC+baI0kt4EJD+Av6/zMo6//6GsEDPUQjJHdYnCBDTDdX
         wm3vU2b35vp5x5UWvD2lbIinG+bnWM9JiXZ22LHhneMXXCj6J07wzABZcIdXTqdoPMEW
         ezgkMeZCtO5DSFld5Oe7TrV2sLhG0x4Mz13AfVPjUR97l1MAjk9EERsJ56N8E0xzPIfx
         NGgFsMXTmy/hxcK8EEt1qttg3sEimlbUbUHjPMSAWlGMuNduHthiqtSIywF50TZdkIPa
         YQVpxsX4KpOZ0ZHLUtbhKn6UlNMzcrIdy6bEMTFafOuaVOTXlxhbJxQI6Ty9N+zBOIc+
         SZKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114394; x=1796719194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ipQwjq+wR7hgW0I4uNgrgdKIqdWol++ZqUMQ3IHdSqw=;
        b=gDiv2w0DhmGxUx1BSWudhKEuzYYFyFCPMfqQLaq0pvZj8etUBr9lFj+2umTcR06AI0
         a+H1ogM5bAQ9ShbKjvA5TMWyazLu+DwaCIUl4zxNPSUJ0DEgXPUuxXdTxqYhDprgBW7H
         1K8o8mpyORE0e0hFFG0iXRoYMLoY1p1uly0Dx2pOJmuHGivsbkF5cgu/qmbm1T4V/Eys
         biyT77x07D1fcbgz3mDKyk/uuhifseX2cbxLRyceLED/VaXRs7TLOIEX1iYTCU7JxuiI
         AyoYqHQO1ouAU/MlFxB4/0sGujIG85B72ff96fHOJR3eTVKpkPNVRJa7auxk8q1CA2w1
         V8qA==
X-Forwarded-Encrypted: i=1; AL+hErFkSyAYs0pEAl6jbVguDzxvu5BwuCCKAhXrQ7PCz03MWr++WRmrkAZ+AeiLsMO8TV/I5zS/soblOMAb@vger.kernel.org
X-Gm-Message-State: APuU4Z/nbegjQZ883am/yYnxi3dPm/UfJWk3Z/gC9lLdvAq07BppXhKD
	mCiF7OI//cRCb9IC4qbEE5Od/8pJs212lzc9c6yP9ozlXC1zMMGhveceGZOpTridW7s=
X-Gm-Gg: AZFdTZcu6+cSZVEFKmQAB42YY6RHL8WS8olAR/TIToHxmyxxClU3IXSLAYPVX9OUaot
	r/wfoxkOC8lEFRugIf0fyBwVcskKIs0AD7V5KbMGNCOCIwB/OpEdGJCyjbOEcWk7g8JYkhfGyHi
	JKA2lrtfjGX1uswCTj8qsqHBIuYyLGyUE2YnPlJp06U2y+3bI/In8hKE7MlOcIIcAVcTnXE4ZpJ
	0Xs373RdtF5qtru+Fjz5MvYBTYtEzZkVT2X68583oaQi+/kO/RfZLWLC6Ax2qlKwqrKIHN+1eY0
	m1/l0fLya38hZBgowYSbwrxqj5xs1eKQdBCb8+z7/JBlZpgXtpBcxwC3SoGgVXOl7HK3P7K1ku3
	UOlDLLPXIBYbctcDH17IOEecAZvRlvWTd0sp9WH5Dgq+ggTMNYnGyPtmjuLC9rMpTvMo7XPsIqO
	g4PfYvk4V+pgrwG0ZsT3zFY7v2KpkgB7r70CvPhWsyO+uEAHCkws4oZPKkSRrFXOEyQQRy/1WTt
	sibVZwE0PanCvzinjuMJTXm1i5bcLV4sFxUMjms8ijY8MiV/FcJqnz+q7jCiDRfYM/wG/24hzxu
	Kw0xUDhGSeGC5ApFeGse7/+ubkJPFFmmndpS5lfH+D54rScWQrWEUAHyLChIg8Unm5eGbpkjcF8
	k2fp+ugiD8X2hWsdhYveInczOghUJynfjaAwTqGzTifk0AHPpihTYozmEgTfWactoJrEN9ajabM
	T54FV+nghdcrWG/jbSzgvub9HwqCWta20TsP1PDUxNOxqWNw/DDhWt/KBbjX1hPwuXmQ==
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr661249935e9.9.1796114393600;
        Tue, 01 Dec 2026 00:39:53 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbcf2c9e64sm11565745e9.3.2026.12.01.00.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:53 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 05/12] wifi: cw1200: unregister from mac80211 before freeing the interrupt
Date: Tue,  1 Dec 2026 09:39:41 +0100
Message-ID: <20261201083948.2283803-6-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

Removing the device unregisters the hardware from mac80211 only after the
bus driver has freed the interrupt and cw1200_core_release() has disabled
the device interrupts. Unregistering removes the interfaces, which sends
WSM commands such as RESET and CONFIGURATION, and their confirmations
then never arrive. Each unbind of an associated device waits for the
command timeout and ends with:

  CMD req (0x0009) stuck in firmware, killing BH
  [BH] Fatal error, exiting.

Add cw1200_core_unregister() and call it from the SDIO and SPI remove
paths while the interrupt still works. The interrupt is still freed
before cw1200_core_release() frees the device, as the handler uses it.

Tested on an Orange Pi Zero (XR819 over SDIO) with both the SDIO and a
GPIO interrupt: repeated unbind and bind while associated no longer
logs the error. The SPI change is build-tested only.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200.h      |  1 +
 drivers/net/wireless/st/cw1200/cw1200_sdio.c |  2 ++
 drivers/net/wireless/st/cw1200/cw1200_spi.c  |  2 ++
 drivers/net/wireless/st/cw1200/main.c        | 13 +++++++++++--
 4 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200.h b/drivers/net/wireless/st/cw1200/cw1200.h
index 48f808cdc1cb..6dc85ef6e0fa 100644
--- a/drivers/net/wireless/st/cw1200/cw1200.h
+++ b/drivers/net/wireless/st/cw1200/cw1200.h
@@ -293,6 +293,7 @@ int cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
 		      struct cw1200_common **pself,
 		      int ref_clk, const u8 *macaddr,
 		      const char *sdd_path, bool have_5ghz);
+void cw1200_core_unregister(struct cw1200_common *self);
 void cw1200_core_release(struct cw1200_common *self);
 
 #define FWLOAD_BLOCK_SIZE (1024)
diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index dda201e69735..4f4bd668ebd2 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -359,6 +359,8 @@ static void cw1200_sdio_disconnect(struct sdio_func *func)
 	struct hwbus_priv *self = sdio_get_drvdata(func);
 
 	if (self) {
+		if (self->core)
+			cw1200_core_unregister(self->core);
 		cw1200_sdio_irq_unsubscribe(self);
 		if (self->core) {
 			cw1200_core_release(self->core);
diff --git a/drivers/net/wireless/st/cw1200/cw1200_spi.c b/drivers/net/wireless/st/cw1200/cw1200_spi.c
index f71e71e06359..c08d1ce5605d 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_spi.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_spi.c
@@ -437,6 +437,8 @@ static void cw1200_spi_disconnect(struct spi_device *func)
 	struct hwbus_priv *self = spi_get_drvdata(func);
 
 	if (self) {
+		if (self->core)
+			cw1200_core_unregister(self->core);
 		cw1200_spi_irq_unsubscribe(self);
 		if (self->core) {
 			cw1200_core_release(self->core);
diff --git a/drivers/net/wireless/st/cw1200/main.c b/drivers/net/wireless/st/cw1200/main.c
index 5d569eeb353f..ee9fcecb0100 100644
--- a/drivers/net/wireless/st/cw1200/main.c
+++ b/drivers/net/wireless/st/cw1200/main.c
@@ -456,8 +456,6 @@ static void cw1200_unregister_common(struct ieee80211_hw *dev)
 	struct cw1200_common *priv = dev->priv;
 	int i;
 
-	ieee80211_unregister_hw(dev);
-
 	timer_delete_sync(&priv->mcast_timeout);
 	cw1200_unregister_bh(priv);
 
@@ -594,6 +592,17 @@ int cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
 }
 EXPORT_SYMBOL_GPL(cw1200_core_probe);
 
+/*
+ * Removing the interfaces sends WSM commands, which need the device
+ * interrupt for their confirmations, so the bus driver calls this before
+ * it frees its interrupt and calls cw1200_core_release().
+ */
+void cw1200_core_unregister(struct cw1200_common *self)
+{
+	ieee80211_unregister_hw(self->hw);
+}
+EXPORT_SYMBOL_GPL(cw1200_core_unregister);
+
 void cw1200_core_release(struct cw1200_common *self)
 {
 	/* Disable device interrupts */
-- 
2.56.0

