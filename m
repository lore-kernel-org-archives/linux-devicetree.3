Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491336;
	b=IXQkEfCUuxYmZj96NzCAB4MTZCMPK1gbQ3iIls5gOtVzn/RLiwgyHFcanf8uLjrLCJOa
	 c5uZm6YPzzz8neTpM791KqPrELRDTP2WIaraDXmG4AZaVgN46R79vRajRJ5qYhRTPllk4
	 dZMGfyJ4CWWTyNX6cptJO6RxJAOMWlk3f0dDAyJhUHWJiHixHKzWv05QNkxWlrz5SnORV
	 SSiyMzUjpC9NC5Lq/76HaGZk/XiCkVpppH3M1dhO0p3gWqOafKJZ1amSLSxlAyfa63Hdg
	 wrmnFaYU+yApyLekdba8WJMiTlnMHwzhc425GRA0OE2qoFWY0k39M8KlTuvDE+3GDhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NUiwcorMfX5vjwskrChYeX5wsBnJmC3k5TVWcIGxjNQ=;
	b=0hvsMqkZzM/xQ45fDKLva6p3sTKEg3Pob05hr/IY8R97T6gX8TyYNOYKM2FUrKPr0uiD
	 7kjUz8SPkZ7SSvPnz1s5rKCndUH2orcyXAaPVUQ8lyn7NkBWHRgMHSyXAyCIYfPzEJXIr
	 IuaQUEtInEWl1PEcps3XZVZNYIbKBe4nbjXucRo/L/jJQq1SimzFIT8Xu6rWHehVfghU2
	 mhyygJoCVOUZ645br04+kt8kQ7N3FPvDG08Uw4IADsZUL1402lxE+vhr0XljdauHPmjZ4
	 UYeZa69joI8uruKcbzCDtdYwYsv14LgCK4vysTCNbGAr4GIbT+nrnzUW6ZKUu+TFM5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rhnWD0L;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B0D606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 17:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B0D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rhnWD0L
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1022902a91.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 09:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491335; x=1797096135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NUiwcorMfX5vjwskrChYeX5wsBnJmC3k5TVWcIGxjNQ=;
        b=0rhnWD0L4clKal5LpsOLhK7//WVv6wEY5+A4GnTMQ4L9XquUdhjrgC7G7OvH1AqFce
         FTDNJdoExYbnbf7xaUBDiXwzfC0XCXWaojAhZA0fe/vepw64i2sfIx1B/rivP1/tGau3
         M428vyz+/om31XdgfT+yUVP/DgzZ8VIQPpgrnwZ2IQz7+/piqwMng+GLYo+/CTxozPz+
         iC414x+xz9j9XMnCtS2a6XxfaLHcnt/rJu3jzivmMGSFkox1ZkRhGyoY8GyFI0yOn8Tc
         yJnK8ce76KJUZrgc58w+ZBeK7MJtWIcYAzzsaFfYIwZ7pyi+BroVFl+QKMTO2M9LIoK6
         4Irg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491335; x=1797096135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUiwcorMfX5vjwskrChYeX5wsBnJmC3k5TVWcIGxjNQ=;
        b=Rrv5Dy+ugeYI4QrPvoOvpLBL4SDbmB2Xg+f9PFXsllT7/J/r/Re4L5g5ESjy5tK6lH
         ABBNZ/c90DXwid9L844BbDyk3r6gyN44HQcNzMllHskPV7AD/UXyNVTcRXRBi140nyOa
         p366A9MR8i95+C4bK5JlBRyT40edBuVLPtCJYtDeD7ovsLqUge7RSs4F/XM3rCgbZkY1
         yf+E4gu7qqGpbSP+9VfUkT2wxJDEhHqdG5SMtymlJ4L3nI/DeXpacMHjpOn1Z8zKtHb7
         g7MaoDvEHZPq/smslmEsymCwDYxak7UeGgKI0RbIi9ybk4BKIYFaG4iGpBsTK8rCQhSX
         A4uw==
X-Forwarded-Encrypted: i=1; AL+hErFr9gKm617fVL7x2Mzj81ulvKxs9yovf0jxfSGCWN5fBGfAZufclZ5sV4WcHovnafKFJdIzX0DNFsR0@vger.kernel.org
X-Gm-Message-State: AB4q+uHIIEgHwrAaQRn+XP8UPq+rqNG39cJ56ggU32R0t4XQQbvn5P4L
	3WJA2uwxF4Gb/rrHmh0ok097deHSgyWBv7sryvJf0rkg1Wkbus6cGTka
X-Gm-Gg: AZFdTZejMqoCZN4BRSIFe7SX9Pey86m4OqhDf1NB4BnuOhdriFE7ntxqhvmGdvwZN3f
	ESUcm2VrbXk31PcOlFyZxeT//AZeaVQxfa7jxzc9JbKqn1mnsfq7J6n7zOtoFERvrhQNVQFANY4
	S/vagjqF24zbYwhhc3oaTlUc4u5qMpcLQjsjw9kNkeWxgoseoY66k0kzK3utt5hsMYVMAAngKcH
	yI6rtmtKIuNF0UK1GdWXyNM/iSYAd+HOdaPGCuqqCVySxqJG0ipZ8wB+sYmOvQzPdrBR2lqMXdF
	aIa9G1h0Z+tt8n8zavS0Gp/JQz3nNb7E/Y+gVLQ2iyH24ZzQ5s8z4pOi+wbkS5byQoWc0GiXFSM
	aD24E/VF6M+vP72rmvPwGiL3pFxZizy/jJSNzGxFXNiNgsqRSwpmBwoSYCcnDAi2kDWAYovr5te
	u6BjiC351rdskjz1ihIFjmX865yj4Wy18x4jUl7ui1JVgJFBnD6ILNZhSf790+j3YDlq+bcwnbI
	/JEMtj07fT+CYsgvut1YtBh4WeOf6te0eQqgQ+eeVqaTwy24OZkV7YZhqoylMED9GnP2qYZCsdW
	RXKRTFuqWdfuP7rgh9572J9rdpLspF4z3q6iDgvTEdnvl16qC37Jb2jxDXnXkNJZNbl5MEuZadN
	6jg7pX9ajfRFhhDjK4l3b+AsLCuXiIaTdrK+Xk5WABRd6Qg==
X-Received: by 2002:a17:90b:3912:b0:3b0:a3eb:75a0 with SMTP id 98e67ed59e1d1-3b5e05d670amr5066961a91.23.1796491335549;
        Sat, 05 Dec 2026 09:22:15 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:15 -0800 (PST)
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
Subject: [PATCH net-next 00/13] net: ethernet: mtk_eth_soc: add support for RT3883 and related SoCs
Date: Sun,  6 Dec 2026 01:21:39 +0800
Message-ID: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Adds support for RT3883 and related families to mtk_eth_soc. It is
similar enough to MT7628 that it can be added alongside the branches for
MT7628.

Tested on ASUS RT-N56U, RT3662F, an RT3883 family chip.

Not tested on the other chips added in the patch series, those patches
are RFT. If there are no testers for this,
I will remove it in later revisions.

Related OpenWrt PR: https://github.com/openwrt/openwrt/pull/26849

MDIO, the PPE and reset recovery are not supported yet. RT305x also
needs a driver for its embedded switch, which is not upstream.

The rt3883.dtsi ethernet node will be submitted separately to the
MIPS tree.

Ho Jie Feng (13):
  net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring
    setup
  net: ethernet: mtk_eth_soc: move PDMA TX ring registers to the
    register map
  net: ethernet: mtk_eth_soc: add a per-SoC TX done interrupt mask
  net: ethernet: mtk_eth_soc: complete PDMA TX on the right MAC
  dt-bindings: net: mediatek,net: fix the ralink,rt5350-eth constraints
  dt-bindings: net: mediatek,net: add ralink,rt3883-eth
  net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
  net: ethernet: mtk_eth_soc: add RT3883 support
  net: ethernet: mtk_eth_soc: allow building for RT5350
  dt-bindings: net: mediatek,net: add ralink,rt2880-eth
  net: ethernet: mtk_eth_soc: add RT2880 support
  dt-bindings: net: mediatek,net: add ralink,rt3050-eth
  net: ethernet: mtk_eth_soc: add RT305x support

 .../devicetree/bindings/net/mediatek,net.yaml |  67 ++-
 drivers/net/ethernet/mediatek/Kconfig         |   3 +-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c   | 383 +++++++++++++++---
 drivers/net/ethernet/mediatek/mtk_eth_soc.h   |  75 +++-
 4 files changed, 466 insertions(+), 62 deletions(-)


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.53.0

