Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843925;
	b=W0d8f9+qY8m7GwR8KD7j8FydEpALayJbRNvSbqtdQtZlCcQQz6iZTMOhgTlGZQI/SoiL
	 1UHfXzLAEkVj9IUz41zrrYZ1iJKscTJ5/i9TF4sA+PQb/cK62fl2J5aRV9chmsRxlS+xU
	 mzmzbQL7xAQ3bYYpbU7+i0Sjih+r+j35qxxaOP5BxPGfQ5pkGyczHdR3PnTCt91YlOLyw
	 aebMfysV/8sA6RfoGIntFyYHhZBQcVIcGOmhlnMefaEQe7FJf6aUDIn+sOB0/kWKPuz5V
	 p+jVIP1ySw6WeWtaJ+CyME9ypA1vE5LzvIweBgS666en+WEj7aZ0nDLJkfMXzKZxp0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Llictjab5f/B5nE0ERAtE6YTAJb5kfSgBdK7i4T14GU=;
	b=5n1pmIfWDV2bYvxXqZxku8ZvlbE7USPhweVsvs6s2ISj1kkqU0w6QYV+CDrU4Leftiwk
	 Eoye9XPZ3bW1ED3In+51x1FxUcVCFKyN3zu/gnAobMQQpYfp07PxeZsNrPKyFP7kwZcFp
	 VZ0cMxWP2ysNH1hxjXc1p0/GTsfytfPpzOAFYQD1oFZFmoCALcyCRJJsIz/XV63KabxlB
	 9w1ZIbcR5pPrDBIyERx2N3XmCfui9xmhF7cQfm+iAA6TdzvF2Kjx3pkoHIpVomiV16K0l
	 IviqBRbuf952wsR+g6C4zd2jqp90rOIRLCR02rxsEtIEz0g6ZsIWuo20TQPHhaSyoHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spnBqonO;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA22606A32A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA22606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spnBqonO
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b040694fe2so9952101fa.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:18:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843922; x=1797448722; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Llictjab5f/B5nE0ERAtE6YTAJb5kfSgBdK7i4T14GU=;
        b=spnBqonOPXbbEc6wMIfZivYrFqeVjE4QZAVOCU1E1lngVQ9nuJGsZyhm2KZFtNp4qJ
         kFHTXQCPvFu6sp1NXjNFYIt8ewkoOqIpBchSVV9YKfxXQrKy0hs87WMwsisj5AZ165AY
         tTZZzlbl6QUaXByNoMQlSQwG3OyTJOpXyqyuJbTliIRdolOXkTsXi9mo+a6+3kP00Qzm
         Vo8by1qn4W2tOmVpHGy0WO5biD3PWn2vZxFWXxFeX5Juvj9TULdl27APATGB1P1YgOx3
         cQaV5eFxMcVpoxp9V3fch3fTVUO52KfcZWXq08kkdNl+bTwYGpnkFRVi7SqegUdTrZlA
         Lbgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843922; x=1797448722;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Llictjab5f/B5nE0ERAtE6YTAJb5kfSgBdK7i4T14GU=;
        b=txKNNlOtpSzldiFIJVHLRSlAUuJ85Usz/k6323JaengI9ncAp4Hj2ngOsbY8pL16sJ
         EPb4nqmocmIWuedYy68fyoOybNY0gqxzj6Qd9z3IYnoOJOxZPphLxHcxjfoT7NpB4NK1
         KA/k7YE15+qOHqs2avM3OOpBxrKsxKXCQsivLJw3Waxw/+lIq8YYwtvleidDuPFlBepw
         d0qjn1IvQCmTpMW9zyLP/d4XT9f0AD9wWPpUJqqjzk+fWyXcfADKbgg42Nn43R9Ce5iM
         DjhcLFEFxKjfaj/f/s7i6rrmg4yF+i8bTmO/RIsNOHoRIPMfqmAeRIHgcHLLpHlxFM7L
         tJGw==
X-Forwarded-Encrypted: i=1; AL+hErFvQJ2QhndtFNTZsqHdxU+xN6t6x0UGyxWKjYfHnnw4dQHWGxTLBGDrqrE3k2cNTmJUfXr8QZpCFCqS@vger.kernel.org
X-Gm-Message-State: AB4q+uEdp1pHm6PyTM57X+d3Ci3GMUEsX3Qosnj+hNsV+wmqGFQorZbe
	Be6hYJqNFoalR1ibzf8JErD2TDXKzFMa8hnc5SOtpmsegt2f/GYjPVmB
X-Gm-Gg: AZFdTZc/9A6B2+gZ45fKRl+W/YbZ/k9QV6gF1Qxa/8LnFYlRMSjIqRrfLr69C4Q9Pr+
	Rdt3PqTs6rNC1xumDfyKWoaHtCvHPXS6RzebiVpwtH2pulinf09d5c2YXDUCJUptKAWbTVlcfce
	P6rRb9Qj8VzZ11SFwP8jImHOIahQ902CoHy0K5aFoQ9IemMcJ1Gzi7PyEfU9bmuSFDBYCHVy7D4
	Y3Fc56tGLXpsUFB1L08S02mXwRCr8pTa7r4NxA5vpRhhkVEE6TK5wwfOxlgOCjM74JwLoYyVQvS
	mKSZvbAj6Asd1qmLKgWqJwShIvZ+k3sAqIC0PyCmPIOijrL5krflKfM+qecCY0yX23JkSdLSU8V
	5OpuEuvRpOj84qWwfPeR6EAhZw98Q8mj0vvzBi9d+JImsZJR3kXjJYwG0o3Pl/aWTz1aA9dEGJy
	ZFVdJSlPp2Kl38wx6ko7nnP6dpMvUMQjQeLQ6MlQOsqrSegA9w0yDJA20cW/UPTWkajdEifJau7
	Kb2NudvjXYc6tjUBHTEIMddrdlEjn+RYozvPX8rZAzPIMlrcWb0JDUOZKsdhwJeu7NIAbDBhr+y
	Cn+PURveknTY0bW1xJ2YvbGfttFNOWJukWTc8kIsatwq+JRNEz5w86c=
X-Received: by 2002:a2e:bcc2:0:b0:3b0:3f97:daf9 with SMTP id 38308e7fff4ca-3b044a6f23cmr10865361fa.29.1796843922244;
        Wed, 09 Dec 2026 11:18:42 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0458775cdsm5833761fa.30.2026.12.09.11.18.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:42 -0800 (PST)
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
Subject:
 [PATCH v10 05/10] ARM: debug: Add Cortina Systems CS75xx UART0 support
Message-ID: <20261209-cs75xx-platform-v10-5-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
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

Add low-level debug output through UART0 of the Cortina Systems CS75xx
SoCs. The UART is mapped at a fixed virtual address by the generic
debug_ll_io_init(), so no platform map_io is needed.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/Kconfig.debug          | 16 ++++++++++++--
 arch/arm/include/debug/cs75xx.S | 37 +++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm/include/debug/cs75xx.S

diff --git a/arch/arm/Kconfig.debug b/arch/arm/Kconfig.debug
index abcf14f10276..c43fe288b981 100644
--- a/arch/arm/Kconfig.debug
+++ b/arch/arm/Kconfig.debug
@@ -308,6 +308,15 @@ choice
 		  Say Y here if you want the debug print routines to direct
 		  their output to the second serial port on these devices.
 
+	config DEBUG_CS75XX_UART0
+		bool "Kernel low-level debugging messages via CS75xx UART0"
+		depends on ARCH_CORTINA_ACCESS
+		help
+		  Say Y here if you want the debug print routines to direct
+		  their output to UART0 of Cortina Systems CS75xx SoCs. This
+		  is the console port on the Securifi Almond+. The UART is
+		  expected to be set up by the bootloader.
+
 	config DEBUG_DAVINCI_DA8XX_UART1
 		bool "Kernel low-level debugging on DaVinci DA8XX using UART1"
 		depends on ARCH_DAVINCI_DA8XX
@@ -1531,6 +1540,7 @@ config DEBUG_LL_INCLUDE
 	default "debug/vt8500.S" if DEBUG_VT8500_UART0
 	default "debug/zynq.S" if DEBUG_ZYNQ_UART0 || DEBUG_ZYNQ_UART1
 	default "debug/bcm63xx.S" if DEBUG_BCM63XX_UART || DEBUG_BCMBCA
+	default "debug/cs75xx.S" if DEBUG_CS75XX_UART0
 	default "debug/digicolor.S" if DEBUG_DIGICOLOR_UA0
 	default "debug/brcmstb.S" if DEBUG_BRCMSTB_UART
 	default "mach/debug-macro.S"
@@ -1632,6 +1642,7 @@ config DEBUG_UART_PHYS
 	default 0xe8008000 if DEBUG_R7S72100_SCIF2 || DEBUG_R7S9210_SCIF2
 	default 0xe8009000 if DEBUG_R7S9210_SCIF4
 	default 0xf0000000 if DEBUG_DIGICOLOR_UA0
+	default 0xf0070110 if DEBUG_CS75XX_UART0
 	default 0xf1012000 if DEBUG_MVEBU_UART0_ALTERNATE
 	default 0xf1012100 if DEBUG_MVEBU_UART1_ALTERNATE
 	default 0xf7fc9000 if DEBUG_BERLIN_UART
@@ -1670,7 +1681,7 @@ config DEBUG_UART_PHYS
 		DEBUG_RMOBILE_SCIFA4 || \
 		DEBUG_S3C64XX_UART || \
 		DEBUG_BCM63XX_UART || DEBUG_BCMBCA || DEBUG_ASM9260_UART || \
-		DEBUG_DIGICOLOR_UA0 || \
+		DEBUG_CS75XX_UART0 || DEBUG_DIGICOLOR_UA0 || \
 		DEBUG_AT91_UART || DEBUG_STM32_UART || \
 		DEBUG_STIH41X_ASC2 || DEBUG_STIH41X_SBC_ASC1 || \
 		DEBUG_STIH418_SBC_ASC0
@@ -1708,6 +1719,7 @@ config DEBUG_UART_VIRT
 	default 0xf7000800 if DEBUG_S3C64XX_UART && DEBUG_S3C_UART2
 	default 0xf7000c00 if DEBUG_S3C64XX_UART && DEBUG_S3C_UART3
 	default 0xf7020000 if DEBUG_AT91_SAMA5D2_UART1
+	default 0xf7070110 if DEBUG_CS75XX_UART0
 	default 0xf7fc9000 if DEBUG_BERLIN_UART
 	default 0xf8007000 if DEBUG_HIP04_UART
 	default 0xf8009000 if DEBUG_VEXPRESS_UART0_CA9
@@ -1772,7 +1784,7 @@ config DEBUG_UART_VIRT
 		DEBUG_QCOM_UARTDM || \
 		DEBUG_S3C64XX_UART || \
 		DEBUG_BCM63XX_UART || DEBUG_BCMBCA || DEBUG_ASM9260_UART || \
-		DEBUG_DIGICOLOR_UA0 || \
+		DEBUG_CS75XX_UART0 || DEBUG_DIGICOLOR_UA0 || \
 		DEBUG_AT91_UART || DEBUG_STM32_UART || \
 		DEBUG_STIH41X_ASC2 || DEBUG_STIH41X_SBC_ASC1 || \
 		DEBUG_STIH418_SBC_ASC0
diff --git a/arch/arm/include/debug/cs75xx.S b/arch/arm/include/debug/cs75xx.S
new file mode 100644
index 000000000000..967821add0cb
--- /dev/null
+++ b/arch/arm/include/debug/cs75xx.S
@@ -0,0 +1,37 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Debugging macro include header for the Cortina Systems CS75xx UART
+ */
+
+#define CS75XX_UART_TXDAT		0x10
+#define CS75XX_UART_INFO		0x18
+#define CS75XX_UART_INFO_TX_FULL	(1 << 2)
+#define CS75XX_UART_INFO_TX_EMPTY	(1 << 3)
+
+		.macro	addruart, rp, rv, tmp
+		ldr	\rp, =CONFIG_DEBUG_UART_PHYS
+		ldr	\rv, =CONFIG_DEBUG_UART_VIRT
+		.endm
+
+		.macro	senduart, rd, rx
+		ARM_BE8(rev \rd, \rd)
+		str	\rd, [\rx, #CS75XX_UART_TXDAT]
+		ARM_BE8(rev \rd, \rd)
+		.endm
+
+		.macro	waituartcts, rd, rx
+		.endm
+
+		.macro	waituarttxrdy, rd, rx
+1001:		ldr	\rd, [\rx, #CS75XX_UART_INFO]
+		ARM_BE8(rev \rd, \rd)
+		tst	\rd, #CS75XX_UART_INFO_TX_FULL
+		bne	1001b
+		.endm
+
+		.macro	busyuart, rd, rx
+1002:		ldr	\rd, [\rx, #CS75XX_UART_INFO]
+		ARM_BE8(rev \rd, \rd)
+		tst	\rd, #CS75XX_UART_INFO_TX_EMPTY
+		beq	1002b
+		.endm
