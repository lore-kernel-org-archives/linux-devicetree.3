Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499311;
	b=lfY9i+9OTIfe70qR7VbaktXymF+cjdAEmuIb4m8K3NH4sj8GsBBQlA1+D9ZsA5g+xQPX
	 dL4wWE1sUV+tzlOVy8rfJ68F1ElZujMqn/hNx5ZW5Gr2dIkELbPlNAE91ajYne6xiuj6d
	 5ESaKtbcE1pHHkmJe4nSKJDAzFlJJO+bdERuTnj8NIAJbrxGocD0S06ED7wDkAbfVETP7
	 WAo24yHSJjgxzN8Km1PxFaBxXDuWULGpH7zTbcIOWDRKyKuDT+4/PsdH+fgquAf3G60HD
	 ZdD34ZnwUPyWtjzs/tVwFBFXkkgmEh8TGQq+Vw8+4fqRzKQnuCiEsIgM316h+hockFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=40UxniWYuplJfYAbi9NyE+Fjhwi/n3pOUP1ZsVINepE=;
	b=zocKuKpcq1MzZq97bF9t/Ri0vf0wRm5qZu+0N875kfOo8jRn2A7y4VVnLjeYOWORFUqm
	 XyvQKMBHVySAxtirpKGii7WNyLKc9eG4I5cqVKsbS7s7DPAl0Kn5cBdTYcp2TQn44edfa
	 aeagqOSfb6FL26UFbq1dwpSZtGsToj2EPr/+cQkR1dgiwjHB+4UmRrnqm0JQ1z6U83r27
	 wnB4HcLFfVpsoYUbyjokBxxvPQ3pZOxtnU0vhU2vAaB/ZJcmlCp/3HghfiYQj0CVd6zN8
	 AI6Isu68h2/aUkjFKlVqc9T13JsXPVF75uJcjiYJb9MXtnAy+BNfmKUtjaJLoszpQJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WYvSuplg;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AA2606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94AA2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WYvSuplg
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e47347279so346142f8f.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499309; x=1798104109; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=40UxniWYuplJfYAbi9NyE+Fjhwi/n3pOUP1ZsVINepE=;
        b=WYvSuplgc1J1qlYrjrQTLBozeYlyvD3ePNg7s5Ay5PcPnXfOS1RNOoODsb8DsgYU1J
         4Vv/4SC5Cmt7oR7xQWt/03MHUZ7XR83OfAR+UNag8hBmfW2nDbyqUCFQ0/kLIGIBZCcr
         nNj3NuHA/Vg/VTZlESuIcgGyHrczeoveyvsoa6hNT8hQhhMGCOuLTdrnwfcAxK7WCx5h
         yrmZcY8zkeq9zYFYB0Wz4ahJjQ0JiPSUm0oLaNGb3ECaowgpIXJMFElJW/hWcNzjAdh5
         7BocmPLDv3tjRWglvervMBkYC3inffyYu+ALbI6h7Z+JgYAas8ezsfdAf8yicVdsGW7d
         P/jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499309; x=1798104109;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=40UxniWYuplJfYAbi9NyE+Fjhwi/n3pOUP1ZsVINepE=;
        b=Xe/G3YPmOuOdCFUUEqgbBCCc30Ku2+bDE/zseYSmbG2r19aTmUUM1cKhxWli35PvZP
         ZafY1ou0BVr1YmcR/c9uUHANGP7TfBCjZfAuYt/9p8PhgMbJ0EMvgn50JKtUrgR69ZQF
         oMBFYCqkAGkNAxp1Wpmf71iAf0sRdoy8N8qVb/JTyaiVjFLalxEeC6oAUwDTy8nu/M7p
         WqdPFpbvxN6xB21pTmtqvNt+Q9dovciyVnZucghTnosH5FM0mPtm9Jq6+47achZZb7ea
         KDZWMqatAFv8RwAgHe1/Rqv4o7BVK3eSMHca+B0YIkNtDidXlgofELi7hOelNxVJ6huw
         +GXQ==
X-Forwarded-Encrypted: i=1; AL+hErHQ9cwgaWk9RyyDMa3j0Q+8uz2V3yR+pJUO0MGWZOkrVD8+oC9TBG+jY0E5RfqVrTfO08EM2Ko4obSZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHknlyVJgsRuH9vY4w4uS4iDEChktROm9f8VGEUDe9HLmDs5CRh
	O4g/lr3vhC5UB0Zxm6m95jEQDi1qPe81jD/sWmCESFOtDsnSPbNhnIXW6eSNskaTWxN9ljxzek5
	oeY3I
X-Gm-Gg: AZFdTZcwZz1RX3DjNRkYajKTRIK1fYLAI6u15qMedwXEpZo5ktEqbuJou4IFmnRLpLL
	RhKOULxSpFAPmTPb7DiKsr1TsEoMtUVrwASsx7gC4C/i0qQqUSw+sb7LqzBTRScIEYfYE9u+XvC
	8vphj54P31Xxz9sdE9TUFPa5vPTztOFhtCEw++CorvY7NpGNc9LZVc9jDyCA8Ddp1Ffbblm/JGv
	O2ZfCurtAJR70RchMmNi4XRf2Nu5RiHUeCPx5tMwh717JiJmezta9NL4T9rfShf5PWJeOM0QRJT
	OVjsNFPdHY8V2+UTe0FFvbLovIlvza+4IW593PNBaaUP+M1d+qbyWXtCT1BV5BfxcJ3JJAgpnq1
	TlGMlvD9rB88SI5off+Ztv8p7N2QyzABY5KTk4OwF0Pj+/+0F+PnEBGm4f3dTYcMyJusDJuJIeP
	sKI01StJTxxeerzrIrOljrmeC0myLUr9WdivJaKLSuAZEuqaaRM+cVIWYuTKGYE0ZPcgtpP9N+6
	Rd0payf2G666McSZ1V7SWd3gCzJ9hNdtmPsLniz6PFDwgsqX1FYZqTQJumQ3YeoIJPbtDcAEedC
	yLCwR/w8GE3ZB/FereDUZDMBvu3NbQD5c+m7upJd25HM0Xlv7osQW0T4m/OyBLjp+lCv6VM=
X-Received: by 2002:a05:6000:230f:b0:4ea:ee80:7fb1 with SMTP id ffacd0b85a97d-4ec1d5ae638mr2284175f8f.44.1797499308773;
        Thu, 17 Dec 2026 01:21:48 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:48 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:38 +0100
Subject: [PATCH v2 14/15] ASoC: qcom: lpass-platform: fix the LPM buffers
 mapping lifetime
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-14-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4463;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=ivfAi78QSJRFlznr+bsdezgova2A4GcGsj6yvTRXU4M=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mecI3FAnpunSVU+Tzs9C8d/CprZR6/l09cuhdh
 7pKstiuJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpngAKCRB33NvayMhJ0UZkD/
 wM/ETP9Giy6NmJ7A7tGf2eAKcw3s7FZzeX6H16q1SQm9ma5VS1zk0R73w9YWVZvi6Buw9VcQcsHAQm
 lxS67G9C0NVJfu5DscGIQAKCxJjvJQYJPOrqrxqUPeCiFMJSC0dWF3WgEgXlb+u/4Wy6J79fHHuhqE
 Q6O9o8MNgAD5ijw7WE2k3C98cDcsWAGIIrjyX2kbnQP8qrhh/cAPHveInHRDPj/L1M56OCwQhhLFjK
 pa7ucLwx5w3T8bKWtdfcmpT42f2Lj5IDg8xdjCPKRPoGPxvJGOTEUBo7GSiejub5ZQYNq8VWbL0CRz
 P/6v4+/9Sgrf6f75NNTsabFFJA4/bdtGTvrQYQJH5oEIdTctx3mCWRYPa2SB6psuaxHwPK0mgZZQ01
 SegTATF+rylgD4LkOJubLstiNFMUQ81FzUhBSrVPb6tMMDf9m9iOhDwVY7VeKKLmH8vXwIq/ppfw2v
 c5wKGs7nN7OOc3O+vBP3qT8OpgPbk6NEb7rK/RCoC9DAt/hGX0dy+cy/vG0C+7+NTorYpiEfFh6vB3
 C9cO8UGwCrDkbXAy4BewAXyC9XpRe+SfgykyyF9sT0fjMw69ytJK0fR9zDdjcOBfpyQaCY1u7uk9Qf
 kO2XZBXJ1Ecu10F2fX8e5PQHFr4d4i6CLLNSs1zxbXCihitX3N3Xozr9vblw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The codec DMA and I2S LPM buffers are mapped with memremap() but the
result isn't checked, so a failed mapping leaves a NULL dma area which
lpass_platform_copy() dereferences on the first read or write.

The mappings are also never unmapped, and since the buffers are
declared as SNDRV_DMA_TYPE_CONTINUOUS the PCM core frees the mapped
address with free_pages_exact() when the card is released.

Return an error when the mapping fails, and add a pcm_free callback
unmapping the LPM buffers and clearing the dma area so the PCM core
leaves them alone.

Fixes: 7d7209557b67 ("ASoC: qcom: Add support for codec dma driver")
Fixes: 1861178fcd77 ("ASoC: qcom: lpass: allocate LPM buffer memory to DAIs")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250324@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250333@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 48 +++++++++++++++++++++++++++++++++++------
 1 file changed, 42 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index 753c0194666f..4c311f229650 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -1383,6 +1383,15 @@ static irqreturn_t lpass_platform_wsaif_irq(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+static int lpass_platform_map_lpm_buffer(struct snd_dma_buffer *buf)
+{
+	buf->area = (unsigned char * __force)memremap(buf->addr, buf->bytes, MEMREMAP_WC);
+	if (!buf->area)
+		return -ENOMEM;
+
+	return 0;
+}
+
 static int lpass_platform_prealloc_lpm_mi2s_buffer(struct snd_soc_component *component,
 						    struct snd_pcm *pcm, int dai_id)
 {
@@ -1390,8 +1399,8 @@ static int lpass_platform_prealloc_lpm_mi2s_buffer(struct snd_soc_component *com
 	unsigned int port_id = mi2s_port_id(dai_id);
 	struct snd_pcm_substream *substream;
 	struct snd_dma_buffer *buf;
+	int dir, ret;
 	u32 addr;
-	int dir;
 
 	if (drvdata->mi2s_lpm[port_id] == LPASS_VA_CDC_LPM)
 		addr = drvdata->va_cdc_dma_lpm_buf;
@@ -1411,8 +1420,10 @@ static int lpass_platform_prealloc_lpm_mi2s_buffer(struct snd_soc_component *com
 		buf->private_data = NULL;
 		buf->bytes = lpass_platform_lpm_mi2s_hardware.buffer_bytes_max;
 		buf->addr = addr + dir * LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE;
-		buf->area = (unsigned char * __force)memremap(buf->addr, buf->bytes,
-							      MEMREMAP_WC);
+
+		ret = lpass_platform_map_lpm_buffer(buf);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
@@ -1464,9 +1475,7 @@ static int lpass_platform_prealloc_cdc_dma_buffer(struct snd_soc_component *comp
 		break;
 	}
 
-	buf->area = (unsigned char * __force)memremap(buf->addr, buf->bytes, MEMREMAP_WC);
-
-	return 0;
+	return lpass_platform_map_lpm_buffer(buf);
 }
 
 static int lpass_platform_pcm_new(struct snd_soc_component *component,
@@ -1489,6 +1498,32 @@ static int lpass_platform_pcm_new(struct snd_soc_component *component,
 					    component->dev, size);
 }
 
+static void lpass_platform_pcm_free(struct snd_soc_component *component,
+				    struct snd_pcm *pcm)
+{
+	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
+	struct snd_soc_pcm_runtime *soc_runtime = pcm->private_data;
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(soc_runtime, 0);
+	unsigned int dai_id = cpu_dai->driver->id;
+	struct snd_pcm_substream *substream;
+	struct snd_dma_buffer *buf;
+	int dir;
+
+	if (!is_lpm_mi2s_port(drvdata, dai_id) && !is_cdc_dma_port(dai_id))
+		return;
+
+	/* Make sure the PCM core doesn't free the LPM buffers as pages */
+	for (dir = SNDRV_PCM_STREAM_PLAYBACK; dir <= SNDRV_PCM_STREAM_CAPTURE; dir++) {
+		substream = pcm->streams[dir].substream;
+		if (!substream || !substream->dma_buffer.area)
+			continue;
+
+		buf = &substream->dma_buffer;
+		memunmap((void __force *)buf->area);
+		buf->area = NULL;
+	}
+}
+
 struct lpass_cdc_dma_pm {
 	struct regmap *map;
 	int irq;
@@ -1674,6 +1709,7 @@ static const struct snd_soc_component_driver lpass_component_driver = {
 	.pointer	= lpass_platform_pcmops_pointer,
 	.mmap		= lpass_platform_pcmops_mmap,
 	.pcm_new	= lpass_platform_pcm_new,
+	.pcm_free	= lpass_platform_pcm_free,
 	.suspend		= lpass_platform_pcmops_suspend,
 	.resume			= lpass_platform_pcmops_resume,
 	.copy		= lpass_platform_copy,

-- 
2.34.1

