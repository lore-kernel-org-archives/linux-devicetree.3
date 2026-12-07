Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633947;
	b=IaKJbLycNWIo5xUIeEOVwnzKvCXScGZP0Sl6aTla3nUEqwqAo8t9Sxaunbl9e77rXZSi
	 2E5EcEvuU/RsR89BfdlYEu8ge6QjZSetmm6l7U+7GdggxVRpwtzYyv3XRaRKKjN9oshVX
	 bfFEnBehPB3hd8D0lS+THnJWgFR23lyFIXPJDQOROWrXBqZCoCZAgRrwi9w9wPRAs9bH0
	 b8Si47hB0oWG8dkU/yO3YBt2BZQcxi2b43mrNMf2taQkwBp3tM2A6O78IyiHZ+2vuJ+gT
	 k7b7H4qM1eKdLfaezHIwe4jNO/N2AMQbbn5BJWXBSkEgoBxgsrJ+/D0Bkn8yvCUK9nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=++rH0/012y6T0UpJ6Adk2jYsjDW3PvB5CxE5lKB0HKE=;
	b=Oo0wEyrVvfUTZx6FwaULJrdwvgKm+xsaa1W/LTPUpbE8F77LadcElcEteLkVHCB0HRUi
	 y3IHQxuo1xEzTmaYQ0DLsPnrpwdW8G+4kAba06XxvVIeoKRkq+Q7dQ23kgKub/zm/YQTg
	 zYYDkiHS2PVzhtqxHWFJhgtkZYdId8efJgCeBEztjiISLXuyqemwcIc7FTk3dGcA7HF4Y
	 9/+noAa5RZp/HmXFHIjgS6DafWlssWFwumHc790Md87AzyRjc6MzGB+oZ+H0PrFNn7x+W
	 e35CmOUzUsX9LhQzvmY2Zh68PvMnSR65F6Ndi2WwlKu1jBXNl01cAIdWNta5IRq4Q5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Rce1lfhA;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C52606A330
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C52606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Rce1lfhA
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1687782f8f.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633945; x=1797238745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=++rH0/012y6T0UpJ6Adk2jYsjDW3PvB5CxE5lKB0HKE=;
        b=Rce1lfhAMgPiYkWi7Xyrg20z2SrAHfn7ZFI9KftMa8b/czff4R0/6jEEgn6+Q8sfso
         +e+mv8wnxw3KCppZY4ua153LpBqX+6nexU/JBA81wpO/Hz//qzQ6bhbx1W6unFp29MxK
         Xctw08V0WC9WvOoKEk2nGT3AKL9SouXpheZ8ekH4D9HBILdIoZI9OGPXT8W+F9k+yiQb
         xVN8/BEyaxMaFl76H4xKZYgVqp+rxY2rJZlMS+lK7teRmBGYt2LPZEY4ouxak+M8V8DR
         pY+NYf5/O4frHCKgpAR9NW1fXtrSaFDOP4yMcgaCsKAjv3PJoxplZokGm9U0z2mAvIyp
         Y2oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633945; x=1797238745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++rH0/012y6T0UpJ6Adk2jYsjDW3PvB5CxE5lKB0HKE=;
        b=efyxl2GujZYtxJQ663L0rIagaJs8uRQIsLdBA6LV0zV/jNNlW1ZI/rCDl3/7S88ktd
         oqhK03YttXvEE2oF/v00fWXWoGn3CuFyzGiNyI3vaprNyjcWtfDbcZVwaJE3qLIvC1vi
         dpdncTbq9n47h4XNGVQWgDShQlFglemC7L/iSRbCKoh4Z/pAEXixJ6kJ3k4RP0zLnMKj
         zPO89BT59kIfjbEkDJVgyZUz+7bgOL7eMvMahPnF1b7M5WWNFG5oC3r6NlZ2zlEGfd0P
         hZaBMPVlQEooCRi+6SmkcyRmxOYZs7Gf+scN5TGdgx5mXPxQSUum5UFowAnrYRyiTQ0L
         VsmA==
X-Forwarded-Encrypted: i=1; AL+hErGutDpa6SB2tdCPaI+TjMiiJGj2gdCu4wa9tpvMfT0J0RctTiL21vlNqHrcO55vFGleLw601uel+mQH@vger.kernel.org
X-Gm-Message-State: AB4q+uHAgKsMibhBmrwEfHcOnb16izFo3gk0R6VrJiZ27ma7eOxxRRBX
	s5I/we8R4qdiC1ffcPRtGcQAPz4NhPdWXpOYnoOhNzJ3Xdl6qAQGpvGvH5Idm8adGSs=
X-Gm-Gg: AZFdTZffo0EheYLEBJkx2+Y2d/v2W0bgU6iXNVZgBXblGAePbJtQshpjXu35WVdEfBk
	j1MLji6gncXnBTOrCVkkoVZIDU0Je52eQXE9xHwyOJ0PQ1QDP2oRnrikkeeLFw8rBpTYWMc+tSa
	NxbyADTVlxaA8elcvAuBwcnqJtma4UnTrtTDAPlwAWnHcwUpDNjBUT+kV9vk6NeXr0XOk2SbnG3
	YguEdi1cZc7qhUdIc8h2iIo+8KylHQ5hiBOCox2DAsna6nCi0WzTDfvLqJJNyKlKw6+DVz6vpXp
	pPS/nzyBGw8Fx+8oI9J5MoiUcHC+SJAVvavAiYZqsBjr8SuSWKcum33iainxI8eSZW31XFiLA4A
	H7NwRMG/vjrDQWHaQoobY9BcbwNgq2XQpcplLhYeWr41WXNOOGLPlJN7OGGT4pxMk7MYoAuHUCl
	tBLYV6ooe2PRYr+uZ9aKziUXTMAVkyqxNfeO52adf4FjYSeihiGLq3GS7vl8JXAr9yi49QjIlF+
	dJD/revP2vUb83fBhFF4xF4Z8w10nImGToo8SEC4slBq+gW5E8I9PdChy3QN+dU4/L+DYpMzH3V
	S5nZyj0d9wIAWHpR4aYN/LTA3iPUtOW3HhNBsUlswe+45bokXtbQqJDQYyQx
X-Received: by 2002:a05:6000:2c13:b0:494:bf39:21a5 with SMTP id ffacd0b85a97d-4d1e8611ea0mr18060012f8f.10.1796633944618;
        Mon, 07 Dec 2026 00:59:04 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:04 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH v6 0/6] ARM: sunplus: add Tibbo LTPP3G2 board support
Date: Mon,  7 Dec 2026 10:58:42 +0200
Message-ID: <20261207085848.397481-1-ag@ffroot.co.za>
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

The Tibbo LTPP3G2 is a board based on the Sunplus SP7021 SoC:
https://tibbo.com/store/tps/ltpp3g2.html
It is the platform that underpins Tibbo's industrial IoT products.

This series adds board support:

 - Patch 1: vendor prefix for Tibbo Technology.
 - Patch 2: document tibbo,ltpp3g2 compatible string in the SP7021
             board binding.
 - Patch 3: add device tree nodes for SP7021 peripherals that have
             drivers (PWM, watchdog, eMMC), plus a label on the
             gpio-leds node so board DTS files can override it.
             Also: move memory@0 to the DTSI (512MB is fixed in the
             SP7021 package), and remove unused board-specific pinmux
             nodes (emac_pins, sdcard_pins) from the DTSI.
 - Patch 4: enable SMP via PSCI 0.2 (SMC) on the SP7021.
 - Patch 5: add the board DTS for the LTPP3G2, covering eMMC, a bit-banged
             I2C bus, PWM, watchdog, and two GPIO LEDs.
 - Patch 6: update sp7021_defconfig to enable the drivers used by the
             LTPP3G2 and correct a few defaults.

All six patches are acked: patches 1 and 2 by Conor Dooley, patches 3
to 6 by Qin Jian (SP7021 platform maintainer). SoC maintainers, could
you perhaps take this series through the soc tree?

Tested on LTPP3G2 hardware on next-20261204.

Changes in v6:
 - rebase on next-20261204
 - collect the Acked-by tags from Conor Dooley and Qin Jian
 - use the usual subject prefixes: "ARM: dts:", "ARM: sunplus:",
   "ARM: configs:"
 - patch 6: put sp7021_defconfig in "make savedefconfig" order, and
   drop CONFIG_ARM_PSCI and CONFIG_NVMEM (both are selected by other
   options); the resulting .config is unchanged

Changes in v5:
 - fix a problem reported by sashiko-bot:
   - update patch 3's commit message to explain the removal of emac_pins
     and sdcard_pins (unused board-specific nodes not belonging in the
     SoC DTSI) and the move of emmc_pins to the board DTS

Changes in v4:
 - fix problems reported by sashiko-bot
   - fix PSCI method: use smc (confirmed by boot log: "SMC Calling Convention v1.0")
   - move board-specific mmc0 properties (bus-width, non-removable, etc.)
     from the SoC DTSI to the LTPP3G2 board DTS
 - fix similar problems, i.e. nodes that don't belong in the DTSI
   - move emmc_pins pinmux node from the SoC DTSI to the board DTS
   - remove unused emac_pins and sdcard_pins from the SoC DTSI
   - move memory@0 to the SoC DTSI (512MB is fixed in the SP7021 package)

Changes in v3:
 - fix problems noted by Krzysztof Kozlowski
   - put the Tibbo vendor prefix in correct alphabetical order
   - remove bootargs from chosen
   - name DTS nodes correctly
 - fix problems reported by sashiko-bot
   - add tibbo,ltpp3g2 compatible string to sunplus,sp7021.yaml
   - rename i2c_tps to i2c
   - rename system-led to led-0
   - rename sg-led to led-1
   - add the missing pinmux node: pins_uart3
   - fix pins_i2ctps: use SPPCTL_PCTL_L_OU1|ODR, not L_OUT|ONV|ODR
   - fix pins_btuart: remove SPPCTL_PCTL_L_ONV from BT UART RTS
 - don't disable CONFIG_SMP, instead enable CONFIG_ARM_PSCI
   and add psci to sunplus-sp7021-achip.dtsi
 - increase i2c-gpio,delay-us from 1 to 5

Changes in v2:
 - fix issues spotted by sashiko-bot.

v5: https://lore.kernel.org/all/20260924164922.117236-1-ag@ffroot.co.za/

Andrew Gaylard (6):
  dt-bindings: vendor-prefixes: Add Tibbo
  dt-bindings: arm: sunplus: add Tibbo LTPP3G2 board compatible string
  ARM: dts: sunplus: add PWM, watchdog and MMC nodes to SP7021 DTSI
  ARM: sunplus: enable SMP via PSCI on SP7021
  ARM: dts: sunplus: add Tibbo LTPP3G2 board
  ARM: configs: sp7021: fix defaults and enable existing device drivers

 .../bindings/arm/sunplus,sp7021.yaml          |   2 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   6 +
 arch/arm/boot/dts/sunplus/Makefile            |   5 +-
 .../dts/sunplus/sunplus-sp7021-achip.dtsi     |   9 +
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    |   4 -
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 193 ++++++++++++++++++
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi |  74 +++----
 arch/arm/configs/sp7021_defconfig             |  30 +++
 9 files changed, 276 insertions(+), 49 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.53.0

