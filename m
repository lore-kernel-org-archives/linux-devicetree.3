Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889716;
	b=HwaLOThFDf0KoDG5950IyEhmjIxRUDyXm00EC2UBL1qtL+AYLgkQq1Pvz1O4w9RdBKl5
	 zf/ohtMTm3YEovYoaiwZA0bIkslBjJbE9nAKxnrfrTeyPoWnxiCYJ5GDLZeUzcbDton98
	 lg/nJu3zfduimp69L7Bmuwnv1MRQqBdkRV8WdW2hH5Y1PAlHE+5ltP2ZjGnWLd/5MrYe5
	 noZrGv1+PSA0hbUwrUQdlHg1+/k3IfksLPeGo8qOrnFXW1TD/jwvtfTpu4xr4kCCQEcxS
	 8MJGuGloMMu6403zFUEBYNpBhkhUela3MfKA2MRXcbp1a+ix+kLEykJgmdTtDzr1t9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bv8PlTy70IQCbxhJOQ4WY053P8o0oRVroKtZ4aNhnqs=;
	b=AX/YwvxJYs7elUxKwW8j9FdYHk2Oi3yjbwmL56KDMfC9bgNIcdzWwoYKta/x1VsEwh16
	 qAoNO+JQ/UCy5T4EYALtD6bl5wQ488vLW6em8dkEDUwu4+4dwDPHmF5KPTafGpyFOgG1L
	 zj9MTIxrhtNMZZ/awWyNI/L2+6iO/eIcsTf7mLZkjPiu6jgpV/LT7q5RzB50B95vrqEgT
	 dfucx6kFLhKJuUO+PUSt+cGbADsWNwIXwCJwhaCBMXXiaE5ZfxVIGqIElyE/Ic49h9J7H
	 Q6QjgHbXbBcysa/cevA9yhyR9s0oNXmwVNBz1U431OQG8UNZynk+PkhKMAF6iU0IcIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yl8U3TKR;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FE7606A685
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 11:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08FE7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yl8U3TKR
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3282db206d3so567753eec.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 03:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798889715; x=1799494515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bv8PlTy70IQCbxhJOQ4WY053P8o0oRVroKtZ4aNhnqs=;
        b=yl8U3TKRtWESMYSRa+783o/z+O00GDi3OHdYB230WAIDuEfXT+rdVsU1RsP+0aHxrm
         4q8wIS861nztCqMp03l10jEQ4bgTKj4Xo7tv2xQ6lGm2L+fS3uy4PQ7YGMpTDei40v88
         uzP697ulTH+CKJg27b8nFveK2Rh4HlI/EF28h2B3vD+JO+3W8oHeg6o+UyjtFyZ5TP5d
         FreM0GyxtEWkVI4zPRH1k0DpjyOGyXW/84wAB01m3lhUhJqyruAYoCwZyYzKRtgPHzW4
         EbLRBnHQrmpVYlqBBg07u5uipMIBIqXZEYUKnP0h3pwwwA7omFAtej4etJ5dZ6Zkfbs0
         keEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889715; x=1799494515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bv8PlTy70IQCbxhJOQ4WY053P8o0oRVroKtZ4aNhnqs=;
        b=yNO/Le7feiusBQrI6OCVrqka6egPEqM17sGOPAaCnbnWCwcRpQcew0gFyXitAeszH1
         iCo2D8lI2yO+/hR5jwFyC41XSk5+umgRGNdLn+23oFsqxJAHCt8QQ09TF9Vk9FzeGr0j
         7pUxVeO7qlMKxdNI8pgieMT4Tc8XNSw5hOGkN6SG4qZAyTbCi3kpLcHT0buH0S428PcH
         U3Mu5lTUTqGppQZhgw638VLAjbQYcIlKFV46i0nVjOeU3Ce9A0tysBhoz7US3TdHQun9
         4RlvedSvjwzvFHMC+6sBXkl/QktJJkW5huhHC1lD+IS4AdPbkVsSEfetGnrxzxw776sz
         ICag==
X-Forwarded-Encrypted: i=1; AL+hErFFk8JoYkyBHkaN+epu7Kc0f8lNtP8IYQg24x0WikAyjRei+wMp3Npir/xVioSwDKQVzGF/ps1gMf9w@vger.kernel.org
X-Gm-Message-State: AB4q+uF2k2i+eO/XOdgImxV7HZrxfyeyowB0bnY7BXZ70MX4EHu1RuTX
	eLDMvUskfYHn3Da+1BVBM+0RQUOCQPilsUYTJrDayfPST3h9SlmumjJ4
X-Gm-Gg: AZFdTZdLgNfliBnyuJKv0o8Wu7JCSkHyjHBDVj0oJzQWO+06gnUGigVWHqEgmMmv30U
	9YPj4cvyIqZKVzELxvThSI9z6wSoQnyhMHalijkzBkPBjN/a4XzI0/5hbZlAY5k3t6bpXDMJSLo
	Zlx1VEHJ05DBAjD1C9oLC/xOhB8CNrMQMTeXSg9+a/fFIWcOpiOwUb92ejSU2LDxiw6Xl2rS8ST
	qY7Iog035uW9Bg2u/UKbhhOgUZrei3PaMnCKiqfVwWl4GzerewWBu0abJ7mXA0LudpcCpszMZd5
	BCjpdLZqigoUlYzfnYhRRPFlZ8DZw6CHbXTBlM5ijdTnZg7iNli5NnzQEfo7E1ABVYSuWmd+ItA
	TuNzQmipfJ9mnf+r7AW5gKJilRS7+7OaGrNOPdqCh6s+TUdfCgzjEKKRRsh8gWWwt0RrAy30ZLS
	OUn3kjusyP2CaCCxnKoPvDIp+yx/tSHYqmOFHGdTIAGZQC8AxT9BuTg89tpy+39/94im+A7zfP6
	55HYBpaI9djNr0SKJun+uotOPtZNdSgNx5oUwVtHDa3kZqV2HL1yOv/t3y6N5f50yvdxSdC9wim
	rf7jRKgXZ0PoDTsxVkCSrJfiZVjkbv6bbcTlE96M8828Zy+nrDrp5ssSNLU1Ty1flvMpdsfWL2l
	kHkYif8TFBqA6hL9LTs8Fy+cTJCZnbEPqjPMsK3w/mLCAxdzKb6JrUv97Ean6AFg=
X-Received: by 2002:a05:7300:8196:b0:386:9a67:3be with SMTP id 5a478bee46e88-38b27a88b26mr51414679eec.23.1798889715050;
        Sat, 02 Jan 2027 03:35:15 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm87926368eec.20.2027.01.02.03.35.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 03:35:14 -0800 (PST)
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
Subject: [PATCH v2 4/5] ASoC: max98927: add the DRE switch on the MAX98927 only
Date: Sat,  2 Jan 2027 08:34:53 -0300
Message-ID: <20270102113454.56170-5-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270102113454.56170-1-mest2011mest@gmail.com>
References: <20270102113454.56170-1-mest2011mest@gmail.com>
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

On a MAX98927 the switch is now added before the other controls. ALSA
restores saved controls by name, so the new order does not affect
saved mixer state.

Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 sound/soc/codecs/max98927.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index 52241161a..cc9e87f03 100644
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

