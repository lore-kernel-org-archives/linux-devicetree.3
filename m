Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981944;
	b=nJ5mLMl2Cti58umLt/oWzonBHrAUqmQ/3zKKeZUKNYXomyUaTlj60rEo00m28VMnbtFa
	 eL4VeyiRiWCvrQjn8RlUMVGQx3dNT8SbNy+Q2l7cyqN/y7Rd1gqUqE2hw7+apb4+L9EPy
	 kmXA9eyAhF/MV8W0rN7TJv3rPxoY+jlSAffdGOL/IWx0LWG1PrSW3pyHsEe/5O98CBNHK
	 39R0mO76ui65NktTVSpLLvqsY2YUA+n7i/cIyZEaEuj7agUinsv9xjOLcV/hNfCkqLXJI
	 Rf8ntzNoeGeBz59+9hiq5cvgWx+kEOkCxMvLd23bsRvErztjp44xaXJQgzTIu3rfhTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981944;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=BgBJ6CUVuDyOS0dzt4aPssnaMG79dBUTTr29b/K++3g=;
	b=VvfuJAmiuJ/gnMuXRg2u9RHaRNOqUzvFQxUHgxRrcBj0hFzf0JI6Bt1V+9Se1qiOWP+f
	 rJTTAsBIk0jeR5ELiyi0Z2D7nQujfErqGdDHgtzeFamHe6WqUVzU1FbbOAkzXa6gsca1v
	 XXPkWG1Px+YzrNlIunzQm4SCdKTlHgRbshlkypAyf+52vWbwp4iTyHv/Ej9ov/OYuv7N/
	 QtgIQ0kYqmoLAD2ddoI7/W0XpBuzB/LwabYg89/0TGTiCkZM0jMgsZXKBsRi+ikaudR90
	 lMWQOntGrCjaGCHyjr2nTcfrqjEjSTk45RQUimA0KymjYF/eEaRnapZmQZvU5Yk+hlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=iYAfqc2M;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA3C606A682
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA3C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=iYAfqc2M
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B91674E4196A;
	Fri, 11 Dec 2026 09:39:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8EDDA60223;
	Fri, 11 Dec 2026 09:39:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 76FC511ED0761;
	Fri, 11 Dec 2026 10:38:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796981941; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=BgBJ6CUVuDyOS0dzt4aPssnaMG79dBUTTr29b/K++3g=;
	b=iYAfqc2MJ1uYUBVMmh1ZyFuX825sSL35FcEi81ZdhkbhToeFQGKx3y5siJ4A01MzpHDP3k
	e0QYG5bKDwx8d2GB1TunFTraKu/vx1x0MnPzp86iqjkIZQLrMO+2qqq+Bxreynev6X8wR8
	q1lgww/5KpuKfWH71cJbAKpjjeMDIuw9aUeq+sua0a+V2tXbGtzS+4BFrTQr6H3qKSCW9V
	P1QEw2RskHtTWSwOeZEoGSbvTNPGtuthWyniv0ZNL7kkYylnEohv4yjVLSDFqJVybCWZLY
	rNwVi2t9gVirzGHA3hl9X2ua/a3TCdvohmGyboLfuUFog1ewtEwIY8t+4hWf0Q==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Fri, 11 Dec 2026 10:38:40 +0100
Subject: [PATCH v10 3/3] ARM: dts: renesas: r9a06g032: add EDAC node
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-paul-v7-3-rc1-edac-v10-3-675d2252772a@bootlin.com>
References: <20261211-paul-v7-3-rc1-edac-v10-0-675d2252772a@bootlin.com>
In-Reply-To: <20261211-paul-v7-3-rc1-edac-v10-0-675d2252772a@bootlin.com>
To: Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-edac@vger.kernel.org, devicetree@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Herve Codina <herve.codina@bootlin.com>, 
 "Paul Louvel (Schneider Electric)" <paul.louvel@bootlin.com>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796981931; l=1024;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=9SVHV+o8ynYqyNOtWMCOYJym55VEgN4GsfowviWy0uU=;
 b=kiDy+aaBcm+otFieI8dAaLdB5KzBwuKzhnlYI7/EjAY+KoxtNqsYqWtgqDznwzpNsLvJSQCk1
 9uuZ+8NR/NpBa0TmXYFCpxKz3KsTkNPXu5HkSWbIHOmU5rPi7SZIo3f
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

Add EDAC node to the SoC base device tree file.

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>
---
 arch/arm/boot/dts/renesas/r9a06g032.dtsi | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm/boot/dts/renesas/r9a06g032.dtsi b/arch/arm/boot/dts/renesas/r9a06g032.dtsi
index 5455dccfbdd0..225549f068dd 100644
--- a/arch/arm/boot/dts/renesas/r9a06g032.dtsi
+++ b/arch/arm/boot/dts/renesas/r9a06g032.dtsi
@@ -163,6 +163,14 @@ dmamux: dma-router@a0 {
 			};
 		};
 
+		memory-controller@4000d000 {
+			compatible = "renesas,r9a06g032-ddr-edac", "cdns,ddr-edac";
+			reg = <0x4000d000 0x1000>;
+			interrupts = <GIC_SPI 76 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&sysctrl R9A06G032_CLK_DDRC>, <&sysctrl R9A06G032_HCLK_DDRC>;
+			clock-names = "ddrc", "pclk";
+		};
+
 		udc: usb@4001e000 {
 			compatible = "renesas,r9a06g032-usbf", "renesas,rzn1-usbf";
 			reg = <0x4001e000 0x2000>;

-- 
2.56.1

