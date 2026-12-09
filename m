Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843912;
	b=i8iHzXiMBUQQFLLC0THZGijFTTrpLENjyUSvDxNg57v0C1UUaR4yRjs87Elo4eAkXm1s
	 8s1pDLOtQZacm9odGvnzK8wVkUY6u6gHgBg5hthO2e9oAcK4Q/aZisGPUDmAvmqChohS6
	 2je9ARAQVsH1GZG9XqB6VfdJs+lWrYdudeZaN7Trwaik8ZbOqsoM4DvBQBpz92yCoMzBV
	 RLWl+ziaZVGWLr7R0/lfZuBe6vwBpnWpkUEq3vN7JDYGpssgO34t1ANO19nzSNbxZTjAA
	 +BjTFfb926d4DVr6Yd3leE6lg50V7c5isZ8wI+j9uDTwNz3wkEK7J5/Oqwdc+12R72w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jo6Z3oxfOFACHvoGxiGejTtN8+cjdW1+3jPjc+6d/Yw=;
	b=cKOrcMGiJ6Xp4P3wRDohPlqLRfFRu3/bvQOBAnfGP8Uiq7VxZ/eEY/B0cBZTjmXPMhUZ
	 62N+gAU20kIK6BaHyaNzLuLtv/jCGAcBXxC+frPgv8KJOMEauKSw35kLkscpq0Mf/XY25
	 opUQemi2WD+lG3qvfTvQ4me3KjqZx5FxD483/Yatrd93Yt8dz38T82J2gaQyWxnu//VV0
	 dvChkcF/Ng+FDjRN6OvmeIgE2HQiaMKyjloNtEK5XU6hGOCp0SwIBtSZ47qAhn0X9QxGa
	 sHZ72UVYEAag5NJcWGEEvfXyRAkAyI4k5PpcHMJmVIUrJyoLkKqfkigWG02CFBhTKRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0R9YCy2I;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806A8606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0R9YCy2I
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so1173296e87.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843910; x=1797448710; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jo6Z3oxfOFACHvoGxiGejTtN8+cjdW1+3jPjc+6d/Yw=;
        b=0R9YCy2IGKrBn4MoWAmrcR9Qlu7irk3o3YXr7R2byb6SFgTDV0yqIAz49wrj7oQxZ9
         KccTezDbrtBD+AjK3VGf6KIrZAy3oV71nHc6bFy8w+0I2maK4lffX8mlgiECXCgQx5ZA
         m9xx9vHUD1nUBv9UggYCw0y5+LLdIeOgZavbpF/Y5+mTLZfY2KVoKb6xu8sFTA5qI5Qj
         1eBPvhiRueV2sFFPxScHxPYLyYdBiBqGVU6TzP7wzJam8KtKMGXj9o4KFzXDwAJwOLdE
         ivwFMPvbA1F0EcN7zwi1WyK6BEsLCalKy9OmHIBzwg2AwGxKzJ8Smh3+PczFQLdZ8obh
         BpzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843910; x=1797448710;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jo6Z3oxfOFACHvoGxiGejTtN8+cjdW1+3jPjc+6d/Yw=;
        b=WekDZgh9kJNwxNwEDiCKAqYQ8JvkDsnAZMRc5QdQs2TOR/dBfooRAoMtLKmKEo+kxG
         2tiQDzgdzGn5BGW6OGYon/3jt33bc9qmnaxnBvB39C97zrk2t9c9z+FXWN6Pyicng8EW
         oxIQv6lkDitSvwSmy41nM7HFY2hvGUGOy/9uDJTPqT1bTwkhkWmxFnF3zimPdJirkPri
         bW+dZWOP9BNbfnGDLR/TYlc/rGaIkgh7MjF3wYHyJG04TCejyyfYthqGnxJxuTicnhVz
         I78vwiiuQ8Xb9dLRcfz0DOyBFVH4XnMN6Y7bFeWbCMFe405t9cxYTjFFBVgDIY6/zoAT
         cI0Q==
X-Forwarded-Encrypted: i=1; AL+hErERXBkmfdZNDg3BCtw7s1Gfc+wKAUOo6JZgl5uqfOx7iCoq4v2iHkmGNATV9Sa0dlCmehSV8cwrCr8z@vger.kernel.org
X-Gm-Message-State: AB4q+uFzxxegBcwO85KqnGAUemhenkKOkOyB0hFWJcbpFlr1dQwuvXoM
	6F9ANafRkZJa/Jl1SFik0g+vQO1roUSW2KhxfwCOKnStmP60MvBRwDxH
X-Gm-Gg: AZFdTZcq2Mb8u2QqCtg8bMxqgm2ZdQNFzlfcxbffNO0k69aoHB+aegAIGHhjYpISPdg
	A71saog0BKiid8p1o4LOWmzejogHf/6/QB2lzyP6cLD3Mjs1TiGm1eREehCpekLxmlohQ4L04Xi
	n/n6ePGqAQGO+lt8LsSftzAO8l8A+b+ysHJCEjE2LHekpOPDbMSr5MZGAVocm/5jjy5MG6ZF+F+
	EHLO7Znz2xbQ+Ubkw3xche3+m7x0BPOdWcHhQE17nAYP0CVfnLO2pn5U6Hdoyebp/L9cZZdIy5k
	7SqBvhWLu7ia6ttL6RKGe0LLjfSxDNHZQwk9VZWrIQx9QiIwk+Km8JGYhMsJlMQitvBApD/lFFE
	+1jyfrqCtRgOF+XLo/cyyPIsstMtZUL5lSYwUucnQpWwuT2P8GOX7oxQbOJ0AFSPqAYGutBm6/Z
	kXmvr/hvzMZH6ExBT5ylHygcd8IeaFZqdKnhJZQNrZuShmA/H5I/doItRJrjeRJhjPiVWJTzrX+
	2w5Z5X5uV1AgXEI4ViV0Ly4FLkHJ8vF/lTnolfL/Bg/bHTTVEWcysNh7ZAvUXkWqs8FIesL6WIW
	jxK2zso6VntoWF7NLJaP0wXKhMelv4WWk2QisVGlEx3RYJaW3qDJxlA=
X-Received: by 2002:a05:6512:2521:b0:5c3:9bc4:366f with SMTP id 2adb3069b0e04-5c3b4ca9838mr998233e87.57.1796843909501;
        Wed, 09 Dec 2026 11:18:29 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b461956esm716951e87.73.2026.12.09.11.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:29 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 00/10] ARM: Add support for Cortina Systems CS75xx and
 Securifi Almond+
Message-ID: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

This series adds platform support for the Cortina CS7542 and the
Securifi Almond+. The UART driver supports the regular console, earlycon
and polling output. The board keeps its existing serial alias and
console settings.

Since v9 the UART receive path uses serial core to count characters and
hardware overrun markers that the TTY buffer cannot accept. The marker
still follows the characters drained from the FIFO. Polling output now
returns when the hardware continues to report a full TX FIFO at the
timeout. A subsequent putchar checks the FIFO again.

The changes are confined to the UART driver. Host tests exercised the
actual receive and transmit functions, including parity, framing,
ignored input, a full TTY buffer and a stuck TX-full indication. The
driver compiled for ARM with warnings treated as errors in the native
kernel and the OpenWrt 6.18.66 build environment. The FIFO timeout was
simulated. Codex assisted with the review, fixes and tests.

Based on Linux v7.4-rc5. The serial patches are intended for the SoC
tree together with the platform support.

Previous revision: https://lore.kernel.org/all/20261122-b4-cs75xx-v9-0-1fc1b90bd097@gmail.com/

---
Fil Dunsky (10):
      dt-bindings: vendor-prefixes: Add Securifi
      dt-bindings: arm: Add Cortina Systems CS7542 and Securifi Almond+
      dt-bindings: arm: cpus: Add Cortina Systems CS7542 enable method
      ARM: goldengate: Add support for the CS75xx SoC family
      ARM: debug: Add Cortina Systems CS75xx UART0 support
      dt-bindings: serial: Add Cortina Systems CS7542 UART
      tty: serial: Add Cortina UART driver
      ARM: dts: cortina: Add CS7542 SoC and Securifi Almond+ board
      ARM: multi_v7_defconfig: Enable Cortina Systems CS75xx support
      MAINTAINERS: Add entry for Cortina Systems CS75xx

 Documentation/devicetree/bindings/arm/cortina.yaml |  31 ++
 Documentation/devicetree/bindings/arm/cpus.yaml    |   2 +
 .../bindings/serial/cortina,cs7542-uart.yaml       |  52 ++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 MAINTAINERS                                        |  11 +
 arch/arm/Kconfig                                   |   2 +
 arch/arm/Kconfig.debug                             |  16 +-
 arch/arm/Makefile                                  |   1 +
 arch/arm/boot/dts/Makefile                         |   1 +
 arch/arm/boot/dts/cortina/Makefile                 |   3 +
 .../dts/cortina/cs7542-securifi-almondplus.dts     |  46 ++
 arch/arm/boot/dts/cortina/cs7542.dtsi              | 127 +++++
 arch/arm/configs/multi_v7_defconfig                |   3 +
 arch/arm/include/debug/cs75xx.S                    |  37 ++
 arch/arm/mach-goldengate/Kconfig                   |  19 +
 arch/arm/mach-goldengate/Makefile                  |   2 +
 arch/arm/mach-goldengate/platsmp.c                 |  72 +++
 drivers/tty/serial/Kconfig                         |  24 +
 drivers/tty/serial/Makefile                        |   1 +
 drivers/tty/serial/cortina-uart.c                  | 611 +++++++++++++++++++++
 20 files changed, 1061 insertions(+), 2 deletions(-)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20260930-b4-cs75xx-033a2c047508
