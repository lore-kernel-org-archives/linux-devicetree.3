Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019538;
	b=00Hd0PInRXBQ6i92U4tGGFqbOblvL4tPAGqsAvYrCFLubO4OKa2fgtIg6/eHfe7cwLOk
	 zWr10QwVV7Yz0SNCYF93htShq7R8PHR9lqdmymXWrichwK7LLXlSr1pgs4vIHAOPxOdNx
	 AdqmK1m9GCtSPYh9qVWUs15Fm4ebt3iDxbVeEtaBlg1g4ZowHPmmJgM93mqrQ/rVMDMy8
	 Er1ywCHnP7A5NjkbBiIBfPwGTr2rrTeUIngZxi1/Y3AiGwFzeA7ypDO8XeLeVJe/TruG+
	 2hqWkk415D5NMi5yM5pujViaaKwEXDr09wLK2nuODEjkq5hvc/muVYOILFDVIAo14Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O0v5ArXMW7bfT+IGbXaP5YzOTg1bdOp6RGk68PTjTQY=;
	b=MB6rPuVPqILblwWo0PKCXOokI+AL9gUi6oyIHNcNp3WES5K1/ZFiugt33D38wG0NmCLs
	 l0DD/FfaWoVUWX6lUoT0pfm0YZXxwbKq87WCrmVPZcA1RgicmDDbt1GTQZAOdVq/g/QYE
	 pUFqrqZBCoZJ3nQKyiuasTI4tzAWMWaGboDybg3QNnicgKVpzNKqseXUDOsiUFhmzYoYt
	 hi/UlC8QE+wA16V0R2k0HstiLW5SVYn1F9FvxnMKtSQ09s/dsEpou+yNkEE65zAwvDm7b
	 IqdwlWO21v6Ev1oLGD6X+9RZGk/9HXVq1VnM2FXkxkVJVKDhWE48lxTa8J+rzHiwjsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvcx+8fj;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10E8606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C10E8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvcx+8fj
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so3189594c88.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 22:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019537; x=1796624337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O0v5ArXMW7bfT+IGbXaP5YzOTg1bdOp6RGk68PTjTQY=;
        b=kvcx+8fj0HJCkfDF50rbUyHfosqckTLAr6pID5VSK10y3BSb1Ox+hVXRTb9Z/homea
         JpzB42YR7SFPqFs4H3Ohghqqtz3kLEkxHN5IRECXeiDPBgNT1D0CdpzNrz8rgDrcjYmX
         6R+euQnG4Djt1hD64lhajhe6w2mkc0t8ccQ3/QTkOf0ALDhicCMcJ2lscNoIv4RIFanM
         WaHpQmK3mHNRCJ7P7b45oXsfpV/6VzeBxqRMF3F5ttjvzk+sGbdHN3ZOpCwkiMNybvLC
         K6+Wj5OgHmVhic+CaD2TNvgCoJLm5+epr/VbhyEGVJpxa5g8Vk/UiQpP08KYMt/RzuT6
         ifTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019537; x=1796624337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O0v5ArXMW7bfT+IGbXaP5YzOTg1bdOp6RGk68PTjTQY=;
        b=F1K/72WlMM4KpbKbmaawH9WEFTVU9eUETeV/ovs9gCEytHFNYgvUWEUKj1BEvAwnuS
         mkcpCn4PbE0HmZTdUniJmO6g6fQ9zYd3ds0NZ3AeTtlPvY4lz2wZ4uxPOT5tZ538uNAQ
         pkzcE/5wwnK/fmMtmXS2ygw0j0sOKob0jGe58rXlsfFD/cjUD8bvHG9B7CzEs+tQppmE
         uEcTnVCES4RwnczeFmAuiQpzNbQ2i4Djx8lOmcycYufKGx9ur0bzQkoxPFzQJX2epKKi
         mE/cDRIL/BQRgmNUqZqNSQSsNJI6IXxLOOs8G7ChXFo8t6lprcOnRo3+bRpJ3wta0Cn9
         S2YQ==
X-Forwarded-Encrypted: i=1; AL+hErFz+1D3dht4Rt06yDfYKo+bnI7HtUTx/3XE8QQ9hmQ8If0EVbNlLtkqdEDuFJ4HTtJW4lBmbCSzJygR@vger.kernel.org
X-Gm-Message-State: APuU4Z/Shl1XO65Pu6LMYqTm84htcF+7sv4FTKW/pZ0xOauPgtevFIPt
	7ZWZmGhYBU54PpTKaL1pHqNA3BwEVwzuG+D9FHzaY+khEr4GVO17HA26
X-Gm-Gg: AZFdTZebCfuwd/M4WEN1ViwYHME4xf0LAj3MnYORRGwKX/KCONOM0CCTTmEYLDmLGuB
	fJsHjsLnXlx8gFkEhFzKvypYKGAmGR6+m/cKF2r/3++3Cd/iWuaKu5SlPVqYj3P974pIu3C7WS/
	0K5dtlw8gH8kuBpw8r28iduLBLlO0bRyMXdKN7DmmfDXb2WUpHiLKth6OZV38LwIIei2KXy46xc
	vivmxUfwcpcqvEkfeR8GfAlLDmK9ffPBwad4lB6g9RW+YkGvJLGuKCt4WQhvbaH8GgrsLpMBoqu
	6neGeWlT1K6mJ5vkFRkn/+/x7NK7rOriMP79jGQTUTNa2VQm5M8jUbueWye5OxapzcZkS9mZiBB
	OAPplAHj1wbxLDWA/npIlEc9IeTt+bToNC+7Zq/uO4qXiX+jaaqS7OOirDf54r2Kgl43kjNFSEF
	yOIQSFXhJQPLBspt8YrtIWEIALjIrc8r8uYGpBpxhsayrlG9k36Ro58EZBvMU8xbcGKB3tH6mcJ
	Gm3h9HvcR+p295NtRtY6GX8HSa5lduiV1KvoYfCYTwXVh3uFEsgfCq6PJIXCBiOjw1mtMhcil5G
	Y+vsBGbMXRm6Cqe16LiRmzehtwUeTIKRCo/YXPCMCKIl
X-Received: by 2002:a05:701b:2817:b0:1b3:aceb:b8dd with SMTP id a92af1059eb24-1b556911012mr30368511c88.38.1796019536648;
        Sun, 29 Nov 2026 22:18:56 -0800 (PST)
Received: from localhost.localdomain ([183.82.31.95])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm122120784c88.9.2026.11.29.22.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:18:56 -0800 (PST)
From: dineshkumarv85@gmail.com
To: Frank.Li@nxp.com,
	robh@kernel.org,
	krzk@kernel.org,
	conor.dooley@microchip.com,
	s.hauer@pengutronix.de
Cc: daniel.baluta@nxp.com,
	imx@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Dinesh kumar v <dineshkumarv85@gmail.com>
Subject: [PATCH v6 0/3] arm64: dts: imx95: Add ADLINK LEC-iMX95 board support
Date: Mon, 30 Nov 2026 11:48:17 +0530
Message-Id: <20261130061820.66437-1-dineshkumarv85@gmail.com>
X-Mailer: git-send-email 2.25.1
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

From: Dinesh kumar v <dineshkumarv85@gmail.com>

This series adds Device Tree support for the ADLINK LEC-iMX95
SMARC 2.1 computer-on-module and the I-Pi SMARC Plus carrier
board, based on the NXP i.MX95 application processor.

The series includes:
 - Add ADLINK Technology vendor prefix.
 - Document the ADLINK LEC-iMX95 module and I-Pi SMARC Plus
   carrier board compatible strings.
 - Add Device Tree support for the LEC-iMX95 module and
   I-Pi SMARC Plus carrier board.

Changes in v6:
 - Clarify the hardware relationship between the LEC-iMX95
   SMARC module and the I-Pi SMARC Plus carrier board.
 - Clarify compatible string descriptions in the binding.
 - Update the binding commit message to explain the module
   and carrier board combination.
 - Update the DTS commit message to describe the module and
   carrier board split.
 - Add Acked-by from Krzysztof Kozlowski to the vendor-prefix patch.

Link: https://lore.kernel.org/r/20261126160102.52163-1-dinesh.v@adlinktech.com

Dinesh kumar v (3):
  dt-bindings: vendor-prefixes: Add ADLINK
  dt-bindings: arm: fsl: Add ADLINK LEC-iMX95
  arm64: dts: imx95: Add ADLINK LEC-iMX95 board support

 .../devicetree/bindings/arm/fsl.yaml          |   6 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/freescale/Makefile        |   1 +
 .../dts/freescale/imx95-lec-ipi-smarc.dts     | 118 ++++
 arch/arm64/boot/dts/freescale/imx95-lec.dtsi  | 609 ++++++++++++++++++
 5 files changed, 736 insertions(+)
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-lec.dtsi

-- 
2.25.1

