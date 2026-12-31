Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741374;
	b=u/f3aEmnyAoiZKzHGLhep2knrVbwUr0iCNrDda5eBlpd+mryUvx8BxARS++Nhnab1de7
	 23K7E/DwVGx6LsoxSOi0UzbLN7jPr8Ml+5gGtk5t0dCOgjMipKxlJiQtmeSd7bHaX9zIb
	 J1lA4InvFrYQbp6eGenNyr/LbUxCfPmSFd04VXw7dDX2OqvcOWDT0bBW5zg9YNDDHyo2h
	 tmydrACYnEVIPdOS0VxWKSFdEJjo+3kdTm445pWsGZrlyDlSBnZNcoSB2Ff9d+D0TMgF/
	 jXsj2MFBDe+Ym/gdrJYcUt7PVhL0+kWjzG5P0wAaR0zFTkanm7IiPC14zvlCBygj65w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
	b=YqEJWTmyi3o/kTJmqGL+Mn8x2St13uGKntVmMQ5lL9ktiRx7T0lRkzq7yvcGMPz/vptg
	 BMSit336azfm2yDvDiZddYec/K4OldQMlx53nPfdq/qqZLpiq+FHbYhJacZXMIi0im0U1
	 F2dWh2xrzzDs1UWiJSP2ywUcVEx8oOX77rSX71IEYNSQo3UnljtJ2DD/lje5vEG3732Cy
	 JMHcp6LvOl1SJ/UGmmPsZRkedgRO3RSQf6Twn+T16p/IRfqAPuow6mD8/vTlihsS56t/F
	 wIkmQXbSY4LP50/6T1HttoQZVZEIULyzrUKEItrkuRKVd7m31MORIbkHCdDPmoelqqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smc8SiHL;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDEA606A687
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 18:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DDEA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smc8SiHL
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so9954995c88.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798741373; x=1799346173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
        b=Smc8SiHLeR37kyD/jNTpDle2FJ/6AghGbuw++G3qYItIKzeTu3uuRS6oIhc5eOV4zS
         GJRQlJFYy/FJenMpdKQfAKFUzGiWvawj+SAuoFLzDySfcsUq+eCPBnvSQaaAiabjwYfy
         gwXSfwJGo+uwDBUS1Jc9xYfRr2XNJitTqudoXJwbvyR5OP01V4MUo2H0UDWkNCp9gPJN
         +oxvm7oHkM2bwHYmY78AGEB+HJeFCwnwn5EKLJ5ul6Y+Glt5ZfZUNAr0qM2MXqHoCezv
         6tIwj3xL+KCeepTM6gc85nVLyHaW7TKkB78Pmn6lknu74ODKSPsE6bsk9qQDEU+EFblU
         ibkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798741373; x=1799346173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
        b=EDp9rFYNSnEnEdyGMUQOY8qq2TRJ1CSC3mUuTByAIdjJR0u2w5aib8v8cR91ghnVUs
         HUQk3Lht17CQTiCBmT/eY7+PUvjV4dgllJciqvdOOi0ER7+Qg/nsX7Ty6M0Zw/oUZDTr
         W6zZ9oiMi65O4qhj+SSW4iVYPdNIYQvsQXuQ95n/a7HNN+1Q5agbRAZ3EXGAptCSDkSg
         67JofqnvZuN2t4BdwR+sVlfTix3xnQ2zPWFYz1jpsq1YYP498gVNj4Vr4GF0ZKD3HBdC
         mDTiH+ImldOkE1+ep2yRbiBnx1yr1Q3XhY19Qu0JzcXlqTx2sOoBNAisgGcMdC6BS91z
         DWMw==
X-Forwarded-Encrypted: i=1; AL+hErH34Gy1203/hwA+tKhM6TQMwhEabuVzOdU2xWGToix7u0Z3KLlYWvNI1CUZ/roacA0m4nfUzzGUhMfk@vger.kernel.org
X-Gm-Message-State: AB4q+uGYeKtv0zuG5evZnxrwlW+mk/myO2nToIOVXRd+kBvR+0y19dLw
	X1VkgAeDx9K16C6yUFTTg3cbDCutAvPbwRDR/vxVJuj7UlCaIwGbjCNK
X-Gm-Gg: AZFdTZdA6Blr+XCwjHE8lubucl2vS1NjITHgV5ZMzDAlC/NMK1Cl/tSU1pZ1H1fLkDF
	GY9CW20RL8vjceSgjm99FmX1XSodF5M1IcADg2KKoT/OzGcabFbpGH8px5Pi6GsczvM3/IOw5PX
	H8kAISqfFvFvwHkZk7C8BdBFcK9z6APi706Y1VtfE81sENFGLeh/+cLe+AWbNmpVLVdb1PvIOkZ
	xlOJz3FuTG7xtdHPc027nMqCb5YzzbbdfcHgSPxmAyJhKcBTeqh/Zd7izav1NhA/aRQO+MCegCo
	NGAZbbBQA65z666HqetQ/LtX1kt+GAQi/d2kl+7C70q6ocsINjVeI+h3GV7grGUvdPrqq8XNoqY
	GgSa0nYoY4lsKBk4vbFlNrTGXuWRe4NlzN+eijGvwJ6S8vOQ+6cCVQdfsOMU2WbN11lY4GiIFou
	MYCcc5beCdxuuA+PrF3gcvgQmPtu2U66FlEYxOKRD+OLKUclhppHRr5McxnzROY+WrRvFeUJArS
	eYVwkkICt5xZFRiVLuYfUqEdZxREX2tKQwCCqJJLWybl6RUv6K8O21GnWp1Gs0wWPYy7fHRmnQX
	SF0xOFSJNvM6KKYnXjZo7jpaVTmj0/eel2H9+f8JTsW1MmkCfrzKZ962uRJQFEdIaRkvjpEMxUB
	yZrLAdN6Aook6XTXBvEpkv5L1UTbnN2GUOg==
X-Received: by 2002:a05:7022:283:10b0:1b7:78dc:ad96 with SMTP id a92af1059eb24-1c9b893e7e9mr26575587c88.30.1798741373056;
        Thu, 31 Dec 2026 10:22:53 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:65b3:7295:2197:5836])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm109287368c88.1.2026.12.31.10.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:22:52 -0800 (PST)
From: Franco Biasin <franconbiasin@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Hikmah Gumelar <hikmahgumelar@gmail.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Franco Biasin <franconbiasin@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/2] dt-bindings: media: i2c: Add OmniVision OV12A10
Date: Thu, 31 Dec 2026 15:22:30 -0300
Message-ID: <20261231182231.675655-2-franconbiasin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231182231.675655-1-franconbiasin@gmail.com>
References: <20261231182231.675655-1-franconbiasin@gmail.com>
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

Add a devicetree binding for the OmniVision OV12A10, a 12 megapixel
1/2.8" colour CMOS image sensor with a 4096x3072 active array. It is
controlled over SCCB and outputs 10-bit RAW Bayer data over a 4-lane
MIPI CSI-2 D-PHY interface. It is used as the rear camera of the Xiaomi
Mi A2 Lite (daisy).

The sensor needs an external clock and three supplies: analogue (AVDD),
digital I/O (DOVDD) and digital core (DVDD). It has two active low
control pads, XSHUTDOWN and the PWDNB power-down input. Either can be
driven by a GPIO or tied high by the board, so the reset and powerdown
GPIOs are both optional. The Mi A2 Lite drives XSHUTDOWN from a GPIO and
ties PWDNB high.

Signed-off-by: Franco Biasin <franconbiasin@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/media/i2c/ovti,ov12a10.yaml      | 114 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 2 files changed, 120 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
new file mode 100644
index 000000000000..df9d229c73e5
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov12a10.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV12A10 Image Sensor
+
+description:
+  OmniVision OV12A10 is a 12 megapixel colour CMOS image sensor with a
+  4096x3072 active array. It is controlled over the serial camera control
+  bus (SCCB) and outputs 10-bit RAW Bayer data over a four-lane MIPI CSI-2
+  D-PHY interface.
+
+maintainers:
+  - Franco Biasin <franconbiasin@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: ovti,ov12a10
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description: XVCLK input clock.
+    maxItems: 1
+
+  reset-gpios:
+    description: Active low GPIO connected to the XSHUTDOWN pad of the sensor.
+    maxItems: 1
+
+  powerdown-gpios:
+    description: Active low GPIO connected to the PWDNB pad of the sensor.
+    maxItems: 1
+
+  avdd-supply:
+    description: Analogue voltage supply, 2.8 volts.
+
+  dovdd-supply:
+    description: Digital I/O voltage supply, 1.8 volts.
+
+  dvdd-supply:
+    description: Digital core voltage supply, 1.2 volts.
+
+  port:
+    $ref: /schemas/graph.yaml#/$defs/port-base
+    additionalProperties: false
+
+    properties:
+      endpoint:
+        $ref: /schemas/media/video-interfaces.yaml#
+        unevaluatedProperties: false
+
+        properties:
+          data-lanes:
+            items:
+              - const: 1
+              - const: 2
+              - const: 3
+              - const: 4
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - avdd-supply
+  - dovdd-supply
+  - dvdd-supply
+  - port
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/media/video-interface-devices.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera@10 {
+            compatible = "ovti,ov12a10";
+            reg = <0x10>;
+            clocks = <&camera_clk 0>;
+            assigned-clocks = <&camera_clk 0>;
+            assigned-clock-rates = <24000000>;
+            reset-gpios = <&gpio1 33 GPIO_ACTIVE_LOW>;
+            powerdown-gpios = <&gpio1 39 GPIO_ACTIVE_LOW>;
+            avdd-supply = <&vreg_2p8>;
+            dovdd-supply = <&vreg_1p8>;
+            dvdd-supply = <&vreg_1p2>;
+            orientation = <MEDIA_ORIENTATION_BACK>;
+            rotation = <270>;
+            lens-focus = <&vcm>;
+
+            port {
+                endpoint {
+                    data-lanes = <1 2 3 4>;
+                    link-frequencies = /bits/ 64 <560000000>;
+                    remote-endpoint = <&csiphy0_ep>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..21cde5f4f49d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20689,6 +20689,12 @@ S:	Maintained
 F:	drivers/media/i2c/ov08x40.c
 F:	Documentation/devicetree/bindings/media/i2c/ovti,ov08x40.yaml
 
+OMNIVISION OV12A10 SENSOR DRIVER
+M:	Franco Biasin <franconbiasin@gmail.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
+
 OMNIVISION OV13858 SENSOR DRIVER
 M:	Sakari Ailus <sakari.ailus@linux.intel.com>
 L:	linux-media@vger.kernel.org
-- 
2.56.1

