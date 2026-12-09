Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802300;
	b=TD+WnjzCPBEHoHJMwF60TYBHMCSCxDzplBgdveBblh4BumJGrjs8/pjOdMEA5aFwJrV9
	 kpsygVlv1ymcMfUeDjDiN7O/qUQA7TE2UzM12PjiZpvYnxsFZnOgLpkf+XsCeCZk+ARpF
	 dcFpPxMrmOD4MzRS0mQTGWK1QzAjZEdSwTwuzvy2nLiFZ7kBlflSO23uk1tU/5skYlOxw
	 9drljolgqiy2CSaC7eMkrBNrGNVfsbTPyomaXSdIFnBOM63NJPpSNNeTUBOmONDHw/DDJ
	 POwkkS4nDmgmZS0KFkHqOESNr1uxztGpXVImR0jGBc2bpTxGaW62na/Upv0WFizSwRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
	b=GkBjpL6Xj3L/JTuxn3muhZqwp8Gmhrqc1TjcjfAAq4sZ52sOk7WjqVOekuHvJptZaHIG
	 Fhec9wn/FAWGGMgxBgcDpq8haZOmJMEOYJ0Jz4AshBsqnl33vv/kQzibfQGG7iU4PDFo4
	 1jXMKpvNdOcgyTLmYh6feqeUXjrpjWccvT7p67F5tCsRngxBPejibJSrxKy4/O+cKa+1q
	 vPhHG1I0jbqK3A6F0PmetGFu07H8El1b4w0xaKODedtOsUc91vNPlW/iicGpZ2CbiBeGw
	 UV9u5Of6ZNoGhHapjvvtqwLDNA1YBwa3reITPneon1WUOlUd6RAlefoMFYbFqC7GxKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoU9kT8L;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91356606A685
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 07:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91356606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoU9kT8L
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f03920c477so3761825ad.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 23:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802300; x=1797407100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=RoU9kT8LfaU96pRF/DprKOiWYbyusNaMqRjY/a0+g4uPZ9iNoHM4fFoX+TDgibHIOw
         I8lDKDThJtnrM7HefTLKdxd0pEyKd3uckwVoVfrVu1tGD7xNNisYni8hMavqPrmLQ7AS
         rZTEndPINfNgJPUmh2eCCeA2Glwv9xUJbzvoysa6yKMf98cWeufy/R34yMtSsRV9wKxk
         fn+n1+VYWLFBjkaIZ43tDfejL6ndc3Bvvd+ojBWcWNfKtUOFyHCle4xb0i7CiBl53nAK
         qD65sfXIXZV6w/uPv2rSjVqIOjeCG+UBVpVMMfLiF5B1VkPnGgSjwl5mbecLQ14WTCfY
         h+5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802300; x=1797407100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=pnF8pgk0EyDnMPPQTyhVADRIo+QfiEsLdMIY6UPtuhd0YbN2Lc/E/4ngdUuaMO3Pdm
         Y2paz2gqIGSJEmf+Xpr6q/GFNzu6rvtxRqquzmZvPfXm7/hpSPJHJ0aUHvoW7E8WZDFw
         oObNnFe45YGo8M9pHRyjaNgMLFZ9O0GlZr7BudwGtlju+T6FOiGYbjEd+nV4mSGZkdDv
         k72sn8oPfKS1NPrkjX6h+cY5xfrefbZuoNZN5IQ53LUEdHY6fjDclKZ+LecLk70zMfrw
         S5/Jo4aGbTl3HrMSycbJ/rDOEkAxAK+z1bfWLWTnbKq+jFCIjaFZaWX/vVpSh/ZjLs6P
         pVUA==
X-Forwarded-Encrypted: i=1; AL+hErHMSdulByvHb6a6JZnRuOTpIKij/9IkH95/btITq0o5VjLzHCp/yXGXbqYOMZNvTZaCn8yQyxkvYkcg@vger.kernel.org
X-Gm-Message-State: AB4q+uHKb7efgPfwgkfWYflePuV88NA/fLOHjw4ACk6gyEikFsAcr3xy
	BEf3nIvyUtTEDD8lobC4ewjcLY6BI5ma8fZGPr0HDdM+SaljfswbMsg4
X-Gm-Gg: AZFdTZd8j8RUjmrWX/pT5kRTfxc8WmXyyWAyOfKjZOGq/8Im4t3wvCaXEM/HVZkQ9h7
	KFSVsACY5BziTiNQfmxPm8ipLmVvtlBpzNfc/qmD61lceSXAcTXzRFjc0Swl16V+SreaYcuFZ8R
	u9LiZkquzRYPJYDI51WzR5H3tlRZbgrhOvZTo0W8hpXOFquqOnMkXsi8Tykc89CQsOvlrgWxSC5
	UfTudcKL9V0ig/2MIvSdHuSe/owCkolk0cfhHz+ulCuWfnyU/u9yryKDPkV7rKeO5rqsfzaf0KQ
	DlxhhpOSin0Zc+Fb1FYpb00FjV3cZ713gpvWy4GJohUB93MOzuht9Fzpo9gJDPOcqkeHVfCf73h
	Zqg54ensTS/Om9F/I5WmhBSYTCMbBdzbFJKDCgkhpncsOfXHMX2/Ae2Ko7cizU9dCooTM57UL8W
	nz+QSM+bggHVG8sO4zkJAthBCeHuWJhck7SSKVfN2j5TwmAW3QxvZTpNfi8w7QRTBPSyxo/tqQK
	7hrj94oRY7CSMTHqNRAzt0lhSsJORa9fgKbFy1KPBJNzXxKKkN8SS/hsvSJYC09nXy690AZ+iWi
	pzc5f0vrPpHPMpJx57fI9+AUsf8F/xu9pr4HMAE6nnXpRBFSEMXL3Yxh6fRfdWbitN2Ln/DPl59
	eNMTN3uvLSGtz
X-Received: by 2002:a17:902:da86:b0:2f0:39c6:8ec8 with SMTP id d9443c01a7336-2f42c34fc9amr22335545ad.2.1796802299913;
        Tue, 08 Dec 2026 23:44:59 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de2f9sm10265935ad.45.2026.12.08.23.44.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:44:59 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>
Subject: [PATCH v13 3/3] arm64: dts: nuvoton: Add I2C nodes for MA35D1 SoC
Date: Wed,  9 Dec 2026 15:44:41 +0800
Message-Id: <20261209074441.2726458-4-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209074441.2726458-1-zychennvt@gmail.com>
References: <20261209074441.2726458-1-zychennvt@gmail.com>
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

Add I2C controller nodes to the MA35D1 SoC dtsi file.
Also, enable the I2C2 interface on the MA35D1 SOM board and
configure its pinctrl to allow communication with the onboard
NAU8822 audio codec

Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      | 20 ++++++
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       | 72 +++++++++++++++++++
 2 files changed, 92 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index a029b660e8dc..488567f830a6 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -57,6 +57,18 @@ &clk {
 			   "integer";
 };
 
+&i2c2 {
+	status = "okay";
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_i2c2>;
+
+	nau8822: audio-codec@1a {
+		compatible = "nuvoton,nau8822";
+		reg = <0x1a>;
+		nuvoton,spk-btl;
+	};
+};
+
 &pinctrl {
 	uart-grp {
 		pinctrl_uart0: uart0-pins {
@@ -100,6 +112,14 @@ pinctrl_uart16: uart16-pins {
 			power-source = <1>;
 		};
 	};
+
+	i2c-grp {
+		pinctrl_i2c2: i2c2-pins {
+			nuvoton,pins = <1 8 4>,
+				       <1 9 4>;
+			bias-disable;
+		};
+	};
 };
 
 &uart0 {
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 7228ad4735b5..28488889f564 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -372,6 +372,78 @@ uart15: serial@407f0000 {
 			status = "disabled";
 		};
 
+		i2c0: i2c@40800000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40800000 0x0 0x1000>;
+			interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C0_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C0>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c1: i2c@40810000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40810000 0x0 0x1000>;
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C1_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C1>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c2: i2c@40820000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40820000 0x0 0x1000>;
+			interrupts = <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C2_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C2>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c3: i2c@40830000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40830000 0x0 0x1000>;
+			interrupts = <GIC_SPI 98 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C3_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C3>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c4: i2c@40840000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40840000 0x0 0x1000>;
+			interrupts = <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C4_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C4>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c5: i2c@40850000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40850000 0x0 0x1000>;
+			interrupts = <GIC_SPI 124 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C5_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C5>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
 		uart16: serial@40880000 {
 			compatible = "nuvoton,ma35d1-uart";
 			reg = <0x0 0x40880000 0x0 0x100>;
-- 
2.34.1

