Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071466;
	b=b2bCytPdjFH58kiX/agcv8vb8akWKV2aHs/2Ww0BK59QHt8BeBZzm5IXAfumoXcKn6FG
	 85GwhyU1cOXFt5DEXJV+dc0KCMZaqnKwZD3c+ZYfhphKWGNpl2As0sF5WpC5tehwvxba9
	 BxFhyb9EFEFdFifUXOyYfGE1FfC2+8KsiG1VDzVAZi4LbHULLwnxPRY9qQIUq/lm/Seve
	 5fj1YuytS0ce8z7BURa6XPbMY/HFgsuzzQrTXbfsV6NmEayziCcFWoxt5vSi3WDvay/YV
	 WGHbw3L3Y6/JUQ53XYWVqcA5GgC37atpjsqlItgQESJ3CdJq5G/9UlN/q9kI1hC2/Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071466;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/QzhzPYlLlNssTXUz0cBrA+X0gklny6r2NflbWHvlx4=;
	b=GrnWMICL7/QypRfB+gEoskBB1b7g3FjYDqDMci/W/FUK2S8DiYndUeQycJ5/aLueOfHb
	 CY9KSsbBkALlq1TcWvvkQYBo0YqCFrR8MAOFe7WLLufwqc4hdrTVw47c6Z5sl504SHAAY
	 RlGEjwPmFx5lekNK7UsS9Pqlo0M5uHkshr6vQb/WAO/O8YwXFxZFUBm3IPn003Y2hsKb9
	 cANkWEOUVkQ3JQYRtRUT+fyDLGV4RysE+OzqBkhNMhvZIfQCjo56NwJoG9AVW6jXdiaap
	 ELIDcej4EswgMHoe7tDFPonwcBFvsUh/x4o88v+XbSlozQ4K6iUsmi5jduwboCN4WXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E8960A2619
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E8960A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso13710375e9.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:31:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071464; x=1797676264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QzhzPYlLlNssTXUz0cBrA+X0gklny6r2NflbWHvlx4=;
        b=dzpK971srZt81CoXgcBIdps2zzTRIfpQqU1dRltOBEXcyFXdQw+41TCjB80V9jTZkJ
         ec3ZDhMCwUcggeH1jSEqjkZDvibcaqm56sZ2laJtcazY6e1azQ3RAflFIKZSBiazd5B2
         /FfffrX8tcFbdcJBV7OHxe5k5GkD/af7N2eXw6/EPWE9/Deymqk7tM28muw9xffld5h/
         JvEGgkLd62FqI0cPN8r2Y6SdoTHVML9jeQIXg/YkoBD+a+S9lLY++7+vaRxhmOnKJjav
         DeVCqPMj5GF5xHKVCi5I6DeyYDAsoswpnBsmHcyJw4TxPhSadie80q1xmkT55SQmQ1Ph
         5/ig==
X-Forwarded-Encrypted: i=1; AL+hErH++8KTGfEotZqGw5StS7gOSbynIlTWFEJVUZ2BIXCxsGyWlHHQN+UUScUnzzqIAmkUemiRWic+3uWk@vger.kernel.org
X-Gm-Message-State: APuU4Z/lPLLksepX1QnQCwYyUvpSJC1X17tzb4O1BP/lxQKs/6LPqi3n
	9cHKvyuf3MacLuMj0++HS6PfSDDFuMIK00tgI2/YHuA43iE1cjlXfr2n
X-Gm-Gg: AZFdTZdAenefwmqg4ULbgPPrCqytINd80pzLmwIBxIGmcxiftNxfB2EuznuTSBzTuaZ
	Lw5TMtzGak7+aAtkl0alVBcitpIHitIzxjOXX0XxZz5Sge0MaWrKsWxyl8xllHxn4f0GrdWD8Ym
	Mohln+ZjBI1h5gQ4FrHnRJHAF0NnR42keqXJ3JGYDNBlbAb3eorXhZN/DtqToVeYaiK7ccunge0
	WlCffeNci9uMb5X9Va14GE4l1OxiDHG2nWR1SMkgUJkLVvntUi9beVFnkNjGZKDSmE9/HGErgoZ
	7V1d5PbgK9NaX8KYpXi2saR3xRGamx33HOtbChxQXH5+AxLrl8Go0tsXG0Tb3txF175ZCAwWBkG
	PWU2muG8VWbMkMzAVZdLchADEt/crw5nSx6o8jnNxsEn4kxrU751VGIuaBf6d13y9YMYr1ucG2w
	MrK19tyFQj7SiFs6R1Ih7jn/JzI1/mmspEVMtCTEutZHJd/KDWDAfXXyhYwe+Qm8xTIljefzwZr
	QiTYvA33TtTLmrTcu5eJRc3f47/At99wTSK8MIXv4HJMxwMZsYajPS+pgvWqVGp5pwSiePwv03J
	1IDxWL0irBNipR/AcXjG7L3t1x6KZEjVnHGO5QPVAv7E8L3cQ4qwqtaw3vV3Ha3qRovRxq6A8Om
	aFSUWLuq9KNtPOPE1dEKyOSMd
X-Received: by 2002:a05:600c:4e56:b0:4bc:3188:e24f with SMTP id 5b1f17b1804b1-4bc3688fc0fmr12167515e9.7.1797071464025;
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:03 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/9] arm64: dts: amlogic: t7: add the USB controllers
Date: Sat, 12 Dec 2026 10:30:51 +0000
Message-ID: <20261212103055.170862-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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

The two USB controllers of the Amlogic T7 and the USB 2 PHYs of their
ports are not described, so no T7 board can use USB.

The USB 3 PHY of usb0 is not described yet, so it runs at USB 2.0
speed; usb1 has no USB 3 port. USB 2 link power management stays off,
as in the vendor kernel. The nodes stay disabled because the board
decides which ports are wired and how they are powered.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..28c98ce13526 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_EDGE_RISING>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
+			phys = <&usb2_phy1>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
+		usb0: usb@fde00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfde00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
+			phys = <&usb2_phy0>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +650,28 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			usb2_phy0: phy@3c000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3c000 0x0 0x2000>,
+				      <0x0 0x3a000 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY20>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
+			usb2_phy1: phy@3e000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3e000 0x0 0x2000>,
+				      <0x0 0x3a020 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY21>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1

