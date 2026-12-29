Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549407;
	b=qfhB2rvYAMtmR4BXvUUZH++N1q7tZfHBu2J5wbBJav0Wfcqe1tbG8tyrCYJO7uF1aIMa
	 VuAcplBNmxA3ATX39deVY04rrIBCOC1NFxAhD53F0ggAvEC1sPcWTbmFkUdFT2xpW+T1g
	 oISGtEOkSU6Gzay7hndrzLqAFhIqQudjXmJSytJuY9zOCcwk/LHfqyuSOjSgkAVPdJo2b
	 DuukUHoP3xnKDU1lsq/RcbzsZrByCbUo4zsmlIadpRunQMGuz7sALk2zY+tbUfntAPjyD
	 tH1H7vJ7DhIcUlxLybc7NyNGHsWZQlRqtH8yZRTrHK3gKsvNwsDD4jgZWMpPjxIP/MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IMwQ4E+83fkY/NAoPPI3s3Z8j/xG0LIpckI3A4f5dmQ=;
	b=eV1iES70fijdK622pUBho7k9hA9/HL3f6pu2pBUUznfq9qA5Nrv/RCJS1TM2o5repOQF
	 ZI+UiUbEmBzBj4lhUU7t9kyUp0/d+3QF2hZSaCGWmDS0103jzdXM0dVo9ji2lzoA6Xl4r
	 mUnux6iW+NT6FViP1d5C8MH673KrN965+8P9wVjzYES/e3wJ+++9Th6RGlNO+IK8wvsF/
	 MxCLyy+G4oNALsjXBzSEiczOGsglptuC/6ox3jMkbfFsKNQuTA9mImYTsq6uygKihHKre
	 h47LbE7rmgwg0PeGUhZkKgSz5sf8EWnMQcItntB572WnXQ3D6RgTioPhi1nJzsIaXyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eYeK9Vlo;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DF9606A682
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02DF9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eYeK9Vlo
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f242854902so4347983b3a.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549405; x=1799154205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMwQ4E+83fkY/NAoPPI3s3Z8j/xG0LIpckI3A4f5dmQ=;
        b=eYeK9Vloa1taq9pE6qncVGNSYAucyT5d0x3rWjzZfuqQAM3I3evmQ+OIBiTfwwF4z3
         nvNgNFOaKEveHkWxF/kgdoZt+61xrlv016gcyFBadwDefkFDS7DIVHZ0/E7gpzCeOcLC
         5ZhuqCz4venpzcjNjxZPSV8SDi+yXB3QaGvpPKgfsfctiObhb39i3CsNFGPLV0KUobkp
         DSATFsI2I+wtUgRzR5tdHzKD0Flkc1NG8cijWhwULl5nnuXT2Kj94Xra0prm69lTqIQJ
         edjOez9OL9IkH+NDvou2a4HoiW6L8CIx3jT5vdultWFAEvej9xg598OL3IoVRj4Pvf7e
         onbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549405; x=1799154205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMwQ4E+83fkY/NAoPPI3s3Z8j/xG0LIpckI3A4f5dmQ=;
        b=VJHmSXvRab6mMonuxfJmpCWyAGb3ri6EVS2gLfAD4NuB+Gt/iArl5nHcDIuU5ePXW7
         YtVkBCkqpXZHfmLEG6Bdpn/lgH/z0jqYUUHRaN3T+851jAAzmN4T4qz3ELNClT1Esco3
         6HEDSgj3+ihWS8l+KB2F2ggj3zQT55Q7JXr+w2y8VYAjJznEft7jb0tMcL0rIQa+i4QH
         ODQPaEalWvDj5X/ITYTcS2BQsgDPG/GTcZP8RzRorKteX1UXmD/9HpXPFv5qJ3cRWP3x
         y22fKGFYZLnNyECUuKbcVzuQwaE0JYb+nAJ0nH7riT931ckzX5QZKCAO65FgY+zZbFQJ
         y3rw==
X-Forwarded-Encrypted: i=1; AL+hErEnegCR+gg5n+yLZgEGTGCaXG/0yRJ0OdOf5LlihwTbsdylbV4hCZjyOZOUb3fiurHPP1WfgpIYAFNL@vger.kernel.org
X-Gm-Message-State: AB4q+uH7eRsh9tuu52O2QkIhGsUOYMHkxGvcn9guOh4Lcsag29kb9Tnu
	5NJua5k081xTZhqcfN8OWkpCqj50NS8e2WHfDN9Vz6wEtV4Nn0DIzw6q/R3KlPqLqZA=
X-Gm-Gg: AZFdTZcTFUvOa94mkEu5OLaIYLjurB/QK2/VElJedtMYNPmVANDwWTl72MR8+vybuL+
	i3o+SlR2lnTg/GZfSTljYfQvdwZrcXsUjmjKRQwKoHoYyWiI8hXDZrwnsXpLD57viDo8eCt/GSN
	G++417MFcwJRsvdCipG9S9HNbT+uTfoTmPJoLln7sDYhH4pD/dlSAq6WzFOfh0BCduksMI+qRQg
	K9D21im14cxvXEcdtDfhottT5Z/9JMqbXXACQGu0uSAR6PdK7QNzSqrEQnJDrWlivZc1ytMS7bl
	VDLWzB1u2OJ7RorP9YcUUnyovwTrauYlET4zLWHDF2KW5lJjJ71iMM1kxAoZ5sYc2wSfs02asTB
	+2Hd1AkKJKaAkVRnAD9W2JDKDHr6ACo/M30ASGTvqxqy1HMRPBpzcvG6ymOh1okKpP0/3dSDzPI
	IzBxNgncZ3nsuz0SLvQqpS1vDYuimrKDARmi0AxyKSEjm9ydSNFjsDtbOK6vi/PPBIGq92sFEbf
	plxmRPhtI3HKhZ0wS30WhdRh35+/+YQX2pxjSWaDh5BUxNZaSnTbWbRejTziDbJaP2Wytcv2h30
	+KlSHcYLKcBdorQLKAvRVMzqe6BtJEL/VZcOs/YjozJUhe2fQscP1C+Qgujxa7Lc3VIgsaTStaS
	uKp9D
X-Received: by 2002:a17:90b:4d86:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3bbbb4514ffmr16266407a91.20.1798549404837;
        Tue, 29 Dec 2026 05:03:24 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:24 -0800 (PST)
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
Subject: [PATCH v7 0/6] ARM: sunplus: add Tibbo LTPP3G2 board support
Date: Tue, 29 Dec 2026 15:03:05 +0200
Message-ID: <20261229130311.189856-1-ag@ffroot.co.za>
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
are dropped because those patches changed in v7.  Qin, please could
you take another look at them?

Tested on LTPP3G2 hardware on next-20261221: PSCI/SMP (4 CPUs), eMMC,
watchdog, GPIO LEDs, and the PWM buzzer as a pwm-beeper. The I2C EEPROM
sits in a socket for the user to fit, and was not fitted on the test
board, so its node is untested. I don't have a Demo V3 board, so I
checked its DTB with dtbs_check and compared it with the v6 DTB.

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
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    |  22 +++-
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 120 ++++++++++++++++++
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi |  82 ++++--------
 arch/arm/configs/sp7021_defconfig             |  34 +++++
 9 files changed, 222 insertions(+), 60 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.53.0

