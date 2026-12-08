Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735307;
	b=DZBRmaAd08lOxI+LPJGV6XpgcM6tRpjsfcgdgd18KE5F9VzQuKnPTbQCw5NwfjhQl6Sa
	 5a0rFCWI28aJu9nEELwsGocP+Yy4KK9D9PQQKoqjavWo8bf3n3nFZx8OhF9zmiwWdPfEK
	 JUaZUhxUXgXjIT23qmCVc8RAiWke745JGU1EUAq/ErjRXV7eat1KDElWkWFlJV2RU/eMY
	 H6M6ks5jae4Wp5Nkn2CsleGNPc933GKTSLLMbJU3LGJWWFkYZ/PsBXjL9IiChXLjXwpIj
	 TCYJ/QBDuyOgaAoMF12G1i+4Jb+u8CSSW587o33Z/aA1+vHton33wtG7ZLXxUFmp1xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zTdT0j68S7S5gzAW4BRzAnt5VNEgkak+pJhvbds0v48=;
	b=vvK6Mfz6eRa7NPpJ2/6lOaVHM9QO5TFzrCR80hjwofTpb0C9hGr5231YHOU0BFA6EOyI
	 9KyaqAduxjgzVzHEHp1r1AriFmSOSIH0p/2HHsfL9nYg2puAknFJ7DZfTD7uVGWV4mYjb
	 ZXjSFK5hRBkWJypgrIoJykbIpNQudmK7/ivHz1y6qcVL3mf96+dywsYOWG7mWt9RIOXeg
	 wUFlDs+fjoWwy/rW/jysjS4X3XY82H9DOKv6gwIsC9HVlSNbU2EcwLjQzRODRnaX9D+1j
	 tEyntGsEZBVBucHr9nwlAdiaGfcLd59OKZJqysHFlTRYf/oKTd/jBHQGI8bwk7OyI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uOqRkSw2;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1902606A336
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1902606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uOqRkSw2
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so28339195e9.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796735304; x=1797340104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zTdT0j68S7S5gzAW4BRzAnt5VNEgkak+pJhvbds0v48=;
        b=uOqRkSw2AgbTbs4+0EA8eGTQ2wQ29Pc0oqJS+qNU3SFnicKf7I0fziKu7B199Hgd0u
         Rl6SQsmUheXYFv2Vh9h8OmXOtohu5VyiYnvKQM4kI6dqTM8DKl4NQ8G2Yk6XuWlu5+90
         JNazrGtYX0+49MYA6N+rvkBdvJDV4aKALqT6ZeJv7nEL3dkGqaJpH9TVxnJ4qnZdl9gp
         o4bF59RMf1nLptg/Qa/p2DhHUDujDQFWEpl2R88CgdywPFetpbsdVfou+ZPou39hyI88
         DABV6j//RE0lrE6PNdTGNVlnA4y1OLzyq4hfBMI2i8iVZlNBUtNY3br3DUhHst6jiuU2
         VlSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735304; x=1797340104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zTdT0j68S7S5gzAW4BRzAnt5VNEgkak+pJhvbds0v48=;
        b=k4ABr/guANhwLYSwz4wKYHlnX236UoisFbvpWjsb31UIEvJv12PKmJfr+OXj05OcwR
         D/Mh4WfHjMhYbR/VnKQrjEOFhHhFsiDbrUh9cQlCA+HqjuVVWB757x3bXrHQM7WoIQ4k
         oA6p9md5YLNcB5AhSCHwbYPw8S1A7NbvwzzV6Csjh5Uyx6LzCmjK0uBkmrEYzG4Raddf
         9sg+E89NRln6XNNil3E+8fTBH5d2kRDPEJaGSYNHCnZJG1zXOy2pdb8WFibkkiVAEBh0
         1dc+aVy6IMJ5XNl6MWPoznraeVeTmmM/VFTbVqlprcTIPLx99z/u/7Ke1H8bNldJcGOb
         VL8Q==
X-Forwarded-Encrypted: i=1; AL+hErEJeQ6DnLUuGIXls458Tpkb6oU+a/YUvfWFoc1vgb6PHtmoRzTIaq88upPsOYLPNEimDvhsIxRAtnfF@vger.kernel.org
X-Gm-Message-State: APuU4Z/9sg9jht8pHvMo4BCxTDu1jOfigY6MUMAE8ubY3p1BYMWbTxHc
	m64CCeRo0DF2tQMmNm81UTwcRcLYSFjtBeB04iSMWpc+zJBGe+b26Pj2POGwjP7IF06Pn5pOi0c
	YGn44
X-Gm-Gg: AZFdTZen+SRMl5/ggHujmozFkvW8ekJ1TRGiEkhDFxOSaLrkQTBDF+/vG2w8TITOtYA
	uIISDbcCU1jOU1uaaTeAFdYPtjSbLdwM8AYqdJroIlNVTpOLYfM6ri1Lhv7gTtyi1yht3wf6B8s
	sfdumyvYj6b7vHsx7jcfoaSST+j0YbqXj0X0yinL7V2lHQVavZKm1eMUn8ru3CKcqVeI2DvHws+
	exEsiDbSTZV/9sXb5/vhR7giUxloJthv8VMS3i/hLtT0jfbZBdXX7ETteyXS7P6AJtNJbFU+M+i
	x6EKkiDX+d6jXlWIiw9nqwNSR6Hd3H/0eWu2cQDypyQuDfXtyYWb/WHfE4NEWyJ88sA7QQdSPl9
	n2voTKrMebbrfF+/INNQwdvHzLuP6c79jVnI2qzBeKh+5TrfS9DGQI6fNE3nIwNQR4hYeWPbwA7
	4x/ir9UpozYGwEBf9HD5e1jzdy1W0KkacXK39Z70V8irhB1No6MuNmTOvnE4NXCP3WgCf5aC2gW
	ZVoOYy/oQXCSxh7yPHpdiqPaMy542AorIhsNAknEXWJP5MJs3oyTQsWMADqw7+mCCpJNOZZIHw6
	/iNyVOlO1fe9mJTZt680/Q4kQhvBwHp4xQoJQZkqHwiS9S9+rivY4UJgPDCNB4+ZQim0R3HJv7M
	gWPeJ6Jb8Sw==
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr279540735e9.20.1796735304196;
        Tue, 08 Dec 2026 05:08:24 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a155csm45182975e9.0.2026.12.08.05.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:08:23 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v2 0/2] arm64: dts: ti: Add support for bytesatwork byteENGINE AM625
Date: Tue,  8 Dec 2026 14:07:55 +0100
Message-ID: <20261208130757.559408-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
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

This series adds Device Tree bindings and board support for the
bytesatwork byteENGINE AM625 System-on-Module (SoM) and the
byteDEVKIT carrier board.

The byteENGINE AM625 SoM is based on the TI AM6254 SoC and features
LPDDR4 RAM, eMMC, SPI NOR flash, and RGMII Ethernet PHYs. The
byteDEVKIT carrier board exposes interfaces such as Ethernet, USB,
CAN, UART, I2C, and an OLDI/LVDS display interface.

Note: The display node references the "youritech,et050wv05" panel
compatible, whose binding patch has already been acked by Conor Dooley
and is queued via drm-misc.

Changes in v2:
- Addressed Sashiko AI review comments:
  - Replaced conflicting extcon/usb-role-switch setup on usb0 with a
    gpio-usb-b-connector node.
  - Switched OLDI configuration to single-link (removed unused oldi1
    and secondary graph endpoints).
  - Kept PMIC ldo1_reg (VDDSHV_SD_IO_PMIC) enabled with
    regulator-always-on.
  - Switched CPSW ports to phy-mode = "rgmii-id", replaced deprecated
    ti,fifo-depth with tx-fifo-depth/rx-fifo-depth, and moved MDIO
    pinctrl to cpsw3g_mdio.
  - Set MMC0_CLK and MMC1_CLK pinmux to PIN_OUTPUT.
  - Added EXTINTn pinctrl for tps65219 PMIC, moved backlight pinctrl to
    lcd_bl, and moved touchscreen pinctrl to touchscreen@5d.
  - Switched remoteproc/mailbox setup to k3-am62-ti-ipc-firmware.dtsi.
  - Renamed main-supply to regulator-vsys, removed status property from
    dss_ports, and dropped custom/unused aliases.

Frank Obergfell (2):
  dt-bindings: arm: ti: Add byteENGINE K3 am625
  arm64: dts: ti: Add support for K3-am625 byteENGINE on byteDEVKIT

 .../devicetree/bindings/arm/ti/k3.yaml        |   7 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/ti/Makefile               |   1 +
 .../arm64/boot/dts/ti/k3-am625-bytedevkit.dts | 327 ++++++++++++++++++
 .../boot/dts/ti/k3-am625-byteengine.dtsi      | 289 ++++++++++++++++
 5 files changed, 626 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi

-- 
2.47.3

