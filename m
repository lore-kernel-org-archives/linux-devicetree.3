Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161122;
	b=HT6gTNNnCaEMkE1bq/+Z0lEpXOjYZIxIokyarYgSxsQWNz3TFxzK9JYLqss7J/Q9o1Fg
	 LF8sQjEdEIc5bpA45er96UKtgCu3Ol54v2jGyfyeWX8MmOBKK6oYYh3Uf3x/da173sAG0
	 217L8LmcfkSPfFAPdVulLmiE0uGLhIpKV3MGgqGgqcwCeIpe9UTlb8omNkM6GWsMTTPA0
	 44wKpLv8JNO30B7LTNbAtYd2aaSmf41hYx0qgcKrW99MlaGKBmaHvZqxroo44b+lK4qhB
	 sS8fAD66XS28CnVfeysDXqaHOe8GU/AwubPE72XwxyjOYm43xWzmVvYPlSTpJIMpVGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161122;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aHbE1qEEDOEl0UDcDlz095XZ5fVnAN95pJMqZ28fl+U=;
	b=jD8c5H6oheLC0Yavtr6psq72wp7lYcOyz4wWV+OQPZwyeh3yauTB4DMO5QztBFv4JjQZ
	 Jx9SfMiKuaZcqTVB+qtvx3ElLNEM1weHHcAgqzx1d7yAP5h+2d1fY+P6/t3l10Lgp39sS
	 3yt8qRfNCZa2MLkTexGgSDWQ+RJagE61YmwomoQdNqOTTdvbiLB3iRro4tyn/BRJF3HxJ
	 xUKUJox0Vu9Vqw3VrX6ylRXNd0+xJh7gdWiLVWKi2MLJ+WKfl8Q0RM8R+Q/mN42ohmuXI
	 LRS4aG24W7USGNn6BoryKK7rcUUnV0vKyfRFcT+ugRrb0GVciBSqdwY+E4/PxluW59A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008F860A263C
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 008F860A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so20517095e9.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:25:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161120; x=1797765920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHbE1qEEDOEl0UDcDlz095XZ5fVnAN95pJMqZ28fl+U=;
        b=ntne3OEPmwXtFaIG4uieka/yq9fLinlYE8PUkTOvJ4+mI6GSr5kRXoT+yDgmdIHr1E
         KXh87Ykee6qYFofUXdiH/O0o2MtLOynInpAs+J+4JqQrMt4ygWqs9F7+F7AV2RpgqyIm
         aiyqd/1qxns1roX8Lmx9BLLKrqEAC0Je9Be2CaE37xBcJl20Njyuk7QBxBxysG7/P9JC
         y0Oqe2IxslXr30qrilLNsU07ZnTWSUpogd88co18EIxblgoVbgO5RjQgxN+KZnXmqgIr
         9FKWBXla4J8pahChTzUH6gYSd7vZVmy5lT53yfl7bGsNc9/FgHpM/WRHYdVVVqZIXZAc
         FwNw==
X-Forwarded-Encrypted: i=1; AL+hErE7iayRsVjK6P+O6c6gKhCbHepWaHOg25bGxRrD0aZKmSAMglkuD2RjDuQnF85HKBhjUYwmQDB2nv7B@vger.kernel.org
X-Gm-Message-State: APuU4Z8viyLFl9qID/Hq/jzyYNDVVT9WPf3KEEemx1hlHwnEDOmcdz2H
	gvg/hf+icP/bVyUrZRlKmfQBUc+ZYsL7fI/Rxm/DgDIfWITb4uiS3wjO
X-Gm-Gg: AZFdTZeHeGO4rag+Qn6J2pe6yKa6/fXNwArtKQGTaG4DWWLnkuOiuJwwjrL9aF8UXrO
	rtTti+KQPS7TlyLrnxb1eVH60IBdKSFp25uTpRkr+jiY8YfYc03TAVTZ9vQuYfQrz8yXXtfje67
	4h/1hofT1Xlc1GHA9aeMmWAQ5/ZZYyMZD/Nl+qRxGSmlx+XR9L6N0mL+sJ76ByUr3wCbeZCWLRu
	fMraJruqPjCpJ1/Gkdu5VcWNIU3ZxCtIW4QqiG+PFuhcIihhWLLOAEVgVaf/Vh/ReDkQRtAJGX9
	ZiMOTHxiqgEg54vhsFdvj77OCFkaAk5jRvPBB/j36Gp3/ZNDFxDW4ZEzFJkAHsb7r/POKrg93Kf
	DK6w2nEROKeiFsYoZsk+UqCb96ejymKf3X5eoRi3pxfvLQ4qH1Yu/4X6WqhnUVZPHBhToJb09Yv
	NWf7UvJd+2Tjh8IWvbfL8TSJX+Jp2mr3jJT+k23ithTfo7g3tJWSOurfqLtSpiEVabMPJLjvrvl
	ucTaefP+lCTNla9H1L3QclhZnkSVz5+8oNhuKdAbLOsddC38oCl2rJOqBOMuuAJ/226tFK8TaVZ
	bjdXiH98hG6Dg2l5vUny1+KVF1zPzF4CCSsZPGnwvAyMv7hflcqzBOqQt+DenbFWhPzw7DW1z8+
	Bc9HZsWALhxod0TvO2H1Dlgaw
X-Received: by 2002:a05:600c:294c:b0:4bc:283b:f4ab with SMTP id 5b1f17b1804b1-4bc3199afc5mr66405825e9.18.1797161120394;
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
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
Subject: [PATCH v3 10/10] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sun, 13 Dec 2026 11:25:09 +0000
Message-ID: <20261213112510.961141-11-tanure@linux.com>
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

The first USB controller of the Amlogic T7 has a USB 3 port, but its
PHY is not described. USB 3 devices on that port connect only at high
speed, and the SuperSpeed root hub stays empty.

The PHY is the USB3 + PCIe combo PHY, used here in USB 3 mode. It runs
from the 100MHz PCIe reference clock.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 5e82e736db5c..32e41c14b3ae 100644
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
 			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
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

