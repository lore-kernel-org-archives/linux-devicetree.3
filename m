Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469535;
	b=wwNFY2YBrZUKlbn3vF2hovz7Hn7RLvImIw92Q2eCsCJ1QvorYloyZGJP1/lPtAaSj0nF
	 X37X+Rw++Ma4EY2VMZegUv84O3/z1mpDaKvy8968c9TJ4q2peppJfHFECSUqR3uE0U+91
	 IZmP+CiCVNSkc66iVBrwoc/vbDWjYP7u/GFHUmCu5JwNYRg7npNweuSmCpdzTd80ra0gB
	 xjf/mIgSzHS4Nhz1hxmbxGXIc/OQtg017tMnEaxh5m65/3IUAIoVuI4YMGQ2SIdZ9ZQes
	 oRuTBKBQSEYErjjoQp+hhsAmdTU0lUEWP/wRiH9qr64wIobNkDPtPLki5zVjfOITPMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gK9M0N+M5T8eWiKC6s3WOH8d/y8v8tpBugHPEDGF1mk=;
	b=oxQ2lQqmD4eKAhW8ltTbwSokQZxO8NUfiWbOK79LnQXQ97NODTEMGzuTUUuyr4JCIrIR
	 FKk847aBo1MnwBbTXt+ZvWMj0ao1P+IFnBOLJmRxfxC2qFtEauOnbqFc1DDAYTRXWOsBw
	 2w9UsrqmPgHc5mYXnuqypqd3pkciT/Y3uUJ132l9VfASFDRp5JVU0aPySZjb3qUmAfBRi
	 Gok5V8xhTmE7skxy2Lk3m9DN1G6BYNjNyWE1SycttQFWKL9jva9KD8VeybAQwDKgyN/eR
	 UsSkJ0DitdOCPFNSEYs1L98jt+yU9rScC4QgIuQMSpCbdxfwLPv78Gq7JVXyclNhcPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cVzjdZ8H;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D291606A69E
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D291606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cVzjdZ8H
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-49d05d51553so37585455e9.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469534; x=1799074334; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gK9M0N+M5T8eWiKC6s3WOH8d/y8v8tpBugHPEDGF1mk=;
        b=cVzjdZ8HDM+aOJJOoWhNVYb1e6noSHKBJtjMSfOLbcykRrYrj6bMqv0/DeBmLFOrK1
         grWOBoLLUtO2meNFMBQIplSJBp/xfsxUs8c7ZfGbtBl1w3wWhEq9Y6IH6REHjRrbIguV
         dLR/AU60wStGOvyJ/uld+yTZINjSL4cQ5tbYncpU/3Pfs81J+BFOMdfC6iFD1PsVTqFG
         t/suxbgDD8dTgIOs/bTji8QhDcKXY0rc7Omt49dBWbbo54A56yJvB7ulbR4YJDsPkear
         bF7qzLBIVejxqnPde8Rn5pCy/eOTHERufggSNt5FGuc//RVFhZ407FhLYh9ATJ0P0dl8
         soyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469534; x=1799074334;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gK9M0N+M5T8eWiKC6s3WOH8d/y8v8tpBugHPEDGF1mk=;
        b=OaamYj7Udi8bYEFB3PM5y9qmRjm/nzwHxznm+T5USWTo7KpceWg3dzw3FnZjMoEFga
         IeQU7TVn4nKCp0xsmBkjKPVBtxe9tY110eFaEz+O8xxbg6bIs5y4QKdnQ1fBFYEAjLEK
         36rNJHL62EW9F5NpvSiqJDMlsda1bZqq0O9jpF3fwBqIfAfo2DsNPjkzfbblFthRHC2R
         78R2mG44q7dAiKuCLSaNvkL953ERQISO8Og4heW4ExZHG0noFfhVY+vij4H/MMqujVeX
         tzV1PxP5UT6giQLzw4Op6R33gxGf1TqtNayTo6nU71C9bhL9u810S+mYRHcqMyovMMDf
         tZqg==
X-Forwarded-Encrypted: i=1; AL+hErEPLjKV4GZPRWzRwmO8KUDYRCYUyLW7qG7D1gsh/ZVk7/DOT3Tvwc8ZgmlyG5KuE2WwgCPLWAJE8mg+@vger.kernel.org
X-Gm-Message-State: AB4q+uEAHMjEGn4TVFibhc/9PIeI2oS7J1W68zZGCmIsLEtzA0hHUH8h
	XBNzCSHy4mKj/s+5fRer/G5OWI51WJC+0w0c4GWqQlHFu/vjVB9ceCsRW4Lds5aIjGo=
X-Gm-Gg: AZFdTZe5Kz3kcxIaeZyNR/IlSKIXZwvuqtoaxaIFj+ooZzTWc/HQu3dm25Ms3wwB8MK
	wnJfjoh3FUxD6mZWncrFNm1+/RvbwQ9rrlCHwjbNEBzCGq8BSduH5S9JG1n5LKU3ngd3/YW6zo5
	2Y4TYVKC12UPTgfZtb7x3GZNQIcCKfPEfoO3vDP+XoTkmuVwt3RM80nHM7NXl1Pc3a5LMgpuNDi
	D4mTjcuQ1Wc0jCGXXQOWZM7Er+a8E/PE1TULG3vDHz6kTTimz5nhERbcNHhooLMY/8z2HkoBc4K
	AwTGblEVDF3+RNM7FBwISheGkbslHlqjAqmtm2N6CrwrfpEbGnONNOBQfyM8jVXv+pQh2SlRbkO
	spmu8kGyA/ZTsJjXgDnu6m9QaMb5QAqbHJnqFiDHy9IzU7nrfTRUJukGwCHLNZ+LD9nCeKeplxq
	jEmkAp92mtBD8LL+joNjuAhK2G3wVDhyXX/kGhzTn7e6BfnMCdB515ujQMQpvnpx/Qjn/mzp/Rx
	r7nIvXRVBIzj93I/AcyR3vgykEUNqDW0wZGJ7uw3CUEOAyU1lGiXA0vx7TiR4YrjKP3vIDyCyCm
	5vDobScm74CEq5HU44fM3k2Bp1mv1xZ8w/tef1oLHFUUJJqCpNZ8QuocCwBYyZhEO/LltMNh0CP
	RWLyLIQ==
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id 5b1f17b1804b1-4bdcf8d0975mr337534605e9.23.1798469533830;
        Mon, 28 Dec 2026 06:52:13 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:12 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:53 +0100
Subject: [PATCH 5/7] ASoC: qcom: qdsp6: q6routing: Add PCM port mixers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qdsp6-pcm-v1-5-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
In-Reply-To: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

Add mixer controls and DAPM routes to allow playback and capture
through the PCM ports.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 sound/soc/qcom/qdsp6/q6routing.c | 66 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6routing.c b/sound/soc/qcom/qdsp6/q6routing.c
index 5e532b8336df..b776c9ac5b56 100644
--- a/sound/soc/qcom/qdsp6/q6routing.c
+++ b/sound/soc/qcom/qdsp6/q6routing.c
@@ -70,6 +70,12 @@
 	{ mix_name, "QUIN_MI2S_TX", "QUIN_MI2S_TX" },	\
 	{ mix_name, "SEN_MI2S_TX", "SEN_MI2S_TX" },	\
 	{ mix_name, "TERT_MI2S_TX", "TERT_MI2S_TX" },		\
+	{ mix_name, "PRI_PCM_TX", "PRI_PCM_TX" },	\
+	{ mix_name, "SEC_PCM_TX", "SEC_PCM_TX" },	\
+	{ mix_name, "TERT_PCM_TX", "TERT_PCM_TX" },	\
+	{ mix_name, "QUAT_PCM_TX", "QUAT_PCM_TX" },	\
+	{ mix_name, "QUIN_PCM_TX", "QUIN_PCM_TX" },	\
+	{ mix_name, "SEN_PCM_TX", "SEN_PCM_TX" },	\
 	{ mix_name, "SLIMBUS_0_TX", "SLIMBUS_0_TX" },		\
 	{ mix_name, "SLIMBUS_1_TX", "SLIMBUS_1_TX" },		\
 	{ mix_name, "SLIMBUS_2_TX", "SLIMBUS_2_TX" },		\
@@ -156,6 +162,24 @@
 	SOC_SINGLE_EXT("SEN_MI2S_TX", SENARY_MI2S_TX,			\
 		id, 1, 0, msm_routing_get_audio_mixer,			\
 		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("PRI_PCM_TX", PRIMARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("SEC_PCM_TX", SECONDARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("TERT_PCM_TX", TERTIARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("QUAT_PCM_TX", QUATERNARY_PCM_TX,		\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("QUIN_PCM_TX", QUINARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("SEN_PCM_TX", SENARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
 	SOC_SINGLE_EXT("SLIMBUS_0_TX", SLIMBUS_0_TX,			\
 		id, 1, 0, msm_routing_get_audio_mixer,			\
 		msm_routing_put_audio_mixer),				\
@@ -573,6 +597,24 @@ static const struct snd_kcontrol_new senary_mi2s_rx_mixer_controls[] = {
 static const struct snd_kcontrol_new tertiary_mi2s_rx_mixer_controls[] = {
 	Q6ROUTING_RX_MIXERS(TERTIARY_MI2S_RX) };
 
+static const struct snd_kcontrol_new primary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(PRIMARY_PCM_RX) };
+
+static const struct snd_kcontrol_new secondary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(SECONDARY_PCM_RX) };
+
+static const struct snd_kcontrol_new tertiary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(TERTIARY_PCM_RX) };
+
+static const struct snd_kcontrol_new quaternary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(QUATERNARY_PCM_RX) };
+
+static const struct snd_kcontrol_new quinary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(QUINARY_PCM_RX) };
+
+static const struct snd_kcontrol_new senary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(SENARY_PCM_RX) };
+
 static const struct snd_kcontrol_new slimbus_rx_mixer_controls[] = {
 	Q6ROUTING_RX_MIXERS(SLIMBUS_0_RX) };
 
@@ -838,6 +880,24 @@ static const struct snd_soc_dapm_widget msm_qdsp6_widgets[] = {
 	SND_SOC_DAPM_MIXER("TERT_MI2S_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
 			   tertiary_mi2s_rx_mixer_controls,
 			   ARRAY_SIZE(tertiary_mi2s_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("PRI_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   primary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(primary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("SEC_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   secondary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(secondary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("TERT_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   tertiary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(tertiary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("QUAT_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   quaternary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(quaternary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("QUIN_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   quinary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(quinary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("SEN_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   senary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(senary_pcm_rx_mixer_controls)),
 	SND_SOC_DAPM_MIXER("PRIMARY_TDM_RX_0 Audio Mixer", SND_SOC_NOPM, 0, 0,
 				pri_tdm_rx_0_mixer_controls,
 				ARRAY_SIZE(pri_tdm_rx_0_mixer_controls)),
@@ -1052,6 +1112,12 @@ static const struct snd_soc_dapm_route intercon[] = {
 	Q6ROUTING_RX_DAPM_ROUTE("TERT_MI2S_RX Audio Mixer", "TERT_MI2S_RX"),
 	Q6ROUTING_RX_DAPM_ROUTE("SEC_MI2S_RX Audio Mixer", "SEC_MI2S_RX"),
 	Q6ROUTING_RX_DAPM_ROUTE("PRI_MI2S_RX Audio Mixer", "PRI_MI2S_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("PRI_PCM_RX Audio Mixer", "PRI_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("SEC_PCM_RX Audio Mixer", "SEC_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("TERT_PCM_RX Audio Mixer", "TERT_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("QUAT_PCM_RX Audio Mixer", "QUAT_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("QUIN_PCM_RX Audio Mixer", "QUIN_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("SEN_PCM_RX Audio Mixer", "SEN_PCM_RX"),
 	Q6ROUTING_RX_DAPM_ROUTE("PRIMARY_TDM_RX_0 Audio Mixer",
 				"PRIMARY_TDM_RX_0"),
 	Q6ROUTING_RX_DAPM_ROUTE("PRIMARY_TDM_RX_1 Audio Mixer",

-- 
2.56.1

