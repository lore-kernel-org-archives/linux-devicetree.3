Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499304;
	b=TaYWMQS0mdvUCnPFm83ydE1cRx7rTZWl6U88g/TiJrs3lVwoTaZm9WJTL3OtyckaNQ5I
	 7rp+WKBUqR2NgIJ8n2BWfxAj2S8HSXUxWWwi2KwJYJNiEN2ITph8Z6BwwuxANBAReSOiM
	 wUrJUggDB4KeNnkfE6Z2M8v946qA9jJt0D7jN+ohaci+Gpc18rt9k2fCILUypjenkXBsp
	 2qsUFecXw5BPmJFJQ7GhIPdHNTclw/VTrB4WzDIjUF6d3VNCvVaMCmxAZaWRS6UgjE/rw
	 oj2hK77iy8wVjWp8OhhU+FlxBjjl/pOAiW2npkn7QbWzD+/sm2RRpHDhr924ieH9NCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Pkc75H8eIvn7Je9wQiCdrZitxb3RFx1jNA7c7liZfUo=;
	b=LzF9BMcxDQ6FKCqgXnSEDmDPaUzVnu/ldlN7Q3z7dbfKjxa8Qu7sKT3M0B91Bq5/PJH3
	 O4X+BcxwkcOmQmvuXxe6Z3ylVgAc87AjmSG1tECnLzpcHxnaZPzn4yHTiEcRwALTGsLji
	 1RYfqnzevjTqAU42Z8IfFlP8EbRnHrfDB07FlqlJoMya8d771HgIYo25c0vxisOEVbbDp
	 ANd+E/e4sioXKlJXfSa6YMDlExLAmlv7dllWq+VBqrwJPnVDPb4lAdu+pdePgdoc+EhAy
	 ku4v6SYcEqWqTmb0YNAq+H3PjKyGB2nOtaasgm+9MM5r2Kj+/MNkPkVNw6UgwX0Cc/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cleMxXw7;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EE9606A337
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56EE9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cleMxXw7
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so4028065e9.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499302; x=1798104102; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pkc75H8eIvn7Je9wQiCdrZitxb3RFx1jNA7c7liZfUo=;
        b=cleMxXw7A36Qam01qaLMHRh2+zDiHsxE7oiu41opwNYrob7CHPA1qiCKEPm+vxmsq4
         29hVeohDCiLKPVxWuCJfFxYIC8uhHu6pHNLdO/m3PhL7NGxVeoYrkmPw0U4AE2Lr5fVS
         wc3lphSrnxlrXZotdv+Jq0mFlXJlIsgSLAwHu2kkeE8h+PB8+8BUoWqSg19Y+5Mj9QP6
         WQxia6chW8HY6zP0c/gpchOVTPiRXCb12U3tLhJoNViReOjzW7W8704D23mFKZ+niXKg
         XocvudL9SZ3aDtCHCh1Ay1Ke+SjyAjBs1SO9gOw1ffXT3sYBBPnUn4n68AjBYQ4S5ZTs
         2aew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499302; x=1798104102;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pkc75H8eIvn7Je9wQiCdrZitxb3RFx1jNA7c7liZfUo=;
        b=sGLzrjiIZETMAioa9ZneRtHDnEYgunpd0G+sBspxBoE13TWENQp//Xa5bdi+mvrQGd
         Mi0AxiFO/IBMrDzPtWMR8EIAbudMn+mKpG7Kpuv5eLAUvZhfm8IG0k7eGycR6P+4HLSs
         WZ7Z5AmVpnzDDo9A1ApVS8t2WvJD4bZx51UUsXJASthdn6JgoNBc6b5f4sGHN6A0dDuU
         IEYzxXMNptfNsy6VBu9yVM5Mu+rRjg3AInvVRhpr1N5kQ7qxxoGjr+YUoAtwGW/5IcOH
         IicnEvo3J4OFy4jK+mLahtupQtjDcD6zSLSkNw2rNMj/Ut7Q7nKHDsDzmedcTVIq9wzi
         /SRg==
X-Forwarded-Encrypted: i=1; AL+hErFN8VqLqZWZnSMpE2i0+IRRY3N0fiKXSFNxw5Ibs3Jq8WBsrBrFviEVL44YGnZO05HJxAqKA+dgn53n@vger.kernel.org
X-Gm-Message-State: AB4q+uFFXTCdGEe9JLmRfcL3f3yJ1yRkXhVz5MFPMFjJQZFnIcLorbi1
	CZtNvrcSSvrjfw9MmRWhRW/VzaI+a6lMRUYIhzjmKMhvJeZziCQ7vnTuVVlOImS4ZjM=
X-Gm-Gg: AZFdTZd7vF138MXPTU77pQDAx6tmGZbfyHOUcZTrHX3nqfw3s4Dm1EeCxKgpwELLitJ
	BU/cosz25iHN9pVG2psW5H8Qr1B9LAjWNFVfTsrUN1PsVuI82D1qdJb/RWQHL/2WIISS4CoLiFk
	oUsrxAIN/+JFtx8lRrP2CYS7qaam8t64djV0gfFTqYs/ugRmuONOMSrr4cLPX2NwrdCRQSygLzo
	rQsUCacFbvSoN5l3s7N9NYeLtfFylR7WZi94jKIQssMewD8zB4FTSmrslnMUldFNi3dzPeNlEa/
	6ZbITBvfjveKpMkHfWx0b4Hm9WmBi/q5p9jUawBKIK1XbGnDpxLcqZAnYsVLesgimO8CvEKATyY
	5BIjK38SOHJHNP9EnFtHtc5HV7lapedHzGlAEk657k90CE3MS9aOPpOddv+IC+I11PRJBWzyRwP
	mXUnhTBYfEhk4RpCMkwSsOyz8XLMvkoeq007NxUufuExzAXcdTLGrNq25H+FfEu8Yf48T63A/TF
	Px7Ic/7a/g92lQBaJkoqW9t6qCPPnDOMDRLhg96nqsUQgTgD8J86uE6GP3c3RB8wcVlzajKVVRe
	J0FG9f1RY+4/+nPoxRag/OMdUAXY02Kngaa+q33yCaXquxklI2HU2dn+EddDESpvkhedf2pOaTs
	YhpMAxqA6Qrk6AffVaw==
X-Received: by 2002:a05:600d:1c:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bd9e0bf255mr15831155e9.17.1797499302168;
        Thu, 17 Dec 2026 01:21:42 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:41 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:31 +0100
Subject: [PATCH v2 07/15] ASoC: qcom: lpass: only map the RXTX & VA LPAIFs
 when used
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-7-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8953;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=z1kPC0uPp/OlvzUtUUchCrhthmkYCevBW+d/p1pqo9o=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mbK4macXpMHxWpKwDx/U5jgQvm6xgRKZiNih/7
 pHbzXxiJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmwAKCRB33NvayMhJ0eKhEA
 CeRnZXI0MXn3mYIqc+mE1nJcPglfIw+QqtFyDBsZzNji6zSHPGqM4SAk2IhsRTUoAEN5tUORHYORO7
 gyfSoAUko0NpCpmcICBdQIhIfeva8rzq7DyRMw7KRbTgd5c5bIUE4uCFV1ZgQQaeNVnemibDJVxnNJ
 BQIiFHSrfLr2bQ0+CCG4TslvuUQP97QBuFDgBlPIphBsycR+7mZfMEuw1xnuTRjwfFs33fkNLt2f/Z
 ozF8V/7GfLvcmWSkWIDB1tVmv9wa4gJUbe1WuffGci/ksdcOBDF5fNELtB25V1I2Gstjcj5U7kkNCq
 juCV4O1vIJi6sA14yIu2VWN/lfA9STw2LpY1RVFwWO2ceF1YSOczp0RWe1o29O7Y45DUZOEMg6IVHk
 S1OisTDMCCp5lEL3ZzAc7lHUdMK5ja/Sr+rvEd22Yb8+yoNnXB9puog3FlREHHcPAYvTrINRK8C5r5
 SAc3umumhPo25Wpt24wF0rhH7Uxe0N8hqts2ZY4y3rVQ2sD+JaVpNWQpUA8GnCOABuzp2jDWJLCQv8
 gPsHAIWzHJXsErdi2ajEcz00zAPregAhfz7NqY/tsQK4nROJ4kDgmm23HkFrOiruWVri6thstV71TB
 njGsyuIaitkHd/ghLR55U4ZQsmiYPH3FYiEBnWumvZ/e4KYcp1V6jWzspNvQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Any codec DMA dai described in DT enables both the RXTX and VA LPAIFs,
mapping their registers, requesting their interrupts and reserving the
RXTX LPM buffer even if only one of them, or only the WSA LPAIF, is
used.

On SM8650 the I2S ports can use the RXTX or VA LPAIFs instead, so
mapping a codec DMA LPAIF for nothing makes the I2S LPAIF mapping and
interrupt request fail with -EBUSY.

Add an rxtx_enable flag like for VA and WSA, and only map, request the
interrupt and reserve the LPM buffer of the RXTX and VA LPAIFs when
one of their dais is described.

Fixes: 78926bf3f633 ("ASoC: qcom: lpass: support mapping I2S ports to multiple LPAIFs")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250270@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250324@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c      | 55 ++++++++++++++++++------------
 sound/soc/qcom/lpass-platform.c | 74 ++++++++++++++++++++++-------------------
 sound/soc/qcom/lpass.h          |  1 +
 3 files changed, 75 insertions(+), 55 deletions(-)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index a68ca4d4d63c..a49ffdbca0b9 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1203,7 +1203,9 @@ static void of_lpass_cpu_parse_dai_data(struct device *dev,
 			data->codec_dma_enable = 1;
 			if (is_wsa_cdc_dma_port(id))
 				data->wsa_enable = 1;
-			else if (!is_rxtx_cdc_dma_port(id))
+			else if (is_rxtx_cdc_dma_port(id))
+				data->rxtx_enable = 1;
+			else
 				data->va_enable = 1;
 		} else if (is_mi2s_port_id(id)) {
 			unsigned int port_id = mi2s_port_id(id);
@@ -1342,14 +1344,19 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 	of_lpass_cpu_parse_dai_data(dev, drvdata);
 
 	if (drvdata->codec_dma_enable) {
-		drvdata->rxtx_lpaif =
+		if (drvdata->rxtx_enable) {
+			drvdata->rxtx_lpaif =
 				devm_platform_ioremap_resource_byname(pdev, "lpass-rxtx-lpaif");
-		if (IS_ERR(drvdata->rxtx_lpaif))
-			return PTR_ERR(drvdata->rxtx_lpaif);
+			if (IS_ERR(drvdata->rxtx_lpaif))
+				return PTR_ERR(drvdata->rxtx_lpaif);
+		}
 
-		drvdata->va_lpaif = devm_platform_ioremap_resource_byname(pdev, "lpass-va-lpaif");
-		if (IS_ERR(drvdata->va_lpaif))
-			return PTR_ERR(drvdata->va_lpaif);
+		if (drvdata->va_enable) {
+			drvdata->va_lpaif =
+				devm_platform_ioremap_resource_byname(pdev, "lpass-va-lpaif");
+			if (IS_ERR(drvdata->va_lpaif))
+				return PTR_ERR(drvdata->va_lpaif);
+		}
 
 		if (drvdata->wsa_enable) {
 			drvdata->wsa_lpaif =
@@ -1358,23 +1365,29 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 				return PTR_ERR(drvdata->wsa_lpaif);
 		}
 
-		lpass_rxtx_regmap_config.max_register = LPAIF_CDC_RXTX_WRDMAPER_REG(variant,
-					variant->rxtx_wrdma_channels +
-					variant->rxtx_wrdma_channel_start, LPASS_CDC_DMA_TX3);
+		if (drvdata->rxtx_enable) {
+			lpass_rxtx_regmap_config.max_register = LPAIF_CDC_RXTX_WRDMAPER_REG(variant,
+						variant->rxtx_wrdma_channels +
+						variant->rxtx_wrdma_channel_start,
+						LPASS_CDC_DMA_TX3);
 
-		drvdata->rxtx_lpaif_map = devm_regmap_init_mmio(dev, drvdata->rxtx_lpaif,
-					&lpass_rxtx_regmap_config);
-		if (IS_ERR(drvdata->rxtx_lpaif_map))
-			return PTR_ERR(drvdata->rxtx_lpaif_map);
+			drvdata->rxtx_lpaif_map = devm_regmap_init_mmio(dev, drvdata->rxtx_lpaif,
+						&lpass_rxtx_regmap_config);
+			if (IS_ERR(drvdata->rxtx_lpaif_map))
+				return PTR_ERR(drvdata->rxtx_lpaif_map);
+		}
 
-		lpass_va_regmap_config.max_register = LPAIF_CDC_VA_WRDMAPER_REG(variant,
-					variant->va_wrdma_channels +
-					variant->va_wrdma_channel_start, LPASS_CDC_DMA_VA_TX0);
+		if (drvdata->va_enable) {
+			lpass_va_regmap_config.max_register = LPAIF_CDC_VA_WRDMAPER_REG(variant,
+						variant->va_wrdma_channels +
+						variant->va_wrdma_channel_start,
+						LPASS_CDC_DMA_VA_TX0);
 
-		drvdata->va_lpaif_map = devm_regmap_init_mmio(dev, drvdata->va_lpaif,
-					&lpass_va_regmap_config);
-		if (IS_ERR(drvdata->va_lpaif_map))
-			return PTR_ERR(drvdata->va_lpaif_map);
+			drvdata->va_lpaif_map = devm_regmap_init_mmio(dev, drvdata->va_lpaif,
+						&lpass_va_regmap_config);
+			if (IS_ERR(drvdata->va_lpaif_map))
+				return PTR_ERR(drvdata->va_lpaif_map);
+		}
 
 		if (drvdata->wsa_enable) {
 			lpass_wsa_regmap_config.max_register = LPAIF_CDC_WSA_WRDMAPER_REG(variant,
diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index d8726e1c52e6..4839485bc3bd 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -1540,9 +1540,11 @@ static int lpass_platform_allocate_lpm(struct lpass_data *drvdata)
 	int port_id;
 
 	if (drvdata->codec_dma_enable) {
-		drvdata->rxtx_lpm_offset = rxtx_cdc_dma_lpm_offset;
-		rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-		rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+		if (drvdata->rxtx_enable) {
+			drvdata->rxtx_lpm_offset = rxtx_cdc_dma_lpm_offset;
+			rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+			rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+		}
 
 		if (drvdata->va_enable) {
 			drvdata->va_lpm_offset = va_cdc_dma_lpm_offset;
@@ -1650,19 +1652,14 @@ int asoc_qcom_lpass_platform_register(struct platform_device *pdev)
 			return ret;
 	}
 
-	if (drvdata->codec_dma_enable) {
+	if (drvdata->rxtx_enable) {
 		ret = regmap_write(drvdata->rxtx_lpaif_map,
 			LPAIF_RXTX_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
 		if (ret) {
 			dev_err(&pdev->dev, "error writing to rxtx irqen reg: %d\n", ret);
 			return ret;
 		}
-		ret = regmap_write(drvdata->va_lpaif_map,
-			LPAIF_VA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
-		if (ret) {
-			dev_err(&pdev->dev, "error writing to rxtx irqen reg: %d\n", ret);
-			return ret;
-		}
+
 		drvdata->rxtxif_irq = platform_get_irq_byname(pdev, "lpass-irq-rxtxif");
 		if (drvdata->rxtxif_irq < 0)
 			return drvdata->rxtxif_irq;
@@ -1681,6 +1678,15 @@ int asoc_qcom_lpass_platform_register(struct platform_device *pdev)
 				"error initializing rxtx dmactl fields: %d\n", ret);
 			return ret;
 		}
+	}
+
+	if (drvdata->va_enable) {
+		ret = regmap_write(drvdata->va_lpaif_map,
+			LPAIF_VA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
+		if (ret) {
+			dev_err(&pdev->dev, "error writing to va irqen reg: %d\n", ret);
+			return ret;
+		}
 
 		drvdata->vaif_irq = platform_get_irq_byname(pdev, "lpass-irq-vaif");
 		if (drvdata->vaif_irq < 0)
@@ -1700,33 +1706,33 @@ int asoc_qcom_lpass_platform_register(struct platform_device *pdev)
 				"error initializing va dmactl fields: %d\n", ret);
 			return ret;
 		}
+	}
 
-		if (drvdata->wsa_enable) {
-			ret = regmap_write(drvdata->wsa_lpaif_map,
-				LPAIF_WSA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
-			if (ret) {
-				dev_err(&pdev->dev, "error writing to wsa irqen reg: %d\n", ret);
-				return ret;
-			}
-			drvdata->wsaif_irq = platform_get_irq_byname(pdev, "lpass-irq-wsaif");
-			if (drvdata->wsaif_irq < 0)
-				return drvdata->wsaif_irq;
+	if (drvdata->wsa_enable) {
+		ret = regmap_write(drvdata->wsa_lpaif_map,
+			LPAIF_WSA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
+		if (ret) {
+			dev_err(&pdev->dev, "error writing to wsa irqen reg: %d\n", ret);
+			return ret;
+		}
+		drvdata->wsaif_irq = platform_get_irq_byname(pdev, "lpass-irq-wsaif");
+		if (drvdata->wsaif_irq < 0)
+			return drvdata->wsaif_irq;
 
-			ret = devm_request_irq(&pdev->dev, drvdata->wsaif_irq,
-					       lpass_platform_wsaif_irq, 0,
-					       "lpass-irq-wsaif", drvdata);
-			if (ret) {
-				dev_err(&pdev->dev, "wsa irq request failed: %d\n", ret);
-				return ret;
-			}
+		ret = devm_request_irq(&pdev->dev, drvdata->wsaif_irq,
+				       lpass_platform_wsaif_irq, 0,
+				       "lpass-irq-wsaif", drvdata);
+		if (ret) {
+			dev_err(&pdev->dev, "wsa irq request failed: %d\n", ret);
+			return ret;
+		}
 
-			ret = lpass_platform_alloc_wsa_dmactl_fields(&pdev->dev,
-								     drvdata->wsa_lpaif_map);
-			if (ret) {
-				dev_err(&pdev->dev,
-					"error initializing wsa dmactl fields: %d\n", ret);
-				return ret;
-			}
+		ret = lpass_platform_alloc_wsa_dmactl_fields(&pdev->dev,
+							     drvdata->wsa_lpaif_map);
+		if (ret) {
+			dev_err(&pdev->dev,
+				"error initializing wsa dmactl fields: %d\n", ret);
+			return ret;
 		}
 	}
 
diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
index a37b980f69ff..b719bdb413d1 100644
--- a/sound/soc/qcom/lpass.h
+++ b/sound/soc/qcom/lpass.h
@@ -197,6 +197,7 @@ struct lpass_data {
 
 	int hdmi_port_enable;
 	int codec_dma_enable;
+	int rxtx_enable;
 	int wsa_enable;
 	int va_enable;
 	int mi2s_lpm_enable;

-- 
2.34.1

