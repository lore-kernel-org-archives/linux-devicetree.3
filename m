Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491359;
	b=vEKIpmr/a9vdW0VL52a64SkSUdbFhZpTZgJgwAX/o0hDMjLwy9Se1XToZ4XtyLKW0QWp
	 O6ZxCWuXbDHodBgCtkaUA5W5Fdoem2GoTrKpgR0tPgZbbPKpnfYYllITHuaizZVv6yHj/
	 nJK0nnfs++7+X0CC8CiaCNWa29/LAAD2XrXWUNSEd7BftHLhjTTQls3Uz8H+kWp2WFX3L
	 BneuK5gEf2YL6Ar0YTnf2Iej9X4uuw9D7qxbqeLEL6Cl4VMsVqSPRdBJoRMBsale0zb7s
	 vwfbWYIUugO6UJuLyZ0pPyKO9XlNqyOWRaSuuDCbJrTUu196LhGSSfnWLqngNu4W/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=;
	b=1dhZyDNf2lt1Y5NtlCHgFr8n4c/N1wVPZ8xGIzzCLUG8Y1OCL0Et91WzpOIhN8/B/u+G
	 g77mTpxYvUOOl+3qimaG7w4ETOrduImWKf3PQnyqd6V6bjzVFQAINB81wgGdRTEcOih8f
	 EfjBKBvHSq4Vo0KLUXej+VL6EJshO7tUOMFAvCHJP0q7kQi46Flt743ktAnJxX8iejzj7
	 X7DPtUX8fRqqdxSmt0bSv0EKYLT78fEscriwenkZzpm2beIFZohLr3XDip6QQUg8cJwri
	 iisrU4W3WlFXhs6u9IvwQ4OdyTrb1yhWYIWuFSFH639En71f2rUYBp3ti6mBbdPOu2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GnDUD/c2";
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B193D606A336
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 17:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B193D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnDUD/c2
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so539184a12.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 09:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491358; x=1797096158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=;
        b=GnDUD/c20l3Jr1ozxyuCjb8Z8aMWqSI0xzx3DxUGlFohHoPRTw7XVVZaJQ6+gS4NL1
         7pbj2G6a9nZ0t52GYpocqAyo2rA27vcu0raP+dpmZyrLXyABzERjl+CZE8BMPUAvJe+I
         r319TFnwGbksFZl9s+e8T94OMhw01DM77Mho6I5zsOE1jaMJqJ4+B5wkFMtcZL/5b+6g
         iNAYYWGvn25rE2ODyxb8z5U+HmZ+yE17kHXn+7Gmq10wgPDpWJV1ayer1riZ8CJq6gNg
         6paF611pM1dgzBWIHu5CECTchuvk/dUnP+MgKz3vn1C4GQsHF6UEPRJQCoI/mJekHHVN
         B+0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491358; x=1797096158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=;
        b=V+ajOQFQ5GWGN9iX6MRet1sORqMlm3P0U43yWqgSHNQeAVpAuRTEKU3ti+zUtH4LRE
         hlqvOkwAVXzP3dVeZiVYHBUAl9ck1XMkumgoLZrwkyCaVGjN94MNqs0kG4MB3/S9KjOZ
         waLTnGytdRNrSOYhXYsY0HFTK6bZ+icYTT8N2dK0D1C5BpR6yFqJYcmnFykG2u1uuhUA
         5zWGxIouKBMLL7lOXENePyEOC3j+feLnHU5y+DASwHFqSK3Pi+S9cUkFk89XHulGS+pP
         STNafmm9VEXigwaUYTBxlOEA0utZgadBqo19u8JDFQwGcDtCpw6sBS66C62L+6OiR2BS
         3J1Q==
X-Forwarded-Encrypted: i=1; AL+hErF7RS9YEyyhaLJ6lNSZ4FTU+purd00kYWhQyN0awZqcqX/me6QwFlEpmoVwKCFl3gHKLqzyCitauwMi@vger.kernel.org
X-Gm-Message-State: AB4q+uFg3YSpmSj8zfoPVhJl+LHhRlIL7rB0oDivjOSXm9xBYjDCrjuh
	nUjdWZhFLhL7dHMt64KYDeRp7cl13FcO6IPhvXfASE2BkZONAEjlIukS
X-Gm-Gg: AZFdTZdglluwoXDiaMPgPSZoitRBJo/uUQfGd0pZy4OuEvnefV0Xsd5/YzoJMnjV4Rl
	WMCvzEjDD7+dAhYkcamn7lsez0aUY6bE0A3VpGsu16IvtuhERg1Kw8Olwuem5avWZNWRULh5CaM
	qSgQEEXIPTnT83Ij1jrHS+BOrz54QFr+83uyecz2ony0+4xPjqg9Vfs01Gq9SKuexIHMeEaN7rp
	n7wLRIQedHB6Pf/4IQFLr6kV8Pcb4Vy9NtbGWwtOGlZXsTjQ06dCoAj8I91I//2MWQuvbPcGieL
	ex1kYWr2T8sxVyUoJ9C+ztutafOZXllNTb0jJfHMwxMqvxq7ZfQYD5elHs6/iXtKsSxpBMJtlSW
	ggLa/g+DxFhJ209iJNT21sHMqgJLScIisRwwG1amJoDceDBoncCF7w/PdEtK1buitNahpbcSvrJ
	zWoFWjTT1V8GHU8MwMatHazc519iTj9UGgzc3TvgkcUnz2PG1PFUIHd9zdkxEWoZVLFdzuyjjUE
	uPYgcntdcMQnfeYrrNDsuEB+fovpBq46oOAeSwmGX/8drhvKbHm9wg7BgZyANlRuGEmTgqk9YOl
	PCaHnhodrxarWC0K+MU+d1G8XkuQUXYlRaGXHHM3FeuL0fuBFrjN+D2asbW9yQF3/zqgf8+bmbK
	kMB+7DL8BAba5G87joDCKwTyy+16Se3XbbpmQaKYxaHTV
X-Received: by 2002:a17:90b:53ce:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b5e05490a2mr3716826a91.4.1796491358097;
        Sat, 05 Dec 2026 09:22:38 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:37 -0800 (PST)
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
Subject: [PATCH net-next 04/13] net: ethernet: mtk_eth_soc: complete PDMA TX on the right MAC
Date: Sun,  6 Dec 2026 01:21:43 +0800
Message-ID: <20261205172152.3142989-5-hjf3108@gmail.com>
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

Prepare for RT3883, which has two MACs. mtk_poll_tx_pdma() completes
every skb on MAC 0, which is only right on MT7628, as it has a single
MAC.

Use the MAC id stored in the TX buffer, as the QDMA path does.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index a52f6a57ee..4099d7c426 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2541,7 +2541,8 @@ static int mtk_poll_tx_pdma(struct mtk_eth *eth, int budget,
 
 		if (tx_buf->data != (void *)MTK_DMA_DUMMY_DESC) {
 			if (tx_buf->type == MTK_TYPE_SKB)
-				mtk_poll_tx_done(eth, state, 0, tx_buf->data);
+				mtk_poll_tx_done(eth, state, tx_buf->mac_id,
+						 tx_buf->data);
 			budget--;
 		}
 		mtk_tx_unmap(eth, tx_buf, &bq, true);
-- 
2.53.0

