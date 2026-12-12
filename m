Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071461;
	b=ZBzb7fAzwN6JK1NyD46wm1PvY1103CI7O3dC2ft0oIDaAsKYWcPY7OQb7H2hzQYfqjqv
	 HXow5h5sVOwFloZUbrWmGjVUmJZBx7tbxeDU84NOjC6f4hdxVfTW9656q+R0fE1exPE/4
	 bY3gwgXV4b9bVgxssCT4nhQtKbod8XtDXwYbo2Wszzz0Y9HP5paNlKfDR/gdk/OsbVykj
	 svytoHKGv+GBwd1w9ChUu/jtd7sfuIt8DNcfJNKFhMJf+lUYdtCZVHdVVnC/AMVhuok2+
	 WXbAxlzwh51acTTYavwiIfWfievHbJLt7mDY6ixbKCLc5hQWxEjW20VZwMkCN+8d2IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071461;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
	b=5qZX/g7yuBNEKlqENlpfE/32mdKiy2s/rkrp2CHMm98qgliUTIPc0+OyiMw1wG6Lk7ga
	 p8/cOP+gBLSVFDXhgG91PnvVe+F6sII+UF+J5EQwZVhHOQvMfp65hvORs8OrsjKLr0xdU
	 cp2ESz8yzJeMP/p7zN4dZrIJDTQr8N27Wn6tkDdYiW3uxDdUN7EulHhNrgmKZvrGbuyf5
	 tOYR2w/TSzwa/RISymBWSeXMcMYodDEgApsNokpN2u+nxnIxabwcJnqZzZWFtIr3TWJxW
	 ZxKgT0XR1vE1LrWT4ljSxvqhIIPotzHXULexdpmVQE2VM3AtjswW38zqyabdPegijVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2785606A33A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2785606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso10393255e9.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:31:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071459; x=1797676259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
        b=pBCqeuBf2Rjeo+i+Mf6eDLYqLENWpjQEQSVgbUuYIxbncdg5HCJ87DBh6vtwNkElMk
         CMh241O3ZCLNWAdKf90DpP3KFO2VfgOPDra6dflV4ZAa12JjoKRB6ETOh8G9XBlUtKty
         8Cb0qlmJbga4WX3PVpYkLJxD3fN49jK2t5Rqevep2T2WhuaMX3H5E1F/UWMn/uDcjGm1
         7/8/iSzUGBhJd/LB5lLeW0swJT2ececvZF8/MvEobDgdDnWWG+VzJSH3v0MLH2vyJ5nO
         xbUb7zAl+3qjseaCj9qFccTHwdLCu7XM2cWpA7brNRAxrbvNLtBVRD7w8Xqv1mlOFqZP
         qcmA==
X-Forwarded-Encrypted: i=1; AL+hErHvIM36XFNmaROMSsnlFE8PyTXfZdCbB0/PX+MyzbKSX9mHm3OpCxC02K0qfDi/DGKxc52upATiJJ+f@vger.kernel.org
X-Gm-Message-State: APuU4Z8tkesixaJG6RD91ppQ6AvN7zz9dm71dasgwfPP8ZkSTfUrJUGh
	bsuXOwQ3mmvY0RpEUCYLMi3NtiZP7ShBbMwYW3iWkxowW125xi0dybwc0u5f4GYk
X-Gm-Gg: AZFdTZdZZ92KOa1mLLXR+5BexZWbMAbZioad4Y7ltYecczRwvHL+ANtor70qJAqfAVz
	DRaZIQxWYQb0HsC4FNO7deQMGPcrr7w24YQbCgl/FXSPpO6mbVu4k0M8ovWMRxqjOWqo6kD5PmY
	rtFRVt6kH1aLUZ1Ww8vojGUT8g+YupDSn5IDHfjAUSSQoDXOrVjw6dKsVsOKxXQoxGbxfKlndIp
	ItS4rceufXi6fSS5oRIhYRFP9RMsLhxiJsEreqcOPxV94AHZ3hWWewstFNZEUnNtFL+/cqZAa6o
	cKFx6T5I/wSATIlB2xlhMTBL+d207V55YOpo/y+aKmwqNS+owG/QNQ6fA9NAH0XzxbuIyNjTqmA
	1RQrPfxE2F9tB5equXKfwMNhhDCRBAMPa0MixnjmDOik1c4byLLFU8/wUXTLK+YPF+R4Kf8G5ZB
	IO+/xEjnjYnNILBwc7Iix88LFbfQiJzEDG4rQSAk8i6TOMVe3q07+qjpfEi9shC+6hME9wJWiyG
	Cxor5gt16rQy6cgztWOACWJEDbV9DSMy8bPBk3JFnU9WBb8THQqGi498J7juq3sU6+sWz7sLIrO
	V0RD/mDRLb0EORmJG4PEOSNN5wdP7nDwYr0wPthxeYz1Gm8vjnfE/yaziE2h1RZ1mAFQRw2zleu
	CuOWzX21U3DdVW48WY4YG3N3g
X-Received: by 2002:a05:600d:82d0:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc34d95228mr27131395e9.33.1797071458935;
        Sat, 12 Dec 2026 02:30:58 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:30:58 -0800 (PST)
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
Subject: [PATCH v2 1/9] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sat, 12 Dec 2026 10:30:47 +0000
Message-ID: <20261212103055.170862-2-tanure@linux.com>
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

The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
so it needs its own compatible.

On the T7 each port also has a small block of control registers that
take the port out of reset and select host mode. They are per port and
sit outside the PHY register range, so the T7 PHY takes them as a second
register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   | 53 ++++++++++++++-----
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
index 54058d2e6053..d80821ab8eab 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
@@ -16,9 +16,13 @@ properties:
       - amlogic,g12a-usb2-phy
       - amlogic,a1-usb2-phy
       - amlogic,s4-usb2-phy
+      - amlogic,t7-usb2-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: port control registers
 
   clocks:
     maxItems: 1
@@ -54,18 +58,31 @@ required:
   - reset-names
   - "#phy-cells"
 
-if:
-  properties:
-    compatible:
-      enum:
-        - amlogic,meson-a1-usb-ctrl
-
-then:
-  properties:
-    power-domains:
-      maxItems: 1
-  required:
-    - power-domains
+allOf:
+  - if:
+      properties:
+        compatible:
+          enum:
+            - amlogic,meson-a1-usb-ctrl
+    then:
+      properties:
+        power-domains:
+          maxItems: 1
+      required:
+        - power-domains
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb2-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
 
 additionalProperties: false
 
@@ -80,3 +97,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <0>;
     };
+  - |
+    phy@3c000 {
+          compatible = "amlogic,t7-usb2-phy";
+          reg = <0x3c000 0x2000>, <0x3a000 0x20>;
+          clocks = <&xtal>;
+          clock-names = "xtal";
+          resets = <&phy_reset>;
+          reset-names = "phy";
+          #phy-cells = <0>;
+    };
-- 
2.56.1

