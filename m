Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491349;
	b=Z7Wk3uyDXZKuQcRt7XeQYy4lmHdnZ2ZQZdYDYGsS2ukvwS5+vC6L4adp0HYqRI2FxRrc
	 IwaC3KTr8604Ohliq7GjhSv1Z4C7y34QJIfEZ6VlA4dv8W9FAD2ZWhyxdOf3Z83ObvNlz
	 EDM0apex5sYQhN6fYJJBpMHpY6wTqyrdkHJ6YJ4jGTcmtrkeCMZhR2u1dqaDreZjIe2wa
	 AnRFW+m0PjirTzzs50Ry6a69PgBFO5s8a2xrGsPbavbVxsGUdvfuap4l4V9SBWNDxg3qD
	 +bB/sLWdbIi3w9u6SzvDV9Nl0l+WWDE7huQ6jZtkBDTZ57A/nZ6xnDYsOx99sKK4W5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=;
	b=wwiATU64OPkDV9FYkt9UK9c+yK53TWKjgLfVu1Luc8c/WfKKgy2OP7NK1Ydx/f1CWWWv
	 DpPUDTTD6wWdfvfeW0Ju2JrNCxyDVYQ/JqZO/0b9/TpkS3Jq4oi0Tmx3uXREx0rj6GN8B
	 kErtV5G6fM5mKQo9Z1ezt0rztpd4lWze6T7btNfNiq3sLzwiyE1k/EaDLmmGYIbhsgFoT
	 bfPUEJj7oBFhHFNhZdtvMi6dkzyte4S288HezPF3T8seApjec00uSTE9QT+NqD9SR/YRN
	 j9vES6vPbhNYPltoaWC4mcUUxP8kTTXwQzXdYymQpF1MpyHGX7jCTaRp81ue0fsN41A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRBSRRze;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9F6606A332
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 17:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9F6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRBSRRze
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso203394b3a.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 09:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491347; x=1797096147; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=;
        b=XRBSRRzeXRbk/BXPzCeemKo+7SidE2MJnM/ofoy5XQs4HgyFCNEZxix5oAEEwBB1b5
         oSNv5yNQ6M5uqEtvJ3cjsCnxMmRGZBP5p5wJzmwh8nyzEBnjhRdCht6Wr8RPqDno3kc1
         taGmisoNmE45r2AgU3HIajbvWkdXzDEKQvWn8rX+C/3+DrNHax1dh+tLyjqGNWDcxvv/
         nXSyvKSe6H87nCjfn/1yoW1JEUmU6LegLSeB9FmCSQb4WM+ELKDe9jmIDgyWSMa+dsfO
         FV4xt1fBvzSclLVdFAprpg0L68fOEMSL3tHiNh9YFfyNfOTou+HniWMeOuSQPIVMFzym
         VOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491347; x=1797096147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=;
        b=0GerQFxMdsb+1v3EF7iAIPgkXARO2uCMMH6LA4DFz0viPb/bzq7ZgFWNkPiEvvcgZY
         dhL/gf9bt9M7Ml7yumUm3A5+AJxwNkqioJL9ka2FqqGHQgONBS/pDbCmGmE5fGl2vJg3
         L2PnoEqsQyNFZoq7lBuykYdoTvZhXRttLyBVrYWmnyjIhejAoqMZO0niLhPOywcMW4wG
         F6ZbFxeZwlse25YTXbTQni2p0bruL98dGz84ZTYP7gsboqbCSytY5M2OLi6B6LYaUD0s
         YQoKDjpFnrsin5yZt0NVkpVcvOKTuYz8tNrtVsOIWfygIutL/16T+N1GvHdpHVavoQCj
         o2oQ==
X-Forwarded-Encrypted: i=1; AL+hErE5FeMUM+jsOBrFMRRFHdHiwddacSYvqsFffMcLRbsjz1BIg+AGQPtsUmSY2MIgMOMMFNVJ1oaEQJyP@vger.kernel.org
X-Gm-Message-State: AB4q+uHe+MgPf9GK8/r3UCWCZBs5sJGtPPI2w3WInrQnLHMTK58YykEm
	6riunGBXt73jOWyE3/uMO8pXhTLQ4HdupkWWn8BUXv90BBcb//8rb2Bn
X-Gm-Gg: AZFdTZdNFUimHYmy8RxOt9DOldi36livZ419CW4YWHc4ywpumyY50LJq+I+L3df/YUP
	JN2An0dVkmXQlAxpZgvkfFan0JpC3EilNQW76/ToRvHIgl1ISZgKypiXz8/huXniEVv/Y3R4A/O
	2PjOx0MQyBvFbdYBUfcdauxrB+PFikou7MI8hi9gMcSdURctEj9wLeJ8V90h00Pts1BVh6iLQfm
	Su+iBDf81XnkPHY4fyCFc/k6ugVplL7A1FTEwhqBD1y4ssyoqA7i2+eLqONDwFbFcQldSLRDANm
	umRo7tJpsQHqhknab4JMQkkoHjfWNq6RpCV+7C1Z9r4HIBDlq0OMbVyYiqkzWLWQI9Ya/gJMu3L
	A/QAEHoc40JajXSiY6sK8TkBDW7Q8D/g0FweT6yMl5DqBHnqwwpVZDSr0QA8ldd23lGxVcWXcHL
	BdLj/p7SGDqRfEtsLcusNvmkDzcwjyIOnxlnbVoCmyxK4BxkTkT2fYhk6jQsqyDdZ9cSotnID7o
	whH4Gm4V2W1a9lcEryVRQyTsHsAMtKLSb9JxQ46kl+WXnEr8dsdvOjA50oY+pZx/gIhXl0Wpfpc
	P5HXpjwuqzliFNNA3lmuzVEUmmHcszGMR7vFhzksUY1Uidv/7d1/dJXR9BlP6yyNGN7i4ZIrmxx
	+GXbgWIXWlZDcq/MV+OW/CssTdKr7GEJWd1Ll0FwBuCq6
X-Received: by 2002:a17:90b:3a4d:b0:3b4:1bf1:9873 with SMTP id 98e67ed59e1d1-3b5e0693f13mr5037573a91.19.1796491347392;
        Sat, 05 Dec 2026 09:22:27 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:26 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 02/13] net: ethernet: mtk_eth_soc: move PDMA TX ring registers to the register map
Date: Sun,  6 Dec 2026 01:21:41 +0800
Message-ID: <20261205172152.3142989-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

Prepare for RT3883, where the PDMA registers are at other offsets.

Add the TX ring registers to the pdma part of struct mtk_reg_map, next
to the RX ones, and use them instead. No functional change.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 18 +++++++++++-------
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  6 +++++-
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index e4b703a79d..20f6566a84 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -98,6 +98,10 @@ static const struct mtk_reg_map mt7628_reg_map = {
 	.tx_irq_mask		= 0x0a28,
 	.tx_irq_status		= 0x0a20,
 	.pdma = {
+		.tx_ptr		= MT7628_TX_BASE_PTR0,
+		.tx_cnt_cfg	= MT7628_TX_MAX_CNT0,
+		.pctx_ptr	= MT7628_TX_CTX_IDX0,
+		.pdtx_ptr	= MT7628_TX_DTX_IDX0,
 		.rx_ptr		= 0x0900,
 		.rx_cnt_cfg	= 0x0904,
 		.pcrx_ptr	= 0x0908,
@@ -1709,7 +1713,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 
 		next_idx = NEXT_DESP_IDX(txd_to_idx(ring, txd, soc->tx.desc_size),
 					 ring->dma_size);
-		mtk_w32(eth, next_idx, MT7628_TX_CTX_IDX0);
+		mtk_w32(eth, next_idx, soc->reg_map->pdma.pctx_ptr);
 	}
 
 	return 0;
@@ -2083,7 +2087,7 @@ static int mtk_xdp_submit_frame(struct mtk_eth *eth, struct xdp_frame *xdpf,
 
 		idx = txd_to_idx(ring, txd, soc->tx.desc_size);
 		mtk_w32(eth, NEXT_DESP_IDX(idx, ring->dma_size),
-			MT7628_TX_CTX_IDX0);
+			soc->reg_map->pdma.pctx_ptr);
 	}
 
 	spin_unlock(&eth->page_lock);
@@ -2527,7 +2531,7 @@ static int mtk_poll_tx_pdma(struct mtk_eth *eth, int budget,
 	u32 cpu, dma;
 
 	cpu = ring->cpu_idx;
-	dma = mtk_r32(eth, MT7628_TX_DTX_IDX0);
+	dma = mtk_r32(eth, eth->soc->reg_map->pdma.pdtx_ptr);
 	xdp_frame_bulk_init(&bq);
 
 	while ((cpu != dma) && budget) {
@@ -2750,10 +2754,10 @@ static int mtk_tx_alloc(struct mtk_eth *eth)
 			mtk_w32(eth, val, soc->reg_map->qdma.tx_sch_rate + 4);
 	} else {
 		ring->cpu_idx = 0;
-		mtk_w32(eth, ring->phys_pdma, MT7628_TX_BASE_PTR0);
-		mtk_w32(eth, ring_size, MT7628_TX_MAX_CNT0);
-		mtk_w32(eth, 0, MT7628_TX_CTX_IDX0);
-		mtk_w32(eth, MT7628_PST_DTX_IDX0, soc->reg_map->pdma.rst_idx);
+		mtk_w32(eth, ring->phys_pdma, soc->reg_map->pdma.tx_ptr);
+		mtk_w32(eth, ring_size, soc->reg_map->pdma.tx_cnt_cfg);
+		mtk_w32(eth, 0, soc->reg_map->pdma.pctx_ptr);
+		mtk_w32(eth, MTK_PST_DTX_IDX0, soc->reg_map->pdma.rst_idx);
 	}
 
 	return 0;
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 88a9b3b23b..1291c324a8 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -203,6 +203,7 @@
 #define MTK_RX_CFG_SDL_OFFSET	16
 
 /* PDMA Reset Index Register */
+#define MTK_PST_DTX_IDX0	BIT(0)
 #define MTK_PST_DRX_IDX0	BIT(16)
 #define MTK_PST_DRX_IDX_CFG(x)	(MTK_PST_DRX_IDX0 << (x))
 
@@ -621,7 +622,6 @@
 #define MT7628_TX_MAX_CNT0	(MT7628_PDMA_OFFSET + 0x04)
 #define MT7628_TX_CTX_IDX0	(MT7628_PDMA_OFFSET + 0x08)
 #define MT7628_TX_DTX_IDX0	(MT7628_PDMA_OFFSET + 0x0c)
-#define MT7628_PST_DTX_IDX0	BIT(0)
 
 #define MT7628_SDM_MAC_ADRL	(MT7628_SDM_OFFSET + 0x0c)
 #define MT7628_SDM_MAC_ADRH	(MT7628_SDM_OFFSET + 0x10)
@@ -1145,6 +1145,10 @@ struct mtk_reg_map {
 	u32	tx_irq_mask;
 	u32	tx_irq_status;
 	struct {
+		u32	tx_ptr;		/* tx base pointer */
+		u32	tx_cnt_cfg;	/* tx max count configuration */
+		u32	pctx_ptr;	/* tx cpu pointer */
+		u32	pdtx_ptr;	/* tx dma pointer */
 		u32	rx_ptr;		/* rx base pointer */
 		u32	rx_cnt_cfg;	/* rx max count configuration */
 		u32	pcrx_ptr;	/* rx cpu pointer */
-- 
2.53.0

