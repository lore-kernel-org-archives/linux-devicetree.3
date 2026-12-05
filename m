Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491386;
	b=MVxCR+SE5hsUx2arWaRGFBy3tAtO9RqkhGlZayTEzLDRJ4YB9eH5XWkNUHCfalznSRo/
	 wgUz0MISrz6eGr7LFIy3Ol8IaFxYyS1QoIme9xfX1VEZMTLodoV90sYxw7lIGJO0rvQaf
	 KdRBR6nKOg2E7ywtnzztqebE06xoPcdsFxZKOkM/0psQkcc7hxwXZ0Uugf3WcUV+pQPjK
	 RRIA7y/BrICZBorkQ0yheanpzTDLvxKwvrplS/4cxSWTrb9m6ThdA8AN7fxzO8DvaRDyv
	 kPhTEysJ5wyY/hdig6T9Sczf8VJA+xtYIANrWlI6rpd0eaPB7oRCoNRLRDCq+f/eWrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=;
	b=qQ/2fJx2fERAqV0sMxuNbeAhtEFFX0ysAefNM0UMRI1GUG7DNAtQpvaqNIy8sOshezlL
	 dutSrnS0jG5lk0WhFrdKd3485kZQZkYeKW/AuFjXhjpPlOuKngnmT4JvKC8LvuTZhfx3x
	 /wBU7Qg/0NeZr5oW7GYRbukluN+2Mde1g/mFSqqKj9ug39mA6nGqJHd/K1T+xZt0l97qr
	 3dLdB5Xw767gQEwBcWyDRsVEriBo/NG5IG4zqBuKOq1SD976WBBs0vOnjCo5DB5R4/51S
	 bEq/LWZPUgvlZmVBx7kJZS7J+hkZFd/xkUsmQpsOfWSapvC0kntgYr6lQPT/hL9Y+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x03hqSsE;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42C6606A32F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 17:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42C6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x03hqSsE
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0918f9e6cso8296855ad.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 09:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491384; x=1797096184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=;
        b=x03hqSsE7oyO4/GIW5ZzsUNga2PMcdFxEauoiaCTV/7kjB0Zteu8PPfUEt8J8jXVBU
         Dzgwzu+KexBG/CYoQSWGDS1FoEr1rZAdaC9E/iMaUEcQNu/WQjHYzqfd12bk9jaZVu1I
         hjwQmTY6lJBoaMCxksF30WNZZ9kq0vwMTeAjVf7kgoXtpGWqqMYcc3IgN1ouY55yDsud
         v+eJV1+BcVO63IMqzhcpQpsA2XL8cUNE0Lsj2FQo4CQtnARccZ0nJc8y4SJ+MCGCECuo
         0q20eihMEzjVgU7YiwPYpV/oXb3z7JEMHV5sHEPeurSa1WOF71GWnHJgtIQiyEV06JXx
         wZXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491384; x=1797096184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=;
        b=L5iQ2JWGNb0CljE3mrRurrjAIf28nyxcPPJOHGtbk2ZW0cX1H6zv++N/1CcK4ZNbYW
         z1KC1aQBx77bLcgzBKUAJjDy47EdyLNxA2PAB4tsmLZrNUZu83mXD9aiWo0k+0KPQ2EN
         00qc0FpaG4gAUMgPxj83KWfh/L79bHPHCqlSlBH0ORXqFIvatYc0Bi/fkeOc7kMjOhre
         XOTetnDYwfteKF1LjlC4if5xY5BpH4CZlzM2rgt9SloavarEulTRMlQ5qmYQRCxDrbsk
         q6GTAC+icVUcaRfOZ2j1vdNvDChas3ruF5eKKLOjc/3VXXT3BVB+K+i4Hg1cfFBRI3fy
         Mu8A==
X-Forwarded-Encrypted: i=1; AL+hErHCTmqss1Wzm69Lq7jztWvGM6bgCWwfRqVq0P7bOVF/fpOU2keuSdMQ7FA6zlk7NPuRPgSmTMDfJV6q@vger.kernel.org
X-Gm-Message-State: AB4q+uG3sqjvm1TGPc1sTvcUsiL3HtA7eOtoPXVKO8QfGTGhRJXJC5K/
	6Onitz7U0pL3u7zkzPcFDDHl9NU/iECnBJGwCvhqoTzqS7CNuO6PS3tJ
X-Gm-Gg: AZFdTZfjMVDx4wio+pVF7SAI8l2wSH8ynmj2b7Da9PsEzjPsyvxEVUwoqAY9wM63CME
	8OgIvUeayXKvufa8bdpf/pKKKHNim0lHzZrPJgdbvMInqYRZZYKeSLjMAXWtHUPu5hAOugaOGYQ
	5uOu4Dx2uOYe5vKXzx8hVgzxq/4B+DuL0jqs7fQ/zIvQtvNfZRlHybDQy3te02lG9gaOVnzvIvk
	YuVkRDAj/evz6/i+FIuxIc7Gg4buweM67cXsWdMVc0JNtB9UuzylRWCqeklqoEYHJ0+v+0uJZIi
	+iXX6Hb+55skOXAmAJwVRw473tjgIKdhPC8rlZERYgWKrep54u92Jn8ATB9ZrP8cP3MzN62VTGf
	0WWa2p6l60aH33Qdvl+QgPFKjXV2vwv4B5jvOatln/dEKqJbq8KRgEcyiMQbHPlC0Fk8CbSBIv5
	hwtm/vCaa65lSCM8MksmSrPeX/DwClxK6ixusI4ZxGX895GN9N0TX0DA5I6cWuMqZox9IAHLEsZ
	zCnwAMQj3kLKm2ebyOA+GHTRaHYcRzXhC0iul4z1S9PKw9o3OyeSBtJCzisgRdmrGKCNekzHOaO
	yYHQ+WOsorA/pD++qBADu6FOrAeoDeqxw5bEzx8cBKXrIlvfI+Xr4CW/MPP8wEbOJvesBGoIYxi
	5swv1m/nOcSCWSGRZhlvnJ4Z+9ZNCz0GMazyJsKtF+6iN
X-Received: by 2002:a17:90b:4d8a:b0:3b5:cf2c:bec with SMTP id 98e67ed59e1d1-3b5e0639774mr3296345a91.44.1796491384317;
        Sat, 05 Dec 2026 09:23:04 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:04 -0800 (PST)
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
Subject: [PATCH net-next 09/13] net: ethernet: mtk_eth_soc: allow building for RT5350
Date: Sun,  6 Dec 2026 01:21:48 +0800
Message-ID: <20261205172152.3142989-10-hjf3108@gmail.com>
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

The driver supports the RT5350 frame engine through ralink,rt5350-eth,
but NET_VENDOR_MEDIATEK can't be enabled for RT5350, which is under
SOC_RT305X, so the support is only reachable on MT7628.

Allow SOC_RT305X.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/Kconfig b/drivers/net/ethernet/mediatek/Kconfig
index 0f9fd3659b..15a6468c57 100644
--- a/drivers/net/ethernet/mediatek/Kconfig
+++ b/drivers/net/ethernet/mediatek/Kconfig
@@ -2,7 +2,7 @@
 config NET_VENDOR_MEDIATEK
 	bool "MediaTek devices"
 	depends on ARCH_MEDIATEK || ARCH_AIROHA || SOC_MT7621 || SOC_MT7620 || \
-		   SOC_RT3883 || COMPILE_TEST
+		   SOC_RT3883 || SOC_RT305X || COMPILE_TEST
 	help
 	  If you have a Mediatek SoC with ethernet, say Y.
 
-- 
2.53.0

