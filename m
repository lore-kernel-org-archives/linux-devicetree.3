Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399619;
	b=t2jO2Tp6e3TJvSViELdpbe3LK5+XIH6TJJlqbZHRS+/GUWcSTi+gD8QIYt7pHXLjVuwB
	 VKyuedNwcofG+taNhlnJ08Ok2fgn8by2I3i8Kt78PbQk7LAnlfBpWtnauSIlNvlBe/lVj
	 +7cdXjVsxCCX4ExFX841AmZltaPrtrZMvsDSYE5gNzsabjfhfnNLw5+O3N8MsPHEHoCa+
	 p9eAEMdGAQEh99D/4Qb5UhUZwI0xuJDooXj9MDlnO+Jqot9+1sIpZb+8wwKBDNLhltbnZ
	 o2xqNbX17Jyk2syPxwY6uMag5EHj/xGNz7i62yAhArO6UPYlZY+rzsHJSz0MzaoIa7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VVJhQwsRjheYMq7E2yGzrEhTk5s/4Pi/tuTYWNiWjko=;
	b=kx3SHixtz3lNTMxjw7lVn9RrukxTtL/ZxUcjDFFAyysY+WPU40DI2MHSHeG+PINrZ1n4
	 hfWZ8oMS3LdoFzBADRQo3qotb0FkvVyeoxfVhZW0zKRzJNt7Pb44T/zPBZgASIykINIgT
	 r3PW0RmCN4Jxc06mrrjTdOF471jTOl2K1k4NXt6nlMIiUInM/oedahkNPcMR5ZgBpR1pQ
	 G7ry1V17Bgr6vZvCXPZ3brj3NwKdPmPEaDMf4i6Ufv0pJn1AjCpsBDExaXDf1Gr70M0ef
	 6tcpDH3Konwr4Yb7vMjA4oZL7oPkJGEaKHcO3KNglI7glpWdvoUpD5Ytu4hnVAP+i9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qGaiw+cS;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07007606D5C5
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07007606D5C5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qGaiw+cS
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso11160985e9.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399617; x=1797004417; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVJhQwsRjheYMq7E2yGzrEhTk5s/4Pi/tuTYWNiWjko=;
        b=qGaiw+cSwCsThTP9aC3ug67Zr+B0iKG8bl7mMKO8m6Pd5jpBthK81HFOXlnBwHuTCr
         aRW0pzeNlS9wrdCJwYhDpuEylR+DtDDurO5L1MpGhjoHISetMZjXDSo4HDv1blI73221
         YWLICIb1r/4KGM89ald0hRc3iSyh3Y/4wUkM0WbUAjPQiX5HLvFovUrCy3Ekd9mTqu/+
         Mr2U+JUq/ALpW/CG4HBP69QOkK2QJtt6g+9X6CrQtKup/DQOJpsxVnoM9MoPterO/XHh
         ahEkHvPutzNlBFAPiQfiQ65dOM89RjrdvBmSyIQuCKIlkyHaLllSGmy2dpq/4QMq/wWm
         12Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399617; x=1797004417;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVJhQwsRjheYMq7E2yGzrEhTk5s/4Pi/tuTYWNiWjko=;
        b=0jVUEWc3M43rQzPtSVynuND6to7ie601oSZpDfNIS4V9MTY/X2+EtZfj5wOVSsJYfD
         sGBCBqcKCOQx2eFMmKfs+uEzEVzvETpytRC8DU3AYwOpYrGeExrGQ2yZwTvi7Sxb3yKX
         +SuuLvs9WzY2XFdzFUv/K/NeMNWyBuXM6FQxUtc+GkwRH1NU/y5ZkcDrYA83LcmEDzFF
         1I/cwB8mW1MzK0tEpEeHujrzYCsrIYPNncvf+6+jCe7YBNr/hZKuGNkfS0FAkB5rKROj
         /T5KV1XG3ZhuAp7b6pudGFX6umu6Dzup940r9eUcut51RGKTlT4TdmtzRhChLTnDuoHP
         M/1w==
X-Forwarded-Encrypted: i=1; AL+hErFTWDQV4/j0ek7p/1ev/JfC60U+6MSon/MzCee4FIOpFGh+orbobRg1CZcjhNlp/rxMcu0dYRsoUPRP@vger.kernel.org
X-Gm-Message-State: APuU4Z9dtKRl3s3ZgX5BX0J55uILUA/SyAZ1PpS+DLLZi4ZdcKw8Lpql
	yTUvrBiMiomDNropfkAdRmfydzEkLqrVK3RAKKANPOn/NZt9xH/4dHInjcMWjfsvz8T7iSzWLpT
	Xawg2
X-Gm-Gg: AZFdTZeET5VJGQIr2kIOYdz0Hdcf1dsHU7SHlxPaBmszW35iRifzMY0qCd3rQ916UgR
	ZaYLlVUO/Qsvo0opol1aaQ0uxTO4uTkT4OzYaa22eQCum171lqadsHjKfp+Uk+HaXk1apIff9x1
	RWfvxGjtNa/wl5rKA4DFcWahDbzwDQluk5sZLtNKtEMuELzgld/ZnIA6ct7q/ASqQhsa4s0DcoG
	/R09SVBnS6YC51FDjC0pmelh5/Muni5SobOXZqaDynJx3RM7CGUPFr+BGkhuexsbD8IfeSVJRyg
	vYjzL3TN9Bh48T19+oGHUMVFiFzei3PCZFS6YQ+dMUQNEKWooIhVZS4NabMAMclYjdocWHZUvzt
	K9n2hWZ4gZgOXuApETneAAU7ds3dZaAfc3Xe0Qc68hjwLHpRNRUv2nbqYmuvJpTw8dXYVVYzCBw
	a0xaSXvkfP9ft5F1W62IGUY3vR6bCAZ6yOw0jsUgdHJVGjRdwx5kmJun+N2omwtRoyb3web+EGI
	3GczDmvuL7a/bD8iQGYJNperSLLO9ygI1SsgZX1CfrOp0FrGb6bWkCEph3uGcm29UgRGAoyXYT4
	cy2w0RGI+a71sKTXVHyqlnHPjQj5n+EmrNNRgEcDIkSpC8Auo4s=
X-Received: by 2002:a05:600c:8b13:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bbeb8cde5dmr47435015e9.26.1796399617276;
        Fri, 04 Dec 2026 07:53:37 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:36 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:24 +0100
Subject: [PATCH v3 16/19] ASoC: qcom: lpass: enable the right codec_mem
 clock when usin LPM memory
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
Message-Id: <20261204-topic-sm8650-el2-v3-16-8384ef0ac751@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6561;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=uk3CHYwQ8gWmlrdbaFO/Xc25m80hPSF4BifAFdnrvKo=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHwedthZZV9a7ZDV+BxvhdrVEH03Ktx7JfAfhsZ
 4gtxLrWJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh8AAKCRB33NvayMhJ0eYdD/
 9d/Zaj2WeCF450nJrS4OxLCi7hZMCOgEpfpV16LsNCMl5Y84XE5f9QAVta4LFo4ttE1N7utv40+p/f
 eH3vIaJ8ggvwOvWfYL9AKXV1nxNGqdbHUKXFJw0Ws+qmFg7WNy6jqRPNGYywzx0aN40MnMSjc70Hs0
 MlAOwGt1FKnVDPlH5iBWIYkFP/y1e8fONhCA/+IYJJkk83sBLogMfho16dLr5cTeomHg55rMGeClDR
 mCtraXfpo9OQ4xBi2uJ9M73jWnD1exYXmL45YZjVAqXusRdvcAtVuBIU1EAZ/E1aMEc57tJpDUloy+
 b+4EAA9yPCLD+41BsogIEKMiq8ivrJPPhp6kKkO8ffV9vxpDS8thdyi2TN246dCCqBNswJR5TVhRtm
 SphWCUH/Cx6jzHBX5UUarJYwJgpIRKCLd8O+Bm8HgRxlyOyVMebeTIV/Tu7ogoilVJ2fBSijiBkeZO
 inlW6Ey76xd5oIMxGzf6w7IwQvM+VNYpFBa/tLVyRTbfgfMJ1EjisYHvsJE1FD0qDW0m8gd9wSh8O8
 bKqT/6vCj8vI72D20Q6iC0kcgDw6njDiQGSvDMSvrjAkT8P+kXdtJqxsaxoTR5cWaewRMeyJW+ZqeN
 22J9R26Z4UIxWNEKC+YKi1nXGscvLzkgPHB108Bh/1+hwIfJhn7zgGKz436w==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The LPM memory zone needs different codec_mem clock to be
enabled depending on the DMA buffer offset, add an helper
returning the right clock and add support for the MI2S
ports using a non-core LPAIF.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cdc-dma.c | 18 ++++++++++++------
 sound/soc/qcom/lpass-cpu.c     | 38 ++++++++++++++++++++++++++++++++++++--
 sound/soc/qcom/lpass.h         | 20 ++++++++++++++++++++
 3 files changed, 68 insertions(+), 8 deletions(-)

diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dma.c
index d7f85a4f9d99..291c92936043 100644
--- a/sound/soc/qcom/lpass-cdc-dma.c
+++ b/sound/soc/qcom/lpass-cdc-dma.c
@@ -200,12 +200,14 @@ static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
 {
 	struct lpass_data *drvdata = snd_soc_dai_get_drvdata(dai);
 	struct snd_soc_pcm_runtime *soc_runtime = snd_soc_substream_to_rtd(substream);
+	struct clk *mem_clk;
 
 	switch (dai->id) {
 	case LPASS_CDC_DMA_RX0 ... LPASS_CDC_DMA_RX9:
 	case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX8:
-		clk_set_rate(drvdata->codec_mem0, CODEC_MEM_HZ_NORMAL);
-		clk_prepare_enable(drvdata->codec_mem0);
+		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->rxtx_lpm_offset);
+		clk_set_rate(mem_clk, CODEC_MEM_HZ_NORMAL);
+		clk_prepare_enable(mem_clk);
 		break;
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX0:
 		clk_set_rate(drvdata->va_mem0, CODEC_MEM_HZ_NORMAL);
@@ -213,8 +215,9 @@ static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
 		break;
 	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
 	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
-		clk_set_rate(drvdata->codec_mem1, CODEC_MEM_HZ_NORMAL);
-		clk_prepare_enable(drvdata->codec_mem1);
+		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->wsa_lpm_offset);
+		clk_set_rate(mem_clk, CODEC_MEM_HZ_NORMAL);
+		clk_prepare_enable(mem_clk);
 		break;
 	default:
 		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
@@ -228,18 +231,21 @@ static void lpass_cdc_dma_daiops_shutdown(struct snd_pcm_substream *substream,
 {
 	struct lpass_data *drvdata = snd_soc_dai_get_drvdata(dai);
 	struct snd_soc_pcm_runtime *soc_runtime = snd_soc_substream_to_rtd(substream);
+	struct clk *mem_clk;
 
 	switch (dai->id) {
 	case LPASS_CDC_DMA_RX0 ... LPASS_CDC_DMA_RX9:
 	case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX8:
-		clk_disable_unprepare(drvdata->codec_mem0);
+		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->rxtx_lpm_offset);
+		clk_disable_unprepare(mem_clk);
 		break;
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX0:
 		clk_disable_unprepare(drvdata->va_mem0);
 		break;
 	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
 	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
-		clk_disable_unprepare(drvdata->codec_mem1);
+		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->wsa_lpm_offset);
+		clk_disable_unprepare(mem_clk);
 		break;
 	default:
 		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 8b005a87d408..a68ca4d4d63c 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -82,25 +82,57 @@ static int lpass_cpu_daiops_set_sysclk(struct snd_soc_dai *dai, int clk_id,
 	return ret;
 }
 
+/* LPM memory clock of the MI2S ports using a non-core LPAIF, NULL otherwise */
+static struct clk *lpass_cpu_mi2s_mem_clk(struct lpass_data *drvdata, unsigned int dai_id)
+{
+	unsigned int port_id = mi2s_port_id(dai_id);
+
+	if (!is_lpm_mi2s_port(drvdata, dai_id))
+		return NULL;
+
+	if (drvdata->mi2s_lpm[port_id] == LPASS_RXTX_CDC_LPM)
+		return lpass_cdc_dma_mem_clk(drvdata, drvdata->mi2s_lpm_offset[port_id]);
+
+	return drvdata->va_mem0;
+}
+
 static int lpass_cpu_daiops_startup(struct snd_pcm_substream *substream,
 		struct snd_soc_dai *dai)
 {
 	struct lpass_data *drvdata = snd_soc_dai_get_drvdata(dai);
 	unsigned int port_id = mi2s_port_id(dai->driver->id);
+	struct clk *mem_clk = lpass_cpu_mi2s_mem_clk(drvdata, dai->driver->id);
 	int ret;
 
+	if (mem_clk) {
+		ret = clk_set_rate(mem_clk, LPASS_CODEC_MEM_HZ_NORMAL);
+		if (ret) {
+			dev_err(dai->dev, "error setting lpm mem clk rate: %d\n", ret);
+			return ret;
+		}
+		ret = clk_prepare_enable(mem_clk);
+		if (ret) {
+			dev_err(dai->dev, "error in enabling lpm mem clk: %d\n", ret);
+			return ret;
+		}
+	}
+
 	ret = clk_prepare_enable(drvdata->mi2s_osr_clk[port_id]);
 	if (ret) {
 		dev_err(dai->dev, "error in enabling mi2s osr clk: %d\n", ret);
-		return ret;
+		goto err_mem_clk;
 	}
 	ret = clk_prepare(drvdata->mi2s_bit_clk[port_id]);
 	if (ret) {
 		dev_err(dai->dev, "error in enabling mi2s bit clk: %d\n", ret);
 		clk_disable_unprepare(drvdata->mi2s_osr_clk[port_id]);
-		return ret;
+		goto err_mem_clk;
 	}
 	return 0;
+
+err_mem_clk:
+	clk_disable_unprepare(mem_clk);
+	return ret;
 }
 
 static void lpass_cpu_daiops_shutdown(struct snd_pcm_substream *substream,
@@ -133,6 +165,8 @@ static void lpass_cpu_daiops_shutdown(struct snd_pcm_substream *substream,
 	}
 
 	clk_unprepare(drvdata->mi2s_bit_clk[port_id]);
+
+	clk_disable_unprepare(lpass_cpu_mi2s_mem_clk(drvdata, dai->driver->id));
 }
 
 static int lpass_cpu_daiops_hw_params(struct snd_pcm_substream *substream,
diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
index 3a37bf992645..9e18606ef3b8 100644
--- a/sound/soc/qcom/lpass.h
+++ b/sound/soc/qcom/lpass.h
@@ -30,6 +30,8 @@
 #define LPASS_CDC_DMA_INTF_FOUR_CHANNEL		(0x0F)
 #define LPASS_CDC_DMA_INTF_SIX_CHANNEL		(0x3F)
 #define LPASS_CDC_DMA_INTF_EIGHT_CHANNEL	(0xFF)
+#define LPASS_CDC_DMA_LPM_MEM_BLK_SIZE (2 * 8 * 1024)
+#define LPASS_CODEC_MEM_HZ_NORMAL		153600000
 
 #define LPASS_ACTIVE_PDS			(4)
 #define LPASS_PROXY_PDS			(8)
@@ -292,6 +294,24 @@ static inline bool is_lpm_mi2s_port(struct lpass_data *drvdata, unsigned int dai
 	return false;
 }
 
+static inline struct clk *lpass_cdc_dma_mem_clk(struct lpass_data *drvdata, u32 offset)
+{
+	unsigned int id = offset / LPASS_CDC_DMA_LPM_MEM_BLK_SIZE;
+
+	switch (id) {
+	case 0:
+		return drvdata->codec_mem0;
+	case 1:
+		return drvdata->codec_mem1;
+	case 2:
+		return drvdata->codec_mem2;
+	case 3:
+		return drvdata->codec_mem3;
+	default:
+		return NULL;
+	}
+}
+
 /* Vairant data per each SOC */
 struct lpass_variant {
 	u32	irq_reg_base;

-- 
2.34.1

