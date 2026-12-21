Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813954;
	b=EAYXUAWeE16ZuvwtlZNg/8OMJUtUhsxWX2rClems6JqGBHJ6Q6U8hyjfvXg01JjX+a4v
	 sa60r85wHR9TCDY2ecXFhxAbZfRaRWfLmEmX/lb/13hUCdW4M1DteaTlrOb8IHzK5EZat
	 4qtkTODMIMm4/ZcEHk8c5tHH7HcXI2Kd8k3nxqfxGhEjr4M/NjcGPL2wBdyv1Tz1CO6Vt
	 JJr4evlQukU13xMUzNyAcpy43iaKOarpsC/bDjbYEoprnqVNJsXC672dMutsC5f9j4jSs
	 FutrRtvXA/0hOzHMlj1ub4xQxKNntSEZyZCUdJsNl+jyjH4mc+Evn6QeV1Awfym8NyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n+d5HCL5JAhiFCaJ1UFcKP76GmLUb/jl6jLW/IwRbIQ=;
	b=rlLck8hXudAvnaT2fAFSaz8fHeHS71QYxDZlB8EHMgWiN3U3c2roZKcbnIdBuVgfdsVW
	 3r2u5HBaxCZ8ErOoX6T3nlGhccpGQn4/oJiWT6/nKBW53bvnCNZ9GyZDuSas/E32Smz3x
	 RZfcrFgr4pNpEb6BvVUDYVOfmcWr/Z5dYl1BYSkfZ4w+8KkWvFs26iIcNMEhPZbynRE1v
	 HiHix1qggQ33zNkavFTzcCa7Ru1SP8Raw6WxkN2lgVM1RatnLxBOYjYur3z0lZpJym5+5
	 DAuxgZuZuyLHi6NOUHVVq76VcSx8boqWg2PNIH0OyNc7i0TK7/RmH1Wtg/gzJ9Nl0Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brXYrZMO;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34062606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34062606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brXYrZMO
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dfd7870927so2039944b3a.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813953; x=1798418753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n+d5HCL5JAhiFCaJ1UFcKP76GmLUb/jl6jLW/IwRbIQ=;
        b=brXYrZMOGjbgySiqvkiYRLYqKnc1ojeI8wxRi3fBtNPgO3EviC76DzQ/fgxw8CFZHq
         0IMV4MYIt7Z3qLqZgLAVtf/BBUTqZ65ow01DMVBvSssif+KQTt8RtvEl1C3nO3XKccn9
         JRmH+1rKle5uDwMO7Uu9p0xHYqNnWrJZNwC7k5riAlczH0QwZ6aJMm9dofGChOR9/s2K
         lDyDSl5QSRafG9UNMIIBXCMjGS5jLUni9yLEmSIP6wX7pRqUw025R2T2po1bUAgIQHte
         qBcBPw4SmOFqSKFQRFymQS9SYXCKeHX0qFCr+il45Xyqc3Xk3/Fxdp91VQv04lr0a1xg
         gvWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813953; x=1798418753;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n+d5HCL5JAhiFCaJ1UFcKP76GmLUb/jl6jLW/IwRbIQ=;
        b=ZwxvWfDuDKcbhjfYtKnEdttfeq1lTSk/jUSxMZwkaCMxsrUR/xEp3BtTbcaJ1A+u3N
         NUSJ9ZrYcdKjx6B4ZuJRz+h9eTi8iq9BfB7IwY2rOD4oRH9jFH5sWXLZmux8S9zpm2qx
         CqyH8Yf+q2T87ipG75WFhcmWjpF3K0l3jMHf0xWtojFZuFVxyEgS6IbWyo9RdIjqMvJy
         0eOipF5oN3PkJ8P6C15jDRUu2eGVZXAZgxfgZZWi0FMXjLrHTmOo9ukVp6J3HEzlw11n
         lJRmeckjYk9F9ypGZNd8Rj8+pWnBCz3HraNBAKUTIa5wNMbi32ZYFL25WN4kG7+B0r+6
         lGFQ==
X-Forwarded-Encrypted: i=1; AL+hErFIpuwEFE7r+L3zqQCKC728ATBO6fMYm4/b0oipnw7HQNtDQXTncII/5Z6lDv/j5dnIixTNhjGinu8A@vger.kernel.org
X-Gm-Message-State: AB4q+uHy8Ixb3XnnLAX2rAYIpL86z6+Tr5ZhT4IUBoO2RIzZ+dkOu8hw
	SQhuhlCnpeSgbk71ca9kzg5m4bEyqBW3jT4iOy6fDdHsnnm5BCt1VMJT
X-Gm-Gg: AZFdTZe86DvP1ci0Fxqjjxg2fTVeU2DxJEuO4/PNym9H72gxLOvdZu4N+SPzpma7q7d
	RwJ1nlS5XYBX4lpSCOfBTNTXCP8AA2WcU3h81hT4VPFZ9gMtAGCZlZmKX5627eWhRuTsXSDbcgy
	suPQc/DOWEyFszXtvleQ71jr4SZ3WvXR6TPpCNFTyLGI5ySJNU9jmZKJUj7EicB7DRWrwwbkYxm
	EcI/KCn7jD6w0yZ8HBQSml3n1W05IViJJ5hApK5VpxTC7qUcFX4eRw3q9xtMV0mo+/X9Va6bCIs
	Qlee669PfjtT1ik8gtgsDOPy0F+AHnC30NIJzubFWFCmaVaW2fYh8gqdbAmF4RpUO/I6rKA9OfA
	U78PKEYw33O9uOmYXJoJFZfcfpgUBpup3cDe9ZM0aYAOF4iD+G90i47fwbwZhAbHsC90WtypfAs
	ZaqrzkS7j2InxfTC3g5NUHT7N5Rm8dEoHfpTzaYj+CYb0nA0ZF07c47BmiqwYIv+fQyk+2poP8F
	x2ja/Y5aloAkRUepvg+7I4AWUetw55/NKWGEfdl5WVal9MU8OCcmx+UVHgvFbDHNz131qPKxAsR
	WLM6XfiFBNtFhLd3pu8+pRplUUnyb4C566S3k5i+Gl08DA5zvHsJ4baJLByHwa0=
X-Received: by 2002:a05:6a00:4286:b0:8e0:8606:43d0 with SMTP id d2e1a72fcca58-8f2460db97dmr4018010b3a.47.1797813953492;
        Sun, 20 Dec 2026 16:45:53 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:45:53 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] arm64: dts: allwinner: add WalnutPi 2B (T527) support
Date: Mon, 21 Dec 2026 08:45:30 +0800
Message-ID: <cover.1797812116.git.iuncuim@gmail.com>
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

This series adds initial support for the WalnutPi 2B, a single-board
computer based on the Allwinner T527 (sun55i) SoC.

The first two patches add the WalnutPi vendor prefix and the board
compatible; the third adds the board DTS and its Makefile entry.

This initial submission enables only what mainline supports today:
UART0 console, four-wire UART1, IR receiver, microSD, eMMC, 8 MiB SPI
NOR flash, GMAC1 with RTL8211F PHY, the USB 2.0 ports behind the onboard
WCH CH334 hub, USB-C peripheral mode, SDIO WiFi, Mali GPU, RTC and the
AXP717/AXP323 regulators.

The board has an onboard WCH CH334 USB 2.0 hub on EHCI1/OHCI1 with three
downstream ports wired; its fourth port is unconnected. EHCI0/OHCI0 are
the host side of the USB-C OTG port and remain unused in peripheral
mode.

SDIO WiFi requires an out-of-tree AIC8800 driver.

Display (DE/TCON/DSI), MIPI CSI/VIN/ISP, PCIe 2.1, USB 3.0, the PWM fan,
the A523 audio codec and other blocks not supported in mainline yet are
deliberately left out for now and will be sent separately.

U-Boot support will be prepared and sent later.

Ready-to-use images can be found on the Manjaro forum.

Based on 7.4-rc7.

Mikhail Kalashnikov (3):
  dt-bindings: vendor-prefixes: Add vendor prefix for WalnutPi
  dt-bindings: arm: sunxi: Add WalnutPi 2B board
  arm64: dts: allwinner: add WalnutPi 2B board

 .../devicetree/bindings/arm/sunxi.yaml        |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 ++
 arch/arm64/boot/dts/allwinner/Makefile        |   1 +
 .../dts/allwinner/sun55i-t527-walnutpi-2b.dts | 422 +++++++++++++++++++++
 4 files changed, 430 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun55i-t527-walnutpi-2b.dts

-- 
2.56.1
