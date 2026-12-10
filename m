Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900287;
	b=KjPybkLuostiPEHe0azdyTpad3chnlVqz+yio1vwjk9piGyN0a7WpN9xmW+dL3vHfrDR
	 lRxxwjiWlfaJwDURvgBJy8zyydYyfA+VVSVhHXnclyQ0HdWgpI5VIdBSL5MpNj6Xf8aNG
	 RT3uGpnZ1TGxiMfa1oqff0uW6QZdfRUAsz9Q+rtzrxbpZgPY90QY0XJ0JVNqwyGQGylFC
	 YW+KZU4/fhzmqWHgNkf2jvCLIyGdSO4ebTu8UAa5NjYVvMyISqAe+ceQQZKzdAjFtaain
	 9qO0lal78GV6vTsEYtEopmJG7scrJ4XGtul8g2WXBtSG860Sd2htx2hrHl3MqpeUE+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900287;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=TIMBTDGh2w7n3e9YWKxhOGXgsyDGjJWgULCFrjsXYHU=;
	b=gRlYNk4kLxrriH7nlr2LLXCKpp/SGh1oF1ScL/XSJtI/p/FqhRdY4dJQM0BsJ71Y7KNe
	 zkcr3g/LSCYwzh1dYKIqrs3yw3N+0CfegKRJw/6JCnOqa78ZAKSg+IgrY6pl6K7iOHEjM
	 AYlpogSDrET5pq48t8jq7H4SDN6Xt1rgijjfj3wTIysiQ5ymDzh5dUa62g/PjWds+plze
	 rW7Pq3+PSVfUGFivKTp82H1cKykQkz+GPDRgEJ6pIV8An0Gy+UHGvLh6VUdb+uCqgT0yA
	 1rzxSV6LGtxtXkOV/b963dXW77GCpDKEDZ4W7Y8BwqlRSrBJ0GGoR8Bp+oU4rW1a99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JJ5BhnGS;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E666606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E666606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JJ5BhnGS
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0288D1A1A10;
	Thu, 10 Dec 2026 10:58:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CB218604ED;
	Thu, 10 Dec 2026 10:58:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C701211ED2759;
	Thu, 10 Dec 2026 11:57:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796900280; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=TIMBTDGh2w7n3e9YWKxhOGXgsyDGjJWgULCFrjsXYHU=;
	b=JJ5BhnGSD325ZSMkp4l0/+Nmv8JSpoCKTmalUhyjkSDYgeDwY3doRm5ERhd7h2+ieeG4HP
	Ww1GVzpvhKpCM+HnM+MzNVN1AcEk2LYqWW2OT3YGMgdvqVDYgIfWm6ixt9PCCtG17aMjpg
	pPqTgyXL/ce9NOZz+obxmaa9MOJ2WQuxs3T/mgSd3UVyQdg0nHBNc8k2tDYnWzOMYQVLMP
	ZeaK0ooq4Dg8isT8Y1iqMNyauEuTsF2M03l7MB4W3yRp+hfduzrEk9LnWpMKFi3o69EEe8
	eYwOBVBnPh15jHRqHq499VvuT6j5VFGCSLGlKcRlweHOnidbuMelkpQUS7EGjA==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Subject: [PATCH 0/4] clk: metanoia: add MT2824 clock support
Date: Thu, 10 Dec 2026 11:57:31 +0100
Message-Id: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAJuFGmsC/yXMTQ5AMBBA4avIrDXRQYmriAU1GP9pEYm4u2L5L
 d67wJJhspB5Fxg62PIyO0jfA92Vc0uCa2fAAJWUqMS0YYqR0OMgAp3GYRIpbCSBC1ZDDZ/fLC9
 +273qSW/vAe77ATmUomxuAAAA
X-Change-ID: 20261126-mt2824-clk-0c8537462f1e
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Add the clock controller support for the Metanoia MT2824 SoC as two
providers:

 - PLL: decodes the platform clock rates from the live PLL
   registers. It provides pclk, pclk/2, pclk/4 and the PLL out3
   clock. Rates are read-only because the boot firmware programs the PLL.

 - CFG gates: a sub-block at offset 0x404 of the shared CFG system
   controller ("metanoia,mt2824-cfg", a syscon/simple-mfd). It consumes
   pclk/2 and pclk/4 and exposes the peripheral gates.

The rates and gate behaviour were verified on the MT5824 EVB, with pclk
at 900 MHz and PLL out3 at 180 MHz, from an external reference clock at
20 MHz.

In the initial series introducing support for the MT2824 [1], the clocks
were defined as "fixed-clock" and this series sets out to address that,
by providing a proper clock tree based on the hardware.

The bindings use the "metanoia" vendor prefix and the Kconfig uses
ARCH_METANOIA, both added by the upcoming SoC DTS series. The drivers
can be built with COMPILE_TEST until then. The parent CFG syscon
("metanoia,mt2824-cfg") binding and node are also part of that series;
this series only carries the clock gate provider.

For reference, the SoC DTS series describes the parent and the gate
child as:

	system-controller@10010000 {
		compatible = "metanoia,mt2824-cfg", "simple-mfd",
			     "syscon";
		reg = <0x0 0x10010000 0x0 0x9e0>;
		ranges = <0x0 0x0 0x10010000 0x9e0>;
		#address-cells = <1>;
		#size-cells = <1>;

		cfg_clk: clock-controller@404 {
			compatible = "metanoia,mt2824-cfg-clk";
			reg = <0x404 0x4>;
			clocks = <&pll MT2824_PLL_PCLK_DIV2>,
				 <&pll MT2824_PLL_PCLK_DIV4>;
			clock-names = "pclk-div2", "pclk-div4";
			#clock-cells = <1>;
		};
	};

A branch with the series is available at [2].

This series is based on v7.4-rc1.

[1]: https://lore.kernel.org/all/20261106-mt2824-v1-0-86087eaf5af4@bootlin.com/
[2]: https://gitlab.com/metanoia-comm/mosart/public/linux/-/tree/b4/mt2824-clk

Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
Benoît Monin (4):
      dt-bindings: clock: add Metanoia MT2824 PLL
      dt-bindings: clock: add Metanoia MT2824 CFG gate clocks
      clk: metanoia: add MT2824 PLL driver
      clk: metanoia: add MT2824 CFG gate driver

 .../bindings/clock/metanoia,mt2824-cfg-clk.yaml    |  64 +++++++
 .../bindings/clock/metanoia,mt2824-pll.yaml        |  55 ++++++
 drivers/clk/Kconfig                                |   1 +
 drivers/clk/Makefile                               |   1 +
 drivers/clk/metanoia/Kconfig                       |  22 +++
 drivers/clk/metanoia/Makefile                      |   3 +
 drivers/clk/metanoia/clk-mt2824-gate.c             | 201 ++++++++++++++++++++
 drivers/clk/metanoia/clk-mt2824-pll.c              | 208 +++++++++++++++++++++
 .../dt-bindings/clock/metanoia,mt2824-cfg-clk.h    |  37 ++++
 include/dt-bindings/clock/metanoia,mt2824-pll.h    |  16 ++
 10 files changed, 608 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261126-mt2824-clk-0c8537462f1e

Best regards,
--  
Benoît Monin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

