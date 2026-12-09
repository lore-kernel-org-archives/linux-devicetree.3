Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784357;
	b=C6esgUq711uDWX7NJlbEXl+Z7vzzYwGfw69/22OnNDfaJgSEGLfh/FmYYucBvdDVJ9qR
	 b4YOI2OtFztDVBoHXprdCPHPFWVcDs+8Mvy1gEsd36rVssORiKBXxjfpb69wvwyVapCrU
	 jzUUxxK1OKc9dpTncS291FgPaPvR/n2mGhl8CpfrloxXG/W8kxgWfWoVKT449as/JNoqu
	 rCfQYreZ6tYq5OJjKvabfU1OsGuZdU+JKLnXeUzqyFLpRpyaPGD+7qDXX4wnJde4YFg1D
	 +wgyn52t6WNYr1xIS/sEKlQxpV26vJPk+//6HtJxkf1YCzzpf+5kbLKsbsFXxig1/pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OOq9JB+w+5WRzqB0eAK5CMkmPNKRaFIa9AR8m+38UVU=;
	b=lugJe7BvJ/eVnUYwU4MmKDYuMFV/BIEj96ZBv2iPBf6PdTQwIKoeU5eLjyjNvBS8tbe9
	 3v1CeDzSktZw+9ciL2h7ALJApQWwGmfVeEoMI29deoD4XBS155aBk2gEqTXXBToYv7has
	 odg/B2l8BOhPlZZKni4XPrEHWfPv0+B1hhdZ9gLjjA19ifSTgHGXh+0otMFRDgDPsBOkK
	 p1XcZqsje8y5Xs+RlBPff5gadIs5ZWO3OYJIUbzTV6o/UX7J/ntdGT5et0e7OOzF/19nx
	 DOz3nO/P6rU70JozuNy/+UQELlvUHgtKCs3QqBoMdBY+yENZHAWKWU9JzA+AiDAV+pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BqQqpu47;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F47606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 02:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F47606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BqQqpu47
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f05b465cd1so3225085ad.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 18:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784356; x=1797389156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOq9JB+w+5WRzqB0eAK5CMkmPNKRaFIa9AR8m+38UVU=;
        b=BqQqpu47yamljwSD7GWEu5WUwMASY6nl3wlPbOKAC8JP7W89bejjUfPU6YTDVe1Bhx
         +WCdwMagf7EYLNemgrz37aFf+nqvgHpo4pg/+9YHITy+Rd1RYp2iw0jCg6UYrRNQ2anx
         7aVfrUe32czJZZSkMhSCzRobeOyBgJmq7zzr91eRgoRYgWgponFI9cKLwYhi+34KNz7F
         38VnpRdGtjj3jqbb12M3ooSBLlynTdFFrd5DxkCyHDd8Wp425mAJQhachJ897keVqVln
         tGJLogeZDf6la/ndeMkwAEiaFxk4epppG4uGw3UD5WwSSyw+/aresSAh91VMzx3A+LjJ
         d/UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784356; x=1797389156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOq9JB+w+5WRzqB0eAK5CMkmPNKRaFIa9AR8m+38UVU=;
        b=fM5wLDadylTLguXFGOiKTsCGsGeqOG4QvRFNWxhaulnNCkjJcWZmuKUXOoIPSLyDlA
         3WgVDoZ/FZbBnd7azpIMDCI7/uhXo53kaCRRO0a3xzRWulqF2+ivgV8Cos8AIoxKrhuI
         JbwuSLTfex606uPT9gKSpyYw4n1bHSiKbz1Jx4rl+cng+hva7sWcjCZr6FS3ApuBQbiO
         00104YLQPnKM1BafPfQoBasJ2I84ocmM/hYanB7ijwm1ISH1XjmLOaf7uMwP23VFYCsY
         Rxa0THoI3eaI61Du0WnEKLjqFoSMlcknzwiKR8yvSTqY7JFxCjSWHloyObtaQIZSVe7F
         +bCA==
X-Forwarded-Encrypted: i=1; AL+hErF3l3mKE9LKVpDgGZP4vEN+x3/nTLbD6kskb02eevtjm7TIwtcPW3dDIFje0jTbGknhvUr7kKHPg0/h@vger.kernel.org
X-Gm-Message-State: AB4q+uG41XCg08vWiUuLtpdB7k3ang+VfCPNzTavtutUjrMWddO802sO
	kuwMGi9pC3h1J4tbcLjLPXAIpmaZShPVJdS4agA9gu87gM77rlFCjJrViOexobJV
X-Gm-Gg: AZFdTZcafqmBxdC+Qd91YsqwO5LfF8pRtLIKfpGzmY4NlP520jiKcFz253qzzcWQXnA
	0EiYUoN3TLHI7mG0YP4ptEREKBpI6W5Qdw2pUW13kCVB4+M0AN12HB9Lk+EQVYJpmim8lcUbGr3
	jHFUF0t0Gz0/vneth4GO76fKy2B3pPSIj04HYL6FA02OK40uSj02B8N0oLjBXUs2TitmLM8P5lT
	YcQ6oV2QFYrJKg5n05TRqBuIwMkCWNzaDP9Rjpd6qQMYLiK5SYtu8CSBHwEwoFA8cIla8PYfPHb
	jsgSHho4WQ3lD3Ag+2ymS5+Usyp8zKpZ0Me1Oo2/xkfla7dvfRd4fzSOSA/jwC+9shuORATRtVm
	JknWfOoqUIMpxC1LH4Ol/fGZahas8bvIlR0cZAY3tVAy1cldIMQi2sTi3FHTvwGeQfwohbjeUWY
	N6oG2CjDtlQoWya4bGJ7+974aBih6DQX3IvvF7HzdTAAN4GVvOD8FvStlPa/PJ9683JKgLvIOn2
	9B0N1Wm7TkG/J83gy1BPIKSQpOuUlLRDRg5evhoOxSPJvwiTSzns2HMqbBzD0wzJnO8UgqzbUil
	4TgufNW9IeY6uXjqtcPaAOs9jZn7V0M9cbkiOBKhOtKwsr75Ffqx/gKEe5Q=
X-Received: by 2002:a17:903:324d:b0:2e8:3d48:4d80 with SMTP id d9443c01a7336-2f42c436158mr12878105ad.45.1796784356056;
        Tue, 08 Dec 2026 18:45:56 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm5508345ad.29.2026.12.08.18.45.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:45:55 -0800 (PST)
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
Subject: [PATCH v2 2/2] dmaengine: dw-axi-dmac: configure memcpy outstanding requests via DT
Date: Wed,  9 Dec 2026 10:45:35 +0800
Message-Id: <20261209024535.1817372-3-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209024535.1817372-1-shoubaineng@gmail.com>
References: <20261209024535.1817372-1-shoubaineng@gmail.com>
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

Read the snps,axi-max-outstanding-requests property and program the
CHx_CFG SRC/DST_OSR_LMT fields for memory-to-memory transfers.
Peripheral transfers keep the reset limit of one.

X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
  outstanding=1: 1175.693 MB/s
  outstanding=8: 2960.436 MB/s (+151.8%)

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 16 ++++++++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h          |  5 +++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 940b196b69d1..04d50ebf2203 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -122,6 +122,12 @@ static inline void axi_chan_config_write(struct axi_dma_chan *chan,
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
@@ -1446,6 +1452,16 @@ static int parse_device_properties(struct axi_dma_chip *chip)
 		chip->dw->hdata->axi_rw_burst_len = tmp;
 	}
 
+	if (device_property_present(dev, "snps,axi-max-outstanding-requests")) {
+		ret = device_property_read_u32(dev, "snps,axi-max-outstanding-requests", &tmp);
+		if (ret)
+			return ret;
+		if (!tmp || tmp > FIELD_MAX(CH_CFG_H_SRC_OSR_LMT) + 1)
+			return -EINVAL;
+
+		chip->dw->hdata->axi_rw_osr_lmt = tmp - 1;
+	}
+
 	return 0;
 }
 
diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
index d8dd07efe60f..518016f96e86 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
@@ -30,6 +30,8 @@ struct dw_axi_dma_hcfg {
 	u32	priority[DMAC_MAX_CHANNELS];
 	/* maximum supported axi burst length */
 	u32	axi_rw_burst_len;
+	/* Memcpy outstanding request limit, encoded as count minus one. */
+	u32	axi_rw_osr_lmt;
 	/* Register map for DMAX_NUM_CHANNELS <= 8 */
 	bool	reg_map_8_channels;
 	bool	restrict_axi_burst_len;
@@ -287,6 +289,9 @@ enum {
 	DWAXIDMAC_HS_SEL_SW
 };
 
+/* Outstanding limit fields are shared by CH_CFG and CH_CFG2. */
+#define CH_CFG_H_SRC_OSR_LMT		GENMASK(26, 23)
+#define CH_CFG_H_DST_OSR_LMT		GENMASK(30, 27)
 #define CH_CFG_H_TT_FC			GENMASK(2, 0)
 enum {
 	DWAXIDMAC_TT_FC_MEM_TO_MEM_DMAC	= 0,
-- 
2.34.1

