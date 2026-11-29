Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944500;
	b=PfoCCM+NmuhO4dHcoCY3cm9BTQ1tvSbtAcdhBrHRZlY06EzdzkcfAXeW4O9cgjihROuG
	 r5QxWe/1/v0YeKpdVYgKPzsZvMdvJEgBig1HMR6N8MI31qZlYedUw1hdTT6LPxmJHmPYf
	 fm0Nqp6dJZ3CrG1HaZ1o1hTeWDnBusL8Y1Jh6oeI/FpZAGZM8I2hoxP6iWH6jDhkjnBNB
	 RDY1AcMZ8Lt8W+8CsXKtN7l6KmNaGkZ5v1ORVqnq2t6LsElRsIesn5w/3bYvhDfc4z1Tw
	 vVWOERuBH8uddIwCyoMlQuWaI6EFmCDn1sM37EJ/s25UW2WJbdfFC0AW5dfBW//NRhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944500;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TyO9YTky0Saexf45ZCVHLqcGFDw33dibBGDMnFRcf40=;
	b=leFz+ukkuOWpuNTPqw4cNUI4Q4gxw9xV6HLt4rsC1cFtPaUg6MLU1LMvesKUbbbAkH9/
	 D2w9FQKPYu+pD9rlbIG4Vd+MRXoW6DVPx0nm92LqDLT0he6YJTV1IKM2+NIrgCSc7Zzbt
	 ReXxW9YGEtAPJu3Oaa4MyyA5ADR6q0kgWc1IqRh3yKZqz84CycYypXgcwFLJOKVZXZfpN
	 LNJXtHGC2Z8GkBpzz+Y4bnh+BS4Nsx63naLh8jG7EWrscO9s9uAOlqbBZk5xgj+CZVFJc
	 cH8YY7/XlAsZCztOw65xDOQ7Z2wFSE9bPTQmjeNYzUrvOiwYrNzqewumBuLOlQXg5WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C1560A2636
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 09:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C1560A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so8582283f8f.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:28:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944498; x=1796549298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TyO9YTky0Saexf45ZCVHLqcGFDw33dibBGDMnFRcf40=;
        b=zrVyr53GOgc4/rQKy8UAI6klr+yfSLTkV81zl6IEUSxP5na2n3RmIWqVY0iVA7L4Nt
         eZSNFJU95ScofxubvEkMR0eqbyoDmK0KHmzz2ZFQHLbnwci0mo8t8Q/Efku3PXOIrUWj
         eDr7RjPgRsUvuOl1Khtl0dKc6+5HBpL0Qd8IbB0Sk76rxu06BiPQKbfZv1k6CuNbJu4S
         gqyfXOk1RaqhGuQPYuTGMqJP5dLyR2s6NG8HT84eB1ltjELp87pviOkRC3u6/PVNOkGq
         1ma9v6jbeDe8qfg3W63PjkZ0NEGOO8KKri4HDpoAExMt+AV6Rl1xAAWZw888/HZevjJ8
         K+lQ==
X-Forwarded-Encrypted: i=1; AL+hErEdguX9plRrEgWX8/WrIHYUbcK/Ko8TlzT/75RhtqXZz1qceXTaEym3Bmo9+pwQibfxErTghzFd8Ht3@vger.kernel.org
X-Gm-Message-State: APuU4Z+8SNVAddV+A7N1GRhfuXKBHIzMqeHO4gTCTqgHTLb6oXRHDz+c
	oCUzi+A87oaODeCPkEoms16LaukasPJqYAU17c1ldwEFiVlNM5X69iGgICYkynVA
X-Gm-Gg: AZFdTZcwZPW7R97jzMChvKD4xJToTdESV06oml87oCZKKAN03HSdFzo0+bnEu+fgmQ3
	mDvvCQgxBNmQFEKbvPvyc3/MUrEl3rjjp+EEF9dnbJmyrdNxq8tmHNFFw1JZyAnxQ/fSlDw3Q+N
	wadZbtWDqSXtvFKVV9SGgDFg2iFRXhNpCcZFkCAL4M8G9DlJVivNfwCtiJhYhFqklVoCAY+VdiV
	3UHTAnj18hxBCHF9vPEkATSwx74ll0459XJygt/WwCwmsQABI4KXxMG5ukeRFXCnq7tkaOAEsuo
	hScjjkVNaRQd0BH9Tattfnna2RovPaF2zlHJ+glictO2XBEPNZBTXrqrxN/pAIzo6dOm5uHIsCc
	SIe7m9No67tbgw+r8WZaIMLkq/3vy0shsddd/kjZPJBYiAdDHST/rmtXdCgviySwjUxKn0H5DjQ
	1eR9csFEfZNfQNhF4jvZqspsjxi0a4KiYex3f+0t2ZlaaRKtTPclHmQ0fpAuwqVe9zYP/3tRSnu
	vkg4fqdcqj54rnePFK24rCrfyFl9pcRAm2NW/0c4DlIGSqHGz0qRaSSLxED99yJtzGzCY+ZLpeP
	ESrrW4HWRPdDIefVf5KzYrjuNoGNXbOPsagzlH+t4iqPC9tr+o3U0/iT6RkkePiJhbj/s+S1auc
	ZO3euFxXgY/jXmsV34nYmZUmgyLUf2xMqY4vmS4AZHrmDqg==
X-Received: by 2002:a05:6000:2c13:b0:4aa:874c:a1c7 with SMTP id ffacd0b85a97d-4abb86ed79amr56734059f8f.43.1795944498511;
        Sun, 29 Nov 2026 01:28:18 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:18 -0800 (PST)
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
Subject: [PATCH 9/9] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sun, 29 Nov 2026 09:28:10 +0000
Message-ID: <20261129092810.146043-10-tanure@linux.com>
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
index 72bfcf77afcb..46e5f380a272 100644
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
 			clocks = <&clkc_periphs CLKID_SYS_USB>;
 			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
 			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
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

