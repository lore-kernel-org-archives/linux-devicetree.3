Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810880;
	b=SXSV+lUtmX5UZWleYERKPSuUKbvFxinh4P8XAkvNnf6mkEhRuIGDJbLXcX7tKjaNjAzv
	 vs0mt6EEFFOPJ6CFGoxoh0+tNggAENTVq/jhSNmlqeDc+GQfyJK6w3RYvGXDlquvMetnH
	 fRWYgEoBGE7aVH2Lmm88U4MJEOZiB4SkCTWjh3htvow8vucDVwx+NHb8dUyFc0N0/79sJ
	 TpRrJGlcPzaL+LdZEO7Y/4q9+H+6JmN+qlS+pCJJAi6qlNrE/TdaKDptt2eKPcj/m4lD0
	 AN2xj8yrgkJMDo5Sg5mbt9Af3RY6lNeV5KDjuTKFG9dexxUdS/bVmOcEudge+em3QZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YDCQ/sd7x6dvAFDGDiXB2I1XTQP1WNELAEq8jwjFJHs=;
	b=i1Naam83A3iZ3uy5F35l8G82VIHK/y6MSljhz2u4N0Ka7Zb5f42uAaS0obiVuQ6b2ViO
	 HDzXV2LoN39fQ6fSsbqghBIeHppxypT18rQEjKRSI3PRujTbRqBxQDmxq8W5G0yfJ5dkT
	 q4Di8jFzt15eOD3Y+XA+4Rl/bHX89f6pcBqTxzH8ULrS39RW9qtfXxbKVqjB/ECN9mN/9
	 gt9bG7e1vpVo7xItc3YXIup57emqc0bXRaF2CErODiLAZe8IZQSItBZDo9wyN2BYSbtkE
	 Gl9xlwf0BD3gbsDWez46RZVKnfE0h+cV9lCz5n3oASBN6W8BaTpmDY/DZ99i+8Co+Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eniIkWZV;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62965606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 13:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62965606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eniIkWZV
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso17770236c88.0
        for <devicetree@vger.kernel.org>; Fri, 01 Jan 2027 05:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810879; x=1799415679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDCQ/sd7x6dvAFDGDiXB2I1XTQP1WNELAEq8jwjFJHs=;
        b=eniIkWZV5tNh+m0KM0TuB7zTMEo/F6UwLKGt1IyBiO2Qgq53OYTn1CU4mqV1djdnE2
         ksdwUW2a5opjgs1D3mOt+ILMcVPP6mvOgrkw/13GA3jjrzO8pvwe7lPjTDURwGeVBBCk
         qKOOBAgzW+KEWZ9BevRBRpgwcrLr+d/3QfM/uF8wmNEU/2VuhrsVkaVyLCnXcV9TdxkF
         ejhsB4atwgQd8XkgFtHDRNohLmw45f+WM9R1omEE9Kp2DheOGypWMSoKD7oKRBCJbmiJ
         BIWOdKsymT/b4TwdfgDQW2I6Xh8gxnWDoyg/ZwXdjMfefid67+sT0e3CD+hL3smvrrm6
         hs2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810879; x=1799415679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YDCQ/sd7x6dvAFDGDiXB2I1XTQP1WNELAEq8jwjFJHs=;
        b=jNpGFOx+UtsyFKxT/0NJZT3SkcH2s6zMzrbLv+QfgivDvS1sUUpdRzAja+tiuWTqPr
         /yzgKysdpfvixDBAWpw0yMotyr4cViO8bs5lFCfQAfFchX2E8/5Ejfem6fnAKgrY6gkT
         NcMHoxM7ABTCqiV73xZxTJIfwS+hwEKiHkv2HMpRfwftmcoNU2Dy78xXYVlTHJCnBAhW
         cT4781DCoKZJhqNG8Yu+9Lm7g+BNddmihqPQmTwanWbgruaz1vOvYu/YxV0Bxe7ffySk
         qjgiShXpzehTv6P0/7e0NvH+F80Q+tE47zmUIZJ6CUVYT1OsQNNxIXvBVT9iZ/Buy7XM
         b1Ww==
X-Forwarded-Encrypted: i=1; AL+hErGKEDxFu9ebWyFMoYfT+Mj09gDgc8KFpzCot1GVk0qLylLA0DwXfXOnNnxGuMwXtSq3dsmCvShqxPwX@vger.kernel.org
X-Gm-Message-State: AB4q+uGX6Wjt2Z+2x3HVgBAzB6XJV+iuVhfSUOpYe/eVAaipjFfWKFFt
	AJjxoxvwHSIh83M+dw0PeV09k9ld2EomYqWNQHSpGXiajAuSjH9brk+d
X-Gm-Gg: AZFdTZeHr5ydOIevxBMuMuQrUYeKBr/QjLC0/lDKVssNaZ9XpcP1TCr7mOizY2iiTJL
	vVeO7ZHfSRDRBePhWj7QL6114I3ojSuR6IioCLBN/qidY9k9v1kFZfOiD6lTy4HjCjg1zseyu4y
	8Cr+5pyAUWswR49yjiFxwprlegGZGJyY8FEieI+46tjxIVLrdSNLd+NSPNUv4o0AZSZNNPruUp5
	N49qzWEkr39CA9g+Jl9ReZ9f4QNKxBnX4uhvs1FI+YHyqMQLwpa8nYIAE0diEEUPW/OPiwomKN/
	YU+OpLy5eh6lDwNayPJaJ7gO0n0wHmezTEweGL4k26rAKOSA3U4RiRztqTNaZOHtHXkzWNwizi/
	i1RspwhKi62H1lnUNJR5z6xm3c0TcUpY36/l/mKJCtmzfKRI3P/72jECy7nCRKuTCuqDEv7E1ei
	KSk1m/AzsepgF6Z55pxdPah6aIYrH9wTZlMCzs0Z+lKe+I0RW9u8GjAbk+aGhc7RNvsWQIGLTO/
	TSCQT4yypyhJ3A7gObo4n33pey8RLCkeYkfhQNsxZtfymmeSbvmbng1+LCOmXaM8u9+zxFgiqnF
	9Dxiy6yHHnZpN4BqTjZUhayFUKByp6S5TVpKiLlvF7hW1PXb3sdIKxT7PcHC68Mv9mo7WJUCOHg
	1Vo9rha7azrgtnuN0mlKBKqGPq8hJQlh0W+sRO3bEBcsECtm7H0ZH4gJj8ygE1IM=
X-Received: by 2002:a05:701b:4591:20b0:1b5:d483:8351 with SMTP id a92af1059eb24-1c9b731b746mr31625797c88.14.1798810879411;
        Fri, 01 Jan 2027 05:41:19 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm121986684c88.0.2027.01.01.05.41.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 05:41:19 -0800 (PST)
From: Miguel Sobral Teixeira <mest2011mest@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Ryan Lee <ryans.lee@maximintegrated.com>,
	Franco Ortiz <franqitto@gmail.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	Miguel Sobral Teixeira <mest2011mest@gmail.com>
Subject: [PATCH 4/5] ASoC: max98927: add the DRE switch on the MAX98927 only
Date: Fri,  1 Jan 2027 10:40:47 -0300
Message-ID: <20270101134048.59477-5-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101134048.59477-1-mest2011mest@gmail.com>
References: <20270101134048.59477-1-mest2011mest@gmail.com>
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

The MAX98937 has no DRE control register. Its translated regmap reads
0 from MAX98927_R0039_DRE_CTRL and drops writes to it, so on a MAX98937
the "DRE Switch" control was listed but did nothing.

Move the switch out of the common controls and add it from the
component probe only on a MAX98927, as max98090 does for the controls
that only the MAX98091 has.

On a MAX98927 the switch is now added after the other controls. ALSA
restores saved controls by name, so the new order does not affect
saved mixer state.

Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 sound/soc/codecs/max98927.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index 03a7c5003..71aeb1cd8 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -613,14 +613,18 @@ static const struct snd_kcontrol_new max98927_snd_controls[] = {
 		   MAX98927_BROWNOUT_DSP_SHIFT, 1, 0),
 	SOC_SINGLE("Ramp Switch", MAX98927_R0037_AMP_DSP_CFG,
 		   MAX98927_AMP_DSP_CFG_RMP_SHIFT, 1, 0),
-	SOC_SINGLE("DRE Switch", MAX98927_R0039_DRE_CTRL, MAX98927_DRE_EN_SHIFT,
-		   1, 0),
 	SOC_SINGLE("Volume Location Switch", MAX98927_R0036_AMP_VOL_CTRL,
 		   MAX98927_AMP_VOL_SEL_SHIFT, 1, 0),
 	SOC_ENUM("Boost Output Voltage", max98927_boost_voltage),
 	SOC_ENUM("Current Limit", max98927_current_limit),
 };
 
+/* The MAX98937 has no DRE control register */
+static const struct snd_kcontrol_new max98927_dre_controls[] = {
+	SOC_SINGLE("DRE Switch", MAX98927_R0039_DRE_CTRL, MAX98927_DRE_EN_SHIFT,
+		   1, 0),
+};
+
 static const struct snd_soc_dapm_route max98927_audio_map[] = {
 	/* Plabyack */
 	{"DAI Sel Mux", "Left", "Amp Enable"},
@@ -658,9 +662,18 @@ static struct snd_soc_dai_driver max98927_dai[] = {
 static int max98927_probe(struct snd_soc_component *component)
 {
 	struct max98927_priv *max98927 = snd_soc_component_get_drvdata(component);
+	int ret;
 
 	max98927->component = component;
 
+	if (max98927->type == MAX98927) {
+		ret = snd_soc_add_component_controls(component,
+						     max98927_dre_controls,
+						     ARRAY_SIZE(max98927_dre_controls));
+		if (ret)
+			return ret;
+	}
+
 	/* Software Reset */
 	regmap_write(max98927->regmap, MAX98927_R0100_SOFT_RESET,
 		     MAX98927_SOFT_RESET);
-- 
2.43.0

