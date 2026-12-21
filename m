Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865977;
	b=tkXxRXg2JPzrRmbK4wpqZjqbxxpa5BIq7gduCeItkDVF/uTWUcDMqh+niwL6DF8DOQmr
	 pMQdfmZpPgdZwIi9MxzZbS/xnAbAqzKUnVu8X+HzXLj/XcSlO8aoa+DcgJ1L+Isi2s6Gc
	 4tnKkzNkLxORwKwhGEOgaYnf8NlbP4AGn/rgqQHFzt8hQbMR6HnAtmgvfFAiVMF2G0Ddh
	 TLMYWK/g4NYxOlYz7VW2+Gh4jxs5UzASF4CyANSGERJmxdKHMeCLDjjzsapxR48ef5+cN
	 f6f6z060o0JabPfBJNInMzbYzWptc3Ep/Gn4oGpyYoqh/cgbzOnduohynk+C9MIgyHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RSJVMNuW3weUdO5entK96ZU+iR7o2t9x+wYiL23J06M=;
	b=n36/V/31DLg/ZflK2WsV4d0BqlMvuQYaFHTo9M7xPNa1/5YsWy+phPHE5XfW8zcIq8Iy
	 YE6PPQfDnVPiHTGSbnzTxDiQvfo+B6IER2Ry/KmvVbmgcEA15XnGBulNbx8w9OP8AZelY
	 IVaJw1Vj3x16Gc6OG1NEkdn1OJPXFzZhJEtPJn8LuZxaaM9W5gH71G0P9FGm7qDrAIGPU
	 bvzB17dpwNMEx2uvgp80HekK4FaRtTyyKWMr6Q73YMZ/lzDSYnt3s6ZPo+8Y6l0W4E1nN
	 uD8tBGK+xf6jIyVPR36+skcWTjpjwsah8B2FWa2LRfwNF865fiZteZev8u1x/zV5cSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofzO1NnJ;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1260A606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 15:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1260A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofzO1NnJ
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1525052a1so1735118a12.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865975; x=1798470775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RSJVMNuW3weUdO5entK96ZU+iR7o2t9x+wYiL23J06M=;
        b=ofzO1NnJNvV9+QNUgh2F9+9Kyace0Zt92eBbGhWJn5SHjA9y66gfIyDYprNHl+on02
         0dxs/Qz9zs9pybZjzwZCRIxPfVQMdvXC3LDDh/qE1XVnApeqKcDUC4ZovUOpbIMsHD9s
         N13lOHAPticdBYLp47f05t7WWNeu+hsJDbHLdLqT8qIzI9OUms+mFj9CEXFFXbI1RNUB
         LRkgPDY3ugtBNbA4YBBxWQfEh3avI32cisWHaWGIgqZTWEiVMQ2Q/FgFbHq5RaaAyhs0
         s1/w274Jx9UjgYGnH3sA/hNtQFkM7oIkGaFst/86Kb0FG/Sw/qXhzDDjRz4joLgrYfmJ
         qEUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865975; x=1798470775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RSJVMNuW3weUdO5entK96ZU+iR7o2t9x+wYiL23J06M=;
        b=Pv/25tMPRyweistXQhrU42lNPW2b7fQrGJRryWcsnMgCHSVUkmwlRGqvNptj3G1jkX
         041rOjv9h/e0DuWNHzoEwq+X2RvyKUWMpX0bSKWjlOtF/kI32Lf0IU5Q2E8peUTnza4f
         +pvnH5ZZT16uz2zvvapAwlgcK1QgbKZTUDxhwXptnu+bkvhC+XJiTRYDSuC5KSph80lD
         o3gigKJ+fPWJMRn4F99RRJyYVjTrONYVi478eI6cYX69NH+tV4vfY4LkA3b8Rps47X1X
         f8qebOVHzKGAfmkPGsDo/zPFoYq4T30vRiz/IZx8TIf9z5cZl/PA2wlM/ngLq2seJKCc
         JE6g==
X-Gm-Message-State: AB4q+uGIRRxnT6iNMgRaA+YjnByZ3+ax9poyKMv4Shguv7W7mWn5QVxo
	f0Bd5TX6mOfxk2zJKDB2WDaNlEyloRwMgF6pezAKwhs2IFLBrlEJIRcL
X-Gm-Gg: AZFdTZcfqEnVNsWhsKjS13savI8qFcHoJ7jntorr+JPGv+oA1JanVQuhtAeTzfTq652
	s8Lnc9YyShEoBJ5uZvnZd+PV950035R5ZijKP1sbJseIS4XFACOIbhrupgeHxwfDq0Mw3wzOR99
	Gx7As8mUNkKDuD+xGyGl+QJKFOWc19NA+QXte8AK8J1M2AfH6ownekMk4Q+OCtmgcxyFG6J/At/
	yDNHMQkgtAOJKdOM8EEZ7vQgTSXvyMxCOlaslI1PRw/oCpOfj6Mo/UzJtcfl93Mm5yLjXFDdTyA
	wZgdBU4jE5sWOUaPOkRLtfwJnL7DTMokEjfvwHx9mj49Gl55Lt1HSnNOlpL0UbC1pBIDiTVuFPX
	Dc3ABy/wWVYLvop9NvMZDLAK6CnVBy8jktJ66cCtMzE9FgKvqAI+vB+PGH75hSs3SHXqnQhk1D5
	gatiLSPDFc5ziSpNFroOMbUDquKr0mLQRNou8ysV+C1vKQOxWQhNOcDzEJSu8T7DAcs7r9mU8YR
	anH+vVF7p/Uwr92hxHnvjpVaWgIK5HzeKMuTBz5kMn3nWxEtANlVyfX7Ehsz+uv3/FojEp22mRq
	Yi6VswwC1VddaarvVrQll86k9l5sVgMvhEdUQWJ2PfvcH+IJHyBOqJD/oQwHGNaB2cZ0Ofm3ok1
	jq22jqN5gbs6zavUK5NIKA5vqskVk0cgPQbvxSGtxVuPWGX0R4Q9SLTHuUmHNvx0Bjxoq879E9f
	ZnGfU=
X-Received: by 2002:a17:90b:1648:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bb72b124famr3725469a91.62.1797865975295;
        Mon, 21 Dec 2026 07:12:55 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:12:54 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v6 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Mon, 21 Dec 2026 23:12:44 +0800
Message-ID: <20261221151247.245950-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds support for the BeikeYun P1, an RK3328 based set-top
box from Shenzhen Meibeike Technology Co., Ltd.

The first two patches add the Meibeike vendor prefix and the board
compatible string, the last one adds a device tree based on unifreq's
out-of-tree Linux v6.18 tree, reworked to follow mainline bindings and
conventions.

Changes in v6:
- Use phy-mode = "rgmii-id" and drop the MAC tx_delay/rx_delay
  properties.
Link to v5: https://lore.kernel.org/linux-rockchip/20261212082629.81478-1-jerrysteve1101@gmail.com

Changes in v5:
- Drop the snps,aal and snps,pbl properties from gmac2io.
Link to v4: https://lore.kernel.org/linux-rockchip/20261209142015.722249-1-jerrysteve1101@gmail.com/

Changes in v4:
- Fix the Acked-by tag of the vendor-prefix patch.
Link to v3: https://lore.kernel.org/linux-rockchip/20261207124838.434594-1-jerrysteve1101@gmail.com/

Changes in v3:
- Use generic node names for the vdd_arm and vdd_logic regulators.
Link to v2: https://lore.kernel.org/linux-rockchip/20261206034545.183825-1-jerrysteve1101@gmail.com/

Changes in v2:
- Add the new DTB to the Rockchip Makefile.
- Add the ethernet0 alias and drop the redundant serial2 alias.
- Use generic node names for the fixed clock and fixed regulators.
- Add vin-supply for vccio_1v8 and vccio_3v3.
- Drop regulator-ramp-delay from vdd_arm and vdd_logic, their settling
  times are already described by regulator-settling-time-up-us.
- Add compatible = "ethernet-phy-id001c.c916" to the PHY node.
Link to v1: https://lore.kernel.org/linux-rockchip/20261205121507.52434-1-jerrysteve1101@gmail.com/

Jun Yan (3):
  dt-bindings: vendor-prefixes: Add Meibeike
  dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
  arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/rockchip/Makefile         |   1 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 253 ++++++++++++++++++
 4 files changed, 261 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

