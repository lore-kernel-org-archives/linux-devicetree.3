Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944495;
	b=HVebnx4hOXZ6ZLpsjMmQQEBOKAMsbd9o/z/uKDjJ6ep2LttzKXiyu+IBO76S3GLGXQgQ
	 zAs/SdyNaI/M1ccm4kml56vBQcsUMcdQWJmE10UqdaJnOLLg7hblcjtWrPu1fQaM+0KT2
	 7lLLXHb5eDPV5qC7W3ZtvLdCj3BS0gI3TaNIn4IYShWHWs8WPn2NuEeSAivkeuMw0cyaM
	 4hr5GL80NjwWaanX361vmCSPDKjX4SGDDlJmmKa4SCXucpZxoDUyXDok0bh+ihy23kqxk
	 zhuS0dvvVehgMyp/RwFzYlEyKHVEhyHCDbcYNo7243TtHJEHaepDRSBdsz/s6mVs0TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944495;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=54x/lpLAezvPi+SG+SqQKgrnjqyP4wST3E/buVQaPOw=;
	b=pbWVG5yDCpp8BJkHm0VrnWUDR14Ww/wKlPc6H80b3xxc2KmY6hdk1GpgNISFyzhxd9pe
	 3Gqll389mjUUyaUQ5vUo5EMsSGzle6l9I4q7LBZO/HOfenftSpnRlvFFOFyzRk75KDzN3
	 alOKBRPiaTPUA80gaDzc9jdVNBV6Uj0ZvcY2h03rhJiQ8ifxS5+TqFMVCFLTJJ5IVZpC8
	 6U4HY7/LDzHge3ejXeYDSl/CsSXW+Ndhrnof23SDCtShDCCUR22fXbSxrgIbTfB8wv0TM
	 StebVeSzoEFBRm3aOH+ME2n/P9gOdBGrP59cTu0Afi2JKhXgdVEz/V63l2MVIy46tGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6F0606A68E
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 09:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F6F0606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso67133315e9.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:28:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944494; x=1796549294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=54x/lpLAezvPi+SG+SqQKgrnjqyP4wST3E/buVQaPOw=;
        b=hP2u+u5I43VczOstUEqnTDluW4vKib+PTITPcx8u9eXvUZ1SqNUyJJB3nLpuTO2+p/
         H2EuTcBzJCWorPem9ePmiLqVdfw2FfXBTuyXAhqRtk71Uw0Zdvj+AklFWeEpFZLzo24j
         oCe3JbH/8RE9wvTdpAtb9NjOcKwI1W7OOyKpA7fdA8qlS3XVZBnGKLM10TW7C3hGogrE
         WGoTp/ubJ2/ZbPfd7ozUlQfkgr/6ls39eeBNAmOQm4QUgvudm/PdN82AzHJQb8FbysR0
         lZYQNQgCTqQgpbA9Akm7YVEFeLB1D/moU4XGxhbElSw96P3BYPWVv/gGYzw6UP8r8B6z
         pxoQ==
X-Forwarded-Encrypted: i=1; AL+hErEPXRxDO/LAE5HFK627jdFTuhzee/29tYPNbQjCyFQ9jcmpXlNNm0V4MuuQHquoVW7lMXiIckY+Zdj0@vger.kernel.org
X-Gm-Message-State: APuU4Z+vIXKhEqBfscvvC2SyiIMMkhNvuDphzE3XPGOZ0zUWSAmyisJz
	cUluAgz7gbvhnAc/kO/Y8+Zm+k8l6U78VK1DmDswqXCQOwYm2qp00ypk
X-Gm-Gg: AZFdTZd6TVsGdfntI66+HfzvdS9UjU/NK2V0HWFSGIwwmjQ0UrfQzXX271wWx4V/IhG
	f6aMECoJB/lXnzL3y2VTT4scyYo0p4WWYE9ese+eQtaOx5qiQIB5+JjjKivV7MzGptXsuVT99y3
	xVVUBw5ddb6/Km4T6T9obGqimUWQUlB/08CymLHWNTcbMMzT9IyJBkOPwC96d5XCwUg62L0Zw78
	TeIH9DcXcWUEYGDyfxLMAoV9yG+LDLBXNj1AZQcjzsATdLKZAl/ovselVOVO9E51AF035slRj1V
	kJyDSiJ9JsdMbGFTHvtMapmM4eu/zAJetmRZdHeq8ADsWDT6PdIx66QrOqv3qbuvdwxTqfS8Jln
	YHg0MTtm6FiVQKGUOxSsL7ktgKXOONYZc7OmAhWaf4fMFGXpLiq4oSj7SuSBngvv2VwpCyOyVzv
	spJH0tqwDsOBAmOSrB4bqbi3b9EQb8p0hHZiB/RYlfxOOaGIHGQThi1oagf6/7Qx4my0+Owd3H9
	DKdPfv6j2czAG5ImjtUjZmJCV+WYp+2qj+7+RgJ/mUr2ijyUloTtgefXWiBcWm2klx407ae4/C0
	N4x4btGdm7cqe59A/9kZOhXM3ipfpWdejuzqppWizUcVlADBe5wxFZ6+9WAIBw7KPIpcRAlRD67
	QfOoSsXUipO89YdDHVWKouQlv
X-Received: by 2002:a05:600c:3547:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bb888098bfmr610434085e9.11.1795944493835;
        Sun, 29 Nov 2026 01:28:13 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:13 -0800 (PST)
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
Subject: [PATCH 3/9] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sun, 29 Nov 2026 09:28:04 +0000
Message-ID: <20261129092810.146043-4-tanure@linux.com>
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

The Amlogic T7 has two USB controllers that are not described. Each one
can be a USB host or a USB device. In the host role it is an xHCI that
cannot use addresses above 4GB, although it reports that it can. The
driver must know this, so the controller needs its own compatible.

The binding allows both roles, so that device mode can be added later
without changing existing device trees.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml

diff --git a/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
new file mode 100644
index 000000000000..3eb56fb5fa6c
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
+  interrupts:
+    maxItems: 1
+
+  clocks:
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
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - resets
+  - power-domains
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
+        interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+        clocks = <&clkc_periphs CLKID_SYS_USB>;
+        resets = <&reset 4>, <&reset 6>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1

