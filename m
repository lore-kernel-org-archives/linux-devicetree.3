Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207678;
	b=Dwcrc/gV2QG7lQijwa0jpeks/x4y7atoBVGNAoymjEGS35M4pRI6Eb6JwrTZxLESphp4
	 xIyWK/LQswRVJR65MyCD3u5Yq3RpMUyOMUh2rAfCwAB1X9irkGnRpyGWetEDmdaylC7Er
	 I+N95IKHnd3R5UjWNxuN9Q3qb02MtXMjWNM7GcdiUiq0e2jZqq6RpuaIRdxiFHxmWoDES
	 W1u9j+oqcaP/Hn4tSaO1IlTJbkOCkB0HldB4TUmyv9VT/3iG0o2L2r6YNcVUrUJgq9QEa
	 cHldgUnpgfo3qdQpDWi98CyLJQgvVSSbA8kaZMJgFI3UE46KN40iQtMBHKgAKqauv3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1vGdXIKS/Ett+tmOvLMZ+kZE+GDOsyvc8coyXFL3Js4=;
	b=iae6umtTG53gn31l3ImYn99LvvUIoKYsORKYvjHFKjl5b2/M0rm18tzgLOcXmYdR4CrV
	 UFyYu4Gb1wYQIgj6GBp9mC6DSm57Zeh7+OoGrv7uWm3Vgm7obHjIZ2rbFdLeGPlALL+77
	 WQ7h3YGXz+vQKfqxrp/WB0V0ZMkvpjycNnMG3UtRI9TQ4nvF8ChEnHwwZm1UekqTFyBRq
	 XDnuzkFsu0JFcd1s7SAMgy8ziPUuVRW2xB+XmxbtB02ejdibHhiKpFXzMSI5XfaFL5s7s
	 0URS5J0ZY/Za1dWKrHvRPyvwblKwzkSmZOji/iQNhYQz8HLfsWL4IL4Z+0VrUVftlbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S2Sp5IU7;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971F260A261B
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 971F260A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S2Sp5IU7
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso157521155e9.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207676; x=1796812476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vGdXIKS/Ett+tmOvLMZ+kZE+GDOsyvc8coyXFL3Js4=;
        b=S2Sp5IU7Sg4by1m0ok714ON2u6ZZnRIkN8EvtgmdzeKa7RK7K3Cj5hukvsnM6H4gQA
         AAYYyUHcTKmvKMpTyAo99N6qHrequlQxxoFIsXX173sA70euDO78fntd9gYPjkXG50Gl
         XKF2xv/cYXNUOJ/icPMUB5VUyZH9i3shgJdDJFdfAj/74CazuCJ28wxNi+4bAZG95//N
         HGFZAP8qLUwvll02ySl2j81cIYfQvXDrQ7SL8ymJ9QjcnVuksTdeFe0IAODZ/mYtbUQq
         Ocrsodm1bLERztkj6fLTckmFH/PoF8STpCRZDa/I5v+yTuAUj0c8ADU+p+z19HwJHxuz
         35uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207676; x=1796812476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vGdXIKS/Ett+tmOvLMZ+kZE+GDOsyvc8coyXFL3Js4=;
        b=IL2qxSTtYbtv9Rl2H2LihFkdETQq5oQtN4nWKrNjmYeuqAP4S+1+eThXu6nmT84wSO
         hvHfJZMQVkmODVxWrEuhPn527mL+ECM4PzKDchZJ+Rwj4FncRkC7PtWuhzTzmMp+zbk6
         mL2tLf6yZwjWzKX2DfW5Rv8f8IYwxeHcPJcA5neHAb/1g1fhTSrv4fD7Av2gqqU4568w
         PoK253Ow/eGXTkrF7N+IMg0dV6fUZhT7ZIhR25qAlhHL8Hcessxu07KNQUQE6LWHCzqM
         E6JIYXxGxxl1Ec5DcWSh8fR1/zJ6KY68IlQyY6RgnTGhCWxzIJSdOshc5is7R5nabHq9
         jyJg==
X-Forwarded-Encrypted: i=1; AL+hErGZvybTq3wParHBL3LUyiTp+fh6rbDdQPKgRysGXphr4KEEdWRlfnMSzy0wPYXW8YsESyzuXzvp8zzk@vger.kernel.org
X-Gm-Message-State: APuU4Z8TPhd4aT9NKLMfwF/tsZmrmGY1+fOMfr4ned9ox8oC0Hoo5OAt
	izxEUHY3NCRP1WsZitQDo4vmdid6txhTuWzGhcBLIJreWoRxRVt1JCiQJ2Jn0H4rhqg=
X-Gm-Gg: AZFdTZcHwRqEIpVrtiIH8L5MDQTFvFoLT497tfbPS5uzreM/OnLMVPO3SOBpcn+pXyN
	K6LCBYXPbgiwn99m6+MaqYJy73JGa5+fFL+K2R1VYgTM/g6Fu9Wnk5tmJNlxL2okNAf3fKLJ2KZ
	ZR3qGeTZjQp3CfPY50dzY5sthUUVrHCQHsZVpr14D44SjxzcNNw2yLHu9NRF+hjfiaGQn5fO0di
	v2uUJf3e3MTzYskX4CiaznIlBqvrs4Yd/iuRdEFtH0oWWybnuAVhKK6YeRe4CbYACg8k0R1b+Ll
	Elb1MvsfTDRd4pBqkXFolUlR/cUx/bvdSLlRxXEvagVsM+9GfGXRpSqkrKucJSTyAxPkbx+h5kW
	ulF75idNUHnbhsZfslX4SgBnSHA8VHnkpuy4soAZdgKp1dE/5YhhPIvI4/UtwiD2ucLcSR+Lci4
	WJ+z09m6JKFP3qb3VgdiJvi6SuckGahr+tzu/5BbRR07Q4vwbBkpvXHZ4gjY9rh4SGuazMkrtfm
	EDuiRh3STc4zZesrDhk0Ia5W4eJTU70X7nLDak+NctDlUeORB6k4YbZhzPVHDd6n9OzqVrvyFeH
	/Ffdsa0204XKWYYUli/S0W3WHFM7fdovuuH+hi4ebEqZ8CShywyxfhq8ju4DbCY7EoHN16bJZUo
	hzy3H/B7XQ+lDXzUoAKGJILWcy+Pgo6KyiIZVZs3z55yLm+YwZKM0Tf13phUT5qyMFQmunAOtFq
	qutoj7eT3g8mFrmPqotZBXPTeyuz8b9Ip6EL+0YhwrL4JGB4DkllwqVnfRm0oYdG8vLg==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr827718205e9.35.1796207675871;
        Wed, 02 Dec 2026 02:34:35 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a12acsm1098961005e9.8.2026.12.02.02.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:35 -0800 (PST)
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
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 05/12] wifi: cw1200: unregister from mac80211 before freeing the interrupt
Date: Wed,  2 Dec 2026 11:34:24 +0100
Message-ID: <20261202103431.3727508-6-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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
2.56.1

