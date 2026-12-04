Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399618;
	b=HGqhlfrPF2Z6ZnTY9PHHMQSEO7PFEBcEc3Ww0fGTJmzZPQBtT/pYlirID4iSWtqL8Jcd
	 /TEI3ETDwRsqD4lxjQPx8cxzAbanGV36taxWw2DdBJokLcHwQXLEGUlpHSV4jV3WxHDp+
	 5ItmhynA/6d+IyOVmycKRLs2Ulqd/ZN2BZVA7XdDUNzWPX897lPjFG5j6Gu3xvvKSgehx
	 WW95w7YcW8tvn7Z6+sG6N+FSNrgXICy7XQUNrFKOHx8mdjuyHshhmVbDzU3/8YRiUZf+d
	 r9SylqxrxwtbioP5Yyn/lVjp17pzNqnZk+XcjLxLPld32j3QV/mz9OnvTW/m/82qShQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LMlJ0kNGZq354d5VcMh4AGa3gwuTIAo85vdY6xIK7h8=;
	b=IPMm9FcYH0jMxsk7dLq1rwlexrmCvO2TF+tul+//07FEKlVnFT4CKffec5orX/OmvZen
	 x7yjIUMbj/G/eFZNfLrmeZiz0H2OedVxaLgjM/FB9PWwP4tha+f3grP33HzNKnRq+mxM1
	 594POo+yu9GVQ+kZlneSGt7YrVb9azmIpBfUeYxn3rAg1/reGTLa4bictyykLJNgqEl3P
	 SMhvb2mDuX11r5gcl+xR60a591W4KpV08t7HZC5M01h0MUjVwQOCZrbFTB1FYPO0OaFPR
	 abmKs/uadmgFhxuSeKCPqQj/uMzLbMXErCFBRcGPi0SaUNhdq2x0Ia/mfmjWcfvM40g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="GbmT5gA/";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CC060A6F73
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36CC060A6F73
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GbmT5gA/
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so6518445e9.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399617; x=1797004417; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMlJ0kNGZq354d5VcMh4AGa3gwuTIAo85vdY6xIK7h8=;
        b=GbmT5gA/9ndjyIwbtbOxyFixMo3ZskAeSxPyGEB7O8RPYgm5vhflNqxoHNnGmcpm7s
         TN+vaR2nIvWM6ZP6LoKxwyy1FmEbOPFYlOPyzV6ui2n5zwmsMGPUWbqah5TRecSYFNhl
         /MxMmUmfpMlMF6/NErMmEyRKfETFrzFHHlAQEtc7pAcMfz1+TnC2zj6qpJYkUkw8qlKO
         PsALXs1R4CXt10gARZsu8F1g0JIOqDufKqn1LI2rsN2pI0DZ6F99AlBAxs6dbc4mU4hi
         86DXG/hnazqUCJU1nRS5EhsS5XqIhOZvLoGss37EhbtiabgzNN8EKPDwTdHYjY2N/Rq/
         RZpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399617; x=1797004417;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LMlJ0kNGZq354d5VcMh4AGa3gwuTIAo85vdY6xIK7h8=;
        b=y8+kby+vEsZONou+y33Y+GsxAbbXjuF5/diSwFwr+tCH24lQxlHRKzAlSOf3wkRuvV
         N49zUqjqGt8uvAaRxJ6Rb4Lsbio9u4vJk5paNLCSJqxs2xY8zezHJReINGQRtQNhIEc5
         aCrb64+Aaw9modcJhg/THcKB2osQ853g9wz9ytj7EnwjGybW5x7qcEwBnFCbInhBwhbn
         uwnWNFz34s6uN01yV9d5MWlHXGmwJYrHX+JVgMQYcws9tLuVcQJ8tBtkWmG3nnQC35h6
         OJQM0eAbPzZlE5osntM+cHySBMjz+9QG0xu+SoaVjmQSwAuYENxjpu9o+9b7A6s8Lq88
         WoNA==
X-Forwarded-Encrypted: i=1; AL+hErFko+m6a4ItdrUbJ6UoaJpfYgks/whPZ8KC8k6pQKsfEqz0iugEL+NV1vSFtf7hCB4cuhYjRkdC7fWT@vger.kernel.org
X-Gm-Message-State: APuU4Z+P7Srie+DabMgKhF52u3hWFPIgr7jH4usW3r5dahHsCXxRFVSL
	4qqfX/2L7nMyLqEZSyKaiTvUABdE70KCZheLaBhFanwDl5Tjsv4v5NV5E1cvCMS68oPLGT3H6go
	yfGkl
X-Gm-Gg: AZFdTZdxpUPb4Yt7a52zE3FBKrbM/RvDdJOUlqJT4NBg0xAEr1+U5Rawwhv0Li0Co83
	gLywfCnGI1pmWZ5nJbc7mv1IUMxZY3EkQQGHE94VtMEIC7THLnkvIFdvsP0tR6iy0oiE6IQ+CT3
	u1SNo/Lyv3NsqtdQG8ktfcBVMYiPhr9IlW8+L69F/6uXjl5IdmUJNfI92Fw4rUdQBEJa2sy7OWC
	E4KgKvH85lBhETzHJbUdP/H+WmTFvUu9jtfrEtc7jA737IIeSJD0pxkkPUVwOudxZxlhJ9idHGv
	JaMkKA0o6h4cpLro7Oo7PjNJnbGBtOadA2vNhU4ibNQmkZBNzJrs7Jo+v95P+YNGbRznsBZLP/Y
	1kFCScgLtdVfjgp3gE8TpL/RppZqaktkzCrUSFRhHO1JXP4+KsC2V4/BLUXPYNJD6TG+etl7sV1
	73NLqCuqRbUSIB+YcUpSX+plZv9LYwemLtr6ucfjkvJu39MNIXH8/8eqwo0ENlq98K5lflfMRAT
	wJ7+3xtOe1ZOlQpimpC7j8U9IDRNKBSDKPL/4yCs5rjRiNdlp/OoA2aePLr/nvGA1y1gapU3Qme
	dcj5xA7bLdu7FHcjaJVOe9sk6RUC+t1CXyoC6cd/3d6JIlZD/A==
X-Received: by 2002:a05:600c:1396:b0:4bb:6a5a:782d with SMTP id 5b1f17b1804b1-4bbeb8de4admr48900265e9.17.1796399616468;
        Fri, 04 Dec 2026 07:53:36 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:35 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:23 +0100
Subject: [PATCH v3 15/19] ASoC: qcom: lpass: allocate LPM buffer memory to
 DAIs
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
Message-Id: <20261204-topic-sm8650-el2-v3-15-8384ef0ac751@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=14130;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=i0YNDObXhGYxpAP8QMtV6faE0MJ/7q24lUJmkXlcqoE=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHv1fj2x9Ew8Kyd0ine+YzylwDWhRg8brHOJirf
 pRu1pHOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7wAKCRB33NvayMhJ0c9aD/
 4tBPnOvg8L4D3DpFkq+Ke6v6NxXe7qS6YdFJNEV6KdoViisnaoXCk2yQ0RIA5+zJaJV8aSuy00Xt7j
 j6Eb+F7Q858tHbvYk/wDk8sjNQzkHjmdwQkI+Bzy9GYowGyAJdePgReG8KTsVAkjS9/aYR/xNIDz0C
 HN/+nFgysbp3xj4uU73jNG29dkyPsF+zD2tr+M5DKH3JXI/h/VFtHJBvjC2edyJBG6axDyIpLeWm5k
 /e1K7NPUS95D6QMO4T0d6SJhzRDpeya9Jdr1eE6nUzlWH4WV7LyzRoqRj3aORIC3hGEghCH5ur5H3W
 WiYbnnjPVemrFISCkvd5G4SKAsUylAH7+QyHVIqDHv1dLWqC0ODbwwrx3NamPU/1oUF8GKfE4Zxh0g
 7nIWLeqzEzOXk7GRx3XvqmaLpy4P8OP6VWZUlUIrtMO9+kKo6Kvbh2oFPb1YeVRQjIN74Agj+x5Kpk
 zZV1AGKdeWOUfuBPbVmzygwBjB/nVEc2Ft8Oh+tVT34b6HeAPIij5yLlj1IHGpEnRZ/IXOC0INNqnp
 Cll3ziwII3KUzShwTCK8ayyxugSaoqGivQicfzK6pTRGCIVFj+5giZg9A0QHdCyWYR3b097nH/XKv+
 oC1gAwHxwbJhhwpSxH+viDGZWJweVTT9QyeAEgpaYmsMgOq/PJVvJvoy6geQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

When using MI2S on non-core LPAIFs, the hardware can only
fetch data from the LPM buffers and not from DDR memory,
allocate the DMA buffers in each LPM memory for all users
and drop the static allocation.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c      |  41 ++++++----
 sound/soc/qcom/lpass-platform.c | 160 +++++++++++++++++++++++++++++++++++++---
 sound/soc/qcom/lpass.h          |  10 +++
 3 files changed, 183 insertions(+), 28 deletions(-)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index a83507c2cd55..8b005a87d408 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1169,6 +1169,8 @@ static void of_lpass_cpu_parse_dai_data(struct device *dev,
 			data->codec_dma_enable = 1;
 			if (is_wsa_cdc_dma_port(id))
 				data->wsa_enable = 1;
+			else if (!is_rxtx_cdc_dma_port(id))
+				data->va_enable = 1;
 		} else if (is_mi2s_port_id(id)) {
 			unsigned int port_id = mi2s_port_id(id);
 
@@ -1351,22 +1353,6 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 			if (IS_ERR(drvdata->wsa_lpaif_map))
 				return PTR_ERR(drvdata->wsa_lpaif_map);
 		}
-
-		ret = of_lpass_cdc_dma_clks_parse(dev, drvdata);
-		if (ret) {
-			dev_err(dev, "failed to get cdc dma clocks %d\n", ret);
-			return ret;
-		}
-
-		res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "lpass-rxtx-cdc-dma-lpm");
-		if (!res)
-			return -EINVAL;
-		drvdata->rxtx_cdc_dma_lpm_buf = res->start;
-
-		res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "lpass-va-cdc-dma-lpm");
-		if (!res)
-			return -EINVAL;
-		drvdata->va_cdc_dma_lpm_buf = res->start;
 	}
 
 	if (variant->mi2s_desc) {
@@ -1380,6 +1366,9 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 						   variant->mi2s_desc[i].reg_name);
 			if (ret)
 				return ret;
+
+			if (variant->mi2s_desc[i].lpm_type != LPASS_LPM_NONE)
+				drvdata->mi2s_lpm_enable = true;
 		}
 	} else {
 		drvdata->num_lpaif = 1;
@@ -1389,6 +1378,26 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 			return ret;
 	}
 
+	if (drvdata->codec_dma_enable || drvdata->mi2s_lpm_enable) {
+		ret = of_lpass_cdc_dma_clks_parse(dev, drvdata);
+		if (ret) {
+			dev_err(dev, "failed to get cdc dma clocks %d\n", ret);
+			return ret;
+		}
+
+		res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "lpass-rxtx-cdc-dma-lpm");
+		if (!res)
+			return -EINVAL;
+		drvdata->rxtx_cdc_dma_lpm_buf = res->start;
+		drvdata->rxtx_cdc_dma_lpm_size = resource_size(res);
+
+		res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "lpass-va-cdc-dma-lpm");
+		if (!res)
+			return -EINVAL;
+		drvdata->va_cdc_dma_lpm_buf = res->start;
+		drvdata->va_cdc_dma_lpm_size = resource_size(res);
+	}
+
 	if (drvdata->hdmi_port_enable) {
 		drvdata->hdmiif = devm_platform_ioremap_resource_byname(pdev, "lpass-hdmiif");
 		if (IS_ERR(drvdata->hdmiif))
diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index 5f6fc6063f3a..d8726e1c52e6 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -49,6 +49,31 @@ static const struct snd_pcm_hardware lpass_platform_pcm_hardware = {
 	.fifo_size		=	0,
 };
 
+/* MI2S ports with their DMA buffer in a LPM block */
+static const struct snd_pcm_hardware lpass_platform_lpm_mi2s_hardware = {
+	.info			=	SNDRV_PCM_INFO_MMAP |
+					SNDRV_PCM_INFO_MMAP_VALID |
+					SNDRV_PCM_INFO_INTERLEAVED |
+					SNDRV_PCM_INFO_PAUSE |
+					SNDRV_PCM_INFO_RESUME,
+	.formats		=	SNDRV_PCM_FMTBIT_S16 |
+					SNDRV_PCM_FMTBIT_S24 |
+					SNDRV_PCM_FMTBIT_S32,
+	.rates			=	SNDRV_PCM_RATE_8000_192000,
+	.rate_min		=	8000,
+	.rate_max		=	192000,
+	.channels_min		=	1,
+	.channels_max		=	8,
+	.buffer_bytes_max	=	LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE,
+	.period_bytes_max	=	LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE /
+						LPASS_PLATFORM_PERIODS,
+	.period_bytes_min	=	LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE /
+						LPASS_PLATFORM_PERIODS,
+	.periods_min		=	LPASS_PLATFORM_PERIODS,
+	.periods_max		=	LPASS_PLATFORM_PERIODS,
+	.fifo_size		=	0,
+};
+
 static const struct snd_pcm_hardware lpass_platform_rxtx_hardware = {
 	.info			=	SNDRV_PCM_INFO_MMAP |
 					SNDRV_PCM_INFO_MMAP_VALID |
@@ -312,6 +337,13 @@ static int lpass_platform_pcmops_open(struct snd_soc_component *component,
 			dev_err(soc_runtime->dev, "error writing to rdmactl reg: %d\n", ret);
 			return ret;
 		}
+		if (is_lpm_mi2s_port(drvdata, dai_id)) {
+			snd_soc_set_runtime_hwparams(substream,
+						     &lpass_platform_lpm_mi2s_hardware);
+			runtime->dma_bytes = lpass_platform_lpm_mi2s_hardware.buffer_bytes_max;
+			snd_pcm_set_runtime_buffer(substream, &substream->dma_buffer);
+			break;
+		}
 		snd_soc_set_runtime_hwparams(substream, &lpass_platform_pcm_hardware);
 		runtime->dma_bytes = lpass_platform_pcm_hardware.buffer_bytes_max;
 		break;
@@ -1038,9 +1070,10 @@ static int lpass_platform_pcmops_mmap(struct snd_soc_component *component,
 {
 	struct snd_soc_pcm_runtime *soc_runtime = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(soc_runtime, 0);
+	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
 	unsigned int dai_id = cpu_dai->driver->id;
 
-	if (is_cdc_dma_port(dai_id))
+	if (is_cdc_dma_port(dai_id) || is_lpm_mi2s_port(drvdata, dai_id))
 		return lpass_platform_cdc_dma_mmap(substream, vma);
 
 	return snd_pcm_lib_default_mmap(substream, vma);
@@ -1289,6 +1322,41 @@ static irqreturn_t lpass_platform_wsaif_irq(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+static int lpass_platform_prealloc_lpm_mi2s_buffer(struct snd_soc_component *component,
+						    struct snd_pcm *pcm, int dai_id)
+{
+	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
+	unsigned int port_id = mi2s_port_id(dai_id);
+	struct snd_pcm_substream *substream;
+	struct snd_dma_buffer *buf;
+	u32 addr;
+	int dir;
+
+	if (drvdata->mi2s_lpm[port_id] == LPASS_VA_CDC_LPM)
+		addr = drvdata->va_cdc_dma_lpm_buf;
+	else
+		addr = drvdata->rxtx_cdc_dma_lpm_buf;
+	addr += drvdata->mi2s_lpm_offset[port_id];
+
+	/* Playback and capture buffers are allocated one after the other */
+	for (dir = SNDRV_PCM_STREAM_PLAYBACK; dir <= SNDRV_PCM_STREAM_CAPTURE; dir++) {
+		substream = pcm->streams[dir].substream;
+		if (!substream)
+			continue;
+
+		buf = &substream->dma_buffer;
+		buf->dev.dev = pcm->card->dev;
+		buf->dev.type = SNDRV_DMA_TYPE_CONTINUOUS;
+		buf->private_data = NULL;
+		buf->bytes = lpass_platform_lpm_mi2s_hardware.buffer_bytes_max;
+		buf->addr = addr + dir * LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE;
+		buf->area = (unsigned char * __force)memremap(buf->addr, buf->bytes,
+							      MEMREMAP_WC);
+	}
+
+	return 0;
+}
+
 static int lpass_platform_prealloc_cdc_dma_buffer(struct snd_soc_component *component,
 						  struct snd_pcm *pcm, int dai_id)
 {
@@ -1311,23 +1379,25 @@ static int lpass_platform_prealloc_cdc_dma_buffer(struct snd_soc_component *comp
 	switch (dai_id) {
 	case LPASS_CDC_DMA_RX0 ... LPASS_CDC_DMA_RX9:
 		buf->bytes = lpass_platform_rxtx_hardware.buffer_bytes_max;
-		buf->addr = drvdata->rxtx_cdc_dma_lpm_buf;
+		buf->addr = drvdata->rxtx_cdc_dma_lpm_buf + drvdata->rxtx_lpm_offset;
 		break;
 	case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX8:
 		buf->bytes = lpass_platform_rxtx_hardware.buffer_bytes_max;
-		buf->addr = drvdata->rxtx_cdc_dma_lpm_buf + LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE;
+		buf->addr = drvdata->rxtx_cdc_dma_lpm_buf +
+				drvdata->rxtx_lpm_offset + LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE;
 		break;
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX8:
 		buf->bytes = lpass_platform_va_hardware.buffer_bytes_max;
-		buf->addr = drvdata->va_cdc_dma_lpm_buf;
+		buf->addr = drvdata->va_cdc_dma_lpm_buf + drvdata->va_lpm_offset;
 		break;
 	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
 		buf->bytes = lpass_platform_wsa_hardware.buffer_bytes_max;
-		buf->addr = drvdata->rxtx_cdc_dma_lpm_buf + LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+		buf->addr = drvdata->rxtx_cdc_dma_lpm_buf + drvdata->wsa_lpm_offset;
 		break;
 	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
 		buf->bytes = lpass_platform_wsa_hardware.buffer_bytes_max;
-		buf->addr = drvdata->rxtx_cdc_dma_lpm_buf + LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 3;
+		buf->addr = drvdata->rxtx_cdc_dma_lpm_buf +
+				drvdata->wsa_lpm_offset + LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE;
 		break;
 	default:
 		break;
@@ -1343,14 +1413,14 @@ static int lpass_platform_pcm_new(struct snd_soc_component *component,
 {
 	struct snd_pcm *pcm = soc_runtime->pcm;
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(soc_runtime, 0);
+	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
 	unsigned int dai_id = cpu_dai->driver->id;
 
 	size_t size = lpass_platform_pcm_hardware.buffer_bytes_max;
 
-	/*
-	 * Lpass codec dma can access only lpass lpm hardware memory.
-	 * ioremap is for HLOS to access hardware memory.
-	 */
+	if (is_lpm_mi2s_port(drvdata, dai_id))
+		return lpass_platform_prealloc_lpm_mi2s_buffer(component, pcm, dai_id);
+
 	if (is_cdc_dma_port(dai_id))
 		return lpass_platform_prealloc_cdc_dma_buffer(component, pcm, dai_id);
 
@@ -1413,6 +1483,7 @@ static int lpass_platform_copy(struct snd_soc_component *component,
 			       unsigned long pos, struct iov_iter *buf,
 			       unsigned long bytes)
 {
+	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
 	struct snd_pcm_runtime *rt = substream->runtime;
 	struct snd_soc_pcm_runtime *soc_runtime = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(soc_runtime, 0);
@@ -1423,7 +1494,7 @@ static int lpass_platform_copy(struct snd_soc_component *component,
 				channel * (rt->dma_bytes / rt->channels));
 
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
-		if (is_cdc_dma_port(dai_id)) {
+		if (is_cdc_dma_port(dai_id) || is_lpm_mi2s_port(drvdata, dai_id)) {
 			if (copy_from_iter_toio(dma_buf, bytes, buf) != bytes)
 				ret = -EFAULT;
 		} else {
@@ -1431,7 +1502,7 @@ static int lpass_platform_copy(struct snd_soc_component *component,
 				ret = -EFAULT;
 		}
 	} else if (substream->stream == SNDRV_PCM_STREAM_CAPTURE) {
-		if (is_cdc_dma_port(dai_id)) {
+		if (is_cdc_dma_port(dai_id) || is_lpm_mi2s_port(drvdata, dai_id)) {
 			if (copy_to_iter_fromio(dma_buf, bytes, buf) != bytes)
 				ret = -EFAULT;
 		} else {
@@ -1460,6 +1531,66 @@ static const struct snd_soc_component_driver lpass_component_driver = {
 
 };
 
+static int lpass_platform_allocate_lpm(struct lpass_data *drvdata)
+{
+	u32 rxtx_cdc_dma_lpm_remain = drvdata->rxtx_cdc_dma_lpm_size;
+	u32 va_cdc_dma_lpm_remain = drvdata->va_cdc_dma_lpm_size;
+	u32 rxtx_cdc_dma_lpm_offset = 0;
+	u32 va_cdc_dma_lpm_offset = 0;
+	int port_id;
+
+	if (drvdata->codec_dma_enable) {
+		drvdata->rxtx_lpm_offset = rxtx_cdc_dma_lpm_offset;
+		rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+		rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+
+		if (drvdata->va_enable) {
+			drvdata->va_lpm_offset = va_cdc_dma_lpm_offset;
+			va_cdc_dma_lpm_offset += LPASS_VA_CDC_DMA_LPM_BUFF_SIZE;
+			va_cdc_dma_lpm_remain -= LPASS_VA_CDC_DMA_LPM_BUFF_SIZE;
+		}
+
+		if (drvdata->wsa_enable) {
+			drvdata->wsa_lpm_offset = rxtx_cdc_dma_lpm_offset;
+			rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+			rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+		}
+	}
+
+	if (!drvdata->mi2s_lpm_enable)
+		return 0;
+
+	for (port_id = 0; port_id < LPASS_MAX_MI2S_PORTS; port_id++) {
+		if (!test_bit(port_id, &drvdata->lpaif_port_enable))
+			continue;
+
+		switch (drvdata->mi2s_lpm[port_id]) {
+		case LPASS_RXTX_CDC_LPM:
+			if (rxtx_cdc_dma_lpm_remain < LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2)
+				return -EINVAL;
+			drvdata->mi2s_lpm_offset[port_id] = rxtx_cdc_dma_lpm_offset;
+			rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+			rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+			break;
+		case LPASS_VA_CDC_LPM:
+			/*
+			 * VA Codec uses 12KiB, but MI2S uses 2x8KiB for playback
+			 * and capture, so it must be large enough to fit
+			 */
+			if (va_cdc_dma_lpm_remain < LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2)
+				return -EINVAL;
+			drvdata->mi2s_lpm_offset[port_id] = va_cdc_dma_lpm_offset;
+			va_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+			va_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+			break;
+		default:
+			break;
+		}
+	}
+
+	return 0;
+}
+
 static int lpass_platform_init_lpaif(struct platform_device *pdev, int idx,
 				     const char *irq_name, unsigned long irqflags)
 {
@@ -1625,6 +1756,11 @@ int asoc_qcom_lpass_platform_register(struct platform_device *pdev)
 			return ret;
 		}
 	}
+
+	ret = lpass_platform_allocate_lpm(drvdata);
+	if (ret)
+		return ret;
+
 	return devm_snd_soc_register_component(&pdev->dev,
 			&lpass_component_driver, NULL, 0);
 }
diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
index 71f1274dfa89..3a37bf992645 100644
--- a/sound/soc/qcom/lpass.h
+++ b/sound/soc/qcom/lpass.h
@@ -196,6 +196,8 @@ struct lpass_data {
 	int hdmi_port_enable;
 	int codec_dma_enable;
 	int wsa_enable;
+	int va_enable;
+	int mi2s_lpm_enable;
 
 	/* LPAIF instances, 0 is the core "lpass-lpaif" one */
 	struct lpass_lpaif lpaif[LPASS_MAX_LPAIF];
@@ -214,7 +216,15 @@ struct lpass_data {
 	void __iomem *wsa_lpaif;
 
 	u32 rxtx_cdc_dma_lpm_buf;
+	u32 rxtx_cdc_dma_lpm_size;
 	u32 va_cdc_dma_lpm_buf;
+	u32 va_cdc_dma_lpm_size;
+
+	/* LPM buffer assignment */
+	u32 rxtx_lpm_offset;
+	u32 va_lpm_offset;
+	u32 wsa_lpm_offset;
+	u32 mi2s_lpm_offset[LPASS_MAX_MI2S_PORTS];
 
 	/* regmap backed by the low-power audio interface (LPAIF) registers */
 	struct regmap *hdmiif_map;

-- 
2.34.1

