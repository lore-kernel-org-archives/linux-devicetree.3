Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997526;
	b=dfwWy8tgN/+DUfZJ0cN1xKU5jpPPYMvg4g2mwwzICREUt5SgUG/WEWmo95t85t2NOLrk
	 WSsQHpho9QYMDEWrZiMtLbgMZoacHGMv9Dx2EJnlx9Zcep/D0vRtLF/rtpsNQ+YHBSzH0
	 CXBYK6Mq/5hn+LqDs/Pn+BG5mx36ZBDd6Esb74f47iaJ/HJZM59hdYMrJdC2h9/xFLag3
	 OirAOxyX3puJwuYhGtnO1oZaTRwiESIaDcADc5qoNTc1gLWHsR+wmCXGQ2O8dsbd1D4Z4
	 uOlRXOV4/3aAaHe6vOcGKiqSxy+XdLp+GoIJGr/srnyqYuMyWtsjpC/6v1I22Je9cjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WyinFRh9L1jqz6Iow/5b0Bjlu3MhhFMMHaVOrtT7rU8=;
	b=Ta9kqdg2UOX/m0s6UGCck0PwmpCVsPcXD0MPr1kcQ+Kzl+NnyroGc4Gdi6VkDcFtjsxN
	 3nLTinVA3V6XcTkul1Lav8CdA7cqZLFCbWs7ptuL1j9Hmo1S3B/0uCbXjhNxVulVcNQdj
	 6t/TEl/mGScENTjepKIQuQMwkE2n66tiIYfkKg6Ycn0kcf/kMZxgG0SrT30CeOdDXBt+a
	 O7t7EEdix3z0K7wubJPOKXCTM5HzRaB4Lr8Nex5yFQYsjsZqk7HmvUJmkAwGFcBJ2bJxS
	 RIqOR28l6FO1FkJPYFB+7GcaJSCpiG/8S9FIxTmngG4hWZHiG1HBMgpClIWJ77UZ8Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qebl01vX;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E177A606A681
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E177A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qebl01vX
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso6873555e9.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997524; x=1797602324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyinFRh9L1jqz6Iow/5b0Bjlu3MhhFMMHaVOrtT7rU8=;
        b=qebl01vXrZY9SnaeNN4Ql98StOm22n3zpkQK4UOcmna6Cahsp9Fvq+2c6TmRxR/Gpf
         6nH8HgPjtQWaD64AmX2W3YfpfvPzCVNcT46NiAV2tXEtZgLd0hUUxkZfhnTItKdaTs0J
         pbY9aWKg89dUZpA/PAIJ2KaBfipdNLbv0l8GlDtJFEFFjKoK/0fV7AVDAsEQUdwedY27
         hbZwe3uad1rxfK5lBhysOh1/1SY6+B5u6rmuLRFHMSMUxSjjYrGlqwdULAGv5svoDfhc
         n5NsKw8MCjDgW53HTNgC2RWXS3iJsxNyrPJsSuoQAZgu9wgF2mo+SqQbIbUE3ykIBnJ4
         DXgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997524; x=1797602324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WyinFRh9L1jqz6Iow/5b0Bjlu3MhhFMMHaVOrtT7rU8=;
        b=ho/4EkigFKGYPeKbVxRZvOFGRikgrtYmi0UXrTUept1VDO9Bwjb+bo3WgnCNxqnkaN
         Ng50qWdwUmTW0DbuKCJaAFUxhHoSRo6Ia+WQMTFSrMVfjbW0+Ad1Xc+rEdQSoJ35t13m
         PKWlpsmhtYP5judpv5NyszAq2VJVUb3O05FQ2uNQLqqZe9V3bbwLE5e1X8jopRolS9KV
         4djnelVxIHfz54PAP5SGcTSVKY+wcAc1XU46ElxCQ1ePkqCb6ChMtZDexobFOsSj61KV
         iIXEmTAPT4UCmnNmnFX6keFpkgglb/pVwJc4brV668c0My7kNcOLh8PnRTEbmVl8RUjv
         h5bA==
X-Forwarded-Encrypted: i=1; AL+hErGGy46xj28zlL4KXK0jcg1VjJ2Oy8HsusHIw0RvjqKWkzPIRnLwqSvVasnMGZr5GaFFMzJHogkPMzeB@vger.kernel.org
X-Gm-Message-State: APuU4Z9L8S2pqwtmj2QFsepQmcatGVpg82Zm6aICf8yM/T7TGjaEGeDk
	wCGYoUmzuZ1SpT8nUlZNua8GEPbiy9dLl0NsePIYcD8wTHQYM8t1L+e5
X-Gm-Gg: AZFdTZeqTART5TPfyTwY2Mzl3OXphiVBvuD6oNxGm6neH4YJtW4dnq7I34B12i5HN+Y
	NKGwkoLh7VBa0X0oIJytfvtj1LGenfrjoS8ta+YsnlBnQ2gHDDOeaFE7SdAb68yzUL301Ga/vPu
	A1/5390aUWaOAvebfu7/D92Vq0X6eB2NfbACQZqDaPBscXcbgDW0fw8hOyTEwqnS26w/3vQP+YG
	6kXc4lLB/5gyBUwPYsOwxd09opOTa/fUDHYd1S5bMCsVSFcfRnft4TTUGaHLOPEJC4VQpF6aN/Y
	YB+AwqHvpaWavbNuoR9ij0ejazrQHe7jhF2lCfEHWTKHrEAUTLhbR7700XyLc7uedQe0Cbh394t
	BPHvLUpZH4jlpyqp0d9W8Hd5JaRL89zMe1SVcsyI+tPceTnj1PDTNrr7o3epf3ipDDuJlB0s0D5
	fEygbkA2Our52/G44wL9FctkJOtAEmPKD2qsrWFBpnHe0kacxl2a0KEBKEh7LOpZXgeQ3AnsLsB
	WX0T97FLR0jVEsJnZMsR8s6+QX2WA8dltcGDmDme1AOb8CDZqol+Q+PMT/NR2xMzEMe/zbkHcFH
	iF0tl9r5nxds6gT86yEGvUM+IfsK995SmZBvrCKwqYMW3agCLiY=
X-Received: by 2002:a05:600c:46c6:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc27baadd5mr53452105e9.32.1796997524307;
        Fri, 11 Dec 2026 05:58:44 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:43 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 2/9] ARM: dts: sigmastar: breadbee: Correct regulator names
Date: Fri, 11 Dec 2026 14:58:30 +0100
Message-ID: <20261211135837.1216279-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The regulator names had a "@<n>" in them so the dt validation
stuff wanted a reg property. Fix the names to match what the regulator
is for and remove the "@<n>" bit.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
index 507ff2fba8372..99f5a5603dc7d 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
@@ -7,7 +7,7 @@
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-	vcc_core: fixedregulator@0 {
+	vcc_core: regulator-core {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_core";
 		regulator-min-microvolt = <1000000>;
@@ -15,7 +15,7 @@ vcc_core: fixedregulator@0 {
 		regulator-boot-on;
 	};
 
-	vcc_dram: fixedregulator@1 {
+	vcc_dram: regulator-dram {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_dram";
 		regulator-min-microvolt = <1800000>;
@@ -23,7 +23,7 @@ vcc_dram: fixedregulator@1 {
 		regulator-boot-on;
 	};
 
-	vcc_io: fixedregulator@2 {
+	vcc_io: regulator-io {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_io";
 		regulator-min-microvolt = <3300000>;
-- 
2.53.0

