Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913587;
	b=1Fj5YNFYLr/Ibfhv8SSlJ03Wybuz4oSaNM7b2/8op4YuhQdzLXfjnUs8SqtZJvjxTBTn
	 N+fA0fcd/eSf4c8odoidQg6UV3u2ureWS5rVPwNur4r32lLkORh1TkZNFtTTV+zFL1onr
	 xk9CkzpXXy4yzparyq2LPoRw+jf1EtF+/JtFbBZvf/ZUPeONr79BQxbWW48HdNq11ZHWZ
	 nOialwoqco9oMSLsW0S411rHR8+deueVXLGTbT0fcRhHV8SDGMLejfjvZMpCRfaSQbzgi
	 TTHvsgeh+HudqDkDnu5h2jw/RbvlGPC9k37j6tNelMSSSqdorBDU2JEXtvUTBtkjpew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=oyTYTK8diZZvCinG3coChs4e6hZmySNCWizzBL5ejag=;
	b=afOaaiXHZdWlpJ6/k3/vbuiT13iJKm83hzfzTnQCOp0qWKH5o+q9+8raV0yGhBxenOHC
	 wW7U+4n5mrKtt3zGL2lSN5bd3IOWY9guqEEuqzb6pnrH7zKziyXxTMUTDvMgGtN73wc7Z
	 iTprhxNlWJI/OGOInvbgVOaEl1IVY/ioRYApjWfbErgzaK1GCTXNtmrk1KPOVP/5HhFOY
	 pc00hZUzZ2Vxj7ianmte1ZKjJJCxurEkw65EHGpfAdd9LqQZCYy/pcKe5e/CdXMKpI488
	 DE8jr41gXJOy5g3ksUpc+fKmZwD9MSeLG7oCHddPjWILRRVRvmoA+ptAdfXSoHaPstQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="fJ/tsYfv";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBE7606A686
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FBE7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fJ/tsYfv
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so655148f8f.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913585; x=1797518385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oyTYTK8diZZvCinG3coChs4e6hZmySNCWizzBL5ejag=;
        b=fJ/tsYfvj+NWoM16cGGX0Z3X4ZkqL2qfmBVK8jL0wF8lhSxH00JUmK+pcHrj7xQ33w
         gRCzfsizq8YQSl5HCDu5OZ6eQRqEqdmf7c5s0E7IeHKv5mzhipdPXLCfD9UOIHzzoov+
         8TQwepYIV9umhJddY4ukkf/ulNrGVXRt7zGKjn4jde7rBiiuH4e/OrLBPlyztb6xdCFx
         JiO7CEvZZO28NZ+MR6NdgjNDKZFM9/7xchtk35kYjGfEFq7F0m6eYBgDg90vAE80cE1H
         ReoYLnc5qp29JdVe7sORRtW507toLN1YtN9X3nSC6qszTQekwkxrNBPL9yzsrbMYOR6c
         /ydA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913585; x=1797518385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oyTYTK8diZZvCinG3coChs4e6hZmySNCWizzBL5ejag=;
        b=rzdZqGLCbcqRtbU4QI+Q8FGJ8IVx0qR3fRQN7VfQQBQgQ8iu5mxFOlExGE0S+by8Wy
         FOk9nZuxRKF/pl33gUB42GdwZ9xqQ9AyYU8hsfZ/32022+r94pW7Vglbea+XK5LkjJwv
         vOMr5dk9b1WjlD3Tdhqh4L9yFUjcLqw7RZfF8T68E0KXTRzVvDDHCrqZo//4PvCJM2fu
         a1FP/h2bh7C5fz2F1PcG9L8brVfnFbEV9f+wW2jxDhy+BFHdfjDQVROsL5MO5gyZLoEg
         foh7dGdIBQa7AVUpmCeLFluLb2bjegYLSEKC8ZRyznbXWSXvLTCgIOXj5IUuYFzrw1hN
         T/3Q==
X-Forwarded-Encrypted: i=1; AL+hErG3X4ETgehxkPJUkwrQvuE2Tl6bcOpuhA8uQHqzaKGXeNobccu0IsuYhJIw4wPvYqC24kUZb9BXpO+Z@vger.kernel.org
X-Gm-Message-State: AB4q+uErcdwjNu0FkPE49G6ZFNPx69gDINlaktEb8T+lorbYyFAGB/fj
	sqoEY32aLqOoccFQ2GzbONttvcjwgV63f8hvHDpBlxv0/yXCgscg0lnPvjqaP2HqnPA=
X-Gm-Gg: AZFdTZdiKc96ABF0b01aJXJQKzvEQaoZluTD5ytwqX/nSednrBeRIQEIQukIrICAwS/
	p/izonKWCmsrwIIf35pupbayEExo7YZn9JlZ5cENSDhBXU+UAgMVVQWy6n9BCwD5RLSkirS9b2Q
	i+a+AA1psndwMsMOAb4H2htMJTxeLJmAmxRrgrjR9O/JD+GvYXm8S4OTgTxKVMk+VmjFNYg4b8G
	a450M9IuCJMvIbaPFKVdAO1Rd4fC1kBmqdb5y2Rr1X8f30xn25GOaQYvoEa4RAneu/JrIjgZ/7p
	E6838JxawTWPkog5eQHeApnni945vVo3f6zlaKQd/A99U2SGp4PZDDp5Y76C99pPEod2W7vddsv
	lKvXxKXsvS/CaiCae0T2MwvbQ5W6clz1Dpg+DV/qJcHrIKBI7g3yxIzeoiXAFxMEdnT8zml1Zy3
	Rfb5/AlcqBsoNNX6PdrtCnOBy/VVU3Vt+j7EOo/N+CzlzlIsYEyr7yhiMXG6ozrAxD4rZP2ocHF
	W8pkN8L9a74Tjh0CJ1CnNChZEhiOEB/gZpELQJJMjA3oWPptbQWoCiXGwkV6WLScksI05Ebkoaz
	qskfKyY3/ny7bAmTfXagt58wf99GwdUci03Rx3zjTEBlmLnfyA==
X-Received: by 2002:a05:6000:438a:b0:4a6:5c43:6a44 with SMTP id ffacd0b85a97d-4e048a79473mr11484507f8f.34.1796913585220;
        Thu, 10 Dec 2026 06:39:45 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:34 +0100
Subject: [PATCH 11/14] ASoC: qcom: lpass-platform: fix the interrupt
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-11-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6783;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=jzk7dxAehSpRi9kYuAiGpsR7hYTNA6zPGfQFr1e1MFo=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmkDluAEqee9nJzMM3kPrDffXStn6EPDNW9Z3CV
 Hiu1awGJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5pAAKCRB33NvayMhJ0QcaD/
 44Q1sB9ldEauKzYDuxE7ecKbDJFUSP5wZNkY5FATL2VJuSMu12C+0lPnwxmDIxv8boxYItrs4feWGg
 YA/2mnGvUqxR/ItK41DP79ZU+KZ+C65OvE6TqxHn4Y5Tc7sXaLxz4p3Orv/4dTtykO0RiGknG9Ot+S
 xomcDghhu+r+T45P2AZQLVfelZZp/A6MX/i4lViWlQEobdE9YoLQukFjU2GuI+btN9ttbuBGM24yeP
 HGPIQIPoXcplaVsigsLjfHNejqiqTzpxIpbu/Hsy2bwQ7GdkxD7gPchEWWdC8iZMeA8yraAnYQuTlg
 CVrvgZV/ePVYZHItxLoFWwOkuDX0Ufr+lq+RRkUHY97O3NJhTwXhvxaz6v+1aSt6oZ6VK/UP9jv/mK
 mH6lYXKHPq5ejx3gcIrcSkZbDMIMibsSrc4iyB1P9Crbrj3mZajg03dycpYiN9WKkVTiDfbqCm2fag
 vP1/sE3d2I3sS7XUz39g2edbCgm72rQnilgHnV+/5EVAf0ZhgWHszMo+QvhP+hZy7PR4HJf7wUa27H
 Ck4TwIHYsxhvl4SNGMiMxe4+3B31csfflYMRIR6hULQV/QG/+la11MP90SwwPCiZGL/nAewFpjnTkp
 KRQH2+JG/m2Y7g0EwXJGXuS3g37aMSrawekCw5CxLhbM/jP8l5w2hyRxVvig==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The DMA interrupt handlers read the substream pointer twice without any
locking while lpass_platform_pcmops_close() clears it, and nothing waits
for a running handler before the substream runtime is freed, so a late
period interrupt can pass a NULL substream or use a freed runtime.

Load the substream once in the core LPAIF, HDMI, RXTX, VA and WSA
interrupt handlers, clear it with WRITE_ONCE() in close and wait for a
running handler with synchronize_irq() before releasing the DMA channel.

While at it, check the irqstat register read in the RXTX and VA
handlers like the other ones.

Fixes: c5c8635a0471 ("ASoC: qcom: Add LPASS platform driver")
Fixes: 7d7209557b67 ("ASoC: qcom: Add support for codec dma driver")
Fixes: e3d64d34720b ("ASoC: qcom: lpass: add support for optional WSA interface")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250234@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 68 ++++++++++++++++++++++++++---------------
 1 file changed, 43 insertions(+), 25 deletions(-)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index 7a264b0abf45..a4bfdb15f8bd 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -390,6 +390,7 @@ static int lpass_platform_pcmops_close(struct snd_soc_component *component,
 	struct lpass_pcm_data *data;
 	unsigned int dai_id = cpu_dai->driver->id;
 	unsigned int port_id;
+	int irq = 0;
 
 	data = runtime->private_data;
 
@@ -397,26 +398,35 @@ static int lpass_platform_pcmops_close(struct snd_soc_component *component,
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
 
@@ -1202,10 +1212,10 @@ static irqreturn_t lpass_platform_lpaif_irq(int irq, void *data)
 
 	/* Handle per channel interrupts */
 	for (chan = 0; chan < LPASS_MAX_DMA_CHANNELS; chan++) {
-		if (irqs & LPAIF_IRQ_ALL(chan) && lpaif->substream[chan]) {
-			rv = lpass_dma_interrupt_handler(
-						lpaif->substream[chan],
-						drvdata, chan, irqs);
+		struct snd_pcm_substream *substream = READ_ONCE(lpaif->substream[chan]);
+
+		if (irqs & LPAIF_IRQ_ALL(chan) && substream) {
+			rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
 			if (rv != IRQ_HANDLED)
 				return rv;
 		}
@@ -1230,13 +1240,13 @@ static irqreturn_t lpass_platform_hdmiif_irq(int irq, void *data)
 
 	/* Handle per channel interrupts */
 	for (chan = 0; chan < LPASS_MAX_HDMI_DMA_CHANNELS; chan++) {
+		struct snd_pcm_substream *substream = READ_ONCE(drvdata->hdmi_substream[chan]);
+
 		if (irqs & (LPAIF_IRQ_ALL(chan) | LPAIF_IRQ_HDMI_REQ_ON_PRELOAD(chan) |
 				LPAIF_IRQ_HDMI_METADONE |
 				LPAIF_IRQ_HDMI_SDEEP_AUD_DIS(chan))
-			&& drvdata->hdmi_substream[chan]) {
-			rv = lpass_dma_interrupt_handler(
-						drvdata->hdmi_substream[chan],
-						drvdata, chan, irqs);
+			&& substream) {
+			rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
 			if (rv != IRQ_HANDLED)
 				return rv;
 		}
@@ -1254,13 +1264,17 @@ static irqreturn_t lpass_platform_rxtxif_irq(int irq, void *data)
 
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
+		struct snd_pcm_substream *substream = READ_ONCE(drvdata->rxtx_substream[chan]);
+
+		if (irqs & LPAIF_IRQ_ALL(chan) && substream) {
+			rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
 			if (rv != IRQ_HANDLED)
 				return rv;
 		}
@@ -1279,13 +1293,17 @@ static irqreturn_t lpass_platform_vaif_irq(int irq, void *data)
 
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
+		struct snd_pcm_substream *substream = READ_ONCE(drvdata->va_substream[chan]);
+
+		if (irqs & LPAIF_IRQ_ALL(chan) && substream) {
+			rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
 			if (rv != IRQ_HANDLED)
 				return rv;
 		}
@@ -1310,10 +1328,10 @@ static irqreturn_t lpass_platform_wsaif_irq(int irq, void *data)
 
 	/* Handle per channel interrupts */
 	for (chan = 0; chan < LPASS_MAX_CDC_DMA_CHANNELS; chan++) {
-		if (irqs & LPAIF_IRQ_ALL(chan) && drvdata->wsa_substream[chan]) {
-			rv = lpass_dma_interrupt_handler(
-						drvdata->wsa_substream[chan],
-						drvdata, chan, irqs);
+		struct snd_pcm_substream *substream = READ_ONCE(drvdata->wsa_substream[chan]);
+
+		if (irqs & LPAIF_IRQ_ALL(chan) && substream) {
+			rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
 			if (rv != IRQ_HANDLED)
 				return rv;
 		}

-- 
2.34.1

