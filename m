Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944497;
	b=1K59WYqtLsruO5h6YBHZNI6TCJmDWfJ8AE70dRrtkqVQRUtqZuEp1hNZ0XHUn4MDpBgx
	 tNO4qS+ZIVSD5Yu5H636FXQsLPgHGS9VkWcbtmmhdnvtsJnon6mqDnxES1Iqytphf4PtX
	 jVPBkB8XugP8E00ERVlyq60vBz23bwb7k3Xqkx+V7d7I/k/0Eux9QXHmdbIEWJ/cqstbc
	 04J9oDb99iQUWW4gB8DKe3/cmSuXlafqrVokofI4yEoQZzzYK5ExCR2eF09k6JAnBeijT
	 pK3YFvOKht5lgbWBId2IzA9dt52NF7kQEE11dgX+SjmepcxbZ4ckVIEJM7E8DBxoZnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944497;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZO+ku2/6tRunqsouBkSXKwxNJg8N30xGdFPeCWSmPQI=;
	b=rh0KZSYuiWH3RZkVmmb1GM7A3dfvn4WQw3DbiycNjnJtClsRx97UvEqz8jfEaD8lZeeP
	 nw6Uqz/GfZoBXQfGRyJxdGE1aNnluJHRTMdGo6RESns0yuO8+02Tx77L2GlXMMOruneFn
	 Ajzo8hcfhwribonYFaU4ZANDekPGCq5+rB6ib9N4w+D5EnEbsjYxy4m975/KClGFJ/1DB
	 rDT4XheMpQG0WPTpLl0odt6L8CfFpdSMJY4SHWD/Rx9dGwAkeVJlFNCMBKR7sGKbCSU+l
	 IbgFxaXJ4v1gTlgUVz0jXFhjc85BACc1Iho7yQivx15CHgulbO96B47wqnEmEndqW+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39328606A684
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 09:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39328606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a2f4ca0dcfso5391105f8f.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:28:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944496; x=1796549296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZO+ku2/6tRunqsouBkSXKwxNJg8N30xGdFPeCWSmPQI=;
        b=Zm838O5cGeutnSz3euxuVps8pxDl9SDHpHX6LfZmVIB2o59yckBfw/pMD0mzStYTOp
         9N9arBfukbAwgLoglxCIBq80KzRohLkd4GaPkCs03QAOEDkB8yDxq1/mgUX253ok6YY4
         wJHYLD68ginOP/0mbtDdAsJLl/Gd7aZ7Fx1934WKR5ZL7ydyluCWTpNX9WamFgwEHXJt
         uo1zK5/K39mwGzb/HeL/inTO3C48u1hI5PaMIaFsBlHj0aQ/amfEG8Ti0OZuDkGq93II
         EuoaJ78xdL7Sz8OJeHMJJrduvyBLY/vzHSNynM1nrvkno0zsdT8lj92JUsHN1qPSqJvS
         KSxw==
X-Forwarded-Encrypted: i=1; AL+hErGnAG8QRKpounDG/RI6t+XLooGgp6NIGmPrZE5H8oOc8MsQynnRDMy9Wi9m9a1s5lOrbuRosLkYrnzL@vger.kernel.org
X-Gm-Message-State: APuU4Z84prcIvL6QcOdDBgnLd9kxB++/MpOBgUlO3Eql1gYD9T7VPu5x
	dZgUYEx2TnZiV4b0wlsRT17a5y5M4Q0RWSv6Nst8vtKDm2ReK1AO4DIB
X-Gm-Gg: AZFdTZf74Up1LvLqqxQDdyBn7jqSSMc6V3hOhL8J+HOo2WYb1KjN+LWHrYaEEs+DBmq
	gbD5kOvp7kWtzsPnc3UhxRkJ9Xu9459bQXCkg5OWyRwxlkrZj8lfDxfIdqgsxnhyhSbbxsiyQlV
	IwxRCg3kq7/rcKMi8OTPc2HbaQzA8vCffBxy3asObaZEFNG7xP/bU2z82b4DMwSWKQ6X6dDIwbu
	u2eDQN1Vf2avM7M0Z62AVB04fRzo+gba4aQtulidWNOU+atIi6j2GCDpYJ4HLwxOEoGoq6E3BTA
	wogz9YeAWcJxPmSq92PzwzdGKxwmPcbw/AztLOpEgT8L2b5gZfVDOm91eZuMZHSgiO9NR/B6zfb
	Fhek3Dll8FFpY9dUCCW2R2s0cgz4RT/XmxLIgCQwLTBx6vxlFhDabnhL45GojGwX0rgNFufI+hm
	fDHD9+gYvOUkxomVcrpdUYNgzXrUr9JKuoBxcak0QDzJRnk5ELPSapv/l0ieA2RXAKNJUOIf1YA
	R3/vm1ppAsyB8T+gx/QD2mNv/gF9vLTMUephSuNn1ONzqaBKRmcpBCFBpNiPvhJQXpwXmhueBu0
	P6wlOEajM4YBDCj/9ZGXG6QkIc03UWy6rZJNUziKWiXH/QU3B476aBJmGFRxjhwI5W7TE+62sAR
	Ln6WEbzJuTWMuOBh15/fY6jcb
X-Received: by 2002:a5d:5d88:0:b0:4b4:510c:51da with SMTP id ffacd0b85a97d-4b4510c553amr43477228f8f.11.1795944495403;
        Sun, 29 Nov 2026 01:28:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:15 -0800 (PST)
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
Subject: [PATCH 5/9] arm64: dts: amlogic: t7: add the USB controllers
Date: Sun, 29 Nov 2026 09:28:06 +0000
Message-ID: <20261129092810.146043-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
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
index 52e106d931db..72bfcf77afcb 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			phys = <&usb2_phy1>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
+		usb0: usb@fde00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfde00000 0x0 0x8000>;
+			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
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

