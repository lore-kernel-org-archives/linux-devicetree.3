Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739175;
	b=PbmA9v0k3EflWRVPobzfZFQlpqmkViIPkNtdzw07EhibQ4KBpXFfzMD0CPKSe6tf6xle
	 WhbHNGvSH0PW0Bl3wxSSUBSwbs3e9bSjyRm1WqfwSL2wBlfEjMLVk2ALLohXcJHANFM0S
	 RUMueSgBzacsXzYgqrHi/9a8eGOsfIbTtqASm++GCBoZmgi1oyQFn0I2N0mgnTOhLLQat
	 P5KfLiFY0G+It/Zp/JRhkI/1YjBqM4gPImyS3THVLNtUZ5cruFDhDPbdQO3GVP83AAF3h
	 oCd2m5uN/6I+XGeu4TOYoad+GyjrDq8lzHREQw8yR7J+jHqfLnXDqbzAePPwbGwH1RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pTTVB4M6hzf61wk2Gvrozww/jEIK0mE+dWXX0SKeY4I=;
	b=qoAHvtnrPwEgYdVs25C8QT2vGH8qMECP7VII5mrvLoj1A6/znd5azz6xz+Wj3Y3PGaxP
	 NYuBd99+vyV+9y5VRrwsot+RxYsJ9g0jwSNYbwXcV900ks1dXFcY0xi45A6Umk5aqPm69
	 ySo5Tv+0pT5hGVXGWtmlkLtw6VRJeOO+a+qbi1pi8rYpHr6V9Z3G5KpNgnV0+prWH8sG7
	 U0PbnjVf+wrftOpcxBg3pPDLvBh5mNgyfivyf+QsvN6M1tIKkAGKSTLSCoHNHhfxZ/k7A
	 nMg/Yy2wWF1dDaFLqBYCP6g9fX94i9tUMW/o+ERJos0XIQYY58pHfm1btf3DW0CoMBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=nAW9DdZS;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B908D606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 17:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B908D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=nAW9DdZS
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so25957655e9.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739173; x=1799343973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTTVB4M6hzf61wk2Gvrozww/jEIK0mE+dWXX0SKeY4I=;
        b=nAW9DdZSNjeTq6hWcpz15rBdpD/wOuCTwfxuyz4tv61nezimIG6Q9vKPLMPDBXDH46
         Sd2NBgtMDwZkfbNRnefDZo+uTrzPTqpT80+M2sGcDiUZKtbIGJL6V4YziX8K2GQ40ZB0
         nQQ/U3i5IVc38zFUiRCEsFLLMDjBGBpl0h9r9rJDFpTrjuKD1sJJCqPqWETniTFOo9ln
         Kh3mHlre9kQp6+CXc9rD6CD3ZlmD55tF+ryE3u+5sGEf+QX1fonzVT/6WQPOglAtFlyo
         bvtFmURfunaKr/Si0qhrGmKwlP8OUWEsQ2EerNoiD4ChKczx3pF/kZO0ui7zyBijFmq0
         VsOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739173; x=1799343973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTTVB4M6hzf61wk2Gvrozww/jEIK0mE+dWXX0SKeY4I=;
        b=s7NwMwpDzQVbJ6sKrLUy3QcWUA8Inot7vxlU2o/+jWOhRYDuzaP+cOk5Yz+/seRokh
         EExVSeM/ILUYYUWfD0TmgX3gOFiRjGyT8GJvHyHi1e4upQAgj0YWG5y0wLS6uvxnXtdd
         GqIhFukbY1SPAiBHY7hfuc8x3c3M79H6HGZ1XICrz5i0szACD9WyNL4MsSvpfOXhwZCK
         1KEcVOpRiPaIDSSvDqGdHmoR8vZqfHoHXekZtHkf3eKRs43QyGJ3AaFXu6ax0yVBv+qI
         Bs9zaaDlc27G01bEORbTj78ceGCla0Exmx0+yktW8JzUerMfWfHCxgZLUX45QHtnESyK
         qVWQ==
X-Forwarded-Encrypted: i=1; AL+hErGiU+o5y4WcgU3twBJ0gFaJa9eJka9aOrhWGTpjY2uYko4AU5HE7brPIuEtmQtPyx/QafbqyrGQB3cw@vger.kernel.org
X-Gm-Message-State: AB4q+uE2ZZ8iENqyx7YLWn/z/13X7WmfV63fHn5wzP8KxF1mupOLOFS1
	J1RQRFpxtjdztD8xuxGmyqwqgaFnwzlEhl8llMgvDk7uuF1/WASMgO0T7qGb/Dh7SNo=
X-Gm-Gg: AZFdTZd4cTzz07MDhX7KbqGHCpeaQ5VTh7AE+rpwMEU/wPiHe09D4WOZDRG3SOM3Z//
	/svKnaKxA8Kj2OYnWqTJdtAI5V8O3NsQxSDvi+8VgBSvGocKAl+gfLpQHWOd+mirtr2URrMQQaD
	9pAHu7RdJGRvDmJjpm20lfhoWAigHENPYGxeK6t+gpIXSkw5irK15+FSIGZigXeaU5HZTfymydF
	SpUlE34FuAWh6OmEorWM1/9VeOaWSTYsUr2LdzrNBBPDHd+11wWoynAfeQcsKEZhaWqP5PlV2T0
	AIkqpZXJBxAVTOSyv1c4pZLaTgGBiP/IHmWyctNJcJnqcJL6leTCi6CU62DvkskoGbHMZy+LX4y
	agOn/CYdItgVIxSWX2LMvmFQJWlYPadL3dYZ3ZsNi/uZprsNTs5Er09ql4Hid0KhHV+PWRj5qGH
	mqNrxJaTFjhP9Hp0Q7O/kwqG5in9LSfi8XMW28+s5To9xLj360KQLGH8ThypTB8mI+Nm7xc2FO9
	CpPf5sdTvsJrlQabMiiYRGu8LYT8H+YtNIh6f2SHvFbWI5L8duB6t8sXk9PHwyBpIoqgRy/vlcO
	eyODbG6G0gMVUacKIXvO+ixD9rkeQclu/gcqDf3aRsfb+9TpO2VEKDZQJumuNDcdUToBsydSWya
	GixarcqrZfp7tiZxPkK/zg8w0uoBAp9KShO8ERyn7HeXLWW9OdFkdV9lMgfDTlO5q7WJiqRMvoU
	1Ed3n7uHRmVLn7ZCZsXo/sAv90JI1chATzQhN/CDZMsIr7
X-Received: by 2002:a05:600c:638f:b0:4bd:cbc9:5205 with SMTP id 5b1f17b1804b1-4bdcf8bea62mr460423315e9.32.1798739173252;
        Thu, 31 Dec 2026 09:46:13 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:12 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 4/5] arm64: dts: microchip: lan969x: add SDMMC nodes
Date: Thu, 31 Dec 2026 18:45:09 +0100
Message-ID: <20261231174601.1011498-5-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174601.1011498-1-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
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
Changes in v3:
* Drop the SAM9X60 fallback from both SDMMC nodes.
* Write both SDMMC register sizes as 0x300 instead of 0x00000300.
* Add Reviewed-by tags from Aubin Constans and Claudiu Beznea.

Changes in v2:
* Use the fabric clock for the SDMMC bus interface clock.
* Configure SDMMC1 with an exact 50 MHz generated clock.
* Move the SDMMC1 node to preserve unit-address ordering.
* Explain the selected clock rates in the commit description.

 arch/arm64/boot/dts/microchip/lan9691.dtsi | 22 +++++++++++++++++++++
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

