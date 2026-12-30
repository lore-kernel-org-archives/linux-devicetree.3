Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620253;
	b=lI9Vgx2bAX5qlC6/VrD7FgSKmcwvEEz8aLZy5ArTdHT4X59HeVoyie1iFXwnETzFtzbe
	 FKm7tle1I9Z9qZPYX0be555GtDoNulvBpqne2ORf7QPMvDnxTyHlLkSCwQQDRe3DT4cY9
	 uS0o3HBdA4bmlJ2MSNK+vVVI7gri8XZr+Sj9rBfrVA2l6zpwG0WaY8fdW/xMHhQo4PkUV
	 SU4ztROo1YrEiTKHuwNPx50QxoQNzCCnB7z5h2M/vz8uDihh8/5wrdyFdizSoVeuB5i2F
	 IMgwo6UNmVuwQVH/RuacNziZRcc+JiOdZ4uDD7fD6BGG58y6puYwikaDfz2GVnbFZIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=e4pUUVOtPQEa4odkADAmsxntDR4qpgN46/iWwXVWhl0=;
	b=RN1M66Pg8AyHnRRO/3fUZ54wxdy3T735ho7dhoWRA6qQ6BG+vhGfLikx7UGlmCpvfdDF
	 B94IEddHqaZp+jtViiqtCyfwJCAABsv19hLowxla8lFe1XPySEMmc2nxn/C8OwLJcbygv
	 cho1147scx9S6DFO6xtjQ2gtzoHzCKHRRPVYANb5jwR17uJL9QDyvYoRFa8Q8kxivKc5y
	 jKb/W8q1wT/KezjTbckxcIScR2afT9qHesNZSyv1MpyMQJaPMi3SyUO08jIescvSeEt88
	 Y5AUf21qyT1HxW3NGH8bgxkG8/IbVujwhx7cdebcXoCmcGKVqOHudVXESEjUAJTGbPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwFNM+gM;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45814606A68F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45814606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwFNM+gM
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so4415320f8f.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620251; x=1799225051; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4pUUVOtPQEa4odkADAmsxntDR4qpgN46/iWwXVWhl0=;
        b=wwFNM+gMpVaawcXgFSb0bHbmHtquzgV4ekBYcykeDbpTFxkX5dVs9IkIxZhS3fGbjp
         6914x9vMWu4WyvbXnFPjpwxqxSuUtBmmnjXPUM+MA/r599itaYViBQPdos4r9R2C9KBf
         l/iGNqVnITAnAqr+f6KNTPDR1bB0GIHq/TzemZwXWLYnXPLHXyaQcH9tmW4JEF9Hx/oj
         IH3haycCXhCFI6P04/NH3xyh52U68L2HDkqV3C5xZBFEEREcDVrgG+wHRkYSMi+URPPB
         cbBHyBIvJifXl0zLKnfmAj4zgfg/QNLR9HBndVJ1OKeSSQJq9DgHVpkGGqTVtbR6JLHz
         r6xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620251; x=1799225051;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e4pUUVOtPQEa4odkADAmsxntDR4qpgN46/iWwXVWhl0=;
        b=iXWNwwkP7dfD3bHMWUKWPT4cedoO981R/8qLFkXHPU6y2oE+r6z3ei5w1lpjg4fA5N
         8diGKAIuX4XnFqIm8Cv6RkUDIuZLC7wo0MAyLaxOsItMd4YzUkiyAfcUBIxkwvkItIeJ
         h5GBhVBCXSDOrojlhyDKuC4t2HJWAfuLXuWO4oSQpLjeU2rszxPvsAyVxYuZzt/kGjNn
         HFZV8EOA/hTTkXJD6lAB6tlH3ZXNNAe0uVQYjCOURanEbAhHDUDxX/G2OW5bGljW8tXI
         ulfC1gk5KByNqnOVJRZIKDZxOtyDegFtpqlTp41jhUnBQ9Qmx4AHHqIDqgsjA15v7CzZ
         JCUQ==
X-Forwarded-Encrypted: i=1; AL+hErF2WPM0c5baN2UPJzWHTJYg2x2U64PCcKqWAaN4+WuogbDSifgl+lX1HD30YrKNn6aNCwe53/Zm/Bxn@vger.kernel.org
X-Gm-Message-State: AB4q+uEjqFWmv0f16v9RaMqqczj6XJvxcj29ACTrguXNIrAFGOLnDa74
	ZTa6W/HmWkKCsNQKGyCaZLhk/75oFHyskc+tenMUfH0bEAPOdprXb42PUt3zpLyJ0n8=
X-Gm-Gg: AZFdTZfpehKeVXe5+p4zz+ASkPvYlbA0ozrIBjy8qczKU4at/dRqYy2+wor5owebFNK
	urBXwco+D9QASycHZAPFiVcvgwbMtrqpnOCtU/Bsupew+9ybmR3xf3zTK2HoMR5jlAzkBa7w8s0
	+2t0v3VMT13vIfosmbpfPYnA7CiMZE2wMeDyJiyR/lJzdgRW8E4wvAuDMl5Ers34fT08UK8jjY9
	spaB+oN4C+4sJUqfk63pp12ZMMaagVk0IMRUeNgcUvwZAy1EaG06zcwNBcyNIUxTBHYjbizSQ9m
	Xa8EdirjmRDE8DiYYs5xIRalPmsgynneMLVtsiT/6TiL+NGr1sAicdSADSUxvjWag0l3i1Axfkh
	hPNebPvDE3MCaoNEON0QVOiZCFldV+hMn15G7hYZR7Xcn8MQVWw34CW/Ddr2jNGXY/uDZ5CNjq8
	rPBHYa/4QxDWXJBmphdiHjABFI9J0WYUulvpVZyIDkeg6npaqXCvYBAHh1w1VROBw6A4UePSUOS
	p0ArNwFFe3cUQYnxMMWbSMvbjIcmc0QyAEK7vGQt6Zb1hWjZB6wgaomyOZcQ31coS9fFDy1KyCO
	Nb4TE4yqFBueKDdeFwbM+qHgpaTr6Mik1YN3mi+BweUXpBW2bhA07A==
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr409317155e9.24.1798620251459;
        Wed, 30 Dec 2026 00:44:11 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:5f3f:9d9e:f00:5c36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm693728185e9.7.2026.12.30.00.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:44:11 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Wed, 30 Dec 2026 09:44:05 +0100
Subject: [PATCH v2 2/3] ASoC: mediatek: mt8188-mt6359: add WM8962 support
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
Message-Id: <20261230-mtkaudio-v2-2-ebe7539ac293@gmail.com>
References: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
In-Reply-To: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620249; l=8638;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=zVA64ooYhw+NV0pI9uAwH8nEnC0CYtQcOooghr4S5WQ=;
 b=2wsyXZ1lzG/bc7ZEULls1LFf2JfLJysLQPGC49t2hLgx14Kr11jUZ6DoUgSe8GhHGhkuENnPq
 /VEssk80vwvACl6So/QHFWJ3JrOcsYXbvoQFlz7HyV8J58T5Camc7pt
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

Add a "mediatek,mt8188-wm8962" card for boards with a WM8962 codec on
the ETDM interfaces. The codec is clocked from the SoC with MCLK set to
256 * fs, for both the CPU and codec DAIs.

The WM8962 has its own "Headphone Switch" control which conflicts with the
"Headphone" pin switch of the existing card and makes its registration
fail. Use a card without it, and expose "Headphone Jack" and "Ext Spk"
widgets for the codec outputs instead.

To avoid a dependency on INPUT, the SND_SOC_WM8962 is only implied.

Updated mt8188_dumb_amp_init to avoid double registration of the "Ext
Spk Switch" in case some devices want to use 2 different amps/output.

Setting ignore_pmdown_time by default to ensure the MCLK is always
updated to avoid conflicts when switching frequencies.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 sound/soc/mediatek/Kconfig                |   1 +
 sound/soc/mediatek/mt8188/mt8188-mt6359.c | 108 +++++++++++++++++++++++++++++-
 2 files changed, 108 insertions(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
index ff2869641a35..48c50b9ee0db 100644
--- a/sound/soc/mediatek/Kconfig
+++ b/sound/soc/mediatek/Kconfig
@@ -275,6 +275,7 @@ config SND_SOC_MT8188_MT6359
 	select SND_SOC_NAU8825
 	select SND_SOC_RT5682S
 	select SND_SOC_ES8326
+	imply SND_SOC_WM8962
 	help
 	  This adds support for ASoC machine driver for MediaTek MT8188
 	  boards with the MT6359 and other I2S audio codecs.
diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
index f07aeb637108..18b58428e8cf 100644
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
@@ -687,6 +698,9 @@ static int mt8188_dumb_amp_init(struct snd_soc_pcm_runtime *rtd)
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
 	int ret = 0;
 
+	if (snd_ctl_find_id_mixer(card->snd_card, "Ext Spk Switch"))
+		return 0;
+
 	ret = snd_soc_dapm_new_controls(dapm, mt8188_dumb_spk_widgets,
 					ARRAY_SIZE(mt8188_dumb_spk_widgets));
 	if (ret) {
@@ -973,6 +987,60 @@ static const struct snd_soc_ops mt8188_es8326_ops = {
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
@@ -1289,7 +1357,8 @@ static void mt8188_fixup_controls(struct snd_soc_card *card)
 	struct mtk_platform_card_data *card_data = soc_card_data->card_data;
 	struct snd_kcontrol *kctl;
 
-	if (card_data->flags & (NAU8825_HS_PRESENT | RT5682S_HS_PRESENT | ES8326_HS_PRESENT)) {
+	if (card_data->flags & (NAU8825_HS_PRESENT | RT5682S_HS_PRESENT |
+				ES8326_HS_PRESENT | WM8962_PRESENT)) {
 		struct snd_soc_dapm_widget *w, *next_w;
 
 		for_each_card_widgets_safe(card, w, next_w) {
@@ -1299,6 +1368,9 @@ static void mt8188_fixup_controls(struct snd_soc_card *card)
 			snd_soc_dapm_free_widget(w);
 		}
 
+		if (card_data->flags & WM8962_PRESENT)
+			return;
+
 		kctl = snd_ctl_find_id_mixer(card->snd_card, "Headphone Switch");
 		if (kctl)
 			snd_ctl_remove(card->snd_card, kctl);
@@ -1320,6 +1392,19 @@ static struct snd_soc_card mt8188_mt6359_soc_card = {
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
+	.fixup_controls = mt8188_fixup_controls,
+};
+
 static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data, bool legacy)
 {
 	struct mtk_platform_card_data *card_data = soc_card_data->card_data;
@@ -1330,6 +1415,7 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 	bool init_nau8825 = false;
 	bool init_rt5682s = false;
 	bool init_max98390 = false;
+	bool init_wm8962 = false;
 	bool init_dumb = false;
 	int i;
 
@@ -1392,6 +1478,14 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 					dai_link->exit = mt8188_headset_codec_exit;
 					init_es8326 = true;
 				}
+			} else if (card_data->flags & WM8962_PRESENT &&
+				   !strcmp(dai_link->codecs->dai_name, WM8962_CODEC_DAI)) {
+				dai_link->ops = &mt8188_wm8962_ops;
+				dai_link->ignore_pmdown_time = 1;
+				if (!init_wm8962) {
+					dai_link->init = mt8188_wm8962_codec_init;
+					init_wm8962 = true;
+				}
 			} else {
 				if (!snd_soc_dlc_is_dummy(dai_link->codecs)) {
 					if (!init_dumb) {
@@ -1454,11 +1548,23 @@ static const struct mtk_soundcard_pdata mt8188_es8326_card = {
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

