Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552283;
	b=REMZcuBezWyV7l5picYGlxW+tL/qQ3mmeAk3PQm9bAq7AjbKvI7khtu1axIeFsW3Y9+/
	 RDjXXlDxGLp9cisSfk3e7K+/VBe71LCJbR5P0ZWcBoFioVgRaEdl4+hIHVxTJzvWgVi87
	 AIg/HRW9BT5sJeZMHoYbJbj2V43U6ekb4bcbOp4ZJu6Z7/ejyAA47JOamnPexFoGWjChh
	 MQtZo8NMUsC0UpB3ZE10r9WnzvyG2V+H4tiNEp5P/FAc3whMxbIMhFme2/GPixJTkdGNo
	 E94RtPqX9o7Pg769xgFgI1uzeelSxp717ybyhxn+zW/rXCMxajXtdNjMPSMpmhpU01g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/xLRP9alKPNm/90etDXDTTE8rW22ZTjorWqMSqV/EKQ=;
	b=rffxWdhOEBDt8/pA5Uq0Yvz+3/rC6eoEh2sR/20KUZiB+kcSPUFZY7phq5f3xkMGe6m9
	 Hp8g8au9QoTTK+WcSAOM3yUgPZ0s4iJGyOR7DbSOPauJF5rVn1tya/RQT3NPY+2a7u7NL
	 9HWDHuepQaxmUiwrXDfJAJpWcCsf2PCyUqa36Iy4H/H4vgJ3OTIE9Z67O7v0iJScqTFQo
	 jxX1QVbUHik9s0vTqQekbF9z5TAP+SJnXMm2SOC3LiYRO3OFCJxKedEMlBk8kl/LpdMgj
	 X1YenHSXvTj9SLwrh6kLwUklOvAArX0IDS1XBeDfCXUv6fIGdGGUnhFT/rdKIvwemFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b5zpNuFv;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66059606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66059606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b5zpNuFv
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso13791059eec.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552282; x=1799157082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/xLRP9alKPNm/90etDXDTTE8rW22ZTjorWqMSqV/EKQ=;
        b=b5zpNuFvCbKelfw1Nme0eQv4IWIM7eBoAvJYlw7iBQ9FtzoR1HIJMathaXLTJkisp0
         kiyRZh1ew0MAvkYkn0BCgu5E/H9PQTqtOWfWWHBLoUv78DTzmKX1gFq7Ja+J9Ugn0+9A
         94NycpvA5+XzL1ImpjmfYHCbt0bxoo1zN5IHpLXsXslUL2oUfBCp16NeNWMP00/YrhBN
         dK/lBlN+wPBBVXVBOEaSUncEHuhcoBotl6SFQIK1mhE4y573mYIwjTlsRilXSdxwXX+E
         D7bHUrfnsd5SGoRB1Ta6MILkjtH+FHw1SAYJ5AJj/6nPQRSmCeEj5Bxgqmi3pZKErdlG
         m0Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552282; x=1799157082;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/xLRP9alKPNm/90etDXDTTE8rW22ZTjorWqMSqV/EKQ=;
        b=jsbGVq0TW173Dpa3ZXaMrlJ+8JABQmGPhHI1nYRFbIapLhu1KkyjxOXMp47Dsvz9it
         pT4mlCBBpb/t4kjMZ7G16Gb36g4faQdkG5Np9uFnK5WhnCsAgkPgT7VdJmlY2rtNhTq7
         EmIiSLwUkjrBh+lpica7p3jpbYZ5AIrEMyRqCU5E0n/x+J6aQTEA7kLXR56zVE/9/jvS
         biYoxxu0gijISUM1Fx3ywKSb8C7phkmR0nb7Ub4XFeEBXYEGIzRJqvj/idVFZVh+C+Fy
         b+Qhed5kmMe9q1qsJvXtO7e7FF+m9eDM6OkIQHJ87WqPu2A+tFiC5dpdbnHI7QI/tzAX
         pNvg==
X-Forwarded-Encrypted: i=1; AL+hErH2h0rAc54foXYWbFVSy9BjBRb5a+4NRO6T/EnauPmbUspilvB4Et8oVkhoj0Qi2f0G/OMdaDnjKFPf@vger.kernel.org
X-Gm-Message-State: AB4q+uFw8P/Ic4/H6AStoUS/vEEkSl6zGxkY1k4Evk0fJgL0LQUudmyr
	X0UJHMgw/vIPmlH7tS8dPlSX5zQepUtI/uRBht3fJXVsNEQmuXDPkhXjOEFRrqYdPoI=
X-Gm-Gg: AZFdTZchWlfSuYoNyeKsZ0zu691JWxGy7PAwBpS/yRWKf94DhZnD7KIMWud3LOpem1h
	45zeT+JQDxXTBMi+4BcQT4Ph7t8n9rut9JX3Y9rQx4tFLpMK3QYqTbnWy9CCyLetbpFnmURtMkQ
	4vu2xg9MqEzVJnOHpJ209Z8dIcfiieL3yJC3vbE0D1Lgb+RQ3j3mHNLScU8DsH7qhRAIb9tDQia
	VvdqQmiUJ49o8qiAYAMYorq6h2rtPW/+3GPZ+M/xqSi50w73UkhgCH2m2ZSGiNerTuqzcDPDqzN
	O3KFwa/uTqlZZPecJaXLYtIQuZpYQWmr7BXHRWv4pgCzHG2X2U3fBmlwc4bvU1S84VUsrd0jaUK
	WpBoHKTrRNsJlkL6mouVv6Iw6dyiO8UgTbruFoH4y01AjF7+XacH8ofbY/RkrK7EJBT7FSCPfdF
	+GBCzaT62Ogmn5d7MCG/vDGY++WQQDLk+KDfpqOq37bqdo6OUVh40MGHdJYc57P7oFMmzvR44VD
	vVa4L0hd0P1zVe2XbGGixJ6FdZoWx2NKnWKVQ8aS9XNiNnYSKH6cJEIttbH0Rg9CoWxYOI85dt9
	oAHNVI4zBO2tEIoOzoSvqXaV86R/0W6KG8zYZ7qskL1IcJHGoeTyjt+cb4Jwyoj+I+QtYKaH4hy
	ZpGub
X-Received: by 2002:a05:7300:80d6:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-38b183470famr36660737eec.13.1798552282444;
        Tue, 29 Dec 2026 05:51:22 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:22 -0800 (PST)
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
Subject: [PATCH v8 0/6] ARM: sunplus: add Tibbo LTPP3G2 board support
Date: Tue, 29 Dec 2026 15:51:01 +0200
Message-ID: <20261229135107.209293-1-ag@ffroot.co.za>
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
             drivers (PWM, watchdog, eMMC).
             Also: move memory@0 to the DTSI (512MB is fixed in the
             SP7021 package), remove unused board-specific pinmux
             nodes (emac_pins, sdcard_pins) from the DTSI, and move
             the gpio-leds node to the Demo V3 board DTS.
 - Patch 4: enable SMP via PSCI 0.2 (SMC) on the SP7021.
 - Patch 5: add the board DTS for the LTPP3G2, covering eMMC, a bit-banged
             I2C bus, a PWM buzzer, watchdog, and two GPIO LEDs.
 - Patch 6: update sp7021_defconfig to enable the drivers used by the
             LTPP3G2 (now including the PWM and pwm-beeper drivers for the
             buzzer) and correct a few defaults.

Patches 1 and 2 are acked by Conor Dooley, and patch 4 by Qin Jian
(SP7021 platform maintainer). Qin Jian's acks on patches 3, 5 and 6
were dropped in v7 because those patches changed. Qin, please could
you take another look at them?

Tested on LTPP3G2 hardware on next-20261221: PSCI/SMP (4 CPUs), eMMC,
watchdog, GPIO LEDs, and the PWM buzzer as a pwm-beeper. The I2C EEPROM
sits in a socket for the user to fit, and was not fitted on the test
board, so its node is untested. I don't have a Demo V3 board, so I
checked its DTB with dtbs_check and compared it with the v6 DTB.

Changes in v8:
 - fixes for the sashiko-bot review of v7:
   - patch 3: keep the label of the Demo V3 LED next to color/function,
     so that its sysfs name stays system-led
   - patch 5: drop disable-wp from the eMMC node: it does not apply to
     eMMC

Changes in v7:
 - rebase on next-20261221
 - patch 5: describe the PWM buzzer with a pwm-beeper node
 - patch 6: enable CONFIG_PWM and CONFIG_PWM_SUNPLUS, and
   CONFIG_INPUT_PWM_BEEPER for the buzzer
 - drop Qin Jian's Acked-by from patches 3, 5 and 6, which have now changed
 - fixes for sashiko-bot's review of v6:
   - patch 2: mention in the commit message that I'm adding myself as a
     maintainer of the binding
   - patch 3: move the gpio-leds node and its pinmux from the SoC DTSI to
     the Demo V3 board DTS, rename its LED node to led-0, and use
     color:function instead of the label
   - patch 3: mention in the commit message that the Demo V3 LED is renamed
     in sysfs from system-led to red:heartbeat
   - patch 5: give the LTPP3G2 its own gpio-leds node, use color/function
     instead of label (the LEDs are now red:heartbeat and green:disk in
     sysfs), and drop the unused "sleep" pinctrl state
   - patch 5: drop the pins_gpio_nobinded hog and pins_bt_reset: their
     zero-flag GPIO entries had no effect; the bootloader doesn't route
     the L2SW LED functions to pins 30 and 39 on this board.
   - patch 5: put the MAINTAINERS entry in alphabetical order
   - patch 5: drop the uart1 to uart4 overrides and their pin groups: the
     UARTs are disabled, and two groups silently overrode the SoC DTSI's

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

v7: https://lore.kernel.org/soc/20261229130311.189856-1-ag@ffroot.co.za/
v6: https://lore.kernel.org/soc/20261207085848.397481-1-ag@ffroot.co.za/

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
 .../dts/sunplus/sunplus-sp7021-achip.dtsi     |   9 ++
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    |  23 +++-
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 119 ++++++++++++++++++
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi |  82 +++++-------
 arch/arm/configs/sp7021_defconfig             |  34 +++++
 9 files changed, 222 insertions(+), 60 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.53.0

