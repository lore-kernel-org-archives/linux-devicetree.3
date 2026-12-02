Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175626;
	b=xcuA7Qcrl13ClSN5Ay0ogQDzWJW2dk41FlLu62xlgGam6Cyi4XKFbK7oPThqpCeALf0N
	 wlUQfH5icZ47oqcTY2f4fcSJQYrCyBz9FSInfJW8lXo21w1rtxbbS/kSwlj9IiU8v4THi
	 N6Ro72Fmm5wEOcyVxPz4g4vTyzaUAl4ry5HAj5YIsUyAyZYpIpSRIXOcxfWC91A5AVQYX
	 j/CEZscZpqYq+YbBdFlbzd75zLkr1f9yAm84mY/friDxRkHd25sA9OOOMMo7l0N32777g
	 +lmQr2SpWPuocB4j/ifQzD56mf4PlCu1cd1Rkluj8hMPxMf5qB5ak/8mzoXkBFzRRxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6eziHv6nFT2Y8A9RB7URtNVcGqPMXwbfDuumLIaIQmY=;
	b=CDiKPo9BIJ2l+GjL2h2mc/FGOTEbkuiqVsa1v8eTj1ib2uoXzcebKZ/dlc6gj7SEG8/u
	 58sRlRE5sUH0qBXRJRZQGyOJbr3Q6LSqzH9M2xPRL7WobMbKsYPOQLvVGUFS9AIxrj9QW
	 PaDxcXKe4UJESxjxckO+54QK+elDHXYitU3oEqGUXrkHh1tR1PXCZKqUYhtLjBbQ0c+k7
	 24H4I9zvV2u5yWcOoC7bbxsTbKciGZXGVlsR51ahdzQd1ZEtQGhNc5An8VCUlUXyZI8Er
	 3JPqXyCeh92bCKh8cJNpou4Ay/UFkihNkrXUcXAPmLGdAUxLII0M3DozEC4XT+5cAzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L13sh4da;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2B4606A330
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 01:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E2B4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L13sh4da
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso7617507a91.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175624; x=1796780424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6eziHv6nFT2Y8A9RB7URtNVcGqPMXwbfDuumLIaIQmY=;
        b=L13sh4da1zx3YB818Me+wHlgXGcXwsfOP4vAjPSVP4uED9aMh8USA+/GCRavSmYBCg
         iLVm3SUo/CGxc9A3JRJY2aGPhtgN0sEH9yJH1UariqqCdf1SfKn2z2PcxJjtmk3mQJkG
         I7EpQX9/UvcmhK2jv+v25w1qsge5cAZx+eyCbIcDqnwklbw0ZgzlX0s62G885IEptjk4
         R4kNEvnjFreB99/tW+bAT2YdKpOcokHQ0FVzVkgDk4+imMOIsuqBKaAghZKTChD7GOrx
         7BWm90sjap8cmr53i+7GyYePhi6sBoc1Tu+vGtU+WbF5mMibJM/T75wrWYyCapSu5LhZ
         Tzsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175624; x=1796780424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6eziHv6nFT2Y8A9RB7URtNVcGqPMXwbfDuumLIaIQmY=;
        b=HM5UK4wbhZBfdasRhhwtkOz3UEsRWpZgRwy7U86ZBH9clSdbeBSB2qJ4wzXxn/QOck
         DA8za8IXAerzQ6hm6rOk786hKx03AjFQ/iAQXr6zaGKg/KhcKRLvv0aAXKoCWYVQsul+
         O8OA+T0rpxH2q1bIbnABBR4hj4T9Ou94eP1vw67JSAT4uxCFAdI8jQ3/HkHn0okqas9f
         ZMzfdMLr5GvUh3b//gXPDN1gvKQ+pCuqIdZRiRt2VyxNdLXH+Sn2jN6SXFrzLNLfjH1v
         EDXvqqOOIYwxIil7SE2mH/97klUsh9QIkWT6iXNYYVWkurmgeSFrc2BBXngDsmr2Bb63
         21Rg==
X-Forwarded-Encrypted: i=1; AL+hErFFYMnoXcHYraEVUfHI8v+TuP7lbkjWtY3U4guckGEOicbUfvqVGX6ul3QAy6FjUFZFpXnztOHgAV9L@vger.kernel.org
X-Gm-Message-State: APuU4Z+LHN6jJTKLUfgdWsGuFznp64DLaC9zg2OqlDSQeXuX2VnrJDhO
	0qE9lz0vpn2dEnN6A2EU3q8dYPXKw0ohE/jQKMVRFDmASJDOEDg6iZvn
X-Gm-Gg: AZFdTZfBPEu4NL3qZlrtRqVfXd6Uf7zu1DNp90ehAeX/+5UdkBhVo0Zqg5MIg+siqgD
	eTFGhiBhFmKpGFNKg1+NcgA/9bLSWizaRMp+JlEyoH+w1eHdxRRbe15IpW4GdB5PfZMYddpOtKR
	Jx2q6t+M2PruLczi2+nsXPusTLxD9hBtzCrV6emMptIrJxtAwpOC6N+pqISmKygM1egGf139b7r
	6mHojDCAKjI1uKqGkbLl4xYoqgSJsca/TZmicls/6KG4ED1B0b2hcKgxwyIPT15uz0vdejuzTQL
	RxdAei+sLeHhlLMAAWWQ3aKaIHHPmHvZB+w1PytTt6yFmjAK6jpI09/fK6tvBU50+0MtAcJwFdu
	rpjKmtMNhx3cGYey6TaQ46f2R5UXL/AR44JagbXOxm49R0yeZIW+KAOcM1NbV4qsKJP4j9ZPlAJ
	zwDaljt/G4K9Xm1lk3iLNgGZIPwUwxUPc9jsgh3ImHCdU2kQURuWK5ClXbLxri7UAEd/8EAINwg
	94G9cstbZvX6IyYdx0N1pnNp8U41PZYy/twcdnS7IyITbI1gNesFjxtg2wL4yenxNfx9pICUeXL
	2YaxUEmaOM2PKAatV49wpmvlSjB1AoTVvngKRAmI/kwFnLQXKNlhlDTZStXpO928D6tKJfYLQ29
	Dtic9I3bD17OD3aKm6H5agQqgF/N0WIc0ncItpSE=
X-Received: by 2002:a17:90a:ec88:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b41c8d9275mr38906088a91.13.1796175624511;
        Tue, 01 Dec 2026 17:40:24 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm44652325a91.14.2026.12.01.17.40.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:40:24 -0800 (PST)
From: Joey Lu <a0987203069@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Joey Lu <yclu4@nuvoton.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Lu <a0987203069@gmail.com>
Subject: [PATCH v10 2/4] arm64: dts: nuvoton: ma35d1: add USB controllers and dual-port PHY node
Date: Wed,  2 Dec 2026 09:39:59 +0800
Message-ID: <20261202014001.424366-3-a0987203069@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202014001.424366-1-a0987203069@gmail.com>
References: <20261202014001.424366-1-a0987203069@gmail.com>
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

Add the USB subsystem nodes for the MA35D1 SoC and boards:

  - usb_phy: standalone PHY node with #phy-cells = <1>, covering both
    the OTG port (PHY0, index 0) and the host-only port (PHY1, index 1).
    Uses nuvoton,sys phandle and HUSBH0_GATE clock per the binding.

  - usb (DWC2 gadget, USB0): phys = <&usb_phy 0>, dr_mode = peripheral.
  - ehci0/ohci0 (USB0 host): phys = <&usb_phy 0>, companion pairing.
  - ehci1/ohci1 (USB1 host): phys = <&usb_phy 1>.

Board files (ma35d1-som-256m.dts, ma35d1-iot-512m.dts) add pinctrl for
VBUSVLD, PWREN and OVC signals and enable all USB nodes.

Signed-off-by: Joey Lu <a0987203069@gmail.com>
Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>
---
 .../boot/dts/nuvoton/ma35d1-iot-512m.dts      | 36 ++++++++++
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      | 36 ++++++++++
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       | 65 +++++++++++++++++++
 3 files changed, 137 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
index 78534d613486a..b2f25de2ae445 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
@@ -97,6 +97,16 @@ pinctrl_uart14: uart14-pins {
 			power-source = <1>;
 		};
 	};
+
+	hsusb-grp {
+		pinctrl_hsusb: hsusb-pins {
+			nuvoton,pins = <5 15 1>, /* VBUSVLD */
+				       <11 12 9>, /* PWREN */
+				       <11 13 9>; /* OVC */
+			bias-disable;
+			power-source = <1>;
+		};
+	};
 };
 
 &uart0 {
@@ -151,3 +161,29 @@ eth_phy1: ethernet-phy@1 {
 		reg = <1>;
 	};
 };
+
+&usb_phy {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_hsusb>;
+	status = "okay";
+};
+
+&usb {
+	status = "okay";
+};
+
+&ehci0 {
+	status = "okay";
+};
+
+&ehci1 {
+	status = "okay";
+};
+
+&ohci0 {
+	status = "okay";
+};
+
+&ohci1 {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index a029b660e8dc3..58349470bc641 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -100,6 +100,16 @@ pinctrl_uart16: uart16-pins {
 			power-source = <1>;
 		};
 	};
+
+	hsusb-grp {
+		pinctrl_hsusb: hsusb-pins {
+			nuvoton,pins = <5 15 1>, /* VBUSVLD */
+				       <11 12 9>, /* PWREN */
+				       <11 13 9>; /* OVC */
+			bias-disable;
+			power-source = <1>;
+		};
+	};
 };
 
 &uart0 {
@@ -153,3 +163,29 @@ eth_phy1: ethernet-phy@1 {
 		reg = <1>;
 	};
 };
+
+&usb_phy {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_hsusb>;
+	status = "okay";
+};
+
+&usb {
+	status = "okay";
+};
+
+&ehci0 {
+	status = "okay";
+};
+
+&ehci1 {
+	status = "okay";
+};
+
+&ohci0 {
+	status = "okay";
+};
+
+&ohci1 {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 7228ad4735b5c..ede0d42d2d78e 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -76,6 +76,14 @@ IRQ_TYPE_LEVEL_LOW)>, /* Virtual */
 		interrupt-parent = <&gic>;
 	};
 
+	usb_phy: usb-phy {
+		compatible = "nuvoton,ma35d1-usb2-phy";
+		clocks = <&clk HUSBH0_GATE>;
+		nuvoton,sys = <&sys>;
+		#phy-cells = <1>;
+		status = "disabled";
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -431,5 +439,62 @@ mdio1: mdio {
 				#size-cells = <0>;
 			};
 		};
+
+		usb: usb@40200000 {
+			compatible = "snps,dwc2";
+			reg = <0x0 0x40200000 0x0 0x40000>;
+			interrupts = <GIC_SPI 32 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk USBD_GATE>;
+			clock-names = "otg";
+			phys = <&usb_phy 0>;
+			phy-names = "usb2-phy";
+			dr_mode = "peripheral";
+			g-np-tx-fifo-size = <16>;
+			g-rx-fifo-size = <0x100>;
+			g-tx-fifo-size = <256 256 64 64 64 32 32 32>;
+			status = "disabled";
+		};
+
+		ehci0: usb@40140000 {
+			compatible = "generic-ehci";
+			reg = <0x0 0x40140000 0x0 0x1000>;
+			interrupts = <GIC_SPI 33 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk HUSBH0_GATE>;
+			phys = <&usb_phy 0>;
+			phy-names = "usb";
+			companion = <&ohci0>;
+			status = "disabled";
+		};
+
+		ehci1: usb@401c0000 {
+			compatible = "generic-ehci";
+			reg = <0x0 0x401c0000 0x0 0x1000>;
+			interrupts = <GIC_SPI 34 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk HUSBH1_GATE>;
+			phys = <&usb_phy 1>;
+			phy-names = "usb";
+			companion = <&ohci1>;
+			status = "disabled";
+		};
+
+		ohci0: usb@40150000 {
+			compatible = "generic-ohci";
+			reg = <0x0 0x40150000 0x0 0x1000>;
+			interrupts = <GIC_SPI 35 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk HUSBH0_GATE>;
+			phys = <&usb_phy 0>;
+			phy-names = "usb";
+			status = "disabled";
+		};
+
+		ohci1: usb@401d0000 {
+			compatible = "generic-ohci";
+			reg = <0x0 0x401d0000 0x0 0x1000>;
+			interrupts = <GIC_SPI 36 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk HUSBH1_GATE>;
+			phys = <&usb_phy 1>;
+			phy-names = "usb";
+			status = "disabled";
+		};
 	};
 };
-- 
2.43.0

