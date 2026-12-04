Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399622;
	b=X8hMygayQ/rdxnBd+/eaGDgSKVDAU7fS8EcMFo04WYpliYfJTkiRZHMpndWMJWlWFng9
	 +wX3TsytVB1RCE1lv6StkBG7bZByJUzBrc3K2Ez01Lc2o38OodAQInFtfWrvQgk6OWESD
	 AwrYwfLkGGqcXxbumLluIuZ0X3JeQYcKVKuaTD/rs173j+VnGqIGpSGA3oe1rgLtZxeZf
	 f1H6iWomAP4ovDBAsClO7U66DXEYiNDHLpe2RpbAIMUy+SbVXz2CULoQ0FYmm1nRDGZEg
	 Fe263HpZhVnsPQ8BJuRkD5CRbqpSK4T8kixhwr+gTnfD42k6Pq1biSUOl05sdNplzNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EHJvKIQLqWLk79yNWgc+LZBLLQ5l6Gz9akyPDUp5syc=;
	b=2aL9kGBRsrORqkVqlr5WFtBI75VY5D/IEA35EiHGklt8vYcJXAmYK3krqvhb7FUxycy0
	 2iuvUL/bDfrQYroI3ovHamQe4k3i9/I4oIIsqctmbsXbLxjNooR0YCwH73zgQ5YAHvM63
	 h0Tpu6h+sFOvtQoguS6Wl14QAS7AojVnd1ddjuFvQdrySZ35v7AVgeWu+aK1tC2xZ4Xiv
	 /yszfWVoYnd9XKhQrpPeCyNG6/oYwH4QQvXE3S9gmeYVPp1ZSozIRmq8DUNQfwRnLratp
	 A+cVjTmy59AvY6mU5pxCybyIOikuoRJlOOo0UKZ+tQ9RCgfwkieEkU2qeskjrwFCEbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BzAlVU+m;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB3E606BB19
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB3E606BB19
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BzAlVU+m
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso492892f8f.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399621; x=1797004421; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EHJvKIQLqWLk79yNWgc+LZBLLQ5l6Gz9akyPDUp5syc=;
        b=BzAlVU+mGcsDnLSI5f98Rdbuo3FjcGr4+hfr85DlF1XFGLBDGmJfM67Kpt69jjfoKG
         JoxKjZXIGJD39Xm056HVvP11pi0rpFHJOvNR+3LXSCrW/qMh0sOJJtfJWwl394wF90V4
         hjQNJRDHpzhSF/wGhKLYslxLn+IKJ4Su4ek2Xtg33kEoGBJG16UmWq4Jsbe7Rx0IWMtR
         p8fMzyBc6xANzqQSkaaXMrcXqgY/ada30ZQ0arzvWAUDFdAswaEzFl6S5QTKVouac70o
         Ga58D+jbh+yH+SyC6iESgVWdXKPxHWVwHSJVRgFaq45KTE15gc1hG3ZQ4eQH/FD8bBZ+
         URkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399621; x=1797004421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EHJvKIQLqWLk79yNWgc+LZBLLQ5l6Gz9akyPDUp5syc=;
        b=zCwc3XkGxC+N1vpru3gsAm3Aw4DvDdux15mjU573Ex+ezsSrXEJmbinyephoea0nhy
         9O9AkC7WUElstrhSRNzV1R0GnNp51z4s+cTN/5FZ7gJcabte3yWwRrpu/YbLLqdPutc2
         GmaFHdz5W97sVWwiw/OAgeMoChuydg6g3CqBwT+yCTLQi5ro6/RDBqTKjfVLyWryB6Mr
         wkuJHBbbrzELZ9H9Jk0iRqAv90u10T5Ujtp/UvqgKX14bjvJEen4ICp30ZL/Uo/gs2BU
         pCC1aDgErAV6CDGViXBqrRs0PTPlb4QbBY5PnaW9aO2cuXO9AMkmH51BYYd9PXFwL5Q3
         Wo9A==
X-Forwarded-Encrypted: i=1; AL+hErF8HDzvawbDHFFKE6zNa+1nh3eLWrONxhGrakw1k/2U8ecqo1tG9SXYKCNakGbD3l/DobvR3USS+Yji@vger.kernel.org
X-Gm-Message-State: AB4q+uFy6sg/RWkiYXtQ9rZOFv8ZEc4qMXpxOblpVz9ChkhzveNgvLaB
	wCFWBQ7lrADB70EuP1TYQGy5csl9IX6DdU+8VPI4SMRW5ovEtdtvgTPpO0TCw6zZ9+oy4ONzkVW
	mUGT1
X-Gm-Gg: AZFdTZelnYiHp5dv3Dv3W6IQh5E+bK5QHvVoMBaAm7QJxnX+BzqVES7k1vHtshbj83I
	o+aFln/736kcwx9yIO1IXFKS34MxBQTYs83DOpdQpG/i93Dx0oaeVqBpv0ejKIKxl+4E7ew/Da4
	iIjYo3VpPlDbMTO2mCq6RTLTLiOJH9/ySfGVGOCSTRFrjDURxfbVg9iScwx02TyyywtC66X951g
	4KbTFXew9Qgywu3JraVpEOLzkR94syqe7qiTm4mmy7m0rSOKk+MUQ1o8h0Xo4vkHjIGdPry4TgN
	IK8BSxNtCcjb078B4zjpyweu++J5ZcyEiIG8ic438ilP5BOtReRLjbhxjwcM7wu7UD7jfIS85E9
	4kYgTniI5Bb+ic0ExAsm7+QBaIn4Sik6sY8IP6gVtfoRU0wCuFUZ3g4wPeVQYbH+pN13jSBpAD3
	I1tmUXtNkpw4ewFM0aLbD4dA1hYdisAgf44LYc3xPw/l3nHDCEsXvjSfLgIT/mFvUOIYPGPQEyq
	xrRlfD08RM50BS+HHcRcmgpqHMf/IBWzJ/dNso7XwUDqClBE1KMJduhOgAwYl+r/Ncmmkqm9op+
	24rQuGRN3g7tyQlg/9EmNSUwyxnCXv3Gw/7qWgl1aDvPw2ShMw==
X-Received: by 2002:a05:6000:299c:10b0:4d1:73e9:44c2 with SMTP id ffacd0b85a97d-4d1eb8cc8aemr3677725f8f.54.1796399620389;
        Fri, 04 Dec 2026 07:53:40 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:39 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:27 +0100
Subject: [PATCH v3 19/19] ASoC: qcom: sc8280xp: allow using the sc8280xp
 card with lpass-cpu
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
Message-Id: <20261204-topic-sm8650-el2-v3-19-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6453;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=JGw0qD8rGUl5G85DJJqtBkRC8xyKsG6TYJSmel2fP6U=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHxRMfnKsuJ6LNUFuoUFYnrl5Hez5td/6ineeCn
 ysbhS8CJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh8QAKCRB33NvayMhJ0YR3EA
 DBBRw2AyyKmr9r8NU6xL+z4eSTtLGTKp/2ijGIvPDtne4a9CtHh/DmLgO0X5GFCWXGsCwTlEZjCose
 XHRbqrLQOdai+mTPsGJsEOKN3BVguSRIunjfPMGynhrHZFzqfVyZ6yoDbnK4WpZXYcrJl2SoWMMtBh
 mlLHFBHHEgP3dVUHJKQM95XhUhjqM8mdWYHIWNDFuzaPcQL1aRPjiHZEwTH6IC9cpMGV5akLlqQGp3
 CZ8xrlVtM7vBWeghTGol20/Gwbs42+MVgkuuHDYDy3/nOdW/KbukrUBQGHZm1Rykjo08TlkzrE9eRc
 CDymAWw9lnlbbbb6RoqWCQ9o6tZVBXwqm2dVIjChEv3tB50qlZOhw32JDSX7jm5u6oCVULCxq4/HMC
 7A7ychOHhRWZ+9p7FZUzOUvPuwA3GCHCHnOKL73ojCoBPU8M8ttlgpsSqDGyS4zA3hjYBoPp1ChIKk
 TpMeQMptMSITPM1H2h+FqCGOMXWnIMxS0TMOantDgkNp82XVKgS5Zxk8iEA7q0v3/lyDB+XOXJktrY
 H2gb49hE1haqYx0yGXUh/iEr85vqguD7DHGxH1WiDXwhrcKL4X8ZrnlBH4zBcnVy5k6Bk5ZnFj0bUm
 9fFYAwv3RhemhDyj0tiE6VVLrv4IuDJ1VvGbE+S2B3X91M0dACA33COq/t7g==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

When the ADSP is not used, the sound card links use the LPASS CPU dais
directly, those links are neither DPCM frontends nor backends.

The LPASS CPU dai ids from qcom,lpass.h overlap with the DSP dai ids
from qcom,q6dsp-lpass-ports.h, so add separate init and ops callbacks
for those DSP Bypass links and keep the DSP backends handling unchanged,
allowing the sm8650 sound card bindings to work with either the
Audioreach or the lpass-cpu interfaces.

Also attach the WCD jack to the LPASS CPU TX codec DMA dais on the
DSP Bypass links in qcom_snd_wcd_jack_setup().

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.c   | 45 +++++++++++++++---------
 sound/soc/qcom/sc8280xp.c | 88 +++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 116 insertions(+), 17 deletions(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index 77845d43c219..4b7cda8070b3 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2018, Linaro Limited.
 // Copyright (c) 2018, The Linux Foundation. All rights reserved.
 
+#include <dt-bindings/sound/qcom,lpass.h>
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <linux/module.h>
 #include <sound/jack.h>
@@ -420,26 +421,36 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 	if (rval)
 		return rval;
 
-	switch (cpu_dai->id) {
-	case LPI_MI2S_RX_0:
-	case TX_CODEC_DMA_TX_0:
-	case TX_CODEC_DMA_TX_1:
-	case TX_CODEC_DMA_TX_2:
-	case TX_CODEC_DMA_TX_3:
-	case VA_CODEC_DMA_TX_1:
-		for_each_rtd_codec_dais(rtd, i, codec_dai) {
-			rval = snd_soc_component_set_jack(codec_dai->component,
-							  jack, NULL);
-			if (rval != 0 && rval != -ENOTSUPP) {
-				dev_warn(card->dev, "Failed to set jack: %d\n", rval);
-				return rval;
-			}
+	if (qcom_snd_is_dsp_bypass_link(rtd)) {
+		switch (cpu_dai->id) {
+		case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX3:
+			break;
+		default:
+			return 0;
+		}
+	} else {
+		switch (cpu_dai->id) {
+		case LPI_MI2S_RX_0:
+		case TX_CODEC_DMA_TX_0:
+		case TX_CODEC_DMA_TX_1:
+		case TX_CODEC_DMA_TX_2:
+		case TX_CODEC_DMA_TX_3:
+		case VA_CODEC_DMA_TX_1:
+			break;
+		default:
+			return 0;
 		}
+	}
 
-		break;
-	default:
-		break;
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		rval = snd_soc_component_set_jack(codec_dai->component,
+						  jack, NULL);
+		if (rval != 0 && rval != -ENOTSUPP) {
+			dev_warn(card->dev, "Failed to set jack: %d\n", rval);
+			return rval;
+		}
 	}
+
 	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_setup);
diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index f655b3ae1d5b..89f14d435005 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 // Copyright (c) 2022, Linaro Limited
 
+#include <dt-bindings/sound/qcom,lpass.h>
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -385,6 +386,37 @@ static int nord_snd_init(struct snd_soc_pcm_runtime *rtd)
 	return 0;
 }
 
+static int sc8280xp_lpass_snd_init(struct snd_soc_pcm_runtime *rtd)
+{
+	struct sc8280xp_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct snd_soc_card *card = rtd->card;
+
+	switch (cpu_dai->id) {
+	case LPASS_CDC_DMA_WSA_RX0:
+	case LPASS_CDC_DMA_WSA_RX1:
+		/*
+		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
+		 * to reduce the risk of speaker damage until we have active
+		 * speaker protection in place.
+		 */
+		snd_soc_limit_volume(card, "WSA_RX0 Digital Volume", 81);
+		snd_soc_limit_volume(card, "WSA_RX1 Digital Volume", 81);
+		snd_soc_limit_volume(card, "SpkrLeft PA Volume", 17);
+		snd_soc_limit_volume(card, "SpkrRight PA Volume", 17);
+		break;
+	case LPASS_DP_RX:
+		return qcom_snd_dp_jack_setup(rtd, &data->dp_jack[0], 0);
+	default:
+		break;
+	}
+
+	if (data->priv->wcd_jack)
+		return qcom_snd_wcd_jack_setup(rtd, &data->jack, &data->jack_setup);
+
+	return 0;
+}
+
 static int sc8280xp_snd_hw_params(struct snd_pcm_substream *substream,
 				  struct snd_pcm_hw_params *params)
 {
@@ -549,6 +581,58 @@ static const struct snd_soc_ops sc8280xp_be_ops = {
 	.prepare = sc8280xp_snd_prepare,
 };
 
+static int sc8280xp_lpass_snd_hw_params(struct snd_pcm_substream *substream,
+					struct snd_pcm_hw_params *params)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct sc8280xp_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
+	int mclk_freq = sc8280xp_get_mclk_freq(params);
+	struct snd_soc_dai *codec_dai;
+	int ret, i;
+
+	switch (cpu_dai->id) {
+	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
+		for_each_rtd_codec_dais(rtd, i, codec_dai) {
+			if (data->priv->codec_dai_fmt) {
+				ret = snd_soc_dai_set_fmt(codec_dai,
+							  data->priv->codec_dai_fmt);
+				if (ret && ret != -ENOTSUPP)
+					return ret;
+			}
+
+			if (data->priv->codec_sysclk_set) {
+				ret = snd_soc_dai_set_sysclk(codec_dai, 0, mclk_freq,
+							     SND_SOC_CLOCK_IN);
+				if (ret && ret != -ENOTSUPP)
+					return ret;
+			}
+		}
+
+		/* The LPASS CPU dai sets its bit clock from the hw params */
+		if (data->priv->mi2s_mclk_enable) {
+			ret = snd_soc_dai_set_sysclk(cpu_dai, LPASS_MCLK0, mclk_freq,
+						     SND_SOC_CLOCK_OUT);
+			if (ret)
+				return ret;
+		}
+		break;
+	default:
+		break;
+	}
+
+	return 0;
+}
+
+static const struct snd_soc_ops sc8280xp_lpass_ops = {
+	.startup = qcom_snd_sdw_startup,
+	.shutdown = qcom_snd_sdw_shutdown,
+	.hw_params = sc8280xp_lpass_snd_hw_params,
+	.hw_free = sc8280xp_snd_hw_free,
+	.prepare = sc8280xp_snd_prepare,
+};
+
 static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link *link;
@@ -570,6 +654,10 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 			link->exit = sc8280xp_snd_exit;
 			link->be_hw_params_fixup = sc8280xp_be_hw_params_fixup;
 			link->ops = &sc8280xp_be_ops;
+		} else if (!link->dynamic) {
+			/* DSP Bypass link, neither a DPCM frontend nor a backend */
+			link->init = sc8280xp_lpass_snd_init;
+			link->ops = &sc8280xp_lpass_ops;
 		}
 	}
 }

-- 
2.34.1

