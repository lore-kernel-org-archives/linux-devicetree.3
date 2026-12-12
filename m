Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071469;
	b=x73kGcojp/j3rihEwCaPzJH1isjmF71ftcAsma2FsVBEdfAONrBU7BDz0pfiP4JIZxNI
	 eKoLGiy6lw4P8iYwF6WP0xttTHSl5nmkQ3VnxmQb714ixQQ1ygCctP/hzxPopGuuw3d3Z
	 S8+SeBnaCykPOUGHLtoxH+1B9xw0fha57UxmTDUPnH4Ftjy8h+gT/mhvnGmn0wptqe1gt
	 9q2gA8siWx8wRykecSXubI47WODrMqKoTcOFaUoWda+Ly+nuM364MZId1RS9M/QAzp2D2
	 oZxGywn5PUJeZYxGwj/wb2jA9sNRfAyIrQMQXkrBUJDu+sf7IT6IspKGwHkxCMNkITQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071469;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DiyG28jlxnTg6elS3Rh/2ByYomoVHIkvL6rvGkjUaqY=;
	b=cmYlTNpskS9kZOj1LMJV/UJ5J2JMJbawPqjCsMi4uH3LCMuX4vi9zgYAMUVJCKuBsFh9
	 w3W5HPClvl5R6t5YY0EGqfJBw0iIQMpctQaGnMDeE7980cEllllkuC2TE9rY+uAN4r80Q
	 +w4n0n91aLCFcolX8BmdbexR+tAjh7KcuTm1Dk2d04yToHUXcvFBlk8MTs3aS2SAPaDKI
	 QKvPjGvzckU8QD/4g7jJ8OqYDFbl1ZPfeJGH/NjZAXxNxmGclGvgFEUCDgNtrHDzSDMYx
	 Ri7itBDUfz45AW40pe5lYu7lbkkiWJbfUYZE22CjsvyniN4n8hpbrya5PN0f/KOJ6Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B89360A3816
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B89360A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc28257948so15651985e9.3
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:31:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071468; x=1797676268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DiyG28jlxnTg6elS3Rh/2ByYomoVHIkvL6rvGkjUaqY=;
        b=F2y1zOweswCt5QpdfaKSuKkPsLRjWXK0sT+u294VyotQ+7rRWz2Ba4Qyrgmyx5vWVR
         88uCBZlyi3kBxwiEWul++dE7Psv/49wR61Pdi2J3rvtzRxUeYxPrZBcDvVETxJByIwnY
         g/+jN4fnmiEH0EElMZG0TAcEgQy5zHKdTYMUTlil5OpMa83wZK2tPBmC4vOynf7uDAbK
         Xy/Mj6ms2tysZDcFxQt40zZ/pNjuEDaSIIOySDWU8gFDSduLhTrqU4e4awknB2vZ+2AD
         NpfvF2hOesqo25ldMgMW8cbTlKnysTgIpKBr8b5pCV33lw6M56tWKyp3t/AmzGbB9hsT
         jCPg==
X-Forwarded-Encrypted: i=1; AL+hErFNxIDsC5LAUhwR9yDhhCpBi8EfjOn2hP5CVisZc/ufamfr7xZ/GBqZAw1W4uuCb2zNwM1P/TJBKToU@vger.kernel.org
X-Gm-Message-State: APuU4Z9G4ubIvfbBPJyPi3TCgf9r80yi2YRVfE8Z1pcXBzIvnPiukLpo
	TCC5QEbceGpM/hgntLESalZKpkLJr0iAzS+0wRDhDImzIDx5s9DPudvj
X-Gm-Gg: AZFdTZe496CnnIOYYa9/WcRZmpTruJl+iNl/pgu5MTj8BOBlfPgJKIOLydWNEsx/M8p
	I7i7YhqO719xfISzNDgTc5PSOB9VKu0ASToH5qarozrkQ1n9EuBZP92mU6ozE/PT4JqCD6pAtF8
	DEkE9xrxyCFh5LtxshI9zUiZYnzU03SSe8/4SOLW1dm/fnK6FTEWIzj3MHccDN7YAsvWWPrufG0
	BKOpBfDi2a43OGMztwuPaNTIyN1i4y9l6XfAZK2q+O+8wTlZQs5RhaarPEZMIvBGYRhU5cucsnV
	5JNgvG9CyYz6jElewjUSJICLddwsTFGrS87JwGoz46FP3apEFPFYgF8uDVGx1l9fb9Z107XZO3h
	7OBV6B7qyIpITczOCEc3SiOaH86PFbMOabs1Gjy5Ho2K+7YGmC3vLmrWGIGK8wIJwJqms2PP00C
	boXalH9a1JXrV1LrNz8ABe/AGuFwD/O6pV3TT3BPVzW3hlxUQlCNTipULm/E45W6Pk2MfCK/6Lv
	2Wi4gKbwbY6pppU4v1Hczm3YZhg6XfCaoJWvlIYeaXd2weFpBUWRcF7gc5T/H3ixDH+o6liJ0li
	wdfoU8582hXSZ5QY8AsfRQvkrQ8dp3JbvncLNdNXk+lj218BqSi2k0HZY7iP75to84eRMl2Sw7m
	K3CH6Mk+2+U1ameRqdAbPJzVM
X-Received: by 2002:a05:600c:4e48:b0:4bc:1d21:f1cc with SMTP id 5b1f17b1804b1-4bc34d6cb30mr20829225e9.19.1797071467556;
        Sat, 12 Dec 2026 02:31:07 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:07 -0800 (PST)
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
Subject: [PATCH v2 9/9] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sat, 12 Dec 2026 10:30:55 +0000
Message-ID: <20261212103055.170862-10-tanure@linux.com>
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

The first USB controller of the Amlogic T7 has a USB 3 port, but its
PHY is not described. USB 3 devices on that port connect only at high
speed, and the SuperSpeed root hub stays empty.

The PHY is the USB3 + PCIe combo PHY, used here in USB 3 mode. It runs
from the 100MHz PCIe reference clock.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 28c98ce13526..1d18db52fbd4 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/phy.h>
 #include <dt-bindings/power/amlogic,t7-pwrc.h>
 #include "amlogic-t7-reset.h"
 #include <dt-bindings/clock/amlogic,t7-scmi.h>
@@ -267,8 +268,8 @@ usb0: usb@fde00000 {
 			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
 			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
 			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
-			phys = <&usb2_phy0>;
-			phy-names = "usb2-phy";
+			phys = <&usb2_phy0>, <&usb3_pcie_phy PHY_TYPE_USB3>;
+			phy-names = "usb2-phy", "usb3-phy";
 			usb2-lpm-disable;
 			status = "disabled";
 		};
@@ -672,6 +673,20 @@ usb2_phy1: phy@3e000 {
 				#phy-cells = <0>;
 			};
 
+			usb3_pcie_phy: phy@62000 {
+				compatible = "amlogic,t7-usb3-pcie-phy";
+				reg = <0x0 0x62000 0x0 0x2000>,
+				      <0x0 0x3a080 0x0 0x20>;
+				clocks = <&pcie CLKID_PCIE_PLL>;
+				clock-names = "ref_clk";
+				resets = <&reset RESET_PCIE1_PHY>,
+					 <&reset RESET_PCIE1_APB>;
+				reset-names = "phy", "apb";
+				assigned-clocks = <&pcie CLKID_PCIE_PLL>;
+				assigned-clock-rates = <100000000>;
+				#phy-cells = <1>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1

