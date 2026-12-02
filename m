Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207675;
	b=VUL2CzvNuBE0AoLJq0aq8R3esLJbVDlQs8YzEwzgBjOaE50buNxQjweM9wQNjr8m+0MU
	 elIRfhhuGAn3sJLtY+tyyYjoNpG0n8SRcKQ+UkePknXgJyl0kxBPxuH6vFrfr0MBLDCdf
	 y+EZnPfSauv3cQOakjWusqaqJWHVeMtyhb49LpBWLZpw66fhGJIjDMrmFIL+TYw3eOsBK
	 epVwdRrBGrFL2vYpEYS+BLF724gJKwpnX1/eGJojCxcwm/b9yOfK/cXVQCfb4cF1dXZVp
	 WQ2EJgBvDeQgIOG502AjCIu+DGbwM81+cy1sL6Bgf1WKgmTUoTDRdEKeCqvkjoo3Lsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/pk8gehlkHYGNqmtL+BBoZD0BVewyLLvaM4lVQ2Rz+g=;
	b=uctjDxTHWd1DG092NUU/WBlza3zDM/im15Vd/zKog4GpVjWWpeGdWHGQTWVpTHvI+8wY
	 z8N9bArxf6MrDo+ccr/qXj0M0pxkj8n7UrEWbFbk/x3cDAC5nXvFR1oEjYpooym+R/5ii
	 rO96c/lvLKwqGr3/DP+b2rg2dL3AYtsLluglewnEX/AIDiCLCQG0PhzoB1XZsxwM97BgB
	 +UvETuCP14Pk4T+3zpoNPQD1EmCX9XSv6TypiwfzYTFdR1oAQFqlmfxv3JivBgSfkR/od
	 qf1fA3Bpx0YC+Oh9VSiuNyLWvvfSCwD/PFd2vRkKaRX/Vzs3nlWS1hpaq8FHAkNiwTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="kx/yM5uP";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7682606A33B
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7682606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kx/yM5uP
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a357b1c649so7263274f8f.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207673; x=1796812473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/pk8gehlkHYGNqmtL+BBoZD0BVewyLLvaM4lVQ2Rz+g=;
        b=kx/yM5uPMuYwU7y6+noji2gigOZBcaLMKOIAPRAlybdHx3f8aRm5NRQ4ZXme5O6+ok
         IqPetv1RYAz8LduRg6CWDDYkv/0Ci64UwGV0rs/6rsquhjLROdMt3FhxLd5Ia7QBKrXc
         3BKPw7Xr/AVhRjgPRnftiguUxbvEVShlY9lCKXLkSRH79KWN0qY+uGMWXowgUYyk8ph9
         CKJn1SxYEf+HZSm2HdLUOrpmchIVrfVHbfC5itnZnj8EN+sY3IncSDyVRJiV3hKotwDO
         i4nvNFS5ATNu90BNdojNSRaa41ozNZwdP5zjHNxSjkTKAYzhn1MaNiGpM7SXm/CLbFCE
         1G4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207673; x=1796812473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/pk8gehlkHYGNqmtL+BBoZD0BVewyLLvaM4lVQ2Rz+g=;
        b=aibJEKHPPyqYdHQOq0dL6fnvLRJEPq5CSTYIC2co2qKGryOicrlGj1HXWsvBxkmg4t
         MYBwflEd9ZaZAaI/7Gw/MBBC08eIUm0+PVokH0WZifT3diNStxRZgSwG1dKFWAlDPpf1
         VtMuKQOf0a/SK4JGZ/3UJXSHhtv5bkbiLCEMHoJVEWCtdTLVt2npAygX/28KOl+D9Ymw
         IQFsqM+07UFE2V4r0WW9BanqR4bGz+RhveZoMS5w78qXr7IekYNVxzlTiPc+lF/YifrO
         vHqMZHKU8hrtCp8SJFVqsg22B5lGeQDCcpzvsw74XwcNjq2qIsYfm5/K6BObXjRDtP2n
         Av8Q==
X-Forwarded-Encrypted: i=1; AL+hErEb7H2hCKNoGKHLgtwbT9DTezO+/JlxDfJRinQtTIAMN4M3GVhq+hwlvhCeOaj08/Z7OWCCo6VwMfhi@vger.kernel.org
X-Gm-Message-State: APuU4Z8oWKW+pkHHUyo3ZpBsjcDseS/Ortl+zsRAt1fGAKdksMwUExKK
	2gCQuD+mMQAMp7R0ZI9i2mMMPkamIJpAxfI9wbGEFxD+HdmB0GRq8zvDEixXqJwlTW4=
X-Gm-Gg: AZFdTZfrECbvbpjFxnE8Nfq5uEjoKqR73lTNwB7cw5y54tpjKx/92xkrA988j3VGXzK
	MXv8V5nKcSqdwdGI6a1mOc8tQyoeQSYJbEasadeyluRXTmQ8m+XqOwSadU05TfkfI+hi6TkjMXu
	JGSSTt+WGKocV9+WD1UW2tpU0V+Zk4OgMqESui7VhXISCwnqD+/9oR/yvO94KqobLD4sK1fPWxX
	OiHIrEXmnsx59WwVpMNsDMiBLK20KgEePJP5iKAhZUMDbpfoZm++ZSOC5m9OJ9jdooPkImLCYpZ
	blbkTecZYXYOgK0qZ5w8P5rckJd5AY3aqA/xBqJuFE42RLRBUUHGsabhndztksNFsLD4fIJK2JA
	hs6cGgx/0ZNYVjMbf2y92Tc63qlDoB7Ylq4u0Fu2M5c9q2JC9QbHofa6b/rStPb0QuPfaHDg/Rz
	pj2B5MV0IzQvgY7ojz4JyArZESwfaLmhnIvaZSBvFlPg47fUAr1bo1zo/oXVNp4j8c0t8G5rVT3
	C70a2SvrU/JOQFWn4wLsw+ri7uSNyXdOVA7Lu2tjyfdSYIbaltHPD8+apC9Lg7GLKk+kcNL+rA2
	6yIFzhflOCSmcRuHE1ap9LetrKatDGfF6pBsh40eIZo2ZDci4tN7Prdu/LnO993j++qUdU0KzlF
	hPpPCky76zxFZjrUzx5hqi/lxAnRNF2g3LrLJXyBTDDKLKDgUyLEi++BGpL+694JxQ40O8pJs4j
	qxuSA/soffXeoOi4WNYauoV42GPrkDf481otuusqt5wpWVD9e9VwirvYI/7H/q4vtEAw==
X-Received: by 2002:adf:e010:0:20b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4abb348dae1mr57635288f8f.41.1796207673006;
        Wed, 02 Dec 2026 02:34:33 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm78474793f8f.58.2026.12.02.02.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:32 -0800 (PST)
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
Subject: [PATCH wireless-next v3 01/12] wifi: cw1200: avoid removing the debugfs directory twice
Date: Wed,  2 Dec 2026 11:34:20 +0100
Message-ID: <20261202103431.3727508-2-arthur@aheymans.xyz>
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

Unregistering the wiphy removes its cw1200 debugfs directory. On SDIO
unbind, cw1200_debug_release() then tries to remove the stale dentry.
Leave directory removal to the wiphy and free the counters as before.

Fixes: fa8eeae10257 ("cw1200: Remove "ITP" debug subsystem.")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/debug.c | 19 ++++++++-----------
 drivers/net/wireless/st/cw1200/debug.h |  1 -
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/debug.c b/drivers/net/wireless/st/cw1200/debug.c
index 7dad6d3ba239..6b8b6ca35103 100644
--- a/drivers/net/wireless/st/cw1200/debug.c
+++ b/drivers/net/wireless/st/cw1200/debug.c
@@ -359,19 +359,20 @@ static const struct file_operations fops_wsm_dumps = {
 
 int cw1200_debug_init(struct cw1200_common *priv)
 {
+	struct dentry *dir;
 	int ret = -ENOMEM;
 	struct cw1200_debug_priv *d = kzalloc_obj(struct cw1200_debug_priv);
 	priv->debug = d;
 	if (!d)
 		return ret;
 
-	d->debugfs_phy = debugfs_create_dir("cw1200",
-					    priv->hw->wiphy->debugfsdir);
-	debugfs_create_file("status", 0400, d->debugfs_phy, priv,
+	/* wiphy_unregister() removes the whole subtree. */
+	dir = debugfs_create_dir("cw1200", priv->hw->wiphy->debugfsdir);
+	debugfs_create_file("status", 0400, dir, priv,
 			    &cw1200_status_fops);
-	debugfs_create_file("counters", 0400, d->debugfs_phy, priv,
+	debugfs_create_file("counters", 0400, dir, priv,
 			    &cw1200_counters_fops);
-	debugfs_create_file("wsm_dumps", 0200, d->debugfs_phy, priv,
+	debugfs_create_file("wsm_dumps", 0200, dir, priv,
 			    &fops_wsm_dumps);
 
 	return 0;
@@ -379,10 +380,6 @@ int cw1200_debug_init(struct cw1200_common *priv)
 
 void cw1200_debug_release(struct cw1200_common *priv)
 {
-	struct cw1200_debug_priv *d = priv->debug;
-	if (d) {
-		debugfs_remove_recursive(d->debugfs_phy);
-		priv->debug = NULL;
-		kfree(d);
-	}
+	kfree(priv->debug);
+	priv->debug = NULL;
 }
diff --git a/drivers/net/wireless/st/cw1200/debug.h b/drivers/net/wireless/st/cw1200/debug.h
index 80bc1567533a..339a375b4c18 100644
--- a/drivers/net/wireless/st/cw1200/debug.h
+++ b/drivers/net/wireless/st/cw1200/debug.h
@@ -10,7 +10,6 @@
 #define CW1200_DEBUG_H_INCLUDED
 
 struct cw1200_debug_priv {
-	struct dentry *debugfs_phy;
 	int tx;
 	int tx_agg;
 	int rx;
-- 
2.56.1

