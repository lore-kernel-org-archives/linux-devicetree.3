Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302064;
	b=tcjKlJZ1eu12A5CEQtyHjswEYFi9jiy/7kUpq9/4tO7RrZ1zS+v3r9/9TqMr1VlPtEvy
	 In6LEshXP669wrWvEvqa51qkjd7dSRuN8jkxPlgcWSLQA6N5hUa4o2kFALwJeSim3hfa0
	 ajHdfx8GBUCZ4JVxl0Uk6kH+IGKvLPBrlOzKi0PQpoaJoDVbmp76whLMtkKsr8cBBKLyp
	 F19+KF2V52JaQoD0vhZ6+T++XZ19TaPjXjWFrQ4Wiw1MgX7qVXTLxHLOEbFCOxTMwXNyx
	 vfqMrGDkTNiA4GE4i3WbJK+lN8ypYBtuenQ1IZooMCjMDeigxvjFz79WImc0ddQGiMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=js2z4ZYpODRpIRv3LwT6OYxBdphkEZMHOBzyyHho9G0=;
	b=ebMjtBG2+Bxtb4eXxRxLZn6kDy75/+rST2GmiiGSAzq2rJklDC1YjVrHljmcNUO3bL+0
	 Tu4kE58c64R3LQD0CYAPn4AbW7qjhX+USLJgsP8UecdlNNMS3EjbqfBFOxQbbzVIPI8no
	 RBHLmhcqNs3v9LCHab0nj4wd1cO4LDUZIDHy899RyckgAlWxAb3wWACD8BjHLxFFYTrTE
	 r8+uhzVjrtKguRxdIYDt/acLZVviOhaUVMZrOrSc6JOe84eYGicL2g9CACJU+YaU9wp0q
	 Zs3vQL6LxthxoVx4K0TeLvj/oR5jW639k4r1SIiFWKaq6q/u8cik+fGdHEcQlFpQIOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GM/joMze";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BAE606A682
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BAE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GM/joMze
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso6364276f8f.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302063; x=1796906863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=js2z4ZYpODRpIRv3LwT6OYxBdphkEZMHOBzyyHho9G0=;
        b=GM/joMzeMR43+PoTo4eoi1rjm+GckS0FsxcO/p+n5ceLFeJfh4neArCW3F62vBa6kA
         xEEXzwAG6xkcrzi+cPs1XS0L77JYCjsoOE48w21+qrzl5wWa5xxa/zK56S3pF7oXQhaj
         4+9cgXwJzod0YolI6iVojEf9tJaz0KkTtK/XPhDMSFmlrJgQLX9yWwavf6LYP/SNV4z3
         37rL+CVwwRC5ncZA9GHAWOVafmuOpJvTuJL5Bv96o/WoFWbnRrsXFtXqJsduY6ARSUrK
         HsxS5ryoVvOulN6crU+4KFdU2JltapBK1Ksn3611EWBlyM+JgtdyZQqsnjwcIjt4cUR6
         flCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302063; x=1796906863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=js2z4ZYpODRpIRv3LwT6OYxBdphkEZMHOBzyyHho9G0=;
        b=2a6RRt3ijdtZNscifDMHmXKPXJBo5aOhOeiy0NP8Wkkm5BsoUaS8uWIIlyLiHc5Qzl
         coiS2RbH24HxDUnQclwgQTfOAhC16JzGLvMDLGuVV3k9/O8K5JwKta/3UfJi+1jiRrXL
         EMTD+sjuGtjzkRojsoTbvqrFJSPq+tuTWAboZI+JeZVDOkZ0jrY47yuM//479H0KBRK7
         IHEo/Af2IxuxU2FI+RQ4I0MDK2d6KG5mf0XHfnMOVRbTRFW8BUf/BDAXWv12+NeBN+2L
         EncU1R2vaWExl2zFcs0ZxqjOdoDbBOFRAvrDCLhRQn41jQ9+cWSURcJEop7JX6PHAYbS
         KZsw==
X-Forwarded-Encrypted: i=1; AL+hErFue2mhc+yoC2uVtF+zb3EGvQ49vUhc1bhrWC0cudRb+sygodRAjyqpzQFPIKtIliKjfa/Awo5PLQv1@vger.kernel.org
X-Gm-Message-State: APuU4Z9PkwGDIPOxS2Ij6W9YOTv4OZQcYOPt3hsA4JNZhXhbv+mg0HPw
	eIPkZRYCsLy9ZcIvntN6mv9ndEp9/CJT+y9wl/elk43/ZCxRDaDyAdb2
X-Gm-Gg: AZFdTZd3tgCKLN75Sk09JscF5rHukQw/Oc4Z6U+9pDAZsLdtGgEv4sXpZVDp8Yk3Z0A
	gw1g08M/WogFv7DHFC+AtOD2hp0FFhUb7edO60AySghNZW0Q/W9BWC0Czu35oiQQyAceab+cQlD
	7c5DpjBW0sbiKSKIxprFLOK8z0L5BziQTEJP/+UHhVvqmMTd0j2wJjeDpPpeNNaUGEeMqtTMnBx
	WHuUcmILvvyD8q3qB2MHiaMEkLKCv8gKWMvP3ixiuO6OCoo/nh4jQwDQj5tOHsO7pvdjUrSU37K
	iGOgWPRRMeUiZr0r07DTQZ2dfAZQnWADWoZzmgwwkWXM93HKPLOVI2WBqN/0PXPAMVkdy56ZXjJ
	cWtiuAftxUfQzuFDhH6zDwqyDE6d8LLS/2RVPvhMlrFfpWesx3oRpwtW+Hy0DMwa/AnVSQILsMk
	7RfSLJtnkYmjnsTTzp2KAADwpKtJsqslnOomV7VkfXql28u9HgSXniinwV8VwivmsfhVYsR8QoQ
	kH7rpGkUwChPZpve9OWNvlxBMLzL3VyiDMbvevXieiPSusyLjx7pdZQdyM0pKVg4V5f6Nc849+l
	t9XgcDomRKyJq0KMpgNWJt7fOfAiRhKVdXc=
X-Received: by 2002:a05:6000:2512:b0:4b7:75cf:37fc with SMTP id ffacd0b85a97d-4b775cf386amr57090774f8f.52.1796302062920;
        Thu, 03 Dec 2026 04:47:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:42 -0800 (PST)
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
Subject: [PATCH 7/7] ASoC: nau8810: add MCLK support
Date: Thu,  3 Dec 2026 13:47:33 +0100
Message-ID: <20261203124733.2101884-8-mehmet.fide@gmail.com>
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

The codec needs an internal clock of 256 * fs, which the prescalers can
only divide from MCLK. From 25 MHz, 48 kHz and 44.1 kHz both play at
48.8 kHz.

Handle MCLK in the driver as nau8822 does: when the system clock asked
for with mclk-fs differs from MCLK, make it with the PLL. MCLK is
enabled while the codec is out of standby.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 38 +++++++++++++++++++++++++++++++++++++-
 sound/soc/codecs/nau8810.h |  1 +
 2 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index a27fa63a2887..311dfa8eea74 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -13,6 +13,7 @@
 #include <linux/moduleparam.h>
 #include <linux/kernel.h>
 #include <linux/init.h>
+#include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/pm.h>
 #include <linux/i2c.h>
@@ -608,11 +609,26 @@ static int nau8810_set_sysclk(struct snd_soc_dai *dai,
 {
 	struct snd_soc_component *component = dai->component;
 	struct nau8810 *nau8810 = snd_soc_component_get_drvdata(component);
+	unsigned long mclk_freq;
 
 	nau8810->clk_id = clk_id;
 	nau8810->sysclk = freq;
+
+	if (nau8810->mclk) {
+		mclk_freq = clk_get_rate(nau8810->mclk);
+		if (mclk_freq != freq) {
+			int ret = nau8810_set_pll(dai, NAU8810_SCLK_MCLK,
+				NAU8810_SCLK_MCLK, mclk_freq, freq);
+			if (ret) {
+				dev_err(component->dev, "Failed to set PLL\n");
+				return ret;
+			}
+			nau8810->clk_id = NAU8810_SCLK_PLL;
+		}
+	}
+
 	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
-		freq, clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
+		freq, nau8810->clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
 
 	return 0;
 }
@@ -803,11 +819,26 @@ static int nau8810_set_bias_level(struct snd_soc_component *component,
 		break;
 
 	case SND_SOC_BIAS_PREPARE:
+		if (nau8810->mclk &&
+		    snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_ON) {
+			int ret = clk_prepare_enable(nau8810->mclk);
+
+			if (ret) {
+				dev_err(nau8810->dev,
+					"Failed to enable MCLK: %d\n", ret);
+				return ret;
+			}
+		}
+
 		regmap_update_bits(map, NAU8810_REG_POWER1,
 			NAU8810_REFIMP_MASK, NAU8810_REFIMP_80K);
 		break;
 
 	case SND_SOC_BIAS_STANDBY:
+		if (nau8810->mclk &&
+		    snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_OFF)
+			clk_disable_unprepare(nau8810->mclk);
+
 		regmap_update_bits(map, NAU8810_REG_POWER1,
 			NAU8810_IOBUF_EN | NAU8810_ABIAS_EN,
 			NAU8810_IOBUF_EN | NAU8810_ABIAS_EN);
@@ -922,6 +953,11 @@ static int nau8810_i2c_probe(struct i2c_client *i2c)
 		return PTR_ERR(nau8810->regmap);
 	nau8810->dev = dev;
 
+	nau8810->mclk = devm_clk_get_optional(dev, "mclk");
+	if (IS_ERR(nau8810->mclk))
+		return dev_err_probe(dev, PTR_ERR(nau8810->mclk),
+				     "Error getting MCLK\n");
+
 	regmap_write(nau8810->regmap, NAU8810_REG_RESET, 0x00);
 
 	return devm_snd_soc_register_component(dev,
diff --git a/sound/soc/codecs/nau8810.h b/sound/soc/codecs/nau8810.h
index 33cf0d599c17..c0f81402f293 100644
--- a/sound/soc/codecs/nau8810.h
+++ b/sound/soc/codecs/nau8810.h
@@ -280,6 +280,7 @@ struct nau8810_pll {
 struct nau8810 {
 	struct device *dev;
 	struct regmap *regmap;
+	struct clk *mclk;
 	struct nau8810_pll pll;
 	int sysclk;
 	int clk_id;
-- 
2.56.0

