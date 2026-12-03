Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315095;
	b=YK+vZqWIvIo4ZeYdxbQE/UypGWzMo3G7Y5rjNGGHsLvylFUVmHiYUD1t3Z4Cl/Iku2Ih
	 xxlWyO7odtSbDK8fSNDsX6+mgkD9+W9iorXd8bHl8T2WDvSWFlWdDyGfcdWV/FjpXWA/J
	 FYf12ywtm0MScx1eUO+JwhkBj1YpdpwKS1idyIyDP0N6Em1ph+WWyMlnU0Zonfgtn+x/H
	 VKIV7wdM+RSFR3WNO6TWD1E0pr/w4W2LAjbgTOQqjlPZ45SuKkUfqAWc2XHP2HjcclOId
	 UIgDyPSyo8hc2OOQWx0/ypjvbdkANmCCHZUTV1MgpqEcgPpqhMVl8L2W0fvaUR8Khpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pExQHCQ9zm8xNjEsInn2Tf6EeMHXpl1f+VbOX1ZboW0=;
	b=hIEzEsVuvT3s+FQQkA+BDl+wZKAaZdxtfPIM2QOuQBSqm7Zk+3V53QAks4rIO8DhiXW/
	 rBliBK08d2Wo1ikgxJniSjDRkB2/bhldMiRKEzMs/1yjpHTAK9zNPe/amROF7U5aqMTMU
	 V34zb0C3OOM+dRa5HapxucyElHPsc4x05F+Ha7o/bJQEG3IVhTeHs+q2JBz4mfrtFocFy
	 PHE04WrLBi9salfHSX1C1qKak1Y8fI6HIgWyq98lBRiQOHlESKKCWeAl1U49jxfIUUOiK
	 wC9+mibdmwq7v/sr62vySOknF1saervatMp5o2xEd0LCPV1/nDEt+vi2bmvkzScJA/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzRcTruh;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FB5606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FB5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzRcTruh
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-99071945aa7so7546474241.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315094; x=1796919894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pExQHCQ9zm8xNjEsInn2Tf6EeMHXpl1f+VbOX1ZboW0=;
        b=AzRcTruhxg+Jw9JtdrYldiWb/sKKjvyw1izz8hs/fZ74AJBesHpTRJB7rEs5IrL8gm
         URkhOh74JQ9cLBOzVN7fbPe3/Kw0OyeInBGUFxN74ZCUtW9EzKVMA7QhnMa5olpO4ve4
         IH6QIBC0r68+Nm72NY1sPqHxN6OW1ALTov1VUjLfYiBn8crvNx2Kz5IcUK3sO7dY9rq9
         61LiXbG11Q7nTE6bCoSzgKhOpSEQGUqtjMoVYnvAbe5lj2eX59QSG8wHTEHiQTnMkPDE
         b0KRsl+fcPwCjc4M/qYjxaC9Y6Q9X+TMaKEYmY6+/3NeiyAWEqFl7oYbZOExqswAAELg
         F28g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315094; x=1796919894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pExQHCQ9zm8xNjEsInn2Tf6EeMHXpl1f+VbOX1ZboW0=;
        b=Mpr0RXQ38iMJhPorIlN5NTW6a+O2QsxWG/CWxdstz8P5ORBO1Z6Kr1eI221ClZCUZH
         RQ0ztykPwhTq9n4x947ayxBFpFJzpPwJf/hrLKGVenb/iSuGsS7jte7Phci2GWWfWZE/
         KpV8OIU/myKgZmN48BRA13QZQr299nasrYP2BMzOFKf+pOwL2FVxINC1OlGqtpVZjrKW
         Qtp7lIWZdZT4e8cb0nD8tvKO/KrWFJ/wVrCCBe+VgSPjCYizd9Qp8eBzDXd3JoCuR8Ch
         b0Uf74WS/CWeOEq0H8jeTRoqPD50T8gNLN5sHTNN4KrBnXQkrn1DsdDo1c73NfvkJYbE
         nwlg==
X-Forwarded-Encrypted: i=1; AL+hErF6BRoRXhdJULRu/f2F/JPyCrc1+ethXE+K0GTL2w0DzTeH8AqCbSPaPCWiA1pJFBkg7TelK4HHJXk9@vger.kernel.org
X-Gm-Message-State: APuU4Z/CNdWkuyvQkxSSzSp74TwvOhNuued8k0quADgCYuVhqXhX+B5m
	jLIIStnd4mD+Ct3cdvP4ABNl+VysqlnSt4bw4zEhR36RT6oAceyEFhU+
X-Gm-Gg: AZFdTZfrCNOlgIojczw1bNjefnAkKGGtoaJwDCbkPS45q1Oyes3DUl/TYp4GEPR8Ukb
	BuhEYdetbMNhSzazaFVgsAS4bmJ8PMAeNDbnVFFEHtIRNzynUzrwabFw5tmWJry2LG69o/LPMYo
	B5WpwHuUXWQt835FIMYKcnZVQv+eQZeP0eid2l6KfmA5voa8Cgda2UBFUf6MyT4mtzPYP1DYyCM
	5Zukn2R8wFRV6bdn1g2eBjEv/fUnvrLt3NLvckLPFoV6FJGKonCir3+yycCKpxUxY2hKZ1WgKJn
	zJLwi7aqAhJFQFO+nF1/85W5UZ8irFZ/6FgPaDo1LBZVg4Z5VEPj1xsQonQLDz+PLr0r64bLDLe
	tiatSJVbqJhjD7Lo3+ZfUfEBdAv96wRFbDCwmItA1WSyUK41M4UTsB/GNPye8+xkHprWEGuLhxS
	nOyRwBwG+7kSS5EbBwjoYOckHl1mKfVw7lYWzBTQr4mWwCH3kG0eKQjLyDnDpnRqQ0xg818CXaD
	FVq436myRJsHiLSwmc//G9XQgDMd8cTGc5FpLIEVDAT+MCrs2suPz9nEcrucF8aXHPD9xs5qgre
	J+0IgxFBODaznXjLh5tlxvVWhfIe/Te04XdMXE34t1v3FGvSeisICgAjUi75Zv7PTMOMYbipjoB
	THIZc
X-Received: by 2002:a05:6122:3b84:b0:5c9:a60b:e5a6 with SMTP id 71dfb90a1353d-5ee8af7690fmr31390313e0c.17.1796315094269;
        Thu, 03 Dec 2026 08:24:54 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm10286939e0c.10.2026.12.03.08.24.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:24:53 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v7 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
Date: Thu,  3 Dec 2026 11:24:50 -0500
Message-ID: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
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

Add the common Allwinner A733 device tree and initial Radxa Cubie A7A,
A7S and A7Z support. V7 collects the v6 review, including the LPDDR5
VDD2L (ELDO1) range, the eMMC PC0/PC1 pins and the DTS coding style.

Base: sunxi/for-next (e100b2aed274024be7608900fafdc59a386edb3e).
V6: https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com

Schema check: arm/sunxi.yaml and all three DTBs with arm64 defconfig
and W=2 CHECK_DTBS=y. The three schema prerequisites, in apply order:

  AXP318W PMIC v9, 3/5
  https://lore.kernel.org/r/20261127-axp318-regulator-v9-3-986b68f3c4a0@baylibre.com
  Pinctrl IRQ-bank v4, 2/3
  https://lore.kernel.org/r/20261203024338.13729-3-pmazzini@gmail.com
  A733 UART binding v3
  https://lore.kernel.org/r/20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com

The A733 CCU support is in the base. The remaining runtime dependencies
are the full PMIC and IRQ-bank series, the UART driver patches, firmware
clocks for warm reboot with vendor firmware, and automatic pinctrl
voltage detection:

  https://lore.kernel.org/r/20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com
  https://lore.kernel.org/r/20261203024338.13729-1-pmazzini@gmail.com
  https://lore.kernel.org/r/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com
  https://lore.kernel.org/r/20261112-a733-fwclk-v2@gmail.com
  https://lore.kernel.org/r/20261125-a733-pinctrl-v4@gmail.com

Card-detect interrupts on the A7S also need Vinicius' "pinctrl: sunxi:
a733: do not switch the mux to read IRQ lines", in pinctrl fixes as
a256b8c8083e, outside the stated sunxi base.
https://lore.kernel.org/r/20261110130157.112155-1-vinicius.eduardo.pedrosa@gmail.com

Boot: the v7 DTBs have yet to run on hardware. The DTB changes from v6
are listed in each patch.

- Norman tested v6 1-3 on A7S with his own firmware. The PMIC rails
  read back inside the v7 bounds. PMU counting and overflow on all
  CPUs, MMC reads and write/readback, EEPROM reads, warm reboot and
  power-off worked. Card hotplug worked with the EINT-mux fix.
  https://lore.kernel.org/r/z51JFKDjnRGxR5v8f-2sigY7Ih39S9_hQJF-C7-0jwRzGvAZcyniqmAsBFOyj_Vci0JDoXGMbuWcop6uSGRMUon5bqjJFMIjMk9jN8TbaLU=@proton.me
- Alastair booted the v6 DTSI on an Orange Pi 4 Pro.
  https://lore.kernel.org/r/20261127112608.2586434-1-alastair@d-silva.org
- Vinicius tested the v5 DTSI on A7Z v1.11, and Andre tested A7A with
  the board file in 5/5, as described in the v6 cover.

Still untested: physical rail voltages, EL2 interrupts, ITS/MSI,
stimulated PMIC/NMI interrupts, suspend, 1.8 V SD signalling, EEPROM
writes and write protection, the MMC2 eMMC pins, A7Z v1.10 pull-up
behaviour and A7Z v2.00.

Jernej asked for the board MMC0 supply to come from a Port F regulator
provided by the pin controller. That needs a pinctrl binding and driver
first, so v7 still uses SWOUT2.
https://lore.kernel.org/r/Z0TCXVcTQNqeYPeVJpqj-w@gmail.com

Andre Przywara (1):
  arm64: dts: allwinner: add Radxa Cubie A7A board

Enzo Adriano (3):
  dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
  arm64: dts: allwinner: add A733 SoC description
  arm64: dts: allwinner: add Radxa Cubie A7S board

Vinicius Pedrosa (1):
  arm64: dts: allwinner: add Radxa Cubie A7Z board

 .../devicetree/bindings/arm/sunxi.yaml        |   8 +
 arch/arm64/boot/dts/allwinner/Makefile        |   3 +
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 378 ++++++++++
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 328 +++++++++
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 340 +++++++++
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 671 ++++++++++++++++++
 6 files changed, 1728 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi


base-commit: e100b2aed274024be7608900fafdc59a386edb3e
-- 
2.53.0

