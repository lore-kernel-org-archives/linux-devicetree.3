Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114392;
	b=VoaTr8haiP7FR7HWMJNcbFaGDMF9IZZNxC8TOfT34yaSCYn8E7z7DXJa+ZMK2wxGNev7
	 yeEn0tDbEVcZv2TjYfhWtAFDO/SF3pRBiq7gGDpW/GO/EtfWw3+sKEtNV6e+iJ9TSb5nD
	 Q+LDdjKll8m4IN4emVQecn480dpr3EZ3qfah4yhR0Zg/ExyKH2PsqWL2hxQKiIavurbFy
	 S69vbGlsUMP2A8G2CjMEI+ZWl8pfUYmsu/vZe/AtkF2cTtnUIHh6kwXSvvrY4iciCzBQP
	 nASQlj1RpEIM2Dh3di58huDiYBDabBd7AWbKCp3G4aoSurhvKTZd3QEoP8p0Ri4zTEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zXVo5ahKgSjpthxpyYW3ngJ2ERgnz4KCLj92kyU7JJQ=;
	b=NyrhvnzRAGwhOKXTjf3sbfBviaFv+Be1nZTX2vK1mzB/R/ZOJuKdBquq4PD1aKZ//fZN
	 W7GZTZzxftDPT7kTajfBAhi+mh80kZHJxqNrKyYiWYHJyhICWBCG8M7SsrPYjVv7xz3Nr
	 eO8HSZdU5Xv5cD/Zrj+08y+CNzE7R15wSSEQJ9oO2KMAV/2hjp4IRQHq+NEdmVcxa1EyI
	 KTrtAAbm4JbOOLUDKu0BamgxgghzkmGjPay0Y9eH0nJRlS9mtag0X9VEpwih2lnPq/Xah
	 vgTeRcp5BaHiaUiR2mVyU9H3VpVHDyyL78nxKduL/wDZ8JFFFgoJGhUpeEw6Oy8KXtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gIUDKXnr;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AC2606A32E
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2AC2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gIUDKXnr
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a9be758734so7254553f8f.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114390; x=1796719190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zXVo5ahKgSjpthxpyYW3ngJ2ERgnz4KCLj92kyU7JJQ=;
        b=gIUDKXnrg7E1s/fW/zBdxTe2KV9ibLx5uG2ogN860w3J0YgkiMM6lfl6zF0Qn8dsx8
         FKouvOYci3ckMJtfa6m/1Sazr4JWNPO1534ZZakjz6YFdOrK4GBHjNAVRhR1s/rCSTU/
         UFobTxQTprsOpD8xlCzqBhuxblbpx/SydU/uqhmvh0cpee04ndxuwjbEK5Ro18q31Nlc
         Xfh/zFa0+Yyh7LZM/KQhuMT7X9AvgQQj1WmDjzmq9j9KChLr7pc9Ysz+wmdTaW4IjEvV
         JYFcoE1GDS1kBLRsvBBFRadh/ZhwJXVN5F8GtnLc2dp72t1z55ylbfV5NKz+VSz3vhIV
         pYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114390; x=1796719190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zXVo5ahKgSjpthxpyYW3ngJ2ERgnz4KCLj92kyU7JJQ=;
        b=h52RyFGd4ozkZee8PeoW2fKDjOTteHQAsFmk5tDQPk3wX/Qaxw8yh45xM54xjv0fYj
         C38ieF/pc0PZBRGQ20aCbsmLdqUK3Ku0tsYqFl3Q6oRmxoBH1qj18QOhwDLN6b/UwBld
         dS8huKVawDPqSPVRpqhg0HMXLG5qC7Y0e76cdNtF4vaDWPpZa2c4rUurtVvCLQCJ/YS2
         nGVWtdJFptlg/F6HOfnt9/EbBcrAy2V+esxKdetMfgWCJVz/M/Po+geyan3IrixLKaPQ
         aU94F+klKuu7xKzvrgL1iSZFSvDyl675nMxycQH/cQtNfMkQ/6wvp4g6IX2M2OsJZYd6
         fgaw==
X-Forwarded-Encrypted: i=1; AL+hErHN/M5wGIefwzkJNgj04xJMeApeZCMi7BWpS8yaArN6rJcNLhCAIPLIYxkr5Pmh4XDV96/+podPqV4a@vger.kernel.org
X-Gm-Message-State: APuU4Z+0Uswtd0YHVnrI+2X4pwpuUPFUsGCZJFVxQTwsJNKUqFPOXGMZ
	iI7STkssO0UX7kDjQc+3zWEN0EknfrMxronClp2eXk2xtPUygstxEwiKD/0J4yvRhfy5LwnjLYP
	08HGNzhY=
X-Gm-Gg: AZFdTZdXHWQZLyxSzekacU26aoxno1EjGVM9Q0iSWMK25fV3/phUwAkJf4eVR4gAJ2s
	ffFAt+kIwWldbjrtKApqEth5qF0M9M703tykKj/5hKICC955rWr7/kAP/UA6EFjyf/cG0s+wqIw
	m7mUbNMtwplx7kMXDzywUlluB6lV7iOgVdbp6PChgiYkNMwcZVWM9G6AgalUH5FsvMsRjozOYv/
	oO185yOEJp9/lV7jCuVCQ5uvDdq6dLhGWqnGxAN6xiuWXv/mdejv+H/Jvrx5ffv7dEZho7QASz+
	cILBLLB07uBj0LlRkcztRKST3VhBTac2vvZKm9vKJjlMYZDr1BOyafOiketN3Ui0yXErddMOclO
	USZe33lB2p9dg992+CEC5CVasN6szlMdrDaqFCD+VXUm/JFTyBxwucouYM1GEgbepIvekPUWZpq
	H750+ctMdUz6d6XX/QtGG45ece1lYdCsWlA5wrG02IDC8D909fDQKLfRdZEIFAO9BGxfWsgMexk
	PsteYt+R4c0F5nq6RE5Admu8s/hlDFU0LZwsiETMOklmIoHmc3F8uH4lqcYmbCJ4NUnHvCBakan
	VsCMjFPxHeFjOrMILiSWie5WR51d5JvzQZdYsmsuzYt+cepBceuxEPaRQgfxinRiM0DeUb7f/mb
	Oj/93UY8RgzsMhQBYKwvhFSyd/RKn7DUsrZyZkvR6op3m6Ns+FEeFs3CQ6EEOKI9bCvKmYQLR8O
	PTBITGGgee265PRxgITv+FPhXtkeNM0WBzksTFgOZXWhOQRP9JQ80fKfP+sBipDM3CeQ==
X-Received: by 2002:a05:6000:2382:b0:4c6:5d10:b9f0 with SMTP id ffacd0b85a97d-4c8dd42313amr5059218f8f.14.1796114390130;
        Tue, 01 Dec 2026 00:39:50 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm68859767f8f.1.2026.12.01.00.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:49 -0800 (PST)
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
Subject: [PATCH wireless-next v2 01/12] wifi: cw1200: avoid removing the debugfs directory twice
Date: Tue,  1 Dec 2026 09:39:37 +0100
Message-ID: <20261201083948.2283803-2-arthur@aheymans.xyz>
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
2.56.0

