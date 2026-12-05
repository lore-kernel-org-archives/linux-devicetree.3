Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491396;
	b=PRywm4pty1lfGcYICav3cVc38vNo5pMjhWzNJCOoYmcoI5AmCgCnlJXd6QcV68SrP8xc
	 CMbgwyNmxPs4q1r8oYHr5NW6W5KRZsWeXJbRa0yaHcjAe6ReL4zfcFPwJtcbRt+SOLbGF
	 mXA7ACxRUzNALnGW71jRre24eoDpxILLGYyIfgMCi35JlObe+n8fFzuwqBxjvlXAPcblg
	 WpUqeJhJnk0h/e7Y1OSN/i20q02WYcrHFDPptwDUyAB69bPBa27CIW968cqw4pG8d1mRq
	 EXf4OswQ5h19RugttTPgsJNXnmJsTXgUBTihMkDhO+NJDAG+CxAF0UFuBI4+94hh2vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QmERKC9f0+i9wU5JwZYUP0dx/2oTWp6klwZW+uhjZIk=;
	b=kSgdCNneh7rHqp8UyMbByFTt2YuArRkRQ6PTXN3IuabYn7de4r0wuZVDoTESVxw4YNHl
	 t1yRRKeyTOckqcoVdfkL2xLc7FGp4XlpKFz7Yo3gax620APPQrQfJOcfiGS0zu8SbCEaO
	 YuXa1Se8N2FPp6r8TCe3M2yRAmXq0xoIielvUq1EBVEX/rR7ILUkCyRrtrbTG2kB+W0nU
	 fP2qOZWk+yZHvMf6eMBOXr+JsGceViquzuc/gE5NvQQyRUsPU4YUfG2lJQX8k0M2YmCdN
	 fIk1H+zIfYeceyt9O6iRYxq5u6rmTm81eq9EU0yz8mkTvEm1nIxDT6RJRJrLIxMnuvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFkpkehD;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59AC606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 17:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B59AC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFkpkehD
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so1317099a91.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 09:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491395; x=1797096195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QmERKC9f0+i9wU5JwZYUP0dx/2oTWp6klwZW+uhjZIk=;
        b=GFkpkehDPBOqLCPUnbL/dl/FKukQANNmml04vTuVTEjIXm1VuWA86/gANVhwK6REjD
         DRhW18qc+XpBIpvVUQad7Rvf2nWsZVMQe/o2FBKT7PwVD7RsQXQz/SRCae1FoEjkyUnK
         Uw6GivFFTh17sJURwFDCOZC9LDPb0M/96a45P2ZhoyzzATAff54FDBEZkQ4HCC9x4ZJW
         /SeCP0wMIWB7GrNKv9cwIForbHWme5bXeOB/N/sAzL/bXon0mTDDK/7BWnthPa1s4uzo
         bUMIoCJb2yA71sjWNtQVfSea1OsjKgO3FyiL+zK39unrkV1qE8GuJCI8Y66nhchdv0Vc
         bk+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491395; x=1797096195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QmERKC9f0+i9wU5JwZYUP0dx/2oTWp6klwZW+uhjZIk=;
        b=UmKp7qOSEfALV5rfPi0xJMyFcB+MZ7lGhTwz26sTXb68XcdFYU5Vkx2zvyHEXzJSyJ
         DoEiKMbiOeIv6JkgQPjzeAzveWoLnIeTCaN9dA3PGMAsBCz2t8cgIUEmUwhufOhy9jzp
         E9Jhm9GlckbaP25xcJu1arQ3Leg61+npzq4HciST35ewk3WPW0IY/TMzdLnYaeNDFhPB
         3BAMK49L7ue6WtzDjQk4Y9Zc9qjq/VeEZMHimUN90stHVK2MwgV2jD7laoW2UY+6lG/B
         f4yYnvMPMbQIlqErOrVXpCpTGckdGXOmNFWaOA7Dya7ujh+qwpO5AkKUtC79+dTSnNRL
         oo8w==
X-Forwarded-Encrypted: i=1; AL+hErH56YZc0sAi8uCivnQLG8VSxCnHxi7E1aWVGfJ9bxkuXCT+u5psT6utZaPoVWX8AidsrYaIlwqCldcg@vger.kernel.org
X-Gm-Message-State: AB4q+uFEMbsqgtu7BnDQIFCRTtiO14NbIB0L6srQI4q0jEigsvIXfIgv
	zGlrz/5SukOR4kkEsr9T6mOz3Z2Fmh0+ETpAKki/bfUSNIakm0+der9E
X-Gm-Gg: AZFdTZcxDbgxA0ATrO4AjZSvbrat4U2sP5xxZuoD6ueNym6tn/MG6HOmYfgzX16Gyps
	x1axWlYWHAP/PEZzFDH44168EjgarbsVEW9sTUn13VU0LR7vOwHVl1HTJ54HcDhzV3jrd9d7kmC
	HUhwr1ndKuBamH75tiYNJyqAPzbZP7eq6SC5iRjf4hhUCfYxwxk7QOaaG2R2yTHINHrCLmuEpGv
	mjWv0Y8DqIl0z2xAe+pFMEvUj7XG7/XIsCTCdc8jiJ47HN/2Rypm3ESq36n7KCUGRZfxOJzjqNz
	FbrRXAgwTX/hEmHYPvvFptZDPm6wlc9nLXec7ZGbXcVD3p5k7AxzhFR/EYnXaEzO5E7T6uq/kvu
	tu56Ii2L4gTVVB4V4whAAjtF8Zzwx5VoHESyIUYTq095rrDVa4dqpLVqeiJcKhiUMVONbA0qSxt
	vQfzMjKEKRxijYdu4bCrwUQsTILSsJeO/aCQ426mGr4X8FuytKnhJjBn0hLURHoOdz7iDHetoGa
	/dsjcmk8eRywc61ymfSWA1aULVWyW3aw98tKSVqS4eG12Pq2TowLKh+kWtHwqT69nO0KKc65DvJ
	FcQgGuC4u2X8j2lSiIX4JgMBTCehUXy/DvO1N49pqOgNlKWkG384QwupK8tmASkiXHoAzGoQqwI
	OpAYcszBrSYKGHUuhr9KJl3JaknTY7auUPoXOoZ3kIZWI
X-Received: by 2002:a17:90b:54c3:b0:3b0:ae41:2706 with SMTP id 98e67ed59e1d1-3b5e0553c02mr5062086a91.4.1796491395070;
        Sat, 05 Dec 2026 09:23:15 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:14 -0800 (PST)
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
Subject: [PATCH net-next 11/13] net: ethernet: mtk_eth_soc: add RT2880 support
Date: Sun,  6 Dec 2026 01:21:50 +0800
Message-ID: <20261205172152.3142989-12-hjf3108@gmail.com>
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

The RT2880 frame engine is the one RT3883 has, with a single RGMII
GMAC. Its checksum offload should work according to the datasheet, but
the OpenWrt driver found that it doesn't, so leave it off.

Add support for RT2880.

Build tested only, as no RT2880 hardware was available.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/Kconfig       |  2 +-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 38 ++++++++++++++++++---
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  3 ++
 3 files changed, 38 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/Kconfig b/drivers/net/ethernet/mediatek/Kconfig
index 15a6468c57..48e9f72dc3 100644
--- a/drivers/net/ethernet/mediatek/Kconfig
+++ b/drivers/net/ethernet/mediatek/Kconfig
@@ -2,7 +2,7 @@
 config NET_VENDOR_MEDIATEK
 	bool "MediaTek devices"
 	depends on ARCH_MEDIATEK || ARCH_AIROHA || SOC_MT7621 || SOC_MT7620 || \
-		   SOC_RT3883 || SOC_RT305X || COMPILE_TEST
+		   SOC_RT3883 || SOC_RT305X || SOC_RT288X || COMPILE_TEST
 	help
 	  If you have a Mediatek SoC with ethernet, say Y.
 
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 33750f6b54..d442c33ee8 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -3678,8 +3678,11 @@ static void mtk_gdm_config(struct mtk_eth *eth, u32 id, u32 config)
 		val |= RT_GDMA_JMB_EN | FIELD_PREP(RT_GDMA_JMB_LEN, 2);
 	}
 
-	/* Enable RX checksum */
-	val |= MTK_GDMA_ICS_EN | MTK_GDMA_TCS_EN | MTK_GDMA_UCS_EN;
+	/* Enable RX checksum, else clear the checks that are on by default */
+	if (eth->soc->hw_features & NETIF_F_RXCSUM)
+		val |= MTK_GDMA_ICS_EN | MTK_GDMA_TCS_EN | MTK_GDMA_UCS_EN;
+	else
+		val &= ~(MTK_GDMA_ICS_EN | MTK_GDMA_TCS_EN | MTK_GDMA_UCS_EN);
 
 	val |= config;
 
@@ -4292,8 +4295,9 @@ static void rt2880_hw_init(struct mtk_eth *eth)
 
 	mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
 
-	mtk_m32(eth, 0, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
-		RT_CSG_TCS_GEN_EN, RT_CDMA_CSG_CFG);
+	if (eth->soc->hw_features & NETIF_F_IP_CSUM)
+		mtk_m32(eth, 0, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
+			RT_CSG_TCS_GEN_EN, RT_CDMA_CSG_CFG);
 
 	mtk_w32(eth, RT_PSE_RESET, RT_FE_RST_GL);
 	mtk_w32(eth, 0, RT_FE_RST_GL);
@@ -5840,6 +5844,31 @@ static const struct mtk_soc_data mt7988_data = {
 	},
 };
 
+static const struct mtk_soc_data rt2880_data = {
+	.reg_map = &rt2880_reg_map,
+	.caps = RT3883_CAPS,
+	.hw_features = MTK_HW_FEATURES_RT2880,
+	.required_clks = RT3883_CLKS_BITMAP,
+	.required_pctl = false,
+	.pse_fq_cfg = RT2880_PSE_FQ_128Q,
+	.version = 1,
+	.tx = {
+		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = RT_INT_TX_DLY,
+		.dma_max_len = MTK_TX_DMA_BUF_LEN,
+		.dma_len_offset = 16,
+		.dma_size = MTK_DMA_SIZE(2K),
+	},
+	.rx = {
+		.desc_size = sizeof(struct mtk_rx_dma),
+		.irq_done_mask = RT_INT_RX_DLY,
+		/* no .dma_l4_valid, the GDMA doesn't check the checksums */
+		.dma_max_len = MTK_TX_DMA_BUF_LEN,
+		.dma_len_offset = 16,
+		.dma_size = MTK_DMA_SIZE(2K),
+	},
+};
+
 static const struct mtk_soc_data rt3883_data = {
 	.reg_map = &rt2880_reg_map,
 	.caps = RT3883_CAPS,
@@ -5898,6 +5927,7 @@ const struct of_device_id of_mtk_match[] = {
 	{ .compatible = "mediatek,mt7981-eth", .data = &mt7981_data },
 	{ .compatible = "mediatek,mt7986-eth", .data = &mt7986_data },
 	{ .compatible = "mediatek,mt7988-eth", .data = &mt7988_data },
+	{ .compatible = "ralink,rt2880-eth", .data = &rt2880_data },
 	{ .compatible = "ralink,rt3883-eth", .data = &rt3883_data },
 	{ .compatible = "ralink,rt5350-eth", .data = &rt5350_data },
 	{},
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 72d0a9566e..fbcdcbd849 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -55,6 +55,8 @@
 				 NETIF_F_HW_TC)
 #define MTK_HW_FEATURES_MT7628	(NETIF_F_SG | NETIF_F_RXCSUM)
 #define MTK_HW_FEATURES_RT3883	(NETIF_F_SG | NETIF_F_IP_CSUM | NETIF_F_RXCSUM)
+/* checksum offload doesn't work on RT2880 */
+#define MTK_HW_FEATURES_RT2880	(NETIF_F_SG)
 #define NEXT_DESP_IDX(X, Y)	(((X) + 1) & ((Y) - 1))
 
 #define MTK_PP_HEADROOM		XDP_PACKET_HEADROOM
@@ -665,6 +667,7 @@
 
 #define RT_PSE_FQ_CFG		0x40
 #define RT3883_PSE_FQ_256Q	0xff908000
+#define RT2880_PSE_FQ_128Q	0x80504000
 
 #define RT_CDMA_CSG_CFG		0x80
 #define RT_CSG_ICS_GEN_EN	BIT(2)
-- 
2.53.0

