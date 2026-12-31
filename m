Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750338;
	b=UJxTHfCF5/8haA3nA9t9TavFYb5DGnsA41+FMYGkCSRmeOIHwq9fcw1OA21FoK+lMHWV
	 uSU0uSp0LIYoV6ljk/zqmAYyeEkVwBb53dKubzjJ2zChfgFCyCnHlGxC777jCCyWusqm6
	 ch+rUN44ige0vBkxSZP5yLTANouFjMPJ4nIossX07kvlKf3JvhEUkckMhsXbKazP/jfuO
	 pylzm0Iw4zGhKit9MiXMeQaYvMOl0/T0ipIdxJGQmz1OVGFo4d6qdDHSAyyfajD2cniVP
	 robCYNHwbXvG3TmzHM3GmzXn9S2oTlEAaSMF4eWXpHXY6gZArsW0uT4aDwPMMBLE9ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZKGGYEzxD1yyv+C+u6THZ/sP6SvkWIinz86fdZ1Ygms=;
	b=23mGnLbRXSBS6qwf7NCUs8tOhmkEOAiWyJpTScE27G584OujM3Mc3Dpc28Bmu8VbTCgz
	 efK+S4aN2kbYlUm02fLKmODqPhUhYlBOF1hX/uYIO8cO5M7wuMGZgy4D12hdcBGAWVB45
	 uMQHU+rwD/Tn385HCrgxH01CmS0Izfg0uIcAnkLqf4jbNtnhIf8vqfUyPCaE1vNdw9ciO
	 Glq170FPncxMN+kxqgZ+vE/0wBJ1asBC7H6rk9B3GUgYMyItwpqdmQJuumloawGnKhwHM
	 EugLcNkKvQWXjkrRDDnW2RMmMgO3M8LHxXBsMLGV4w190UNqGB/rNf/Ztw2RQNJV7sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=Ictu7pam;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD1A606A685
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 20:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD1A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=Ictu7pam
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efce145bdbso4960031f8f.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750337; x=1799355137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZKGGYEzxD1yyv+C+u6THZ/sP6SvkWIinz86fdZ1Ygms=;
        b=Ictu7pamNi0E70YJWQfAOLC8u7CWhw49zaIO84DlbviyqbTcy0fb3mxNbFtx3xWaL6
         ckqo7iXa8QTtGw+v6lhBhtM/6vUy11CW9qRfYa94hhWVVnkzgp+8sTl0YQeB01dTgzjN
         9x3krkSWzqKNKZYnuo6HmrhiCXIvvj7K/6hE+f2QOa5MUypy3ul5LAFLVwMpmcs0PzJZ
         TjnBpwrseAjR99UU0COi3AC2YYBMmDF1lq3GyhmELW4Naa8JnQiOTs0aZgRjo7eygJ0U
         MPmkVYMiX8TiitQaR6my9wPF4O9ngSJJBCpHgtHZIfJtqyILDA/xWLnchU94/x+dXo+j
         6Gvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750337; x=1799355137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZKGGYEzxD1yyv+C+u6THZ/sP6SvkWIinz86fdZ1Ygms=;
        b=p/Nli1rCugNlH0scGHbEDQhIqtotL4ZbXAudrHUnj/Hct7ygQVBRcYl7yqn+B1ISrD
         eqWGTHVlW25unnSgEzHImrTyu5YdlS6DomzwMTB290LF312Fyl8FnbRb+HaYVcMzlwat
         GPj7ft0LNukJ6sZSrQ0VfbYZouO8wtAs1cnFLJD46dFXfy5xuQ06JNSmHrBDV6BQCeRT
         n2QXd26grgWEsYd1Bxq3LGccqlyHbuobsX4AfKQKU5PON9/2X9daYWrUEQdL6ojprB5H
         nk2l8y4UFPM/aZqR3C92HaZMC0nvNNz0o+xaDXS2yh+2vQvU3HeIZWt1EkzVn9Y0Ro29
         BZog==
X-Forwarded-Encrypted: i=1; AL+hErGh64l+d6hK7rl7uiKX8/LCPOgvVw6K7RM8bPGhFjGlnIBMLBy1n3fgVHSJlfPZP+W+MoRGLiJpUvkb@vger.kernel.org
X-Gm-Message-State: AB4q+uGJCZ/Hwykx7Lrwk+1NyXErl79V1c+hHRM3kNAlrk8zXXzgfX1S
	2yMWHR8YVZZPvx1QQQpJZt/wPZ3K/LmBbGvrLaSD9Qwixt6Q1daR1GQIGQb0TjFPktY=
X-Gm-Gg: AZFdTZcI0CtjJZm5/w93zFqgyxetN3STuSW5qxncLxEJFs/QHS96rkREDMfgHm0Q8Fd
	3ay6pZco/V/0QRP3D74JBIwTa9qwLVaTJNC3Xar8nZDzTfDkTNPX5o6OIaSX3PloVP1E8+1IkG1
	QMR5SEh9JPYsntyiezn2nI0R/CQIJxMZea3+HGerYHEZnjie2EeGKiDtysGjDQz47HO/eCpYR6A
	VXq4rx25/SWFGIeU5lvTQCB7XjRnmNZKO5JsnOkRfUcya1b7B3fLr4CJXsigRlxjbTB6XnsdltV
	UzQC6cwgCIFsMva5gAXTbgxa/X6vvp6j7udW/H8WKNjiFY/dEKOSq7iB5SJ2PV2MklS/TvycZIT
	RAqN9OqpsfvXy1vdtD66BZXI0v4s1+wzGQ6lRgMYAbCiyTVAg1wWl0UhVkLP7zrwWG3/5Shnapf
	vXU0exMdRCYhJ2YV3eFzU9x91Oow3DFy0OFO0d/ZLy/Tb1x03AdRAsRYuw/Wi6f+BJWNn/hzSsi
	xf7obm/Bb3m0TDFdEwppx8Hbj/BJivHnw8Ne0zYbV0xsP4YysizP614OCRkao88xruwEatp/WQK
	lOpEbudPs2oNDH2P9bJwAeGTj9DL45c/jVsI6lbtQj1oODfFuyuiAd6u74Dxfjn/ZNYPdOMkIYe
	FdZlv9SMG+hLuo26U5ngU3ohh3Pxi62OstTIMq0HSuMg7fBdsxc6b5SX+ZdNmjQu/y0aS97rH7Z
	vMU1e8baV//wUuAzyU+t43lakzQSc+yH0358PE+5w=
X-Received: by 2002:a05:6000:24c2:b0:4f1:5806:86b7 with SMTP id ffacd0b85a97d-4f15806874cmr35185275f8f.35.1798750336743;
        Thu, 31 Dec 2026 12:52:16 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:16 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
X-Google-Original-From: Robert Marko <robimarko@gmail.com>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	adrian.hunter@intel.com,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v4 3/4] arm64: dts: microchip: lan969x: add SDMMC nodes
Date: Thu, 31 Dec 2026 21:51:17 +0100
Message-ID: <20261231205203.1472700-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231205203.1472700-1-robimarko@gmail.com>
References: <20261231205203.1472700-1-robimarko@gmail.com>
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

From: Robert Marko <robert.marko@sartura.hr>

Add nodes for both SDMMC controllers. Connect their bus interface clock to
the fabric clock and their core clock to the corresponding generated clock.

Configure SDMMC0 with a 100 MHz generated clock for 50 MHz eMMC DDR
operation. Configure SDMMC1 with an exact 50 MHz generated clock so the
integer base clock encoded in the SDHCI capabilities remains accurate and
the identification clock does not exceed 400 kHz.

Keep both nodes ordered by unit address.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
Reviewed-by: Aubin Constans <aubin.constans@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
Changes in v4:
* No changes.

Changes in v3:
* Drop the SAM9X60 fallback from both SDMMC nodes.
* Write both SDMMC register sizes as 0x300 instead of 0x00000300.
* Add Reviewed-by tags from Aubin Constans and Claudiu Beznea.

Changes in v2:
* Use the fabric clock for the SDMMC bus interface clock.
* Configure SDMMC1 with an exact 50 MHz generated clock.
* Move the SDMMC1 node to preserve unit-address ordering.
* Explain the selected clock rates in the commit description.

 arch/arm64/boot/dts/microchip/lan9691.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/microchip/lan9691.dtsi b/arch/arm64/boot/dts/microchip/lan9691.dtsi
index f28db9c6b380a..1e6daa415c136 100644
--- a/arch/arm64/boot/dts/microchip/lan9691.dtsi
+++ b/arch/arm64/boot/dts/microchip/lan9691.dtsi
@@ -414,6 +414,17 @@ qspi0: spi@e0804000 {
 			status = "disabled";
 		};
 
+		sdmmc0: mmc@e0830000 {
+			compatible = "microchip,lan9691-sdhci";
+			reg = <0xe0830000 0x300>;
+			interrupts = <GIC_SPI 64 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&fabric_clk>, <&clks GCK_ID_SDMMC0>;
+			clock-names = "hclock", "multclk";
+			assigned-clocks = <&clks GCK_ID_SDMMC0>;
+			assigned-clock-rates = <100000000>;
+			status = "disabled";
+		};
+
 		qspi2: spi@e0834000 {
 			compatible = "microchip,lan9691-qspi";
 			reg = <0xe0834000 0x00000100>,
@@ -429,6 +440,17 @@ qspi2: spi@e0834000 {
 			status = "disabled";
 		};
 
+		sdmmc1: mmc@e0838000 {
+			compatible = "microchip,lan9691-sdhci";
+			reg = <0xe0838000 0x300>;
+			interrupts = <GIC_SPI 50 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&fabric_clk>, <&clks GCK_ID_SDMMC1>;
+			clock-names = "hclock", "multclk";
+			assigned-clocks = <&clks GCK_ID_SDMMC1>;
+			assigned-clock-rates = <50000000>;
+			status = "disabled";
+		};
+
 		reset: reset-controller@e201000c {
 			compatible = "microchip,lan9691-switch-reset",
 				     "microchip,lan966x-switch-reset";
-- 
2.98.0

