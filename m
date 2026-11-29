Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950177;
	b=vSN9eaepkFpZjsQWA6lcxevtc0Sv6vWT2zMxVVSs4KJp4Spp4WnkgJyJWHQ+K44AxbEG
	 36rOv5xQ351O4gQgYBuBebU6X9uj/lK3XUQjVJxrw/IcYMKFSUnnE6ACLq1awuH2VuUai
	 brDcaFgoyfK+vZcK577+cUU4qed7ymtzgn0bMjYTq4V9I2Rd7lsxhWeIr86brMU1K23k7
	 xLPSK9g+UF3zuV4lyuNWTSUmVDSe+/mHNcUZA80ztXEfkHDQugEj0Xdf75H/HJ7AkThzF
	 hXeHaR0F4NucBz7X3cmUQl5/qZM9xTFV+zGlByzqS/g19wAwKCFDEtuuu/sLa62nu9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=5WpOsHHA3+H8snRjPBOmXkfs5BPBVMUmqan6cyjbY40=;
	b=ktaf+Nme2pD9Z8ma9Uwgy+8TdYOsymSEQFHjtZtGdahuUVTV+E2Qp0LCiq8nuoY1QZS9
	 qSYPFcILZXv6766+IHz1BKDIzLfoPtOg1Ygfzp9qhMiydLCkecE/UJ+XTlDcHMjoAiCfS
	 NER+iQrtxIwSKx/p6vItY3iZer2aix3+pVi+r24fV6s2onjCgNMMbJm2PySxudl/60UBH
	 7StP7q3pxYhH5es8joFyLrSetEQMLYHrBsdE93ywia/RoRaQcpMI4Hif4bdLZCVgqqqTT
	 TfkHJJIkjv1zszoe51+SGpSvj/wCJbdioFctP6/gO3tbZTTL3iN2K+1oS5vyCkLqPFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Suni6PmA;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAB3606A33E
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 11:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAB3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Suni6PmA
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491846221ffso8354770f8f.3
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950175; x=1796554975; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5WpOsHHA3+H8snRjPBOmXkfs5BPBVMUmqan6cyjbY40=;
        b=Suni6PmA/R35tvcuHxcrwNepfH2lKslR6wtRZYh88mVguEn4Sd8q8zvYsKvRUEBDCI
         P5ojjAep0sk+U4czO8uyvvpB1FMyZ173bh2hd1AFhubhMytPv5w+JIk7C0QaLpaDsjvP
         UiPKw5iVaGFqQCt18gAzJh4QhOxgN2X+FpHNKCWPE1oG8KhirSK7Z7zXxmjLaeB4VVCr
         3IyHAGURx64EOqwbRAtHdu2AyVv4PZ78ybwm7Szcp59SewyvLamX1cV77LEBu9LpmNBR
         ii/kWvHPF+xK7riQnv4OFJEO3K0dEVaHASfLInfCQVsW/+DalrYbcaN0VaWxsPa6V0vr
         X5Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950175; x=1796554975;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WpOsHHA3+H8snRjPBOmXkfs5BPBVMUmqan6cyjbY40=;
        b=Lk6+aOcljxcU9SmhksB6wFGcMvHuiV9wlhRQ+nwofq0tUeRcCwLD2sloOyH+LktCDv
         CTMNaTOinuf/tru3uNmC+ZAuj7de8nCKiW75Ije3PzNRYqOLLgcaR+eiY4rmhTsznsMh
         LGFkIO8h6chPYR4JkfteU/CDMCEFmVhAQlEdfIe/KjsHJSoc9KGgV0eXqO/CS4D0ciHM
         Zk4F8Stvu/asxYq78uTLiu9et2DoF5StqwnoVrdS1obkMa6jspTz5NLIBOYs1QAFn1eo
         0zPdscd11Wij+RIwu272hIhE1qxWB47YxDltcz5kphOiG+kyYbA1whmr17yBvyZTa7ZR
         nvnQ==
X-Forwarded-Encrypted: i=1; AL+hErHYlbieWpiSZdEK8uWHPaIMAx9cujYv9r8aF5o8WuIEbzOQxDuuc9K7iMv5cIBFNGHWG6eCeA8WFjzh@vger.kernel.org
X-Gm-Message-State: APuU4Z9cG/0KtoZuQO7S1BlT6baG0H69LFcspZDUHKuM3UzvYqqGnl6X
	Qsi5zEMySegsDO+Hs4rfF5vYS2K06SpKWoEFXLmL2R7EJ+jBrh2WJ7CG
X-Gm-Gg: AZFdTZfxFtOPR+5DWtUf1rnG6dTHqzgjyzF84seaztW/lKF0T2Oc2q9m8D2NJPQRQBc
	wfux69/hcIvxAYPc2czoGujZhJQusekuXAkluccW4mTnFWVMmKh/+Do53C8lg6E0TK5wCZQqjcw
	F+XeDOOLCOijKzwQ+2NvZ1A4oz+5rmF+5bxxaGXfBdK/6pN13jurgP1V6+jZ56bCZZ0y4LOa2X5
	M9+GT4p/NXC5Vuticn8DWFEBtTpr7AP0riaoN3kz4Vk7REVBxWXBxouWp9QLFPANua2IoWPoZQi
	SRaNk8WGm0dY0srnucuCYVqhEy3i/l+ODgmrrjRMVnUfTlTIRUc94WaOx4ryaxEyIfb4sNaAghP
	1WUSHHfgDJgY3cQcN3uvFLTVYWLCWx04Cw94d1KtDiR6+BEMsNVWV/oe5jmTUQ28qrFyj2PR5ck
	F4b/fCNt/kkAFuSVtP/X10fdVQ7JoK05zKKAhJ3HwW4s406reGrv2gbWnVeQSHkdi0uw0wz2QT8
	dCTwlaaWMWEKvmTHvIqoXKf/NAsNGHMkmbw0/XWY1N4DI19du0wbmYcd5+jt8uEVCCOA/SzlGJL
	r6w8nCEKMmuY3n1f4RxN5TmzHuzoDEXUpnI1B9TaaYqwgUIKOkTB4zZ5/QGQhhmnDA==
X-Received: by 2002:a05:6000:29d6:b0:493:28c4:331e with SMTP id ffacd0b85a97d-4abb31ae161mr37619661f8f.28.1795950175272;
        Sun, 29 Nov 2026 03:02:55 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:47c2:6136:55cf:a49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm55888433f8f.56.2026.11.29.03.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:02:55 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 29 Nov 2026 11:02:52 +0000
Subject: [PATCH v10 2/4] arm64: dts: renesas: r9a08g046: Add USB2.0
 host/phy device nodes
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
Message-Id: <20261129-usb_rzg3l-v10-2-35311c80e9b2@bp.renesas.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
In-Reply-To: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795950172; l=4224;
 i=biju.das.jz@bp.renesas.com; s=20261020; h=from:subject:message-id;
 bh=y4cYl2x0qgn8sc+kjyEEQkb2K47gOecT/S06aKn6aVM=;
 b=15/gU//tMP5rG9Ct3j0JTSGrQL/l70NSmYzEmgl1l2MncTq5y/c84cOmzFVbyZszbrq9cWJiI
 VYi/tVl3li7Djd8W6pKpLCKurk0etB9tm0daE3d/CF0xZTUxaFEibgy
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=yzD2T1OLS3lEYflbk64xhLlxhk75lZ+NoOtkTOqrlVw=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add USB2.0 device nodes to the RZ/G3L (r9a08g046) SoC DTSI, covering
the USB PHY controller, OHCI/EHCI host controllers, and USB2 PHYs for
both ports.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v9->v10:
 * No change.
v8->v9:
 * No change.
v7->v8:
 * Replaced place holders.
v6->v7:
 * Updated commit header
v5->v6:
 * No change
v4->v5:
 * Dropped renesas,sysc-pwrrdy property.
v3->v4:
 * No change
v2->v3:
 * No change
v1->v2:
 * Updated commit description.
 * Added regulators group node and its children.
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 92 ++++++++++++++++++++++++++++--
 1 file changed, 88 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index 953f9d0b0637..e78243a23e2a 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -1413,24 +1413,108 @@ queue3 {
 			};
 		};
 
+		phyrst: usbphy-ctrl@11e00000 {
+			compatible = "renesas,r9a08g046-usbphy-ctrl";
+			reg = <0 0x11e00000 0 0x10000>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>;
+			resets = <&cpg R9A08G046_USB_PRESETN>;
+			power-domains = <&cpg>;
+			#reset-cells = <1>;
+			status = "disabled";
+
+			regulators {
+				usb0_vbus_otg: vbus0 {
+					regulator-name = "usb0_vbus";
+				};
+
+				usb1_vbus_otg: vbus1 {
+					regulator-name = "usb1_vbus";
+				};
+			};
+		};
+
 		ohci0: usb@11e10000 {
+			compatible = "generic-ohci";
 			reg = <0 0x11e10000 0 0x100>;
-			/* placeholder */
+			interrupts = <GIC_SPI 113 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2H0_HCLK>;
+			resets = <&phyrst 0>,
+				 <&cpg R9A08G046_USB_U2H0_HRESETN>;
+			phys = <&usb2_phy0 1>;
+			phy-names = "usb";
+			power-domains = <&cpg>;
+			status = "disabled";
 		};
 
 		ohci1: usb@11e90000 {
+			compatible = "generic-ohci";
 			reg = <0 0x11e90000 0 0x100>;
-			/* placeholder */
+			interrupts = <GIC_SPI 118 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2H1_HCLK>;
+			resets = <&phyrst 1>,
+				 <&cpg R9A08G046_USB_U2H1_HRESETN>;
+			phys = <&usb2_phy1 1>;
+			phy-names = "usb";
+			power-domains = <&cpg>;
+			status = "disabled";
 		};
 
 		ehci0: usb@11e10100 {
+			compatible = "generic-ehci";
 			reg = <0 0x11e10100 0 0x100>;
-			/* placeholder */
+			interrupts = <GIC_SPI 114 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2H0_HCLK>;
+			resets = <&phyrst 0>,
+				 <&cpg R9A08G046_USB_U2H0_HRESETN>;
+			phys = <&usb2_phy0 2>;
+			phy-names = "usb";
+			companion = <&ohci0>;
+			power-domains = <&cpg>;
+			status = "disabled";
 		};
 
 		ehci1: usb@11e90100 {
+			compatible = "generic-ehci";
 			reg = <0 0x11e90100 0 0x100>;
-			/* placeholder */
+			interrupts = <GIC_SPI 119 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2H1_HCLK>;
+			resets = <&phyrst 1>,
+				 <&cpg R9A08G046_USB_U2H1_HRESETN>;
+			phys = <&usb2_phy1 2>;
+			phy-names = "usb";
+			companion = <&ohci1>;
+			power-domains = <&cpg>;
+			status = "disabled";
+		};
+
+		usb2_phy0: usb-phy@11e10200 {
+			compatible = "renesas,usb2-phy-r9a08g046";
+			reg = <0 0x11e10200 0 0x700>;
+			interrupts = <GIC_SPI 116 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2H0_HCLK>;
+			resets = <&phyrst 0>,
+				 <&cpg R9A08G046_USB_U2H0_HRESETN>;
+			#phy-cells = <1>;
+			power-domains = <&cpg>;
+			status = "disabled";
+		};
+
+		usb2_phy1: usb-phy@11e90200 {
+			compatible = "renesas,usb2-phy-r9a08g046";
+			reg = <0 0x11e90200 0 0x700>;
+			interrupts = <GIC_SPI 121 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2H1_HCLK>;
+			resets = <&phyrst 1>,
+				 <&cpg R9A08G046_USB_U2H1_HRESETN>;
+			#phy-cells = <1>;
+			power-domains = <&cpg>;
+			status = "disabled";
 		};
 
 		hsusb0: usb@11e30000 {

-- 
2.43.0

