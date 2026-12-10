Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909002;
	b=U2j6mlQhhfJr+V8Kz2gaU0erW25m4y8FiKc8IHXmq2BbT5QxWsJcQ0MdOpsKnlt/BOwP
	 t123VfGnHCXBJlqpzNM9lya3ZuNWj9z/R3S7UZO2E8OoncSaYm4SWVfUc1OgdYA1hCSFL
	 TQ7vnoei1C5w13EtO+gPXVLWVE+guGRYTuEcutkSGBlhxOVrH5ogXgWOpY4P+ilBaF5XT
	 zGBXLkPLz4QYeg6pypKpYc7/jf0JwiNyRim2i/tn070I2pR/811nL+hzFb4402Pk5+EvC
	 4DWBAGbnIZnHmdZVPTKE6KEn7iF9O1+okcqiYQpYHJKV6XK65IHkz+SxTpmYeAlw5zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BedPE2baU/5zpGI6+ww0LnajF8WsivmJ9QCLlpuFWQQ=;
	b=rJKxTPhUkSjZIuIttMVL9fRFegKAvNwF6nSpo6D8ZlQo+Fu/IZemk1KL/aTx3UlstZx3
	 +bk6IB64qR0bxESVD5tuTeYNm60/CTr0fp8WlxnuVaMXJyIVh23FGys4S28v+lcY2CvYE
	 Y22NqALphclgf5d9JrW5U5MStStHvI+x9shzZrBbbGjsyPBup3qG7oQSUORuTyXdeuKct
	 jhC15goNqeRgmCm06EdBxnZrEZgc3KWsV5YUMRScHXX+Sa7xzJGcA/YWiR/wTPLxw5miu
	 O/W5U+YYR2HhcZs1M+eySDEB9mjmEY4q1yX1sSoQTbtAxydC8PRcqn5ApQBfpJvTH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4sr92Tu;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC1D606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC1D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4sr92Tu
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so8900955e9.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909000; x=1797513800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BedPE2baU/5zpGI6+ww0LnajF8WsivmJ9QCLlpuFWQQ=;
        b=G4sr92TuX6ddBejncQBbN9/xPbDMIYNOKnD+IozHessFPlsKWZpQE+IYgkzaIY2MR6
         WIkZDYGl7k+I8VNpqk25+CjNOhr9TsACzAk5X4gJWfPfICSUBY4HGaMjypx1PyW88/eX
         mPFIN49EGC9DkF3T0Q4VBBHIrOTXNerttNHSSP7N4kzLQFLsdbrZYyQu4LMcVs7K6QIh
         53Joh/8oDz1nmGNst2p5HMH+fLC88otRUHZ+9krV3w9IpDX376PYHAekVu/iLDO6ra2T
         sB4FSsPmdswjgzi0KOiz0MzsQAlzwhX+Tvcl2u1E6ADMU/z02DIbgTlyuZAsspgmwbAg
         R+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909000; x=1797513800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BedPE2baU/5zpGI6+ww0LnajF8WsivmJ9QCLlpuFWQQ=;
        b=zUucF/0OuLA5JyM9JYNdeSq/JFqlxzTvARp1uJy329SBjVJKNCjHZlnaAAxbG3JRtS
         FLa8IU0VV/apiEYORePTagio5VYD3HJ3LxgB3h1KnFDoDKLiiwYhcrHLo10/u7mroKZQ
         ISALdutYJZlDx/ScbqLAGdORO1wr68R6cdj1i2ZWZmbf93vX+rOR+TCRIj+kYpiGuRxS
         Kr7tJXziABVV75pVNfF2fVAGSGxM2zttthKUnbQGFggtvkrY4gA9x/LcZjuv/u6cnr5n
         bX2InVhSbl/U04GAipYnuSwQ7/a3OmfdzAdpdXXAZvRLhKgeTcwKtOj0bX3jgGpiwS/Y
         JGWQ==
X-Forwarded-Encrypted: i=1; AL+hErGAtz7MXM+E6huxp4/IZWo9S2wWyaaEzSq2SG79Yz/5AVNzskZQlIGnXWqSGLv2xUqYTWYu9uF7mntf@vger.kernel.org
X-Gm-Message-State: APuU4Z/S2rWIW31YcO7rzKXfGxrrogAUwY8S/nYnB+GqT0v864xxxpi6
	scpT6tapAy5P+oaGZZ9v1DrbD+Oc/0rVB+4iwzcfjWVvCmgdVaNqQcd+
X-Gm-Gg: AZFdTZfsNTi3qBVJAUSHAOJBS69SLRkfslnpRIxeEJUXqSh/uPsUWaVjPZwz1Q8v++0
	88qhzQ06U9dOgtF4K8b2bhU9LpqPSyhSnxinhwtv7n6pfKA49QpVZlqBYF6TeZ7R1jt/8ekW9KF
	I0IV6+E6InsQzeIMRt4bNzjk8jXGugwBLC+ELVjXJHhqb5SIkEdHak034OrnWeSrfEKVzV5jpB7
	mmVUeiVMcTqrWPefe5f494xz2eBPwopRQwacS7RUHVOS6I9dpL3riTS292hJkNAifku6dl1vVmV
	1uROdzctcqvWh0RgIYlKTaLFtH91LNoTu/u5+I04uvIQ99v4u1ykA0N5s2NPBLLJFevMbYwiktO
	UcqmfdwtBf4tkzg5fBGteAK1dkrqsJ4mkii9vSj1PuAhKbx+JPN/BK53Kd0jKL+MwofTmaPdzRm
	+g4d82B5ahpunZbQFNXrgN4nsUoUq3ql71EzeyNJghQrVC5quysGkTexPMT/wBtlejAWZwuy8zb
	8TOOSgeHj8KGVO6AYS3lUU22EQGnR5a4bnKIuQARm4hsjfA3//MHRxD7IEnNdJTG2rq/diQJ/Vg
	KDxEvwgTglik7PhVj6Ucmzk/Y6mQzL/UuyA=
X-Received: by 2002:a05:600c:6216:b0:4bc:237b:f2aa with SMTP id 5b1f17b1804b1-4bc237bf432mr19379465e9.11.1796908999978;
        Thu, 10 Dec 2026 05:23:19 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551bbsm58157695e9.2.2026.12.10.05.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:19 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 1/3] ASoC: nau8810: Turn the PLL on when it is programmed
Date: Thu, 10 Dec 2026 14:23:15 +0100
Message-ID: <20261210132317.3605139-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210132317.3605139-1-mehmet.fide@gmail.com>
References: <20261210132317.3605139-1-mehmet.fide@gmail.com>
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

Only the PLL DAPM supply sets PLL_EN. With pmdown_time the codec stays
powered after a stream on MCLK, so a stream that needs the PLL and
starts within pmdown_time runs from a PLL that is off.

Turn the PLL off while its dividers are written and on afterwards, as
nau8822 does since commit aeca8a329502 ("ASoC: nau8822: Add operation
for internal PLL off and on").

Fixes: 04618f0ed2b1 ("ASoC: nau8810: add MCLK support")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 3 +++
 sound/soc/codecs/nau8810.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 311dfa8eea74..1b462042a110 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -581,6 +581,7 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 		pll_param->pll_int, pll_param->pll_frac, pll_param->mclk_scaler,
 		pll_param->pre_factor);
 
+	regmap_update_bits(map, NAU8810_REG_POWER1, NAU8810_PLL_EN, 0);
 	regmap_update_bits(map, NAU8810_REG_PLLN,
 		NAU8810_PLLMCLK_DIV2 | NAU8810_PLLN_MASK,
 		(pll_param->pre_factor ? NAU8810_PLLMCLK_DIV2 : 0) |
@@ -597,6 +598,8 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 		pll_param->mclk_scaler << NAU8810_MCLKSEL_SFT);
 	regmap_update_bits(map, NAU8810_REG_CLOCK,
 		NAU8810_CLKM_MASK, NAU8810_CLKM_PLL);
+	regmap_update_bits(map, NAU8810_REG_POWER1,
+			   NAU8810_PLL_EN, NAU8810_PLL_EN);
 
 	pll_param->freq_in = freq_in;
 	pll_param->freq_out = freq_out;
diff --git a/sound/soc/codecs/nau8810.h b/sound/soc/codecs/nau8810.h
index c0f81402f293..2f29a5d12a9c 100644
--- a/sound/soc/codecs/nau8810.h
+++ b/sound/soc/codecs/nau8810.h
@@ -71,6 +71,7 @@
 #define NAU8810_DCBUF_EN		(0x1 << 8)
 #define NAU8810_AUX_EN_SFT		6
 #define NAU8810_PLL_EN_SFT		5
+#define NAU8810_PLL_EN		(0x1 << NAU8810_PLL_EN_SFT)
 #define NAU8810_MICBIAS_EN_SFT	4
 #define NAU8810_ABIAS_EN		(0x1 << 3)
 #define NAU8810_IOBUF_EN		(0x1 << 2)
-- 
2.56.0

