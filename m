Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938939;
	b=l0ZDPhBgkeuof6wigEimQDTQz5HeV92nI4pMH/nFHD4pBn66Xw7uDSIsOCFx8t1ruh7g
	 1+zZhRqHOtyuVPzJdO8ByPa9mln5ieYZZMYytPOGnwoM9USVZ8lAgFpYnLHhGtw+M7+hR
	 XIGbx1bKwJIJtNGdQZ0vsATf1wBA8JPNeIUQsl4p3LHq7DgVZzXCoLYXNAf4bkav1rKbl
	 531HEvoDEJkHx7AwkENLm/VqOQrx8MufwjCESc8ZDFmcwb4DU1x1A+FCX1x0m4jgDY/VV
	 6flyHNNg9wz3SpWg/MYO7PichbZQhRVXAemoQ2nxlVHoyobvfy3hPNl+/7fjH1oxI3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=SnjvgriRXtPhokfecSTUdhjWaX0IsU7dScJSg4Fy/WU=;
	b=IUFdB7AuqxIHmLPLfwaaYAuzt8/jj+dGkalfEj4j401emun8DEmv/1/elJm/YlBDNgrM
	 oh+63DgSad5vbMdLoOHZ2d6t6hzScDcAsnzzgj/JbZCftEAUb5iH+KPPBFLiWHMjdLU9H
	 XpzTMkxfBiEnVeGk/afpujnG/GdzexF4+bsjhrGwvNOMRdMJlMXAIHYyMCSgMlXIgyv1I
	 uZd5PjSswFWkX3d8r7YvevYAN/8mECBeSyJhLVlqK56wQstyQ67ulSDWPoDDY/Rpj3RTM
	 v0p1E1h8ouXlwsBdp5lViwkIkPvDauSDeCndYG/MXcpiC9OoVdQ4JxgAvARR0yIchKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0M5uWEk8;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2E060A2622
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2E060A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0M5uWEk8
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so447270f8f.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 03:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938938; x=1798543738; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SnjvgriRXtPhokfecSTUdhjWaX0IsU7dScJSg4Fy/WU=;
        b=0M5uWEk8kAJJ8ztMxgmFJxysh2MqhfjzDLGmlgjp0IAUfrPbyQq/YcgVTKlF3lYDxP
         TYdmzBRnkY2VQn+7dTpyVlt/7KHTcBIgbQnx7wzOsbUMhrLSZMddgQBMzUsX9+EfeEaq
         4vWrcBfa+DaFAh+3a8AaI5VwH5UP/dPDnkf43+jyt8ClKuPUWXuqls1EjYoqHKIv9jt3
         zmjsNJrolshAO60orMPLAvaSAbVUNoxovxL8T5MoOH+xeTi5WyZkQsD5Az67WBKrSax2
         n2VbaHLI+xDnlyLYVHnsiBTTOaFqYCQmnnapfmLIym8/bmnJUh5dmKLDvmU+ddLIInus
         HdlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938938; x=1798543738;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SnjvgriRXtPhokfecSTUdhjWaX0IsU7dScJSg4Fy/WU=;
        b=L+lMX7xQzQL2VwmrraQzwE+ayaHspVzPoZaLzeNv0/O/dEB7bzswx9MGiAhtVGm4lm
         iCIFzQKONN+ro14VGnmTb8hahlbLQiOppTyI4gvJ/t4pjk6f0PY8r5oiD5GeP0xP9dLR
         pbEFzRTNPEzIc5eMZCcQFAQCRBfNe1le5a1zDsMe5R/FPMFwZDn3Zj4KxBnAdSxsXWTw
         hU4Ji3KobEjVvEah+9PkqZprW8T4RRZjTvWbp1aapgT7YrhKNX7LAX0+54HX1L/8ZO3b
         hyzHeIbqB4CjB66VTs9N/FOZ8e38k8NV5nPr8mZoh23V4S7iKFbnprG88Iaqw4ean+zR
         +mvA==
X-Forwarded-Encrypted: i=1; AL+hErF4zVqJduRa9HDtMRAd25sSdlcIHmsQBXAneIgG2u0EKfE+6i9kYZtjE7Sl3hKPFqFsth7yt/6RPLg0@vger.kernel.org
X-Gm-Message-State: AB4q+uEZXNDh84PzpJqyLAkKeHbRO1xPtPe9ZZKzxDdVZ5uID0Uq63ZU
	1/D1oYg4Lt7Pf4c973HaEnQ26mYjsU6tvnZBH4g8bpaWqydmpmgi4Wvb
X-Gm-Gg: AZFdTZfvCfSRLyo0VlbA2bBNUkr80JmiKLfgdiKuAAeOdYOD40uoowJ2Gwxnv5G4EXt
	qJNGgUiJp9+9pqAdNXxHj64wQmHYjMT5q+DtalaNEMjEqyygSjvPRbEEO2AR61th/1FSYRLOd0w
	ICS/Ky9vD/d4NDCy1mmrwmTaBrMQ5hi7TJhnrucsWIkct4xMcx/Q0cY9RCAyjXBTDDeue9bEWT4
	UM1OwwSDvEoC6JT24AjWFKp9ojuNKAKS5yLFJ7YgqnAd9lGBviejZWTPYTcsGbW4fJKSk8CZohc
	6hJPhcIN6flNZSgBQ6BtAOWbxqS0zirymSzCs5Y143wD2HYLMMYXxSCkhQjBMQN+elXV4H0Bb35
	DSHOhRa/HwO7gn9F6QahQqm6bSkFptEktor53bYejukeNuhz0MdDFcK5Pk7/si8ze1qeXTyKAaR
	TDu7nE6yom4/ZdNFuoVXFnYCJEHL9cyQ+yxn6A56Pr/9eotQNszWksmsbgrzL4XQZUaGJBw3ZMw
	vlq51QYJZYBy0ML8H5c9SXXygUcn/K8SuBzVZWaiA1HsA/0xs+m5e91JTw/xfE0BUja7vGrdffZ
	uaPOcZRFCdWr5Ul54lrk9IgtQYUQAoQGpoxxXjVG9TJ0uUM87e8vK9umEIQU9I1E+aHPfJYPGN1
	gzn8j0pNOxko0bPH6CrD4S0/JBXMYAhY7tA==
X-Received: by 2002:a05:6000:4702:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4eff7a218d2mr5400003f8f.9.1797938937921;
        Tue, 22 Dec 2026 03:28:57 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 22 Dec 2026 11:28:56 +0000
Subject: [PATCH 6/6] arm64: dts: renesas: rzg3l-smarc-som: Enable XSPI
 flash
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
Message-Id: <20261222-xspi_rzg3l-v1-6-0dce0df2eb7d@bp.renesas.com>
References: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
In-Reply-To: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=2134;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=LF8+uH9mhT/96OuhG9zgQfa32V+Q57/ajtGSDgJje/0=;
 b=MCaCp6CIIeWIIse+lY/YJkA+ZePi8tkZmbQysdicQcFY0Qok9T5kblxUln3gCFBOA2jhTVJan
 DN67oe9CMYIDzKKT1RK/zH25gaPL0HZF5DVhRiNv+4XNJ4jvp6UZpl2
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the XSPI pin control group and enable the XSPI controller on the
RZ/G3L SMARC SoM. A SPI NOR flash is connected to the controller and
is described with partitions for the bootloader (bl2), the FIP and
user data.

The XSPI I/O pins operate at 1.8V, so set power-source to 1800 in the
pin group.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi | 50 ++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi b/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
index c315571cc60c..a88eaa06c6c1 100644
--- a/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
@@ -428,6 +428,17 @@ sd2-pwen {
 			pinmux = <RZG3L_PORT_PINMUX(K, 2, 1)>; /* SD2_PWEN */
 		};
 	};
+
+	xspi_pins: xspi0 {
+		pinmux = <RZG3L_PORT_PINMUX(L, 0, 0)>, /* XSPI_CKP */
+			 <RZG3L_PORT_PINMUX(L, 1, 0)>, /* XSPI_CS0# */
+			 <RZG3L_PORT_PINMUX(M, 0, 0)>, /* XSPI_IO0 */
+			 <RZG3L_PORT_PINMUX(M, 1, 0)>, /* XSPI_IO1 */
+			 <RZG3L_PORT_PINMUX(M, 2, 0)>, /* XSPI_IO2 */
+			 <RZG3L_PORT_PINMUX(M, 3, 0)>; /* XSPI_IO3 */
+		output-enable;
+		power-source = <1800>;
+	};
 };
 
 #if (SW_SD0_DEV_SEL)
@@ -482,3 +493,42 @@ &wdt0 {
 	timeout-sec = <60>;
 	status = "okay";
 };
+
+&xspi {
+	pinctrl-0 = <&xspi_pins>;
+	pinctrl-names = "default";
+
+	assigned-clocks = <&cpg CPG_CORE R9A08G046_CLK_SPI1>;
+	assigned-clock-rates = <100000000>;
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		vcc-supply = <&reg_1p8v>;
+		m25p,fast-read;
+		spi-tx-bus-width = <4>;
+		spi-rx-bus-width = <4>;
+
+		partitions {
+			compatible = "fixed-partitions";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			partition@0 {
+				label = "bl2";
+				reg = <0x00000000 0x00060000>;
+			};
+
+			partition@60000 {
+				label = "fip";
+				reg = <0x00060000 0x007a0000>;
+			};
+
+			partition@800000 {
+				label = "user";
+				reg = <0x00800000 0x00800000>;
+			};
+		};
+	};
+};

-- 
2.43.0

