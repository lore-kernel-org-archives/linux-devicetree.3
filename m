Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161116;
	b=KEYY/7I3sMGBH7QmPVT373gQoVsvg2sftAxmHV7OdE9ZrUGUQNhggjUoeP3eMbj1kOBM
	 svbGwvBlvgep4WXkmdInwqezB94q+u3n/y/AP2eOtiHQaVbW4FoYMZDnKb16BioIGresC
	 wOCg3jCuHW7PhkGl9Dx8kAuj6GkHbNnVpthUMB6TDOwmPSTu+QE3yulMME5yFxtH+BrZb
	 DXkBgUpeZ7FsHG0MLe5VnnCA8cdSohhTj9ZT733CayDRba60m0qzfEu2OFAV0AJRJjTI9
	 syulNTWijzayDj+sjOeIqjGO4iaq02I6kjMlnwqntlEk5yjk0Ozh/7ydde8avxDvsyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161116;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZZnnnLHHD02LznzKIvdUVs1ZvZL/F720OBXjWysMqRA=;
	b=nb6GMdZqvIKrrvkRrwIwNiH0GS0lU42t7WZ1JnvSVgV7GBhlaxLOQ4STpK2mPbH96ncO
	 Qc88/Ty5jnF3WDy+32D7shd7a0oRb/5sGPk1IG1XSOZ4MEdv765bQPDqssR7f3rSZd+7m
	 +05UDtyREVkP8iO89SigYMqRCzCHJKOJOQclED976pzyGhkeif34FwyJCPtGdDUS9FjM5
	 raofp3v48vqYkiKJyeLWzbzUzSa+Ku//F6MUmingy+lrGct9vwjjRTYZwvrIRUt2/5d4J
	 9leA5F25+HRIWsvLflDdPLvzXcq50rVhvOSQ7aiuG2/kZOCC7I2z3R3pfwstqwf8mLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76725606A6AF
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76725606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so16546595e9.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:25:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161114; x=1797765914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZZnnnLHHD02LznzKIvdUVs1ZvZL/F720OBXjWysMqRA=;
        b=A97Qrb0ExjvRQXJrSB5Q2+Re+rCzH9751KKM+0GmpJcT8a6mjwpDL6uLQQWSbUfX8L
         qrhlhwby10mS28+t/qdbrIw7FLREpj9zxTCA8lgSwTQ8Rin5M1r941qk1u5WAsvSBMWA
         F5KISISaKuNGuGqA8Ka9tS95rh3gIjJkjx6gK5Ifou+Xi1gM0Fmo71Hi+CZWHxhmexe0
         7JA56jJHX2HEotWwUfMl5+WkFbSVVyeFD+ZTS6zhIbRuLKEuNfLYDtCRdxR4cDPq1u0j
         lNeg9lAwjJpTyYMJtyp8jiKzaEG3QevmHeM7ccJsuq6gYVfeQ04cxRScv4ts7R8dyXq+
         wnWw==
X-Forwarded-Encrypted: i=1; AL+hErHj962piwCJ9BXksQSej84wSW/OfoDdBUQ5SpYQFt5DhH81fSL19knZaPkaFIMqleaGPjt3/ZnuNfdp@vger.kernel.org
X-Gm-Message-State: APuU4Z8DSlqlqxYlty/YUvSogO0/TY0zLZT9DI2EmMfoiLWwWioYuXWC
	q3fInQxIDlo68PV6MZpwSs1M/4OU2kZ5M/3HHAxc/WxoEgeJUaTes3oo
X-Gm-Gg: AZFdTZcY+RUnnh4SgA0zumbWqXrd3G2VEUlH6jePpNCZNWIZRuxIaFBCkNpNWvVdIFO
	CnyP5pUIXnmTDekmmcRk1GU5hQ8gZIrTZ77B+T53gdpSsY0nJ3Gd0THJuagHKvBrk35xwkkNCW9
	uE2eMOvJ4fur9ZWD9rhlmURSCUPlyLbwgpufGbzKqA2emwVlkh06Q5XtMkorylIzt7lzRqKFG8w
	arEZ/9m14dZyKgfdJT9u8lZxrgE7OFVLrJCiEgwwpC/oR9xYivIosx/rl1Rr2D/qNB6f3y2YmgU
	4ZKHzvjzF//a6YSbvaZ/18vRs674+a9C2Qcgdr4n4igAh3z24Bj0eVZDrC1YW1jLMaApzKfq921
	ikYHiL8eq5zcFCj75i4RqFzADORkKNKarPCwdh/FXtWR5GxYkdLGiDZA+cLTg+UDGcDVf9rZaoP
	6xB8FU+6ZPwjBtUvwoxPO1RwEKcpXZUhr/Tun97hwqi9YLEoAQ83+CkFeg53beV+UZ/NjDnEQ5k
	O6Sj9FThM6Ly/4mJrs47BusTVnQpnNle8+PgHLyLHrT8D970QD0QkoYeXErcfUexaBadyvNaVbo
	UV0jTU5Y3HeYim+PsCwu9uPCpfs7IgmPhIbb4y3QFjz1whmpsIu5a4H9MdD5tpWPXZ3nieqKI5O
	CLjnxbjZVt+voUujNrdLM1qp13A==
X-Received: by 2002:a05:600c:b90:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bc368a5b6emr54526445e9.16.1797161113804;
        Sun, 13 Dec 2026 03:25:13 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:13 -0800 (PST)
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
Subject: [PATCH v3 03/10] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sun, 13 Dec 2026 11:25:02 +0000
Message-ID: <20261213112510.961141-4-tanure@linux.com>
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

The Amlogic T7 has two USB controllers that are not described. Each one
can be a USB host or a USB device. In the host role it is an xHCI that
cannot use addresses above 4GB, although it reports that it can. The
driver must know this, so the controller needs its own compatible.

The binding allows both roles, so that device mode can be added later
without changing existing device trees.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml

diff --git a/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
new file mode 100644
index 000000000000..7fa0e5e784f0
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/amlogic,t7-usb.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 USB controller
+
+maintainers:
+  - Neil Armstrong <neil.armstrong@linaro.org>
+
+description:
+  Dual-role USB controller. In the host role it is an xHCI.
+
+allOf:
+  - $ref: usb-drd.yaml#
+  - $ref: usb-xhci.yaml#
+
+properties:
+  compatible:
+    const: amlogic,t7-usb
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  resets:
+    items:
+      - description: USB block reset, shared by both controllers
+      - description: controller reset
+
+  phys:
+    minItems: 1
+    maxItems: 2
+
+  phy-names:
+    minItems: 1
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - power-domains
+  - resets
+  - phys
+  - phy-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/amlogic,t7-peripherals-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/amlogic,t7-pwrc.h>
+
+    usb@fde00000 {
+        compatible = "amlogic,t7-usb";
+        reg = <0xfde00000 0x8000>;
+        clocks = <&clkc_periphs CLKID_SYS_USB>;
+        interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        resets = <&reset 4>, <&reset 6>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1

