Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558063;
	b=FlUkU4EuPo8q2+r1CzRTt28MA7yjZB+sxjXii0Kks/DzJrjCAohkyUkYJTygK+xp5N+S
	 z6ChkvfCtq/Q4T6PCsAiT4RvtpHlIa+uymbptlL5rCun5jXQkCsh9YtlPoghUZRg8FsqM
	 6HcVnUo21+S2S94YfJY2IrC9MOAa4mfRqV+B0uRbEwo2rKTujUv/Xnj/+nU5JIW8B5ygc
	 RBn42DVkRH4Cl98w/lMQyKLUCHe6D3X4vl4CnvBeMP3P+7m0cwB40hnsOItL1whuWOaPz
	 GlsLe2WbF5YoimQKrzUJxpHTUbcqBXytnO13zgu51hpHV8YH0jmz6vdQpycD6BqZC2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=yaeaYZDuw4odcJmuDtqyfbvOvn9ct/umHwFVtokskio=;
	b=enlJ6257B0U97JGwXdLhtal0igDUcpqEWeKz1w3tDS3O5Nq70gq+HBovwqAJANIKsD8z
	 40jPYx973R471Vu59EPKCttM6bU6Olwv//CgiUEYTByIvw9wU3XpRPg+0VPM/ILfomJne
	 ZpOzfnkXeXVBo+HmhHFnvgBVU9TZ3wfl/06SPh46y9PXOay2OJPuWM0BoZnm0WcnJ6JAa
	 Kj5SF72vMAj/f2UgC383zD156oDupahlmTXY2/yrG6Slrlhr9lYtaMNK5Wc+JQhZtZX2b
	 jHTOXNXO+0cpuMJPMgpBBHLJE5IihG/j8dL8WqlnNSZhylgNsN8+zmIC1YzW6oXrdDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbSSw4Br;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CEE606A68C
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 15:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CEE606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbSSw4Br
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so4080745e9.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558061; x=1799162861; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yaeaYZDuw4odcJmuDtqyfbvOvn9ct/umHwFVtokskio=;
        b=KbSSw4BrAdtgmBC71b1nUE7nqYLbG5tPBglNXF8YvH9yQBaZtDS69O7y9zSU007cyL
         LL4FF1mDqx9uzmlD4ZDcprkrer/IaFf+9k5dV694vOyBuZBby/mnSQaYjZAlP3fITB7E
         8EAYw/up9yCJhmTDyDgH8HrnRLBG8tSQjXtvBokF4J0tqBBUldMYpA0pOtzdCbMyuKc1
         WbF8c8oX7x9DyjYT1u5QxHekfjHwYJjuZnUhfjXfeASSD8Zz8m6khZZbEO/UH5KqWBuk
         xVpMRpo0rVFzcI06PS2zywBRpNKUFsDvA9t35lC85WL1xL+29UqDZ1xcXsWkRyLBdOtY
         /MCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558061; x=1799162861;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yaeaYZDuw4odcJmuDtqyfbvOvn9ct/umHwFVtokskio=;
        b=1AlMibfAIU02CsOXD3GNmcYLUUak40JAXNB+z9Dzhq6FFhXJepeCBlLxqyeolzWm+n
         KwDJa7BX9KMsfck41U3t9iJpdTv/1EKxW7aYr88Tbq2fXf7r1KvqbN6Z19rhKZ9c7BrJ
         rxWs05DxtWmTZQRXH+LsvGFcSMj3LFjQIhXGSBIgKSDsVzFtWr57HRWwrtRdQssLBg2F
         WSlJ2RQmYdIwoTlqE6GJ+QeAFxxM4rHRVAQJyBTYc7Sepycf7Tm3SkQqDo21F4cf0b2G
         4GV8epA9OGxCGDUZhEnqXPZgLKgQk4Cbc5BB6kWQvXRDH/sc29ShDXaxg449W5AGQct9
         vjdw==
X-Forwarded-Encrypted: i=1; AL+hErEXr8iFodYNdP6hpj6saJWRnpLpR9DZ93vsFe5iHh4nj8YlqAeh2dsaIYWs3Kmp2ufP7buEzw1EOBtj@vger.kernel.org
X-Gm-Message-State: AB4q+uGTSjLITnfjGoDck8KdI4aEZ1hvKO4/JPMuNWTi08T7ZYciX4c8
	qCd9ABcH9jkKL22KHmLlW6tPWTyiScAcb39+PjUkzIkcUV0piI77pY+y
X-Gm-Gg: AZFdTZcPO8Nbk//tlfB2gn3p46k2f+SNEiPHJHhfqGvLwMNFfkms0eXtDHX67V6HL2d
	mgQdGfM8vs36kmYyKbLvKGAgg6dSU8QyUOy8hEQN/MhHSis54B3AjbfYejbww3jbq5CtI2yS24H
	FvNkfQvTnrajxTAPC/33mrGNqV6d6SV2w2cbGN5HS17HfOZ9BgZvHdIDoWcNea6EmAI5axSGMPt
	lDb5frZwiNtTknV278Z3jZ4JslIf90l8j2wF+UcbHCpX+J24wMdxUKs11/jO7BtcY1krYME6HTw
	PbdahrJyWutZDfuV4Hgzd2i8EfoxG9UOglrLd9Geug6p5O081KjyOKnFFmPnxP9gbA9b+cbK39T
	v5dNzXC/9jSDxVeSsu790zN8Ik8i9FUL9w/enQMlRVRoJO1o9yyY76tYzNocliOx5klpPUYj3Zj
	bbKsaSPJ8NozrUEAYvgHAZQR4I51RaqQoYDgK0Z5Y9lHHBZS/jGftkEpox5FP+XOtECa1a9pEoC
	5vzXLPN/BxErMOwzoTfFegSIMtRMhhnYg4WIeUSweb1pNjYxqRactK9FanWtUJMiiguI4R+i+uO
	yicheEF+nhnNNJ9GDenIWAvRiMfv6SvpDqMSX3Dp7ArmmWtsMnT5SAs=
X-Received: by 2002:a05:600c:4e90:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdcf8b5cbemr383258025e9.16.1798558060925;
        Tue, 29 Dec 2026 07:27:40 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:40 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:23 +0100
Subject: [PATCH 3/4] ASoC: mediatek: mt8188-mt6359: add WM8962 support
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
Message-Id: <20261229-mtkaudio-v1-3-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
In-Reply-To: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=7489;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=PPXzacEvOnXqnUAbqV609qteipcRtnu/FnHx+pHWBZU=;
 b=fmBbfZV7fKqs20xlmjZYeSFznS+EsclzfcWyhmPIHDKNXpkEqNV9U/3CSR4Qn70T+M0Sm9bEu
 uxQemeqZEd2AurOWbIFqJeT428LqESEQx5eB4cfSp/8NeZFkJ8d89pR
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

Add a "mediatek,mt8188-wm8962" card for boards with a WM8962 codec on
the ETDM interfaces. The codec is clocked from the SoC with MCLK set to
256 * fs, for both the CPU and codec DAIs.

The WM8962 has its own "Headphone Switch" control which conflicts with the
"Headphone" pin switch of the existing card and makes its registration
fail. Use a card without it, and expose "Headphone Jack" and "Ext Spk"
widgets for the codec outputs instead.

The WM8962 driver depends on INPUT, so the machine driver which selects
it now has to depend on it too.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 sound/soc/mediatek/Kconfig                |  3 +-
 sound/soc/mediatek/mt8188/mt8188-mt6359.c | 97 +++++++++++++++++++++++++++++++
 2 files changed, 99 insertions(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
index ff2869641a35..8f48dc2d65bc 100644
--- a/sound/soc/mediatek/Kconfig
+++ b/sound/soc/mediatek/Kconfig
@@ -266,7 +266,7 @@ config SND_SOC_MT8188_MT6359
 	tristate "ASoC Audio driver for MT8188 with MT6359 and I2S codecs"
 	depends on SND_SOC_MT8188 && MTK_PMIC_WRAP
 	depends on SND_SOC_MT6359_ACCDET || !SND_SOC_MT6359_ACCDET
-	depends on I2C
+	depends on I2C && INPUT
 	select SND_SOC_MT6359
 	select SND_SOC_HDMI_CODEC
 	select SND_SOC_DMIC
@@ -275,6 +275,7 @@ config SND_SOC_MT8188_MT6359
 	select SND_SOC_NAU8825
 	select SND_SOC_RT5682S
 	select SND_SOC_ES8326
+	select SND_SOC_WM8962
 	help
 	  This adds support for ASoC machine driver for MediaTek MT8188
 	  boards with the MT6359 and other I2S audio codecs.
diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
index 0406e3bcaa40..f719309c07a1 100644
--- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
+++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
@@ -19,6 +19,7 @@
 #include "../../codecs/mt6359.h"
 #include "../../codecs/mt6359-accdet.h"
 #include "../../codecs/rt5682.h"
+#include "../../codecs/wm8962.h"
 #include "../common/mtk-afe-platform-driver.h"
 #include "../common/mtk-soundcard-driver.h"
 #include "../common/mtk-dsp-sof-common.h"
@@ -37,6 +38,7 @@
 #define RT5682S_HS_PRESENT	BIT(1)
 #define ES8326_HS_PRESENT	BIT(2)
 #define MAX98390_TWO_AMP	BIT(3)
+#define WM8962_PRESENT		BIT(4)
 /*
  * Maxim MAX98390
  */
@@ -56,6 +58,11 @@
  */
 #define ES8326_CODEC_DAI  "ES8326 HiFi"
 
+/*
+ * WM8962
+ */
+#define WM8962_CODEC_DAI  "wm8962"
+
 #define SOF_DMA_DL2 "SOF_DMA_DL2"
 #define SOF_DMA_DL3 "SOF_DMA_DL3"
 #define SOF_DMA_UL4 "SOF_DMA_UL4"
@@ -333,6 +340,10 @@ static const struct snd_kcontrol_new mt8188_mt6359_controls[] = {
 	SOC_DAPM_PIN_SWITCH("Headset Mic"),
 };
 
+static const struct snd_kcontrol_new mt8188_wm8962_controls[] = {
+	SOC_DAPM_PIN_SWITCH("Headset Mic"),
+};
+
 static const struct snd_soc_dapm_widget mt8188_nau8825_widgets[] = {
 	SND_SOC_DAPM_HP("Headphone Jack", NULL),
 };
@@ -973,6 +984,60 @@ static const struct snd_soc_ops mt8188_es8326_ops = {
 	.hw_params = mt8188_es8326_hw_params,
 };
 
+static int mt8188_wm8962_hw_params(struct snd_pcm_substream *substream,
+				   struct snd_pcm_hw_params *params)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
+	unsigned int mclk = params_rate(params) * 256;
+	int ret;
+
+	ret = snd_soc_dai_set_sysclk(cpu_dai, 0, mclk, SND_SOC_CLOCK_OUT);
+	if (ret) {
+		dev_err(rtd->dev, "failed to set cpu sysclk: %d\n", ret);
+		return ret;
+	}
+
+	ret = snd_soc_dai_set_sysclk(codec_dai, WM8962_SYSCLK_MCLK, mclk,
+				     SND_SOC_CLOCK_IN);
+	if (ret) {
+		dev_err(rtd->dev, "failed to set codec sysclk: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static const struct snd_soc_ops mt8188_wm8962_ops = {
+	.hw_params = mt8188_wm8962_hw_params,
+};
+
+static int mt8188_wm8962_codec_init(struct snd_soc_pcm_runtime *rtd)
+{
+	struct snd_soc_card *card = rtd->card;
+	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
+	int ret;
+
+	/* "Headphone Jack" widget and switch are shared with the headset codecs */
+	ret = snd_soc_dapm_new_controls(dapm, mt8188_nau8825_widgets,
+					ARRAY_SIZE(mt8188_nau8825_widgets));
+	if (ret) {
+		dev_err(rtd->dev, "unable to add Headphone Jack widget, ret %d\n", ret);
+		return ret;
+	}
+
+	ret = snd_soc_add_card_controls(card, mt8188_nau8825_controls,
+					ARRAY_SIZE(mt8188_nau8825_controls));
+	if (ret) {
+		dev_err(rtd->dev, "unable to add Headphone Jack controls, ret %d\n", ret);
+		return ret;
+	}
+
+	/* speaker outputs */
+	return mt8188_dumb_amp_init(rtd);
+}
+
 static struct snd_soc_dai_link mt8188_mt6359_dai_links[] = {
 	/* FE */
 	[DAI_LINK_DL2_FE] = {
@@ -1320,6 +1385,18 @@ static struct snd_soc_card mt8188_mt6359_soc_card = {
 	.fixup_controls = mt8188_fixup_controls,
 };
 
+static struct snd_soc_card mt8188_wm8962_soc_card = {
+	.owner = THIS_MODULE,
+	.dai_link = mt8188_mt6359_dai_links,
+	.num_links = ARRAY_SIZE(mt8188_mt6359_dai_links),
+	.dapm_widgets = mt8188_mt6359_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(mt8188_mt6359_widgets),
+	.dapm_routes = mt8188_mt6359_routes,
+	.num_dapm_routes = ARRAY_SIZE(mt8188_mt6359_routes),
+	.controls = mt8188_wm8962_controls,
+	.num_controls = ARRAY_SIZE(mt8188_wm8962_controls),
+};
+
 static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data, bool legacy)
 {
 	struct mtk_platform_card_data *card_data = soc_card_data->card_data;
@@ -1330,6 +1407,7 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 	bool init_nau8825 = false;
 	bool init_rt5682s = false;
 	bool init_max98390 = false;
+	bool init_wm8962 = false;
 	bool init_dumb = false;
 	int i;
 
@@ -1395,6 +1473,13 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 					dai_link->exit = mt8188_headset_codec_exit;
 					init_es8326 = true;
 				}
+			} else if (card_data->flags & WM8962_PRESENT &&
+				   !strcmp(dai_link->codecs->dai_name, WM8962_CODEC_DAI)) {
+				dai_link->ops = &mt8188_wm8962_ops;
+				if (!init_wm8962) {
+					dai_link->init = mt8188_wm8962_codec_init;
+					init_wm8962 = true;
+				}
 			} else {
 				if (!snd_soc_dlc_is_dummy(dai_link->codecs)) {
 					if (!init_dumb) {
@@ -1457,11 +1542,23 @@ static const struct mtk_soundcard_pdata mt8188_es8326_card = {
 	.soc_probe = mt8188_mt6359_soc_card_probe,
 };
 
+static const struct mtk_soundcard_pdata mt8188_wm8962_card = {
+	.card_name = "mt8188_wm8962",
+	.card_data = &(struct mtk_platform_card_data) {
+		.card = &mt8188_wm8962_soc_card,
+		.num_jacks = MT8188_JACK_MAX,
+		.flags = WM8962_PRESENT
+	},
+	.sof_priv = &mt8188_sof_priv,
+	.soc_probe = mt8188_mt6359_soc_card_probe,
+};
+
 static const struct of_device_id mt8188_mt6359_dt_match[] = {
 	{ .compatible = "mediatek,mt8188-mt6359-evb", .data = &mt8188_evb_card, },
 	{ .compatible = "mediatek,mt8188-nau8825", .data = &mt8188_nau8825_card, },
 	{ .compatible = "mediatek,mt8188-rt5682s", .data = &mt8188_rt5682s_card, },
 	{ .compatible = "mediatek,mt8188-es8326", .data = &mt8188_es8326_card, },
+	{ .compatible = "mediatek,mt8188-wm8962", .data = &mt8188_wm8962_card, },
 	{ /* sentinel */ },
 };
 MODULE_DEVICE_TABLE(of, mt8188_mt6359_dt_match);

-- 
2.43.0

