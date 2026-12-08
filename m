Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723228;
	b=ygawZH+uSmU1MyA3GKHIo76Ffq0lEA9pzM+HJxM6WKTtjUkafU2yiL+MXIJqqeJTFtn9
	 PO7eFtxdVXGHgy0sQbxZoo5iLuJLaTb9PP8s/wUGlrYT5FX3i//mwKNAzSi7TzugfhdZg
	 QqFs7B/lPq+qaGM2vnK5a5YqbBztG1HYh32gSnH2tIxAVMLD9ETOlKXxY3MfQMqdSxrXo
	 To4YouoOR/KLN3fCinB0QP8p0u0oZf48hBtguIvrIbaq0gGrT1aOx5iIRo+fbLj7MJ1x7
	 11Jk9bL9h7hxje+MyiFBaBth/c+DjzwOT+grG3rq/QIgEpRSs8BfJPfg2rjtzFv92qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+YV6tTTJy9gk9CqNAvS3DSaBMRH1VzM/wzQbUX958C8=;
	b=4Ia/XghvrgUddl+q2AdJi+Nt/AHvwOKLZxlVPoEYQd96BZTsHu5mJoXETvNDh4N/GfHF
	 KKDnPiZSRzdDVrmMueobRhd95U/1ulxRBgQYwLt77L/KMp+jNTI85+bvVWKAkDhXMiga3
	 z6e50Y6NOKTTPaQTKOrbOtyxlwJUSMzCxqaJ/hzL7vffQHja8CIMijXLyZkjQUGSalOuV
	 QHQjjjVyhdjYN8x8P7eua02wdfjwugiL9SWak6ATxmSd8EJpCT+9NOw/O2lcbmaYlifDe
	 6i0D1apSNfnkHdoRQlGa4Miz+tJLLxC4V70OadJjnmDf3sxeYSVhGJ7ldgsLquKVi0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=m+zHTNKu;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0701606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0701606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=m+zHTNKu
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so7466865e9.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 01:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796723225; x=1797328025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+YV6tTTJy9gk9CqNAvS3DSaBMRH1VzM/wzQbUX958C8=;
        b=m+zHTNKuhTB0hC5nRoyEW5de4JSlNIWHk1NPNYY8KeL6IhmzvN4vbq8IAeRuqSLpWY
         Ja462InbMvEQIGhyeYo1E1GtuDQJL+8rCe+1I8NFVxwZtE3AZy2u9xw8BbKETut9iMcs
         +/7lHpATEEXnpjYgLowI++AiWT8JrQW4NmHn0ANrHlz9lRY2d8MHfVXXkTYvp6CN91S7
         jvgqetSd+xW0Dj92g1AnMhDO43NNAAJ3IoIDhQo+jNMACjPGxOHnLmGwKC9wdyLpt+V7
         SVHgDiR1Nre5fJ+uSFJB1JNH/FC9mgs8dOkYqL8r6mRBU47s36ajkPqhEpaf4PgHXz6P
         3vow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723225; x=1797328025;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YV6tTTJy9gk9CqNAvS3DSaBMRH1VzM/wzQbUX958C8=;
        b=q6vOREzrrzUWJSXOgfFxR01mPle1i8/1SWnlGMq8iTD0aA2vVx88zb1woahWVC2kwb
         OJo6lTO9f38pL8UynMeTa2Fk7azCHzW70M6RvgMiCIRbXigzH2kCfu0N77qUL9IQyndo
         XFyeOnJlB8jYvvO4M7xQFlAM1EswYmnDNl5B0ZbtIlsxHLbBleOVw0bjZ6DAp/hshFTW
         hErb95DhXz4HeFC0nvF4WEET9Xv6bksLnpg4i4rEgv9sWkUV9LLd5G+abV7COEyRwVzA
         BtA9snuv7YV2rDLg8VwcviWlsw489jp8dOihKJS4IqvKMrnRjCk16ZgY/VXkzRxGUzrB
         shUQ==
X-Forwarded-Encrypted: i=1; AL+hErGt0CW4VmXMC2v9dB6Kt3HWGl8wQyk06aHGreVEfdHRoIneAX4HrMY6tjBZPNloxkvVl3YwQNU4+Wr5@vger.kernel.org
X-Gm-Message-State: APuU4Z9R2Ptn73+6JJOImZWH2cdyC/o+KSooGqdq5MtYMscg8aEIgDrK
	vVS9A6ClbAhFDAYzvb1c8fm6BTJa2RRCJs2O4gBbEQkIkkwqp1R1n0JAvmJ1yXfr3E0=
X-Gm-Gg: AZFdTZcfLpEH1/2rQ61TDz3g45cLkI2ILPyUok7Rb/o3WkZO3MqmMl4zitzP3sxPIUg
	XJdnTTcAagy58r32voatKn72BzWv5jutl7LCLLMClyByu6NOKhkXEY7FavBLCZQCipqtUaH6Wfq
	e4DWFsKzkWybP3rwIRcHveq/oRn8+XkEafurfyaLFDj/C8C+s6pf+Mp6Z15MIaf8gf5O4MX/Kjm
	GI7YD5aj7S49+ryOo8heWZIu1+mIfpbklGW/1DzON5/hmqgo+Yoxek9WpMuKZCx3FJUtliUtt+G
	CSqawgUS78oaj7ELMKCN7+Cdisx+6A1iTE9gkBa/rboXYC76X9XhPNLdtSrI5u6sR5z3WQrWMNl
	Nvki/fU+LPlDmWyKV6uc5jgWmURO0lTBypIfMH/gL+dx1lcvmPpghYDeeMnH0XyF5BNHG/qRsgl
	ju7GfMtZd+eILdEDtY/UClSM5QrUYyG/ZXgFTsTDNsDyzKKnpiWdM2eywv4lXIw2iZjFOQHb7qv
	dC19w6jfgvSXbUP5ANIYybd06GqLvEkLxyZ5Cqp5eJO244kgxv9rs6regZvLLYR5DFZUODPnDts
	NyBhw6bcfVOLsrxka+Loth6SIZpEGhtdBQid1fNGsK/e2lDPHTFrsPPQ5n/qIiO0+6gr+IB1ca3
	TbLp3Vhvurw==
X-Received: by 2002:a05:600c:8b56:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bc06ba0276mr44843265e9.1.1796723225053;
        Tue, 08 Dec 2026 01:47:05 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4d26sm22726205e9.1.2026.12.08.01.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:47:04 -0800 (PST)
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
Subject: [PATCH 0/2] arm64: dts: ti: Add support for bytesatwork byteENGINE AM625
Date: Tue,  8 Dec 2026 10:46:50 +0100
Message-ID: <20261208094652.524712-1-frank.obergfell@bytesatwork.ch>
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

Frank Obergfell (2):
  dt-bindings: arm: ti: Add byteENGINE K3 am625
  arm64: dts: ti: Add support for K3-am625 byteENGINE on byteDEVKIT

 .../devicetree/bindings/arm/ti/k3.yaml        |   7 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/ti/Makefile               |   1 +
 .../arm64/boot/dts/ti/k3-am625-bytedevkit.dts | 351 ++++++++++++++++++
 .../boot/dts/ti/k3-am625-byteengine.dtsi      | 322 ++++++++++++++++
 5 files changed, 683 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi

-- 
2.47.3

