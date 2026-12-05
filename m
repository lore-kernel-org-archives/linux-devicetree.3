Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491342;
	b=ovmYSFF5+62OzPBThWzSKNcssoBGdUDvgl3J0rDSQlYo6JeaOTG2/SkIB4k6VIiAh/+y
	 AET6AmN9xKb38/N68XdxftYSJ956ainNirHgpuzrcqmJDerM62AZ60tf7M+5b4BHRcUzV
	 d+J2zekgD6VbMoDuGJcp7cKfGjABE/whVwgnxVmAJT42/XHjj6RHjE3NvEUh9CFj9Po8h
	 U/acnKpZx+/M4UC+Rmwqb9JDcni8g+og6Jiz4sRdOGyutG3ZUQbVJH1wIdep6bdkzTraC
	 wkvoU4JtzuYT8od8RzxB3K7Z7dWTsiAafx4JFLvvHOu9mIvSsNDcpWPNJvPt3I7PF6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=;
	b=xJ/IcnQB0cn0kQ7bmIWpSjEIH5yyYNBq/aY3W7BuhGRiACugLz+6RoDbrDbGwjz2I0If
	 xw3m8kXOp8TxCYDRNOLQNI4UJj6ZzEcCGzZMpIQu8R+WvAQDH44TGiBVrKMrdHEhj3YYb
	 7ZIU5x8WTmCCpg4s4j0Ar6XRXLIC7LmO7Fz4mqYxn7qWz53yL2W4H7Bezr3nVfDuB7kuS
	 iP00EFcfrcochXkOGuTVh0z99NlnW/6wuxPEZaVvUoJzb8qMWhcgsdIL7DJUnE5520qMl
	 7wKPOTVXG/bPSFtq58mN6zaeqIdfrlo0sXhNRK9l7x11G/00mB+geKPLN0XhfjcgYug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4uRb+43;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63764606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 17:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63764606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4uRb+43
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1327889a91.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 09:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491342; x=1797096142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=;
        b=a4uRb+43b/fIPSpCUsoXyWNpFXBIrcXNVlTADhU5D8pFLJCDgUZJR/IdQ8WYL2DU/o
         cfDx8Xel9ZD8+2RQJuQPlGhotKX37KRK7JBa5Tr8mqwnUq7qYv/tClf4EdvAbv06IFax
         llBjm/ttx4yP0ESUZkapQ2XGiTjWG6xq1TKGPifawQ7k52WL19cIvmybrHL+paiKkjaw
         ympKypcJ4RqI8xzdlpPIMCEgFZkbewG+CIM8C0W/aQnt5FdPd/vnxJpRImds5g2tSyIr
         2dd5DfsjDBRbbMtzByVcFnH2ZSxXYY5NLtrsW5sbFvVj9EbNft5xZMdZwL1zvs0T7NcY
         wSjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491342; x=1797096142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=;
        b=0tjO2doSdoQIBv+NowxOA4Dpgf2S+e8ztEembiC8PkZiNOds//L9YZasj5aKggWA8E
         SYSbShqubwKsw4f8bztHxr/D4EuUVvrzvo03hijtQKAxiwjB+AuPE4+DiET9widT70OD
         jJQukzPDsgNfoXhyX4Dyywnp4wKkPb8R+iu1X/vBNToh/LCAweJWGX36UF4O/X9hIEpr
         vyxnGnOr+K+20pPr+ApAIyuVfw2vFCxetc4y7TSVdgVzhGkXiSN/SGgikZAgLrPjGv5X
         oU1Xg/F4VmfEIZoxCCFgZhY1/NctpDoZqmLSyX7T4w7Pw/+8wR/vMJy9NtGNihBDzVpG
         9tUQ==
X-Forwarded-Encrypted: i=1; AL+hErGDEtz2cz0lD+TUnDhkrez//yieEidQHelAKmtp56ggwRLwWMlijAUnfZYshOc5hHrmChhE+lZUxMyk@vger.kernel.org
X-Gm-Message-State: AB4q+uE2uX15dGtsNUja+rzpIguVeOXKFWO5O0OWBF5Vb//waoZwzK/+
	kiEPaP6PFVx4tWhse9TnOLgaHmZKw0t9uGkN8x0E+usygYPjhTwjPfpw
X-Gm-Gg: AZFdTZcvNuriG8uogprZQekrA1pInCCtVy82sjo1Orl8K9VUsckqxj0P63ehpKRGyR/
	G/riA4qw8uJdM/C/wUsukin7yQ3xQA0lZBS62ZcqepBI3eI4G9PXacT/ncsd9TuC+VbHd3RlJMs
	bwQQ1wsVaCUFIyRFrrPBtM2f0GEvo/1SgDIRwMhmkcJcZ14cujOLkOTD76xEDiLhNyjVUmqYVnT
	akKbBU7r1MSDYNVPMzjhuQLnpw378yynQSroyEaobYeq90niO2hJTQqJpZagIp2boyVroL/MUFm
	CFzrgnzHsclZnQtRfxj8KPw5wD6qIgfjzlh1CVQFPBYVSvUXWHr8KuT7hQ03f0pa8I6kTxf/uJ/
	uWcrG55ikYTPOf8mbjRx4GuXggA6WV84JObS1wZZGU/RyXdPvhfpRk7JLP80tQ0ylFeaAuRa05H
	jzqzHq77GhgNHkoqbAOM3Pt3TSuw9JjsUzYR1HgMl7sczJCsDSXZKcYAWx2Ybng07o+lKDexnt0
	VGZhbfi/q0G2SJE+pNKgv1kqi+iUcsBD4veAoVsjBVNp5NT38lUPtAFfNENAeQfmANoA9llEv9V
	rJisBY1V4LH4TjjqOQ3fPnPAh2MKbHCiWKRCW4MwYfxeid6cWFrE+e2qXYBVrKPOG+t07g1iApn
	EnCQEtP3QI2jTnwiYfK8/ORDhSKRIxRP61chsrDRKnVq/
X-Received: by 2002:a17:90b:1809:b0:3b0:9317:5842 with SMTP id 98e67ed59e1d1-3b5e06978aemr5711420a91.48.1796491341794;
        Sat, 05 Dec 2026 09:22:21 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:21 -0800 (PST)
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
Subject: [PATCH net-next 01/13] net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring setup
Date: Sun,  6 Dec 2026 01:21:40 +0800
Message-ID: <20261205172152.3142989-2-hjf3108@gmail.com>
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

mtk_poll_tx_pdma() resumes from ring->cpu_idx, and that field is only
ever written by the poll function itself. mtk_tx_alloc() resets the
hardware CPU and DMA indices of a new PDMA ring, but leaves the software
cursor at the value it had when the previous ring was torn down.

Start the software cursor at descriptor zero together with the hardware
indices.

Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
Link: https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 21abeccfe0..e4b703a79d 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2749,6 +2749,7 @@ static int mtk_tx_alloc(struct mtk_eth *eth)
 		if (mtk_is_netsys_v2_or_greater(eth))
 			mtk_w32(eth, val, soc->reg_map->qdma.tx_sch_rate + 4);
 	} else {
+		ring->cpu_idx = 0;
 		mtk_w32(eth, ring->phys_pdma, MT7628_TX_BASE_PTR0);
 		mtk_w32(eth, ring_size, MT7628_TX_MAX_CNT0);
 		mtk_w32(eth, 0, MT7628_TX_CTX_IDX0);
-- 
2.53.0

