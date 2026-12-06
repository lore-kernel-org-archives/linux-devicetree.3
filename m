Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796528755;
	b=jm562VvXZEQtZiVpEFZlgpPnOGOFQlJMV/CtuwAomARjtGocVF8bEw0Hva1RQcttNGSp
	 WvUAIvWENjpS4UtjHojYmQG1ZZCaOBM3IcgM57PQenb37PtikwsezfatkuZ/gTOXcEqbN
	 XV+hmJLiTgqmhKHQEi7UuWCLaW0nwDlTUxjnLvCAw8pIRBGuuEjr11dHCT7mctJ1kp+8U
	 JGmHzOwbnR9eH10Nl5uNZDHDGNl3a2o8ivp7t2WlOL4O/2W9T/t7PYrwtEcbT33Gk8TZl
	 OWrQKtTgA6qZgqIF0Q1rgesLe7X/6ArQET+b+rHQAjE3nnpn/Jj+I63cWSWBF+Ok3fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796528755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rKpXOHEPduPjL2Gcjt0TXwZfTz+yTCeTrzJ758wWSRc=;
	b=nwEjhlNcSz2Bhl0UgsuJ0Lu3otck8izo5mECpZQm3QdYa0kK4yis9YLoL6A0vuEULfzV
	 1SbLOuUsUuDYss+kGxSx9pewHBW19Ku0RdVK4e+TkorUZ1ehJa4hR8WHDt0t2NPW407+B
	 PzIrj08MdP+9MZpr4eUMIjBbOr1e39uxnNkf87tyWLBNQD0HRhOmvM23u43KHVOTs1iHw
	 26UKzRJV56KhS4YzhJWErp0O0W5a+SYHB0dPOc5ZpFdX0VHRv+Ht6HL/h52NlugK62+KO
	 OzSZwqerZeMUM0Td+MkyEy3P/2D+9UFt7CMJDZqdtpHKBaiMqsdmKxp6pBzo/meR1iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ya1XZRr8;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D70606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 03:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ya1XZRr8
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d60183f9so2755961c88.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 19:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528754; x=1797133554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rKpXOHEPduPjL2Gcjt0TXwZfTz+yTCeTrzJ758wWSRc=;
        b=ya1XZRr8zzd+EX+0nJ7REyVVo1sea8bSGkW0pTOsJYSK1Tj5EeF4VegCV/i4QgT+sJ
         KJvai8cHFbnMKWuO3CorvcRHfwPVFD/VWDHg5kENWzFBv3oIL1+wAzyJ+3B1yXqJBXSB
         jZiISAo6qOKa85DdMTPKTolveOkMFdS+YKPO8s9dvykOKzmQhjhjiFkVCWFlp09E4cqN
         uNQAh6NVFEQ919yfaSmWo6STPl2/KcKiXEKyGdv1XXXIswFOlTfU2zxydOYwa5ZwINWq
         LFN1aEEKh71CMM1MGIQu6BhfwS/4sALlG2GlZkM32+DA/oBHnKE9xmdRIzWegRj7034Y
         NeKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528754; x=1797133554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKpXOHEPduPjL2Gcjt0TXwZfTz+yTCeTrzJ758wWSRc=;
        b=GmqoDv7WLtdxhkr5BFoag596+cHlRvrEOQnVCiIga6ofic4nGWaF7wefVVm80r52GX
         ksiyPzOKfmcyM1jZX457j7Hn780QVUh9mA4PabAXn6Uflvg6XKKx6pOETcA4ejSYZoXC
         G0GNVoamWFEWcLIUR8TYC3QXF8sk19MAVRop4Gfz3cqwfe9KRE/3zg2OORidvdhZjI5V
         1TJvD1nQtmgnixuHqoGBLMuowX0EDK00n255toWN+Kot5+TbmItGCbeo67JJQU3fjq4k
         oy+yoWcLbQh9GKS6xpkj+lCJpIDBAt9e1q5J/3fB2UnFXL0TCKQ7jJ1xQpJoziYsYd8w
         p0Gw==
X-Gm-Message-State: APuU4Z+BDytRT2W849Ixp8OOCc13oAGbaBudoLzOrcoDOpu+i4QzPNGm
	IlBLmFB5W0RYAXr9LBuunPp++Ow4Mwmh+k9fD5tMWBVva8FD/Qvazagr
X-Gm-Gg: AZFdTZeMutKG6/shq1XxgLOdhDYPgj7LduyQ8NAumPTpXxGXUCkKZ4hmosV3cOpmpRx
	ocsS1Xg2KX+hhb7K0B5OMjMN8WTKrSH4i1huwKPo6XDm3BBTpI6+D5HoCeEhr4aDGWNXmGRopC0
	7/vRJIYGYjiUYQNlDSkoJJrzpigIrzKnUCoTkhQbgL0BmFfDlaTdtBQ+7SQ7HjywEIe1yi3ZLwX
	sXSdkeMr5Z0WcnrPEP9R0gm3szT+o59rO5yfHR/kYd9u8pF57Y1mXjRMnJIQY96MzBiT6jM4urE
	WLITttCTuqpw0dVqNI1b2niERYmuhc79J7K2G1i1Q5nwnXFiAkrd7aMR338j+EJZ9MCx96Xa+4/
	yM0lADhOUnP1XrxH83Q7XlPRS7hBLAypYOVlv6L5Qh905H0imnNYoHtTlhVKni4OtmA5BPUYMUc
	EsnaCOHjRUVqRqUgie4LJM1Vvk/B/nI1tgxJs1aduu0MqX9tq2qVSETZ9Xr9xd6ktiNZ8UUV8Yg
	HR+urguOgIqJjVuxqiDe3kQYNk0c9L2Ti/hU9CCmUOgKKiUCt1TWqq4AxQTkc686oa+6x1aDr2N
	Zz2MTbQIVB7HvlgxS2tEFGsJYPtZnTLL4XX4IOo=
X-Received: by 2002:a05:701a:ccd5:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1b5d724773bmr5484924c88.29.1796528754132;
        Sat, 05 Dec 2026 19:45:54 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm21586625c88.13.2026.12.05.19.45.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:45:53 -0800 (PST)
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
Subject: [PATCH v2 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Sun,  6 Dec 2026 11:45:42 +0800
Message-ID: <20261206034545.183825-1-jerrysteve1101@gmail.com>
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
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 258 ++++++++++++++++++
 4 files changed, 266 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

