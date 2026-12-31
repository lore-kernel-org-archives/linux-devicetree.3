Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734924;
	b=ZzAqmZLfr5/kj+jCoJKIv8ztBV1I+ZQptp1yh06jMXc+k/R3efZOOZ43amayFWnFrjMx
	 bheQttCG/wgV01mYwGrAVwz5zF+q0s6deYo+CE4nt/DZLkFAOVFm6dfDa4ntC9mvrQeov
	 QTU9Vg3dzLv0fRhXb6QjpxNHSw9qeEE4hztl3okmzQsHbLI21ZKS57O5qzW5V6yna7WcJ
	 5XJbBmRvSRWhsn18LjtS9IKKmB/D2vu5KnA71BLZ1xUqlT4tlhf8sL8jSa7CCR/Sor1mP
	 bSq+kdy8EqpGoxsky+Tq83WJU04pDOTyJvDZshNx+d2g4sGlqXOChPeeSDicaCdPUKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
	b=ryLKm0WXUWQsg24dzUzUcdMW0aciQYq8kaKSb+9WsnRkaUihZe1p1V91dmGk9QKmPCzg
	 Ik9W+ZaiIMKgjEq181qhBp2sBRiuaCETP9CI48Gj0U52ScVOg96PqknP2k3V7mcQMGnWK
	 kUGNljQcIzAjIm+kjTZDKMTZLsRv7qmOV17nAm4xeq5qG6VZeNGUTslm7tFo/hxcIM494
	 Fp8xeq6YxG1/7+qQg6MOxDoTaGoZ7HwCMukFT8UFc4eGfLz7gTy9lUJkYyq2qwa4P/eqR
	 FFTFE1c0EZtal0kftwsJ4zatUumhwXRM5F8HnvN7iTRNtZtM0thLO4TSH95Qg/yOJVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dq7wOZoZ;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EEE606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 16:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5EEE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dq7wOZoZ
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab8092b33so12376651eec.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798734923; x=1799339723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
        b=Dq7wOZoZKLAJoKax2kfdEI/FG7BNfsp8/6uf2TbL8Sjk2+QEdAATxXv53Uuopv+46g
         uRPCMFuMYEjWDVaP5k/JaujuLf8UrboLrNLhTSHoxo+RvzG85O+eb+cLWvDJD/sT8P8t
         Ipg1u/468bCI5tk7/S6XTH1j5AaGL5bvAFFIYSc8z2OVuS1wDA/LYfNAGqgb0Uzh0dRN
         atexhVn3n8lXfoWLe6IeaBlga/qMmSw3UcuQPi9zBp7QBeO3N2aCBQF0JeLH2ht+W4/A
         pUxGf1uutq4WqiyK/z/No1rZa2Ay2mpY0K8hpLjOJjIdb+tS0wrgGHrUcPnsUNhiB1bz
         qndA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734923; x=1799339723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
        b=oOJge2RLpTryyiwc4V/HBvmQW2CMp7u1PhyoOcNnrJvJQNXsTdbZYGLKXUToZsSMuy
         JY28E8SwaaPb2dWHuX0UvQCdofaW6W8rhbF+JribM9KAMebYWHvgmN35daKuG1yywSgO
         Hwd08V78a5P0FPAHOo98SB3boOSb0Mf+9Y6a6HW6/kZ8MsTXSelQix3CxYMERCeAekrD
         Zv6OVKDQDQt/4dYNWlhgwW7gwyQJxSIyCBRatQDWYmMvSmyCm0E/OA+/lt4RCmkDpnqK
         uTPRTAaugq59rqqHdqzziiCb7D8qeZrLaYtVCcf0RUvitMlA2CcD1q3P3xXx3MIcFXjP
         qYMg==
X-Forwarded-Encrypted: i=1; AL+hErG+hyrd1kGNdgS9DnBcjc58nP9taokAXm24fAxBg5qx9Wz/rcRkjbDcoxFY6/F8pUFQSA5E72rSlWRQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHfykX+t/XQpP/VE3lWYMNuIkzqxt0uaCTjpjMAPBfj26mpy8pj
	R9lGxHPwC0fnybOKtPEfR/PjusUJbvtYd3uyWRAv5R6bqJhHs7tnThdk
X-Gm-Gg: AZFdTZcVP3DQKplH/uwS80pRIzCQQT6AYNPcZjy8/5+ezLIcWwF10zBNyoeSik7BCaR
	XFhpw+1m6v4kdj4zibvqIwfkgw3FwNYOwQAEhsyazUL7/vvMf6DwmchhKfR3o2MEWpZitl5bJml
	4KteXKdDkNmNfUrcEN6YsUL02VPP9eBXvP2QEu3nnMRcys8fbZS2Q3z/YL0qU5wauJBXfMBabwa
	+rZIx+oG4Hffu/67IPoGh2xASrLC7cjCnBLjJDJUxhu3KqWmfFm12CRZ6AntelwIa9mcAO5ojWY
	55YATshnlD/SbNbxNCanrBgIBlwN2GaC9UG3RRl730gGpd6SsjFp2pQF+M2CChDOWO0fvtvbEm4
	BPBv/4CIPTLAYEiJkYz0B6ljH7ateiLAkxCQv6HgIMPaqow9sZoCQTj+JLNbiztSAox8D2wBtnD
	cQ/DtMcTyUxbgyM6w00m07yA0Z/3PuuO3sJkAVE9KqH/3V/AEG5ZBGl2FpaOfnjTv7VLGOb3A5x
	5lCQdTH09pjRsiE3JE2bCD+flb1noO44zIvVz0K5lhOm7ZcGSFzBWVJX227kj8m13y9CulJ8kFW
	J8JDuISS3G2xa7rFTyM9gzPhpB0dLYuMSbhmgR1wBaO5XNprYPzn5ztnJAgh05nYUz7Mq6jITcg
	kohYJIZIL5zDkmTp4pLcVprn/JQQzmnjgJQ==
X-Received: by 2002:a05:7300:f60b:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38b27958d57mr41316142eec.31.1798734922574;
        Thu, 31 Dec 2026 08:35:22 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:65b3:7295:2197:5836])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm54705107eec.18.2026.12.31.08.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:35:22 -0800 (PST)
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
Subject: [PATCH v3 1/2] dt-bindings: media: i2c: Add OmniVision OV12A10
Date: Thu, 31 Dec 2026 13:34:17 -0300
Message-ID: <20261231163418.609454-2-franconbiasin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231163418.609454-1-franconbiasin@gmail.com>
References: <20261231163418.609454-1-franconbiasin@gmail.com>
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

