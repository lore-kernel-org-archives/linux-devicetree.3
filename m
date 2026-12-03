Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287914;
	b=u6O0rWcjB9KvIJGdiqaHP6kzb0GKrEdt4vX2P3k1wXDjpGWcCO7+yvLC0XtFB1NRWJvU
	 UTYFuQJBAkZ6VNGu+Rg59OaJFUbClq3fkv9NQkpzD25vMNF4vTTSckrJIWrCkmpcdXWmX
	 Eq5EwyQBKOm6pl+3dEqtZKKlY+ulBsrBqPTMQyYkDmlHxm+LyNlv4n4PVHCOjyz0tza2r
	 4DeMgVSh4/vC4X7IX+MUipn0IIK38tjtVWJqhV5w1NNBEGBRDyKEV8YwUoylfeutnflTB
	 R1A7sqtdOEQy85C8e1x0OZW5A+FMbLiGIAmkSKo6Y3qmiK/7uLzfqkyrr5A3W6A6VpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XoyoSZool1xpO1TrF/dcYjfzZMQ0k3+LpZylELOvZm0=;
	b=ynShHMG4Yq0JALVzBAAuPEPLjercYQ39+9isaOwLDXjOp24gACIpqdP3rMNa8AxpRd6P
	 Vd7NTJ+OSPOMY648TFMllt+4eTg/vJo6JET4H6//kvJ7Inm46JKxt0l9IBLVsgx95AaY/
	 NlrINN3WA/TJXoZ1veAwDidwVS/ayfwh2CsCYb6Mf12t6LnvO4I+2z2N6Af+ME0j2uyA7
	 jWkG0cgqNaRrm56GOKfXkm2LGwZeInYMKGZG6r7LpRpL08+LEqAa4ABBkyHcplnUdxO1i
	 knkWeNs7UNoLp7pOLryOaXAuTxwNMDdKGKcEPyuTuO69POGpaB6nd36oJl/EhmpN1sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NPpHdtIw;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B06C606A68A
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B06C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NPpHdtIw
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso101330685e9.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287913; x=1796892713; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XoyoSZool1xpO1TrF/dcYjfzZMQ0k3+LpZylELOvZm0=;
        b=NPpHdtIwMF79E0UCHWbsjMlqzptatLHYsau9vmgG37L3dMMPH+9NAsWczzpfwaEYrP
         j7Z1QU49vebeGNGcxnGFAu4AWSXJKhoqiGvnKY2mFadu2yjFJTaeR05GrFnrPb2jKDiR
         S3pPtnvc+9xBCqXIYLv218rHhLcesYcf32vrY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287913; x=1796892713;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XoyoSZool1xpO1TrF/dcYjfzZMQ0k3+LpZylELOvZm0=;
        b=fUo8UqGSgG6dAMGllKOeP7208z0Y7QLeqjhYpHVzrDoyGYuWAnzpYL0E7Vz+Js96h2
         edLvt95rsFTIqpESA9yUvnx6KgXZnjSEXIFJXaQp6rdCMrPRalb+TbWus8BsKzZtOknq
         TqrO6FfwxeVoMzKa5yeiDH9F9+6dQfpCWS6QSmcx1YvU6YJfNEvAoVO8Xw3kICMKjrYa
         CF6ImYey2s8Uo1cGUvHEozXVOUGxT12rXf1TNh6R/6H8IptudzNAt6yO7hbaE49Yrob8
         425gaQestw4CXWLIGkdtZyh2YhGG8UT9nSWWRZt+PnuUBzOP9SQbQ9jgPNGLW5fRYc9x
         idxQ==
X-Forwarded-Encrypted: i=1; AL+hErHNlKV5nI+5gQap+/hDYX+ZXDgReyGhL9Jog5ITa9OMIcCQ2r/MPvxX5meHAh++4FE9/QxJAtnJbxw7@vger.kernel.org
X-Gm-Message-State: APuU4Z8QnxncLekVTRoTcclLRRlAIb4B1B0bq08L5aN/t3Tq5dCF37N5
	HYN+OvurqthsQlEeYHjoUPPxsCftI0NoC4UcDuc/c59+ZN8wFbYItDnr5wlEV2Y5USQ=
X-Gm-Gg: AZFdTZeZwB7zh0tx6MxuKeneU0ZxJ/2Ymek/MupIU4PfyaoHv8sn1iyVaWdCl4NAOZV
	NweuQbK7cFQqN+hO4DTyx7yOspenuvx7rtpBVZoPxIptf9HRHHqJRYxNddgol1JB+YjYU0+9zz3
	kPTtZpXcBKMSs3zem9E7oIlhgdIXwh8ZYJ6mYbDpf/lOT+m2TiD5tGCYZKf+3wZO8HQj0275T1R
	PFxKDIsctWiqwnqgUaLNuVO04Epnz64Ng9RxyT+mynqvK+wGOipvvGPbo17D/ryeBiBAf53C79D
	myPWLNrQ7zfljDUZ+Wjv8ZaCTgy6npfYb9SE65YuqpAb0428y4qL0jbX0dmKLDH+Oe2PcTIXPIz
	ZfjEGslRvFHTvruwwKm56a0l9MTEViEkCvkUcJ7HzDwajE1EBSi2uAt/2ArNVvVE0rT7A/BoHSj
	r3ClFKpmseJf3HGlQbbTVatmDk9WT2JDK6uuuFkHN6tKw6YUCspovwkoYfXaGKWj2JqWH+x7T53
	4r0bhqMx4rtRnX9tAroTpWK2x2ofpybTbXcMip5uQnW6P+i4jaDn8jIvINbZq2J7e+tNKgAtIdF
	K9rUDRkW5vz+UafbfaZZJjFi/o9/B/H8CiboyLd0YIKuoynBzt9LXix/RUQC89BEV1217lytCIi
	/h3l87MWwTA==
X-Received: by 2002:a05:600c:848a:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bb8880993amr791615545e9.7.1796287913063;
        Thu, 03 Dec 2026 00:51:53 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm112429175e9.4.2026.12.03.00.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:52 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:29 +0100
Subject: [PATCH v3 2/5] ASoC: pcm179x: Refactor regmap value lookup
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-work-v3-2-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

Use a table lookup to find values for fmt register instead of switch
statements to prepare for additional codec variants of the same family.

Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 sound/soc/codecs/pcm179x.c | 60 +++++++++++++++++++++++-----------------------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/sound/soc/codecs/pcm179x.c b/sound/soc/codecs/pcm179x.c
index c9c4cebf92cc..31083b438b0d 100644
--- a/sound/soc/codecs/pcm179x.c
+++ b/sound/soc/codecs/pcm179x.c
@@ -65,6 +65,31 @@ struct pcm179x_private {
 	unsigned int rate;
 };
 
+struct pcm179x_fmt_table {
+	unsigned int fmt;	/* SND_SOC_DAIFMT_* */
+	unsigned int width;	/* sample width in bits */
+	unsigned int value;	/* FMT[2:0] */
+};
+
+static const struct pcm179x_fmt_table pcm1792a_fmt[] = {
+	{ SND_SOC_DAIFMT_RIGHT_J, 16, 0 },
+	{ SND_SOC_DAIFMT_RIGHT_J, 24, 2 },
+	{ SND_SOC_DAIFMT_RIGHT_J, 32, 2 },
+	{ SND_SOC_DAIFMT_I2S,     16, 4 },
+	{ SND_SOC_DAIFMT_I2S,     24, 5 },
+	{ SND_SOC_DAIFMT_I2S,     32, 5 },
+};
+
+static int pcm179x_fmt_value(struct pcm179x_private *priv, unsigned int fmt,
+			     unsigned int width)
+{
+	for (unsigned int i = 0; i < ARRAY_SIZE(pcm1792a_fmt); i++)
+		if (pcm1792a_fmt[i].fmt == fmt && pcm1792a_fmt[i].width == width)
+			return pcm1792a_fmt[i].value;
+
+	return -EINVAL;
+}
+
 static int pcm179x_set_dai_fmt(struct snd_soc_dai *codec_dai,
                              unsigned int format)
 {
@@ -96,40 +121,15 @@ static int pcm179x_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_component *component = dai->component;
 	struct pcm179x_private *priv = snd_soc_component_get_drvdata(component);
-	int val = 0, ret;
+	int val, ret;
 
 	priv->rate = params_rate(params);
 
-	switch (priv->format & SND_SOC_DAIFMT_FORMAT_MASK) {
-	case SND_SOC_DAIFMT_RIGHT_J:
-		switch (params_width(params)) {
-		case 24:
-		case 32:
-			val = 2;
-			break;
-		case 16:
-			val = 0;
-			break;
-		default:
-			return -EINVAL;
-		}
-		break;
-	case SND_SOC_DAIFMT_I2S:
-		switch (params_width(params)) {
-		case 24:
-		case 32:
-			val = 5;
-			break;
-		case 16:
-			val = 4;
-			break;
-		default:
-			return -EINVAL;
-		}
-		break;
-	default:
+	val = pcm179x_fmt_value(priv, priv->format & SND_SOC_DAIFMT_FORMAT_MASK,
+				params_width(params));
+	if (val < 0) {
 		dev_err(component->dev, "Invalid DAI format\n");
-		return -EINVAL;
+		return val;
 	}
 
 	val = val << PCM179X_FMT_SHIFT | PCM179X_ATLD_ENABLE;

-- 
2.56.1

