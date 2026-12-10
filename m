Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885852;
	b=tVobf/ubzplY2rtR93nvukRoAmY/p7v44pW0drsTViSj44wl9ynTKDRGvAxUbGmjTs9Z
	 TDIOGIgb2JkK2fD8touutjusKOkUwQeyTx76LhLB4KztsgbTkhgXTrxeU2OhhWwHVQv/S
	 Ef+XP3NaNH7XbMvFBOM1MT3rGUzIVrkW3hJRJ7s/fw4jAzaZIDe9acy0gcMGfe1QRnjBv
	 62ONZcQNfff6skbaaQb3UXuO/L7A1vwae83GjwqLuq6rHQ6fAey1mxolKTC0gBIMxPuFG
	 G9Bq3wscp4itVhhobk9PTyfmDtH1Zs434vlYMNphPkYSPHB31wPGZxBmC8Q5DJwamTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z4FJPnI3JseXnnd70ElJ9kRm07HKfwLi3MgQZm3h1g8=;
	b=lwH0tfGVWS5F8trsvWrvF+C9UHtdAAtHWGsZznz926egj9DfwVMHSmdOqWAZVmzwxYu2
	 HtPMRYp89VNRu8zuOYfXJoCTpoyJ8cXa9IR7qJN8n2jKqG+wxBTb0oX0/7YGEO8UKnd6q
	 /H9gHQ3eAJ0hMh8yy04xM0mSxfBPoxGx66e7z/cfeB5NkQDKiBMJ9ky93s7xO35QpyYuN
	 lwoz0cF8HblO8hdpRJI1VTI7AFTyblkY8jfvz5MkbqgLTZF7yNbgvGMdcwr2Wdvlk9Fda
	 3hFgWgNnagIAB3LJZRQjK9qoy+nUC8/zC/k4DCuP6thNajtGbyDouUCxRo2E9HCoC4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6aQhRW3;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F394606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F394606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6aQhRW3
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so973579a91.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 22:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796885851; x=1797490651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z4FJPnI3JseXnnd70ElJ9kRm07HKfwLi3MgQZm3h1g8=;
        b=X6aQhRW3dd45gOvzM+CnAbJ3VB1uX7IFZyIVIhy3VTc9LyX8Z7RgJAICc771ibCye+
         +uzN0CnEGL/OtZR2Noi8gx4dJLujNfzr+WyIjAvEFatHS12jsN4oiv4pHI2qRfX3MdvX
         Mix3kBdQQDylDCOtqoeg2sX/rTGlbIHLhr+dSpcR6/3NoxFhe/lY0zvp6+e0JYS3+Ope
         wEePQbXVp7EO4V3owwo2QVso28bUdW4RQ7RfxLl2/zaA1maZ1KvmJcjYx81Po6/K+qY6
         MvD2U9q3gs0QNkoBMFr+kMYLm6icZcj374a3trJaPEpYV3JaE8/WMxge4MVyZoBbi5+a
         FZtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885851; x=1797490651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z4FJPnI3JseXnnd70ElJ9kRm07HKfwLi3MgQZm3h1g8=;
        b=ywKwarjjL/UMdUMgiOqzZinKrs/tUT0AL2Oe4RQIemr3Olwxy4GJfx2O4QzK0LHEKb
         RXdffDetKsHLhqB1xjjQ5A5UWAW1jaRSZbul4GliQuqx1+A6KrNMlCjBZ8X1smI1uAwr
         AbD+w6nXLe93w8eyCL5onobtmsxuJPP5j+Nb2/m0lAkhhlgk2LGGBYLI5IJmPQKxmg5d
         0DLC2ykWeDEklU+X4zl4bnSjdBsoBb0/0Wjvgxm7g5Jaoqz4SMTgXWycMYO2VUkYRa56
         cNUwK9Mk1iuxsunTQaPAP7ck38vqV294kBCfcpn7/4puoKz3k1oMh/afx1DhGLr1ef2m
         753Q==
X-Forwarded-Encrypted: i=1; AL+hErEFZsO6vC37AJpKDcf3VbKMuSzAuFpjYUKb1E/JUsFpeV82JHexGeLLk0LQuV1tDXTN19AXhiDhr/kS@vger.kernel.org
X-Gm-Message-State: AB4q+uHlGh5nvZX2547uSughCdR4UVpwkFWBYyV2GQvrwSgTGy0dsq8y
	YzXh3Ms9P+xKz7fwdtBPOzpC6uSeDXyerbXwpigSjKIDjNSHtUHimWbP
X-Gm-Gg: AZFdTZf6UAHW0HJNgJTAzHuRwuG7IkbutbRuKn91Gvc4qI5ex+zF7UlcdHBPxsFpS5v
	vYckOeYtp2uWgVr/Puu4Ak+gseYu2TuZyEZaNGsUhlFjRJTvRwPnbLUvLnnZC87jN7CsCdf9y23
	oD+BTz2lrXqRI/NosuOEx/XJm9CNw2TasYy2rs61tQdR1K0daqvl6OQCFB6BxTXhaAuQJzTuwiH
	FPQu18ttpWdALGpd683KFAuht7xZuNQ4+5VfliZWYprgdQbMKowawKNVMrZ0nUNt0vR8YnkaxV9
	Df/U99CnGikFgovbNxpfZA0yydOoU4chkD8bPpzLbnA74ioh/+SzgFmkALumE5TgOHnOzUNIqlT
	zfTTw6rFL0B/tyA/ChywSDvGRNVUxnf1UsjVZGkoPoK8oMluNwubHBWcM4xrDDo0YR5ivXSqID+
	3oz7Zyp/icmrHIyn2aObXmishlSZVVEvLbOjUMIfy8Vm/KGoZUKy06aIPC2rra72C1YqwdJu1c9
	0ScBnbnM8oWonWXOuSw0TCJ+01p0Q5QnQpDilPKutZ9NgbKTkBWe37FJMpyrC38R6w78TQIpG7v
	RHsWD6hTra269fYoXBAiklL6d7PnJfyaFfOPvavZCAai4HrzdC0y3F3dLNoqqzrf7dJqKNJjas/
	4J8Cg
X-Received: by 2002:a17:90b:4f:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b86f508961mr6129448a91.63.1796885850797;
        Wed, 09 Dec 2026 22:57:30 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89fa419dasm1136213a91.1.2026.12.09.22.57.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:57:30 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v4 2/2] dmaengine: dw-axi-dmac: configure memcpy outstanding requests
Date: Thu, 10 Dec 2026 14:55:13 +0800
Message-Id: <20261210065513.429109-3-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210065513.429109-1-shoubaineng@gmail.com>
References: <20261210065513.429109-1-shoubaineng@gmail.com>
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

Add AXI_DMA_FLAG_HAS_OSR_LMT for the snps,axi-dma-2.03a compatible and,
when set, raise the memory-to-memory outstanding request limit from the
reset default of one to eight - the measured optimum on the X5 DSP DMA.
Older compatibles keep the reset value.

X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
  outstanding=1: 1175.693 MB/s
  outstanding=8: 2960.436 MB/s (+151.8%)

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 13 +++++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h          |  8 ++++++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 940b196b69d1..37e574cb2cd3 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -52,6 +52,7 @@
 #define AXI_DMA_FLAG_HAS_RESETS		BIT(1)
 #define AXI_DMA_FLAG_USE_CFG2		BIT(2)
 #define AXI_DMA_FLAG_ARG0_AS_CHAN	BIT(3)
+#define AXI_DMA_FLAG_HAS_OSR_LMT	BIT(4)
 
 static inline void
 axi_dma_iowrite32(struct axi_dma_chip *chip, u32 reg, u32 val)
@@ -122,6 +123,12 @@ static inline void axi_chan_config_write(struct axi_dma_chan *chan,
 			 FIELD_PREP(CH_CFG2_H_HS_SEL_DST, config->hs_sel_dst) |
 			 FIELD_PREP(CH_CFG2_H_PRIORITY, config->prior);
 	}
+	if (chan->direction == DMA_MEM_TO_MEM) {
+		u32 osr = chan->chip->dw->hdata->axi_rw_osr_lmt;
+
+		cfg_hi |= FIELD_PREP(CH_CFG_H_SRC_OSR_LMT, osr) |
+			  FIELD_PREP(CH_CFG_H_DST_OSR_LMT, osr);
+	}
 	axi_chan_iowrite32(chan, CH_CFG_L, cfg_lo);
 	axi_chan_iowrite32(chan, CH_CFG_H, cfg_hi);
 }
@@ -1518,6 +1525,9 @@ static int dw_probe(struct platform_device *pdev)
 
 	chip->dw->hdata->use_cfg2 = !!(flags & AXI_DMA_FLAG_USE_CFG2);
 
+	if (flags & AXI_DMA_FLAG_HAS_OSR_LMT)
+		chip->dw->hdata->axi_rw_osr_lmt = DW_AXI_DMAC_MEMCPY_OSR;
+
 	chip->clks[0].id = "core-clk";
 	chip->clks[1].id = "cfgr-clk";
 	ret = devm_clk_bulk_get(chip->dev, ARRAY_SIZE(chip->clks), chip->clks);
@@ -1670,6 +1680,9 @@ static const struct dev_pm_ops dw_axi_dma_pm_ops = {
 static const struct of_device_id dw_dma_of_id_table[] = {
 	{
 		.compatible = "snps,axi-dma-1.01a"
+	}, {
+		.compatible = "snps,axi-dma-2.03a",
+		.data = (void *)AXI_DMA_FLAG_HAS_OSR_LMT,
 	}, {
 		.compatible = "intel,kmb-axi-dma",
 		.data = (void *)AXI_DMA_FLAG_HAS_APB_REGS,
diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
index d8dd07efe60f..f23561b99af6 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
@@ -30,6 +30,8 @@ struct dw_axi_dma_hcfg {
 	u32	priority[DMAC_MAX_CHANNELS];
 	/* maximum supported axi burst length */
 	u32	axi_rw_burst_len;
+	/* memcpy outstanding request limit, encoded as count minus one */
+	u32	axi_rw_osr_lmt;
 	/* Register map for DMAX_NUM_CHANNELS <= 8 */
 	bool	reg_map_8_channels;
 	bool	restrict_axi_burst_len;
@@ -287,6 +289,12 @@ enum {
 	DWAXIDMAC_HS_SEL_SW
 };
 
+/* CH_CFG SRC/DST_OSR_LMT fields: outstanding requests = field value + 1 */
+#define CH_CFG_H_SRC_OSR_LMT		GENMASK(26, 23)
+#define CH_CFG_H_DST_OSR_LMT		GENMASK(30, 27)
+/* Memcpy outstanding requests, encoded as count minus one */
+#define DW_AXI_DMAC_MEMCPY_OSR		7
+
 #define CH_CFG_H_TT_FC			GENMASK(2, 0)
 enum {
 	DWAXIDMAC_TT_FC_MEM_TO_MEM_DMAC	= 0,
-- 
2.34.1

