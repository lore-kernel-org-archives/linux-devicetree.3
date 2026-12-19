Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654963;
	b=b3DUDsSAF3vHs7ZzqwfcBJC90kfmjqnPhdGtf5CJuTfEH6nN02+UC5te88MXKYxOum2G
	 p384MEo0DyxC9vXgskNLIc4s4q0rcvfClivRS33TG5C03y0eS63IwZi29rHcciYTGf08v
	 CUVLswb987yR+XqlYDpqBiSkLcWvI5U5VRsKEVVNiu5Cm51857ulNmAGsgW57orICDuDN
	 nSIg8Fi9vdDuPdcJdkx/lZWsK5dx1wqnnKxZRnLNKzKm7uxlJ2t0hZ8QIO7DWFxhOgRg4
	 UflkklOd9mQbzXga1pK6+zP7pp87xhkwurwopAVy5PSD51hj0KIBaTmIlWrqM3nrvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654963;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=eoLTj06RTvhNYwXeIG6ZV5wKo34WeIKJJLFMlM1fxpI=;
	b=mMAjYfIFVwOCn9cMaHhD6MFJcDI8FSnOrs6HM9bxowTHWNygnO+85H5dqh7D553qAmvg
	 JdMPcif19f3mh/7tudLysoYmw7M5L1VzjhXyxbBR9U0jVqNcikx7TYGyYjmkgHIzqOv/e
	 wPvIx/ZTiKYnrEQrVK1iaw/dI76qL2zXfjHdaKWEqzIb8ujcyajyBLZ6qdeh2WNI9QPjs
	 gYO5lzOCLkA4CyOoZwQ8cIJLOIG+dTMNgD2H8lh3W0rwUD1r5h85/ahRRbNU+R+K1B5AN
	 km6yRAWJa0eT1kpMmQnoBRObPEaxs4kU+76Jc32akZ6yuxtlx/4WLVXBn7VpJ/h4blA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lvkasz.us;
	spf=pass smtp.mailfrom=lvkasz.us;
	dkim=pass header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=L50RYvEn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SR3KjQ4T;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766E3606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 766E3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=L50RYvEn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SR3KjQ4T
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.stl.internal (Postfix) with ESMTP id D1FA2130062D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:36:02 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 23:36:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797654959; x=1797658559; bh=eo
	LTj06RTvhNYwXeIG6ZV5wKo34WeIKJJLFMlM1fxpI=; b=L50RYvEnqEVq2yBGx9
	5dUhFFJHC/7M5VcHekqMMMyyDuN3xykVIX7xN202jfFVHRcWfJN2TCia1tkSZtsc
	reQ7Xm2HmjxVFvjEGVIDObI36zy07rF5Ac8Z0IaJTwT0rk+cuqVeJAqcuVK5QDUF
	5A7IzKpiTDQXLu/zHtkPv/yVVmdE+JtqGQPCV9tRAmlGStgTL6G4VYOwhiDmZjRl
	B+fFubbzEXX0g4ri10FEec2CknQQuSKECULb9JOMkbdBCKwe6OgXHTnbvSbd+423
	g51Evh93JCkd7s7nfmRFW4BwTgZNtm7BqjbtV/RAntbw0FVBlxTCW2b/K6Sh9WOF
	o78A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797654959; x=1797658559; bh=eoLTj06RTvhNYwXeIG6ZV5wKo34W
	eIKJJLFMlM1fxpI=; b=SR3KjQ4Thp79/+bkpB4f2rhwPXApex7/KX7fSXCvLzqe
	9YGTiNI8v1kZ3pCsvX6jhKKiQRoW2NIMjQ4DPfzdDPoooKfzqhEGvYgDRUMrDGbb
	s/DPyFezO0QPxz/JZ83Dyu53qqSZqY/A14OJTTWj3MIuhxMDRJJew1twlmQjQHVi
	2ugfFG96y1bhMldeLEGDKbPkkPGE04MLWZH1QQ+awSCe3b7WoYLMBhq5SwJNg6tD
	BYFS1Qdk049grOQQYkpgDcAK4LKVssoXshI/yr7gbG0ExN6d0qz2y1a30A+3xlT3
	JmOEifvLbQH85wxxOaGK5gN41n1qVBnN4PZ2vOs+OQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797654959; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:v9yCcglE/JqMAjMu3/iPUpU1iV6KPH7cjWdE+NxT0sLvp5A
	sd3PGmJrOoe7t7VX4TeyT1UwZz1Xn40QaoCWecyxLxLGds5KkXvYF7MqS9j+yKPz
	4fkt8Fz1Q8AfYQjlTDXAmTnpOLUKx+u0mABbHOecjv8usbNVaj2kYwXxEPRiznhR
	gAlb2vZODVog4Xn5bk+2v9PRoGS/PJGh3F1fXDAbyEAX/Wiyx6xYDNmQCABRIxjH
	+TbjjPLudEhqnqp/VOz3jnbqCyFNf1YFAQBT1TMden6euThszzZNl0DLGBk9JfP5
	ox0XV3wAX4YG7HSCpQ6p+xhRNIBYInD0yBXu7jA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:ogVC1BPJXrvtP6bQXuWs2rdCQ18L4vMQWNmBtgNQvJY=:zaMb8GLBe3dPJnuBI/9yFDC+Gc5wx+A4wL/P6Vx7P9Q=;
X-ME-Sender: <xms:rgkma7dDXJYf0elcMRt2yW3GjJpMU-7Dxpz_Lqt0OqdJXxaL1osE8g>
    <xme:rgkma9m-s0lmSG3_8aEecijGXKBz_HBurnOmFWdV_iu8Zuc84E7BVn3ImSJQ_G28m
    AdRge230MAPPMjLdgjVceaa_LsLbHSlpviGZhDwFLuQueWiwVJuDQj8>
X-ME-Received: <xmr:rgkma4_Jxj_ajmL9d_0kraKRu_95gNC3rm9GC7--R6lDuTZrL--qi0ie98JounwTSwnVdJgKCG2cdwpoU9t4UP2L0oVaIzjG>
X-ME-Proxy-Cause: dmFkZTFbhWcaeQHOLg2LwM0hRwwnt64OyQVeV2/PQ3c4vaRp6mg2ekXgb5ug8pju3+g/TH
    MqcEg7EtO4t55OAb42Y3/aAXeDeGWSS9lKe+3hdShRy11MbnBjj1SOyQf5KsKW8RpGfkiz
    RhsZR2+3QPzPZDnAkLGNpGCaktsUblX8SBjze1YCa4QIbeaECqnervVjDY00WNeDMYxYue
    2S0XKmg0r0wsHyon3uWoBWgBIwciFpSiULK4KyOEY9+T3nLirUeSHEDhpjn58VyAT2I7+n
    R3FmTxG/iZWHj+Pqw2uROaae6gEa+yBv+A2Vyqy3DFCdFU4Dgf2Qw5LSBZQyxs4eolh2c4
    LO/nMQ6NHaUnH3kWN0pUnvsu0r0lLLMkM7kOkjUqPLucyOnpmyOTqnPqRPPcip9zP3yBlF
    LfO5jURLW9IVAW7RvokQ5FQ01kFd9f8DoIQhVzmldXhtwioQURG55iwnEEAVYtb0IYCQ4u
    wFIMd+2ltMzrkB3TPw3X/dAFo7S+6SHx/MvmjGz/il5uywTil1220eXp8BQxUQgeXKlj8G
    LKEa/cYzhTEsEbNgYprqHr1isDQmxD+ONiDWujIIdLLmfMswOSSZRhpK7Si9IRZqd8UViI
    RF+/4PF1uZXqfNNW2A2McfXvJ1cmi+Go3kJyUiWlz+4/wpD7+/xKet5q68Yw
X-ME-Proxy: <xmx:rgkma7Fgwxkt_zYBI5IRsTXjz62wEADzMRkqhCxgA0070x5OTLfhRw>
    <xmx:rgkma0LRAc8tzKsmrHzLjG66R3Tv5OA9mGY4K-P9xR2CTx_gJS_CaQ>
    <xmx:rgkmazmJBgZG70zO7tDCOQG0Z1s3vG5PjWS0r7a_7QV9z9oIOA-mkw>
    <xmx:rgkma1yoyPKTitvil4KCVrGv9xWpfqomgxB8E9EhdbHxdNsKZQ7bow>
    <xmx:rwkmayhEg1OyY9X2NLtJaQQK_1azv9CtSkJE6ddL-wx95uWed3I87r8R>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 23:35:56 -0500 (EST)
From: =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Subject: [PATCH v2 0/2] arm64: dts: exynos: add initial support for Samsung
 Galaxy A6
Date: Sat, 19 Dec 2026 05:35:31 +0100
Message-Id: <20261219-a6lte-dts-v2-0-04e02f8673b3@lvkasz.us>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02NQQ6CMBAAv0L2bE131aKc/IfhgHSVKgHTLY1K+
 LsFY+JxksnMCMLesUCRjeA5OnF9l4BWGdRN1V1ZOZsYSJNBQlSVaQMrG0Qxb4i01bst55D8h+e
 Ley6tU/llGc43rsMcmI3GSej9a5lFnL1fl/66EZVWxlimPdaUH/DYxnsl7/UgUE7T9AFM+v0Kt
 AAAAA==
X-Change-ID: 20261211-a6lte-dts-ee3220d054e7
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797654956; l=2478;
 i=kernel@lvkasz.us; s=20260902; h=from:subject:message-id;
 bh=zaMb8GLBe3dPJnuBI/9yFDC+Gc5wx+A4wL/P6Vx7P9Q=;
 b=tcjtJTS9HWmpUdG3mzzyFbA2qqMtQgTPwbxdgr0JslTNfM7RnfS/bsPCyoJgFGqJeZf/c7uWP
 V0yaXbFLd2CBUY5rkwidVLlec3HmUuEFi9QgwHw/lJB4LLTOYXwfE7p
X-Developer-Key: i=kernel@lvkasz.us; a=ed25519;
 pk=QC8jK7n/1I5DKDJZLvjBgYuzA6b9N27+TADQB8+iFFA=

Add initial devicetree support for the Samsung Galaxy A6, codename
a6lte, based on the Exynos7870 SoC, along with the corresponding
dt-bindings entry.

The description covers the eMMC and SDIO (Wi-Fi) controllers with
their power sequence, the Zinitix touchscreen, GPIO keys, the
regulator based vibrator, Bluetooth, USB peripheral mode and a
ramoops region. The display is handled via a simple-framebuffer set
up by the bootloader, so its panel supplies (ldo29 and ldo30) are
kept always on. Values were cross-checked against the vendor kernel
for the device.

The S2MU005 (charger, fuel gauge and MUIC) is intentionally left out
and will be sent separately once the extcon driver is merged.

Tested on a Samsung Galaxy A6 (SM-A600FN) running v7.4-rc6. eMMC,
display, touchscreen, GPIO keys, vibrator, Bluetooth, Wi-Fi, pstore
and USB gadget were verified on real hardware. dtbs_check is clean.
The SD card slot could not be tested, as no card was available.

Signed-off-by: Łukasz Lebiedziński <kernel@lvkasz.us>
---
Changes in v2:
- Remove unused pinctrl nodes accel_irq, hall_irq, wlan_hostwake and
  wlan_enable (Sashiko AI)
- Use interrupts and interrupt-names "host-wakeup" instead of the
  deprecated host-wakeup-gpios for Bluetooth (Sashiko AI)
- Link to v1: https://patch.msgid.link/20261212-a6lte-dts-v1-0-66de281c2791@lvkasz.us

To: Krzysztof Kozlowski <krzk@kernel.org>
To: Peter Griffin <peter.griffin@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>
To: Rob Herring <robh@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Kees Cook <kees@kernel.org>
To: Tony Luck <tony.luck@intel.com>
To: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-samsung-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Łukasz Lebiedziński (2):
      dt-bindings: arm: samsung: Add compatible for Samsung Galaxy A6
      arm64: dts: exynos: add initial support for Samsung Galaxy A6

 .../bindings/arm/samsung/samsung-boards.yaml       |   1 +
 arch/arm64/boot/dts/exynos/Makefile                |   1 +
 arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts    | 531 +++++++++++++++++++++
 3 files changed, 533 insertions(+)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261211-a6lte-dts-ee3220d054e7

Best regards,
--  
Łukasz Lebiedziński <kernel@lvkasz.us>

