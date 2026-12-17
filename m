Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499309;
	b=fjXdgCuCGStIZVdL2rgHtldwv0/GSVHgzipUEr2/THI+NBInDxw3CDhcujK/WePIzo5Z
	 3XBjsw4qXmv2p//KujSTdFMzLliSp99lveW+e7XjCWFTF5z4OLVNV2Jq7WZ+d+L0aRsJF
	 Ty9PejP2XrxrKn7uaVyfrE/EtHqy82ylcwTnjoNTo7l1gAFAG2LLeZVh3JYdhFL8itWuq
	 3nouQdZrOclaE410vQPYa2NfmwDECsSQdCgYWbpf9AWS8ChHNPfuTpt5WA+wE7Yzj7C0C
	 662LoXDQ/LtNo0B75yOTRX6PNbRtFG1khWMTbQot5CFz6Vle0TpSHbicMkXs+DHel7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ieJaaOJnVKFHvt+UtuocN1NXDU135i3X7k8b7+vhDkE=;
	b=qdtY8/dPgqQAsLZie0OUnxG+2k4yDw1d6jokpVRfZutfXz60oUQnybtSi/1Lm38djAiA
	 2aw3ZTURWn4noCgbhRSKGA2JFGYJaTVemJ02Flt76ezFgb1h4lWxKWMRepX3qyhfY/kPj
	 PKey1cLWHuqPzSGQig0XI/DgVf6PrSv/yijs8KV/tdjRhrRz1WiAW2ngaKl0ZIQ2zfFN4
	 XsfK1rcI0OwHStTw7TO4phW2+G1ag313rftuViFqzLDZ90TFf4k9dAdjAi7MxQjc9dEpK
	 c/RthGN9g7bMUDI3URdoYDYxKvOoU6Zl6E0n8FX4rHVkB31BbLGcAI9bF1ctPYLJuuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Vt4E6zdQ;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB23E606A681
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB23E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Vt4E6zdQ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso256719f8f.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499307; x=1798104107; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ieJaaOJnVKFHvt+UtuocN1NXDU135i3X7k8b7+vhDkE=;
        b=Vt4E6zdQBbUFhHMCqlXSnqQIwSpfyAtaJjz1G3mLDXSYL7OByGtOWI8RmhQB06aI4r
         zPm37H6bLymQCKBcfB+tJcV2RWnw1pb0fUSbjQtaxpMovI9DJ74xEylayGpg4Pw1kdBW
         9tAn3eIUnbRU9GUVeQ5oWLg5TO6dWEP/uNDjNk8extC00dKHZHLcbGx37cHVs+EI9Gpo
         ZeoZkRsC+LLHMEQXke4MgBL61T7rdb1zJaVmwPX/+czyoUzUcNjScnsrIO1p9wzM7l7I
         sn+yRrRUkVNt/vVgRZ082THDZ2/5R/7/8/5aOchT9UTGOufrKkiRDHRLhWu9I7+xqHa5
         WlBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499307; x=1798104107;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ieJaaOJnVKFHvt+UtuocN1NXDU135i3X7k8b7+vhDkE=;
        b=ePFZOKHxh2IWmB49DSYQuzzedeYa0XlwOvTawVWu0sj3RTLnfbGswo3UPjdRZT4XFe
         wRd55wqa6Xz80gWAV0uj6gMBRgJDWKqHOrVro5df0GJKhBEN/j8GmwDP3yJiIAqiVlWi
         PirfxVkMhRXQGb/PDM+3HHgzu/qjNB3oCVffHJsluOkOCDvSFha22utC2dsVt2noZg6L
         VM3CtAmzupWF+0JCaqXmUCdkUtUAIWO8USrutFKU+yN40FcBHPAizjiSi/Id7QWmbeCm
         6CcFrD36aPDJ38z6+w6dOpSRCSPU5cschzBg3FyBR0WWX5vUU3tk+H14JGFuF4xI6Bch
         Y0yg==
X-Forwarded-Encrypted: i=1; AL+hErHCyXw/eaaLFcdM3GayhwnSvW+GOo1evKSHrNtOHvKP8sfZT3RSOH+J30Kr+NaI1knZNkDxdMF4jzvk@vger.kernel.org
X-Gm-Message-State: AB4q+uFJQZ0Si3RsB48FFfjym6C6XOoUIpLy4QP/1JGyS2tjUrycY6Wk
	/G5oAbk8A9T7EGHclhtPQcdreeGs8bqMZr7BH4gNAjGpvfIiScOD3UdD5MTFyNbcPNM=
X-Gm-Gg: AZFdTZc0Xbi25hx01uAX07B8VpgMVZhxndx+KzugxprYquYrgRTud7xqPCdu4E0Xf1D
	Aj0J96lAhdlPintYlNeTKL5isMJfqW+Nv8EdazssZm7P8ilM9qhmexIF4YEG4qyJYwJO6RlQm2a
	2PriReDZwtQHZ3VEDUpyukG1zjjmMkOiWgEY5Lb/FMfCp2VdAZk0BYsRc8We57A46LWi1To1HCN
	URCi7UzbZE1dfYNmczhEBF92hu+KABUvXs60eXB+XQciQZE1vcbXZc0O82I0F68L2922XR2iJn0
	uzNjXBpkAk749eSCrAa2uvOhDxIFIpMl2ItJDX2iafKwtJZuFYXNXhgAb7Glvo+cIVNUgTP+ZEt
	S2FURgLt83xqquhTPUfCsHYv6nefNyYI+tDjiw/w3WHEmCXuMIc4+3piFQdv+F2GsI2kw1Cz9ZT
	AWkJezNOZRluCmufaNzzcjW8+IaN1s+dOmJJf9KVoe12Qz1/+yrgCz7v9dBokOKVDtY2lw35rII
	+IDTrknabaXcJfNG4UFRCX3UFG90kv2qhZMyCNAus5CAGUX5n2xRCtbk+09GMWEYJZzdn1GYctc
	mP8t4V8+jI2R15ucT9dD2Wi8IsRFdpf4PUmGJtgu6dDjBs370rtxPgEl3SM6hEs5A/kv8ko=
X-Received: by 2002:a05:600c:83c8:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd9e0efe8emr18465335e9.11.1797499306956;
        Thu, 17 Dec 2026 01:21:46 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:46 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:36 +0100
Subject: [PATCH v2 12/15] ASoC: qcom: lpass-platform: fix the interrupt
 handlers race with close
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-12-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Srinivasa Rao <srivasam@codeaurora.org>, 
 V Sujith Kumar Reddy <vsujithk@codeaurora.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9861;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=BguKRVQFRp8V+iwPlcg+kwHP8mzBEArO94U+jg3S39w=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mdHHjXnzVCkXoDCSfeXlwJ+Br6UR/86xF55Fsu
 Q1cCelmJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpnQAKCRB33NvayMhJ0aD3D/
 9vNYl+b5LzxtPG90y88bws1O85H2XDbbcS6kFI3hABNq3y/b700onk5OjCPziwWEvYWpK6xTiEpJjF
 2N8y+c0xc0WCiE1YOhk5Z+blqvgR0h9RXY7uZ4nSadmHylh6EN2NqDGMRJijB9du94KreH3wImMYJx
 65Gv9ITx7SmAhjwDX1QeuoZSVnGsLrbOev12Bt9fmxmHKonyaWSmjTJiN2d08bVk8aJ2xKMp2N77KR
 zX0BHOoqjJuPDOmB2WYnZnZ07iAmYqt8cOOou4ieCddOMaFoYcHUJnVJGcXfHZ64pFqDcRH+AWXqkw
 os6YoYIjhnBcNDjqemF4CVFT8cpCXeuQnoSBVGmo101vdHBRLrIuWSWTLxsgR1KZcPGKHEEqTeSmzV
 d2k9CA5pVQgPuAykO3N5G0TJE3otypYdSuLuqQpNVkwJr6iZuFWYSyZmNh+rIydH5S39kzY8qWvpXV
 lzfMvyECV03pZBzYcY8itR45wEkY/MMzXIZVBsdIXgvKjHqbuueIlCIonMfLYGus9eKtwFy2Y6eUl1
 g62R/XDeMFwAFTnH3ygsHhlIEo1NKGYlJ7SysEsT8VCVW7O52FgDupFVApE5gHeKouVFx7jmvHY39E
 qO32m4IuPL+rjVemdh8Nhk/iDCK6r7Dk6Q3Xh4wwlASWt7RyoMxGnwGoXfLw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The DMA interrupt handlers read the substream pointer twice without any
locking while lpass_platform_pcmops_close() clears it, and nothing waits
for a running handler before the substream runtime is freed, so a late
period interrupt can pass a NULL substream or use a freed runtime.

Load the substream once with READ_ONCE() in the core LPAIF, HDMI, RXTX,
VA and WSA interrupt handlers, only for the channels with a pending
interrupt, clear it with WRITE_ONCE() in close and wait for a running
handler with synchronize_irq() before releasing the DMA channel.

Open also published the substream before the channel and the runtime
were initialized, and left it set when failing, so publish it with
WRITE_ONCE() once open succeeded.

While at it, check the irqstat register read in the RXTX and VA
handlers like the other ones.

Fixes: c5c8635a0471 ("ASoC: qcom: Add LPASS platform driver")
Fixes: 7cb37b7bd0d3 ("ASoC: qcom: Add support for lpass hdmi driver")
Fixes: 7d7209557b67 ("ASoC: qcom: Add support for codec dma driver")
Fixes: e3d64d34720b ("ASoC: qcom: lpass: add support for optional WSA interface")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250234@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 146 +++++++++++++++++++++++++++-------------
 1 file changed, 98 insertions(+), 48 deletions(-)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index 7a264b0abf45..e77103702b92 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -275,6 +275,7 @@ static int lpass_platform_pcmops_open(struct snd_soc_component *component,
 	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
 	const struct lpass_variant *v = drvdata->variant;
 	int ret, dma_ch, dir = substream->stream;
+	struct snd_pcm_substream **slot = NULL;
 	struct lpass_pcm_data *data;
 	struct regmap *map;
 	unsigned int dai_id = cpu_dai->driver->id;
@@ -302,25 +303,25 @@ static int lpass_platform_pcmops_open(struct snd_soc_component *component,
 	case MI2S_SENARY ... MI2S_SEPTENARY:
 		port_id = mi2s_port_id(dai_id);
 		map = drvdata->mi2s_lpaif[port_id]->map;
-		drvdata->mi2s_lpaif[port_id]->substream[dma_ch] = substream;
+		slot = &drvdata->mi2s_lpaif[port_id]->substream[dma_ch];
 		break;
 	case LPASS_DP_RX:
 		map = drvdata->hdmiif_map;
-		drvdata->hdmi_substream[dma_ch] = substream;
+		slot = &drvdata->hdmi_substream[dma_ch];
 		break;
 	case LPASS_CDC_DMA_RX0 ... LPASS_CDC_DMA_RX9:
 	case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX8:
 		map = drvdata->rxtx_lpaif_map;
-		drvdata->rxtx_substream[dma_ch] = substream;
+		slot = &drvdata->rxtx_substream[dma_ch];
 		break;
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX8:
 		map = drvdata->va_lpaif_map;
-		drvdata->va_substream[dma_ch] = substream;
+		slot = &drvdata->va_substream[dma_ch];
 		break;
 	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
 	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
 		map = drvdata->wsa_lpaif_map;
-		drvdata->wsa_substream[dma_ch] = substream;
+		slot = &drvdata->wsa_substream[dma_ch];
 		break;
 	default:
 		break;
@@ -376,6 +377,13 @@ static int lpass_platform_pcmops_open(struct snd_soc_component *component,
 		return -EINVAL;
 	}
 
+	/*
+	 * Publish the substream to the interrupt handlers only once the
+	 * channel and the runtime are initialized.
+	 */
+	if (slot)
+		WRITE_ONCE(*slot, substream);
+
 	return 0;
 }
 
@@ -390,6 +398,7 @@ static int lpass_platform_pcmops_close(struct snd_soc_component *component,
 	struct lpass_pcm_data *data;
 	unsigned int dai_id = cpu_dai->driver->id;
 	unsigned int port_id;
+	int irq = 0;
 
 	data = runtime->private_data;
 
@@ -397,26 +406,35 @@ static int lpass_platform_pcmops_close(struct snd_soc_component *component,
 	case MI2S_PRIMARY ... MI2S_QUINARY:
 	case MI2S_SENARY ... MI2S_SEPTENARY:
 		port_id = mi2s_port_id(dai_id);
-		drvdata->mi2s_lpaif[port_id]->substream[data->dma_ch] = NULL;
+		WRITE_ONCE(drvdata->mi2s_lpaif[port_id]->substream[data->dma_ch], NULL);
+		irq = drvdata->mi2s_lpaif[port_id]->irq;
 		break;
 	case LPASS_DP_RX:
-		drvdata->hdmi_substream[data->dma_ch] = NULL;
+		WRITE_ONCE(drvdata->hdmi_substream[data->dma_ch], NULL);
+		irq = drvdata->hdmiif_irq;
 		break;
 	case LPASS_CDC_DMA_RX0 ... LPASS_CDC_DMA_RX9:
 	case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX8:
-		drvdata->rxtx_substream[data->dma_ch] = NULL;
+		WRITE_ONCE(drvdata->rxtx_substream[data->dma_ch], NULL);
+		irq = drvdata->rxtxif_irq;
 		break;
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX8:
-		drvdata->va_substream[data->dma_ch] = NULL;
+		WRITE_ONCE(drvdata->va_substream[data->dma_ch], NULL);
+		irq = drvdata->vaif_irq;
 		break;
 	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
 	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
-		drvdata->wsa_substream[data->dma_ch] = NULL;
+		WRITE_ONCE(drvdata->wsa_substream[data->dma_ch], NULL);
+		irq = drvdata->wsaif_irq;
 		break;
 	default:
 		break;
 	}
 
+	/* Wait for a running interrupt handler still using the substream */
+	if (irq > 0)
+		synchronize_irq(irq);
+
 	if (v->free_dma_channel)
 		v->free_dma_channel(drvdata, data->dma_ch, dai_id);
 
@@ -1202,13 +1220,18 @@ static irqreturn_t lpass_platform_lpaif_irq(int irq, void *data)
 
 	/* Handle per channel interrupts */
 	for (chan = 0; chan < LPASS_MAX_DMA_CHANNELS; chan++) {
-		if (irqs & LPAIF_IRQ_ALL(chan) && lpaif->substream[chan]) {
-			rv = lpass_dma_interrupt_handler(
-						lpaif->substream[chan],
-						drvdata, chan, irqs);
-			if (rv != IRQ_HANDLED)
-				return rv;
-		}
+		struct snd_pcm_substream *substream;
+
+		if (!(irqs & LPAIF_IRQ_ALL(chan)))
+			continue;
+
+		substream = READ_ONCE(lpaif->substream[chan]);
+		if (!substream)
+			continue;
+
+		rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
+		if (rv != IRQ_HANDLED)
+			return rv;
 	}
 
 	return IRQ_HANDLED;
@@ -1230,16 +1253,20 @@ static irqreturn_t lpass_platform_hdmiif_irq(int irq, void *data)
 
 	/* Handle per channel interrupts */
 	for (chan = 0; chan < LPASS_MAX_HDMI_DMA_CHANNELS; chan++) {
-		if (irqs & (LPAIF_IRQ_ALL(chan) | LPAIF_IRQ_HDMI_REQ_ON_PRELOAD(chan) |
-				LPAIF_IRQ_HDMI_METADONE |
-				LPAIF_IRQ_HDMI_SDEEP_AUD_DIS(chan))
-			&& drvdata->hdmi_substream[chan]) {
-			rv = lpass_dma_interrupt_handler(
-						drvdata->hdmi_substream[chan],
-						drvdata, chan, irqs);
-			if (rv != IRQ_HANDLED)
-				return rv;
-		}
+		struct snd_pcm_substream *substream;
+
+		if (!(irqs & (LPAIF_IRQ_ALL(chan) | LPAIF_IRQ_HDMI_REQ_ON_PRELOAD(chan) |
+			      LPAIF_IRQ_HDMI_METADONE |
+			      LPAIF_IRQ_HDMI_SDEEP_AUD_DIS(chan))))
+			continue;
+
+		substream = READ_ONCE(drvdata->hdmi_substream[chan]);
+		if (!substream)
+			continue;
+
+		rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
+		if (rv != IRQ_HANDLED)
+			return rv;
 	}
 	return IRQ_HANDLED;
 }
@@ -1254,16 +1281,25 @@ static irqreturn_t lpass_platform_rxtxif_irq(int irq, void *data)
 
 	rv = regmap_read(drvdata->rxtx_lpaif_map,
 			LPAIF_RXTX_IRQSTAT_REG(v, LPAIF_IRQ_PORT_HOST), &irqs);
+	if (rv) {
+		pr_err("error reading from rxtx irqstat reg: %d\n", rv);
+		return IRQ_NONE;
+	}
 
 	/* Handle per channel interrupts */
 	for (chan = 0; chan < LPASS_MAX_CDC_DMA_CHANNELS; chan++) {
-		if (irqs & LPAIF_IRQ_ALL(chan) && drvdata->rxtx_substream[chan]) {
-			rv = lpass_dma_interrupt_handler(
-						drvdata->rxtx_substream[chan],
-						drvdata, chan, irqs);
-			if (rv != IRQ_HANDLED)
-				return rv;
-		}
+		struct snd_pcm_substream *substream;
+
+		if (!(irqs & LPAIF_IRQ_ALL(chan)))
+			continue;
+
+		substream = READ_ONCE(drvdata->rxtx_substream[chan]);
+		if (!substream)
+			continue;
+
+		rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
+		if (rv != IRQ_HANDLED)
+			return rv;
 	}
 
 	return IRQ_HANDLED;
@@ -1279,16 +1315,25 @@ static irqreturn_t lpass_platform_vaif_irq(int irq, void *data)
 
 	rv = regmap_read(drvdata->va_lpaif_map,
 			LPAIF_VA_IRQSTAT_REG(v, LPAIF_IRQ_PORT_HOST), &irqs);
+	if (rv) {
+		pr_err("error reading from va irqstat reg: %d\n", rv);
+		return IRQ_NONE;
+	}
 
 	/* Handle per channel interrupts */
 	for (chan = 0; chan < LPASS_MAX_VA_CDC_DMA_CHANNELS; chan++) {
-		if (irqs & LPAIF_IRQ_ALL(chan) && drvdata->va_substream[chan]) {
-			rv = lpass_dma_interrupt_handler(
-						drvdata->va_substream[chan],
-						drvdata, chan, irqs);
-			if (rv != IRQ_HANDLED)
-				return rv;
-		}
+		struct snd_pcm_substream *substream;
+
+		if (!(irqs & LPAIF_IRQ_ALL(chan)))
+			continue;
+
+		substream = READ_ONCE(drvdata->va_substream[chan]);
+		if (!substream)
+			continue;
+
+		rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
+		if (rv != IRQ_HANDLED)
+			return rv;
 	}
 	return IRQ_HANDLED;
 }
@@ -1310,13 +1355,18 @@ static irqreturn_t lpass_platform_wsaif_irq(int irq, void *data)
 
 	/* Handle per channel interrupts */
 	for (chan = 0; chan < LPASS_MAX_CDC_DMA_CHANNELS; chan++) {
-		if (irqs & LPAIF_IRQ_ALL(chan) && drvdata->wsa_substream[chan]) {
-			rv = lpass_dma_interrupt_handler(
-						drvdata->wsa_substream[chan],
-						drvdata, chan, irqs);
-			if (rv != IRQ_HANDLED)
-				return rv;
-		}
+		struct snd_pcm_substream *substream;
+
+		if (!(irqs & LPAIF_IRQ_ALL(chan)))
+			continue;
+
+		substream = READ_ONCE(drvdata->wsa_substream[chan]);
+		if (!substream)
+			continue;
+
+		rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
+		if (rv != IRQ_HANDLED)
+			return rv;
 	}
 
 	return IRQ_HANDLED;

-- 
2.34.1

