Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161118;
	b=FO3p5uJhSetBspFvVwgKzsn0xn2fZ/3jFhpENOx5hJe1Sr78ATH2s5lSgfAapn2gq8xh
	 kfqerrwCrJjnm3feJmvMEdOjMkohwuNGDYxbvDzQFTj8RXM4Zq2uUHR7BYLVkzy6sOuv/
	 juGBBJALhB0ghuj22Bo4tU2p1KXnKEFHnFXxeE8OF/WTuEcEafSn3//z/VnFIDA/hDLo/
	 CsygdugEVdNx8h7UOIdHnHaz8UIe8gZnNeL/AhSW+vo4ynmsed7PAYeQpdzKIUjSCThLI
	 KR5v5FO8Vc400xBw+K0d5z5HIKXnX+PXc4r9JGFEzPLq40R/XTbWOVGK/40r5RwSK5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161118;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aeiWt67KCHaUurb6f+ON85q/VdcBMSjUOfZKu4u0K6Y=;
	b=iAcbVNnQGNk/Zna4AcaMseU/UoSTVFViPP4KcIgQSez4QBfbW+JGqrXu0jTEZEpN0cYL
	 ppblAVbm4aVQUADgf8xnllVaelXjwUSLaewyAZkOQRTWxmX7/I1sQBbLWovBsurv4vxzl
	 jEtGveDHZhfh2Urcw5R9Zt/kn8JcKxd40VHmTTffW4lPYp56m7Qw5SBbRuP+m1GxyS50h
	 bgl0Tj6yQesnDj5YUYPB6JjyjILXkVyzexVsCFtGXU0AAcDTcZKdEr+hOTqZeYUW0ftc5
	 FO+QOOHp5iop0lj9EBmkPomTtTMt7Sb2BkYPR19S1KGYIg16rj16YeydcDRuma+hbjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1237F60A260C
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1237F60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dee593f18so1763053f8f.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:25:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aeiWt67KCHaUurb6f+ON85q/VdcBMSjUOfZKu4u0K6Y=;
        b=2VuJclIx65yfCFomHlJicRpgYifyd5gEoBEgZL7TkZXbUu1FkoDftLmRNmGlRLbs6b
         wJtK+X6SPX98niMJMo7318PnLHk8AzZ7CpCuvUx6PE3fKjrbx9MMSAFvDhaoIfET2Vne
         X+cFvLgu0lOghRYypXKwuz1bZhkLEozX9Seh8h22sb9uGvNFQsZmr0ciU4BTH+3YCNCW
         haqtHue3csXJJFr3bblQu+auB+KEkfmlQX33h6376UFnOx8jOCouL9eCtW8uMIOf6BIO
         Eaf1HNI64TJBokwlT8vavsojk0xmBJyY8yiL8+jmbMG1dYZcms8IZyeZRojBVUKIKC+u
         rN+w==
X-Forwarded-Encrypted: i=1; AL+hErHU8i1amTN5YovV7yj9mPMoDZMWoXlbgsyKkiRFuOp1XK84sL8tRV/qlEU7Azg9ZLlL7HPo82qU/xg7@vger.kernel.org
X-Gm-Message-State: AB4q+uEq5fxsnbucetS2PMz+CxMp0n0CFwD1Y+upV9aZYBRiGRGUpen1
	sDMvna/aRDJOR+DDrCS8eDONolgz1JPSN1IEfVhMVZG/s5gGMQV0qxD6
X-Gm-Gg: AZFdTZf2CsG1YBKSXir4jXjK4t10w5LBy7NTF86eqMYQXNeD4HgJ50pqB9QtnVM5cPH
	ryIzOOixmjDkViO38u01De6RzeUx3vKj3i8WZa6j+XIRuEOrJxaHMF79TWZY9sBqacPVB3DaCI6
	suDvdNqEMsIvyhm9o8p4QdSy7AkVrQbHMNUpbH7OyjiKj/p2aTM46RW4b9gQ2vdhCgdPE5s1bBi
	KzubLjEn6JT7wIo8XBwuOvkTGgFtlPA01zRbT53KP+BuMGUAL7jF3DezGV8bJBY4q8N1O/bA3hB
	JxDzfigUElKg5L8eiU93zGuPt0EKiF1+uNZ2u8aH7BaRhwSZUBJLXzWLOG2y5W96KcxSenBO+zF
	BaLmV+toO6MDN7j8pQhRE+Sm0INfsFUzMoGcNcpCJXJgldz8mpfsvMeSKYYnPsHN4yCVZwLNHUb
	/YrAbk+cvPTsr7S3Q414gpLFQY5pbo8YeZH8/thMrTQViL4Z3PxA4ap/+odIvQh9edkqPhgSezP
	JWNZti/OFir37m1bQvP2WEhTsUz8uDMbRF3zfBl5jDnFH+wEknIX2Fx8q4idxSLR30MIJKsK2S/
	7aly+dddtLK5DoQaG6hn13DAqQIFi0BoE1mWX9pDuUbngR9cb2co3OkfyJvQ28ZT3hOkRzKUO92
	ksprPCw57/8Z2oIMmD1zHH5R2
X-Received: by 2002:a05:6000:288c:b0:48e:2bdc:5e5e with SMTP id ffacd0b85a97d-4e5587fe349mr5543175f8f.29.1797161115413;
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 05/10] arm64: dts: amlogic: t7: add the USB controllers
Date: Sun, 13 Dec 2026 11:25:04 +0000
Message-ID: <20261213112510.961141-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..5e82e736db5c 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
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
+			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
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

