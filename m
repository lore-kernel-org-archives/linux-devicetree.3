Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071463;
	b=H1bQ3lAsYDUkeSICLzWjoMVEPCT78oD+Me8TGdADivTEljf2fzd7hZXwR0LVxEdswvdU
	 M65ZrsrypftkxWzxQwSNE+rfHS4xvrijV6kjAsZSHQUbilARHwLfoT1Glt2+HIXQvkD+h
	 97LhP4edKpEHF/oNu0ntekElf7xalsAdvblzGb4NoGv8aIHbBWtl4yTJKjUP/0d/uzvxt
	 CwydLJ5Akrsr/Abvj5a976PUr2ywcdGhBiAa4xXc0uwLPjJ6lk6Ur0qv8jHFfd44/qMsg
	 pgy0KxpTYC0mI3l1yDqfVFU2ph89JppiJ0yVwmCpGJ1KWwAJldfQfmD9GUZb+R2wp5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071463;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FpAlRBMRDKSRi0uz7D/mc6epSaVKTXJzb+zYJVd1eiQ=;
	b=uu2CQ2eq3CuExJSj02QLYokb8YuaRluqU7pS4Y2S7Ueys2eWRX3B/mzfvULHH1qHRPPp
	 PD3jbMnvewagJESChGJbOHS6mYK41364ZH8FyzZDJ8riyHzbC2oXuTrTMaIpAg56feQZV
	 nadZp7KtnZbFdLjDiuUwkvkv+mSJyCWziE8XDWt8W0OnlYoLPMV1UgDFHcqH/B5ZXyN5u
	 LbCT+KVA6Pzs2xUMEUnKXousBsPqzi59v+N3g0rgcHE+XdSHiwg3MslHhWbO/CdaQuSBG
	 hTvvEz8inwnvfuuScwkKqhxldV9QX4tccL91Qvl+oQRTWv2MY2RtpuaZh2gVv0sOIoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA63606A6B7
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA63606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc373b574fso408355e9.3
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:31:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071461; x=1797676261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FpAlRBMRDKSRi0uz7D/mc6epSaVKTXJzb+zYJVd1eiQ=;
        b=iDEculDK4WFZFVxOxaWso1Qg+2Iw7f9HBmB05xnSXcXAn8rOijCTsdYlllEAahkD6x
         kR59hpzX9wxzLHMjDpyvK1MFFN9QXy2l8tf1vdkZGzdI1r7cjBSRQZWDXHaRy3qmugKR
         aM9I4NsOt03xLjgZg4SKy4NyCoX+PXTm2bdvUsEO5I6sYparkJvf5ep+YxlUWq8LiYWQ
         rcaCoAypUXcPhNe4Y/kbJUTFkVIK4VmXFiRE+2O+ztTHX7/x6LIOuEN4xaSjN2Sw9j2f
         cHDTkNX6jQ4iHrAABxz7u2VEKxoqMUrDapT/MDj36zH+M9spQ7bSzPjCuLT2a/IPnMH9
         4nYA==
X-Forwarded-Encrypted: i=1; AL+hErGYSNjHJLNUf6GVmHLLTsMtV5KsMjWlKr8nBKnP28hmk3CT4gQLh/DCX+MeoUw0azcwoloqL3pvIxQE@vger.kernel.org
X-Gm-Message-State: APuU4Z+0GZ7CLjB8H3m2rEjgXHE4zM3SSS3v0l9MPlXuIfiQPKebnKWn
	FW8F22Ru+0M0TgHtlcOY48sIj+DEuM9a58hY5pYSqPgUP0BPg9KYAomt
X-Gm-Gg: AZFdTZcPtHeOuYg5/kR7QYuh2U/cH451ZzbK7nT/gArP5Kv+F+tw25mf9KU7gypfHSD
	kgaoqyJGd2yivKk+TLeD8HmpXqN/LzljW+z6A9RMcVzI7EFMTpyuLKxXajQXD4BSft24t8czJxX
	Kq/d2vL43VUbtBMPhUR1Qr32/ILNuBDRhI54f4SHkkPqBBGVwoy0InkkCHC2EuUiCwmTR+l3ThF
	HvYT4zbESwkrpb1GTZsMkSqCInrTAVui1C4uaWTBQ1sJY2Vwn7v94Mop6X49VpZ/HXx0kXMcxFf
	PiQUrW9lpUuC7otqP22AyEPD5ZnsxXtclMe4G/Ync8dRqTexgldW0CwJBWz+3A+yLi2MYIdsB1Z
	oAbPI+Kh4upD2FAZ9nNheY4A65eois467B0baPvoWWL57q/JDmdoBc2NnhqAW91SVxCuB6CuMOm
	zH1TxDhKYZcj8cJ8urKr8xiw8/jbglFaEmZ/XAuyy16nToiA/botS2uQmFThgaqa9upBCCm8UmM
	IUJysskrqRv0nd+2syU5OXxYTnkVdE1sqIiR9+HzIBzH6dHDgzjy6CDNJ9cZzsgFh5MQ38hdNaG
	tNIdc4p94tlD3+McyfTb/G3YjIM8PyY6Ua6IelRrw1sDCq4xdDNU+9jtY4B6nvP1gnHN28lVEXJ
	7gWzoX9ka0wVH+VpJ4xEBEyij
X-Received: by 2002:a05:600c:1d0f:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bc34d69683mr20398195e9.34.1797071461418;
        Sat, 12 Dec 2026 02:31:01 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:01 -0800 (PST)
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
Subject: [PATCH v2 3/9] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sat, 12 Dec 2026 10:30:49 +0000
Message-ID: <20261212103055.170862-4-tanure@linux.com>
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
index 000000000000..a84e1218d1c7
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
+        interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        resets = <&reset 4>, <&reset 6>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1

