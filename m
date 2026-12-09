Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843935;
	b=Icm2044hi4cwyEuu9x3MxmkzGDw/aqZ2hXBIr11kN5LGNSmNn76HLFkv2lCn3aNdoCMk
	 uN5sUg3ksv0xR0h0zlflQ6SGRG8sTyqrBfMxnA2sHsiU3HDQP7KY9k+8Nuc3QIOC1xaN5
	 3YzuXbWlTCQgaJ8HLRMr+JhIXhBBl9W6sLiWd3E842wuRy1A9h11wMC+HZnMgRayvVMRX
	 iLtGLSmIk3gldOj1yWYEJOHzMwcxK/fyKieergMZTFueeiEfpALM5nuL82IqKuKWTgYCp
	 OQV5I0dGIGuoZxETxwQWJw8KW62KV1NeoS60wB5qViZmrl6FYgUghoanGk+fXjYq13Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=epTEJR0uALUAyct1kWYJe07ilcEHpbfYB2iSLn721GA=;
	b=KjbWzdDrjvEiiihlfQDSoxHBxrUazmut1VKnOdFyAro8FfXM7+XuL3eb7FOLHVyPWJto
	 i8vDcT/kBc2VbdgleqwqRpdgPPtNkulMZHnLOYmEoa/6BhbD9fvI0Ns5oCYQ8gmZA5Ns5
	 iNIgkI5oOVJs/2y53lzxyBlVpeQf2221NylORHgDpgVQ4qruPURm/+44TZbEEiaV2m12V
	 Ov1KO/03sM4+VbGVhdYrK7MGhg8b4u8i7yu/lVFbJT7eOqKt9C4orkXZpiRwWJ2wceRz7
	 qljnAFth4FE2MrOSngsULALzVwD8nEHz7154R1YiyBF2q2ZOpVS/rPfriW5ta2PPowQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aO1Vd80Z;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35249606A6A6
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35249606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aO1Vd80Z
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so13317181fa.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843933; x=1797448733; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=epTEJR0uALUAyct1kWYJe07ilcEHpbfYB2iSLn721GA=;
        b=aO1Vd80Zxb04/HSafBHXExZ/sOrIChaJNOI4x1AZrTPIeQ0BMaxCrwxsevA8u3CkNX
         HRFgvTyxTNaHWReJyphsGwrjtbTbvpGU6n7do3Yk5dr2eG2dJDbwq32bKv4gSQMO78Rk
         81bMWwHl71hcmpvQzeEwHMj505Xb+DLZOnkpRRqCmEwGFJetOpaAwZBwMeONVgC/tXDI
         QQTtQ8luBGD9+Ah7GDD4LGqSGzLkU4e4EM8hBOeTWf3McOURST7KKM7mWi6xKx8yZd0Z
         VtNhsaSn8F1cXNAdvRE1N0OqUKFHZTFYEQn3ni4m3oKNanB69uVLXfo/FB2UC0P5e3mK
         AX4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843933; x=1797448733;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=epTEJR0uALUAyct1kWYJe07ilcEHpbfYB2iSLn721GA=;
        b=shsks82ei3r8yURp5zibv9yfaC6EOlxhGszUwDpzFhoiw5DvyAfF28VENH7ASgtYLS
         LYPzHtesBx39S09rUc7quCRzfZjlEhTjEOFTxnqrkKUnvtpni9O2ZmHiS36SInx9LOW8
         W1+S/Fst2VZdSteF6+cU/oFlkwJvdePfnn25Pp0csvpPiT8/g/3zFlpPiYOlocA79eAT
         Z8nCgC2llyJ1V36YsbW1yx1mGjsCN4k9R73bBgk0uC26h3P6IlrA8M0iUQzbXNWT2Bl0
         yDkE5+c2grh5urKil5A4Ly+XeO6MNIXPNc0vfCL/K5K852gqkIZuLPS4vDfVIfjdwhYi
         1SaQ==
X-Forwarded-Encrypted: i=1; AL+hErHRB10XISmmw7hHWWSC9iM9TLfFTLEiAzy3sIpy0SLUfUkXSITjlGRAcJHATTCbl1/Ia9UWpodFuTWF@vger.kernel.org
X-Gm-Message-State: AB4q+uFQVwXMN6Fo90oUpIWtGVYTTe1iaeTrVKx/ZqgHPSizUjiV+8K6
	Lrd7v+PTw8FqeFFhS6217zbrbEURGLK9jTQK8Zvc/ZzxTJDkViPcZJgY
X-Gm-Gg: AZFdTZfVoqbH/9IwdshuXYJHaZzt2HUz4JEJMY9UaDDiP4THzKZW9sfWfmUievwy0Do
	Fbp/gT3hEf5lUgCnICMwsLQ37xiihm2TQf+sZpDDMF6iSCLUNNxb8JZ31OF16g1ilO+HyEbNarh
	PchPy2qyKJQ/Av9F2fDthSvdZX/kzoj8UCuDDZBUVwRNyC3JYLBoV3sVHl2Eqg63sj3IEKkUfPp
	0DSlCgEXucbqKgCu/B1yfAUaAXMtYl9LyrNCbdmDPp7BtjL77+FTDdZ5Zwy5SMHhla/oFQ2r3Hv
	m1EcWYYkPoIypbx0AbGrHl3tS0Qf8Bkw6mxAFGgSWSb6fodKJwxRfSEAsqYyxqTdhCLPTftEr6L
	lg8637Kau+r9VdoiPVqf/eykxy/Cze3DsdC3JNg9EjoZaldQ9MnO1EVyJm/eKwsupgmUn77p1nz
	/XMCJHaRUTf2Ile94+Dy4NFvFLJOy+agSyrtX3F/0+GaDYr+1/3REntE6cras3zLOEEVEiBAx39
	fQ5zwOCkkqGxdEmGOdi8qi1LVnJaqrqPPR1Zr+1cRPuXsR1WZDW3NkteDXNjXmDz3Ck2HhmQOgR
	2aMALD8QMfyk90dvb58LNnUIrNax/R9I8vHkOqwKGaexZYWh6wHFVmBBL3X5PIVXL3hu2qTVPNC
	f
X-Received: by 2002:a05:651c:41d7:b0:3b0:2bbb:e7ee with SMTP id 38308e7fff4ca-3b0447bcdcemr8680151fa.6.1796843933224;
        Wed, 09 Dec 2026 11:18:53 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583a08bsm5666281fa.7.2026.12.09.11.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:53 -0800 (PST)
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
Subject: [PATCH v10 09/10] ARM: multi_v7_defconfig: Enable Cortina Systems
 CS75xx support
Message-ID: <20261209-cs75xx-platform-v10-9-157c730d7a41@gmail.com>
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

Enable the Cortina Systems CS75xx platform and its UART driver with
console support, as used on the Securifi Almond+ router.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/configs/multi_v7_defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 069d5a49f01c..23f14435998c 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -45,6 +45,7 @@ CONFIG_MACH_BERLIN_BG2CD=y
 CONFIG_MACH_BERLIN_BG2Q=y
 CONFIG_ARCH_DIGICOLOR=y
 CONFIG_ARCH_EXYNOS=y
+CONFIG_ARCH_CORTINA_ACCESS=y
 CONFIG_ARCH_HIGHBANK=y
 CONFIG_ARCH_HISI=y
 CONFIG_ARCH_HI3xxx=y
@@ -396,6 +397,8 @@ CONFIG_SERIAL_FSL_LPUART=y
 CONFIG_SERIAL_FSL_LPUART_CONSOLE=y
 CONFIG_SERIAL_CONEXANT_DIGICOLOR=y
 CONFIG_SERIAL_CONEXANT_DIGICOLOR_CONSOLE=y
+CONFIG_SERIAL_CORTINA=y
+CONFIG_SERIAL_CORTINA_CONSOLE=y
 CONFIG_SERIAL_ST_ASC=y
 CONFIG_SERIAL_ST_ASC_CONSOLE=y
 CONFIG_SERIAL_STM32=y
