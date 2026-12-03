Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302059;
	b=Vzy5tdPhwLiQ8wo4h58/qBGUCacjAMdSW4vPimNamz4eXJJBFAJO3xEp6IjPIAe7Tncq
	 E0V9B9Bt3lXM+BE3Lq0p4/qhgJHLwOt8dUtaFxvd7ZO1k1Dpeg8CXtalBPeVNneMKmV/7
	 +BTbH76wi5FinJ+cpjQtWCdyaotFIsKSVJWIsXalq5KaN+yb0B0jmvLqKxeFJkNstqKN1
	 QSmse52Ih9ZlwDqHIG6so63PfB0eCJlVHdMzbMGmoCwZxpeIPKXj0x0ql8Ta5P8mrfzM8
	 CRQgeOsnHEGXYSkC7/kZsaO75jndcXEFJZ5MWgN86iWcHpLgGk4UP62Dnb3Kolg6rvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/2hEPk/xp8A3vECKGMfs9AVF7xsrOSK+yVEQ1SOKhM=;
	b=Xd27URdJZi+MFvuuU3kR9NzwZ+bApoq/XU+rqQ+uLggn/plvo+qyhWyTMQPBXPzMGo9s
	 sDCtqF9xWOrsEYUleM3XHz5hdS/m1jKNZGYGQ2aUY/VBf7s78k6Xm7mFon1eAAICFWmiW
	 /wKeX0XMDjjcXvaQBp+vpvJ5SFOHDrGFXCYZiDH/5yw4JwadpKSa33ig1gZ1Pkc7eTArz
	 It1de1DZTIDft26D9/Pz2m6pbwHYsauhTRAhB9lQTNGpURs+/3udVDpnqMMbMmkRLgFqM
	 fUoKaDGFCVjOedI495LPBi0o0wTybZge/H8hmDgaqnF4ILA0UQp31MoFsAziYfZw+WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/mzklZO";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E6A606A336
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E6A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/mzklZO
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so10822375e9.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302058; x=1796906858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/2hEPk/xp8A3vECKGMfs9AVF7xsrOSK+yVEQ1SOKhM=;
        b=X/mzklZOhlgdup1/jA5WbzoLhxN65BiSNnIGNwiPL6tktmokKGlUgKRBvCIv2vPdZg
         LNl+H1raD0YOafFQhWRiBvsDp+yYf6+jwLlX1zcaUPs5POUbyc3kd146v+wVJt61QGom
         TfKAo8ntMbP7Bz5FlUhwgmgBmIspyyM1zskoLK5BIx2fTio6QYLgiZbO3K08HDi5NBFp
         bh3Ko/L5c9h37o0mFYG+EzHVcpUVHo0oifSfkd67KJxLBB+KM0nsgCAvNtIgrUIwKPq9
         EDZENkpsYvEH5WJRQARt8oG4zVpYgNh8RydismoZAHLQzKxGWxt3SJt4qAoi1pzERnEU
         M85Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302058; x=1796906858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/2hEPk/xp8A3vECKGMfs9AVF7xsrOSK+yVEQ1SOKhM=;
        b=yn/IHkiKWc1GOGqOTazO7Y9R0PNl/n7nCyur4KwBKbgGNk8GHvMcv0k8nBS97s/7ep
         nBLOCc9x07wPWoPaw4cBuGce/jQugtkFvECh1PwpwMr7DfNEF3kKeIltXqTbrgKaw1zY
         kcoyEATtvDBHN7ojAqWXtZnRhZM/9mXxtZty4N9iJLexoWgYCzKKt4wJSgicoKml3phh
         wGOvBNHUVumLmZViINoZsarRXLdTgiQ63ZkdSpFRi3gbPqJ/6Tw6MW8ncoDrX4xxeFEP
         /Li8sqc19oF5XgoJSsD5Ip/H2wpfe6G97/NNUUA/9CksweT+GNOjq/M8B9UklhDW9iZC
         TSmw==
X-Forwarded-Encrypted: i=1; AL+hErGdcO8RfZ1qFjlbIN/EfanptPYdMzDhDB11Yfr6J5hf//haUFjfar3M1RHHvH3f1sAqeuyAeijzPLVd@vger.kernel.org
X-Gm-Message-State: APuU4Z8HaSSXz4Pk9V7rsbyrIpsKQRKyZAlroM1gRlosVnJxPFh9um9W
	+wbvXzeKpBdSqsPw+qLiwzGa9E7uFu8oj8ObMS6VPE+CV5QU833CWiuG
X-Gm-Gg: AZFdTZe7C5IB2Y+nMF/IT8lMbcfLQ7R9hUmS2rLzP2aPi/Oq1zDEXT8R6HHOWX5M64d
	kr+JyimCeMwqWY9sgV1qIJBk9Z2mk5yGEyVigE4Pr3/5J8xHLxAvxRFw5VJ9dUAc0Vk4fcjy/rk
	ImhdvBbhAd1pI9Vnu6RGVfwN/HaQHJYdWBbpypaXr1ib0P26IhuN9He8lEj/Si+4nEzw4SKB86o
	vqJOBKUO3ev3eDsRVDrrsYD6n78glJfwEjHr+473xl2flYl2wdeC4u5pwP86+UXUpb/jNecZiPt
	lR8xe1qBSyItB/iGaFxkzX2MQlk8L3xQXq5rgQFr8MKuBLDxPXg0sMOgM/ALanlW1e2QszSbHes
	pkiWWfRRYIYmU8a0skG+/gJWkSWOVocKuViqC0IyYSMI58TI/JjvONYJDSTnrzUgHZDLyGi8pzC
	pzGUOIMvqLGpGiLCa9qqR8UoPAa1AkXp0jL+Gsigcvyqhl4LgbpnQ4t6spBO/jwvO1KX204YewN
	Pvp7SsP1TfmEIIFmz/rJz8Or6dEKvRWSrsiQL04m517FPlXWWQzh+rWj4Ztj4wfhcEVgRIkMswL
	RjvoA3xVu3nGgPb/DyyJ53//Hm92QLPDLjw=
X-Received: by 2002:a05:600c:4102:b0:4bb:b850:15ba with SMTP id 5b1f17b1804b1-4bbe19f2a26mr27520265e9.11.1796302057631;
        Thu, 03 Dec 2026 04:47:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:37 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 2/7] ASoC: nau8810: move nau8810_set_sysclk()
Date: Thu,  3 Dec 2026 13:47:28 +0100
Message-ID: <20261203124733.2101884-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The next change calls nau8810_set_pll() from nau8810_set_sysclk(). Move
nau8810_set_sysclk() below nau8810_set_pll() to avoid a forward
declaration.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index e18439c2b0e1..3ebef741f07a 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -512,20 +512,6 @@ static const struct snd_soc_dapm_route nau8810_dapm_routes[] = {
 	{"DAC", NULL, "Digital Loopback"},
 };
 
-static int nau8810_set_sysclk(struct snd_soc_dai *dai,
-				 int clk_id, unsigned int freq, int dir)
-{
-	struct snd_soc_component *component = dai->component;
-	struct nau8810 *nau8810 = snd_soc_component_get_drvdata(component);
-
-	nau8810->clk_id = clk_id;
-	nau8810->sysclk = freq;
-	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
-		freq, clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
-
-	return 0;
-}
-
 static int nau8810_calc_pll(unsigned int pll_in,
 	unsigned int fs, struct nau8810_pll *pll_param)
 {
@@ -605,6 +591,20 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	return 0;
 }
 
+static int nau8810_set_sysclk(struct snd_soc_dai *dai,
+				 int clk_id, unsigned int freq, int dir)
+{
+	struct snd_soc_component *component = dai->component;
+	struct nau8810 *nau8810 = snd_soc_component_get_drvdata(component);
+
+	nau8810->clk_id = clk_id;
+	nau8810->sysclk = freq;
+	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
+		freq, clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
+
+	return 0;
+}
+
 static int nau8810_set_dai_fmt(struct snd_soc_dai *codec_dai,
 		unsigned int fmt)
 {
-- 
2.56.0

