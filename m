Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436792;
	b=VDURvQcbJFd4Hw0TvDyd4DL0IJhe/1tXsBh0l5xFvmSwZ1ANL/cXxoXBvZO+l3IHB1gD
	 D6JlPoVvTefZXEIvwFMoxvLH8QWA+7RYz/ahw0OA7lnChlIzzixk5Ey8vcg1G2AzWRMB2
	 pGgBK2CMXoybKKqIfvVom4u7+iH9UgGdqNPURnpt53lfpoJd+fhqSdCSOQ3QHAZTCpOPc
	 7+ktJU2FZ3vE+wNm2GtQ5OupSAZgsjUM37cdGdaiFQqh56vTxztetwCwX75iy/Yrpv0ck
	 JnKBlmMd8bF1dYKiqNzK4RaDQyubBA0eBn6S+m0xY0EMzx8nR7kjUJhO0DPObY3J1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
	b=jmVJ+6F+QtuUfNfO02bT6ljA/9C/GiHGE09jSWG4wH36R2j6ZD1NqpUj61pzxjoJy755
	 nDIZGrCJ1lpMpDvA1g1NHlew54lYIRLquVfvO9M92qrx2BerTHWTo2LImpiZ2PjcWamwC
	 /cGJU3TYArXEiB7XVhg5/SveWqoMt173w2I4KuaYDSI6f5r7BkFA1UJAYv4vEYVEjYV95
	 ydS9nQfl4a8Co/IEunNJbpJ5eQSahkyIf1iOIF2APfjb/cJPzccE1HfG4HPjSMY5IRuzL
	 z2jzuHLoWNDznJqT9NmF0c5DFzphTqBIB+wliZsS59KZBgr88LwmC2zezBSDGIvo+4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uk0d8gVx;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6773606A334
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6773606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uk0d8gVx
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39f43238fso1394133e87.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436790; x=1798041590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
        b=Uk0d8gVxxIHN3OMwIHU49nEZGjLSnqT6hl+IP2i0st6X0ElVd6wXvhsOMtPZXFWE8X
         1QIdLDo96JymucOeoxLnGGtv/ieQSrayVmbyAOyE672BNDt7XTqfyaN9+T3E8xvKs4Px
         fXv3LKEpm6+7Tz527mUtkCMls0Tj+ek+I9NE/cjEmwzj7KAa+X5KhCOPem/BhkMItM8P
         jBumooGlivgCxdl1ewyD7Jc22D2Jnq9iuze5aXJ12onc0JBrMGw3rrNSSxdkOKYEp7dk
         csLGdo82EjiGfWeqWUEMRMLzbvgMaWM1kghfh8HsFWwgmeQBEfjJaRpvCHIIqYZwy1Gf
         SgVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436790; x=1798041590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
        b=aokwmuQ+BnTLbshJOyjP3A4AL1L7rcakMU55RGOnEnIA4fpkrUNq/rJzduj3GUSx6X
         +1DNe6r1l8rLq07eduTc4Vzzm2kDOLHwXFSqe0WcN3DNQw0Mz5aO7sm8nONVJ/t37XVC
         dMhVrbcCT7yl57KVDwliG2qLvlvSJQ2sS2tiv3x+KcjWDRulU9pZLYSP94FYxX/+Dah1
         BB5zTf3Fa6zK/uh9KTkc10Vdjw9tIOedNNSy4xB09Mn5OEeMm6z9TnNw4bElPPMBaJFi
         vCQ1izbR4mMy94LW1o8rk1aq27rbcgSDwuAMw23iQzMfl0zWaVSCTxJPJZzRxF5ge4/5
         qb/A==
X-Forwarded-Encrypted: i=1; AL+hErFRM4Ma0z0mCVcgeE5fUxK9A0qd9DJeRmTXFo5w5hetYvMD0rEHrlFip0mrOU1a28itMamoQHoGlX1J@vger.kernel.org
X-Gm-Message-State: AB4q+uHymQ8vQNOcUgxHWSPjSO87/R50XGVvRcr7BHg2tkWyvJQIQNen
	ldc8sYgjrF3s7NH3f0LmWN+5kA6zKpOnCLyZ3zpK3AiEzTE3TwD+zg1m
X-Gm-Gg: AZFdTZcaJ71RELLG2xRx6Mm83nGqzpZ8KvPnXMkknteuNY/fbBVlAgbsbEou8llhefp
	W0/XF36o5jea7pUiup1PgmG6ew60dMeCrEmF9YhH21DiPA/aU9vjmxeny0GjlRf7tkcp34o2UdB
	8HiYyEapA0jNHkS2kNDPQHykH3EISTuXWmCBYkXppbJmtcvt5swfRpRD5raN/zHwBstJBDMsTw6
	TfWZcsDWycf0CIU0M2p5RoiLSybjDCWMwtxYxCE4LUZufixPomnHxaPAoHdwQUYFh6Cp4j0g6PO
	EiPY8a4+FoVQVXjOVyolqqwWVrWUg2x5nATVKnNFIGDO+EdNiOQASiLjqsfKAi8kQSClaPC16vx
	ha+dFpIxbkKmfIXzZuk1sXLMatg7fjawLbRtKhoLYCORUizmcsx9BmgqgnK6PcJhqgg/5TrGmB+
	qC/oiYjAXCzXv66h53IDCcZaASLsX6DSvxD54VHlbyvf8dW4RSmpjzuMIg78NCPEzW8yS3rc2nD
	BZjEcRNJD9INLfuJpM2Lkm5nHBvHh1j9dk+B9POCyxkMN8CXz99riw+brkOR+q62fER3r9P6r6V
	5wg779TzZXkGG7X1ZJ22EuEU7Sn3kyO2QeG6N/ZgR1FJwT0+FS/a48xqvePEsxjEc3gpYn7Pm9x
	kiDJcm6oEduuMGuMf3a4oMHNi1nQrcF4=
X-Received: by 2002:a05:6512:3b8e:b0:5c3:7faf:fb14 with SMTP id 2adb3069b0e04-5c54bfe9503mr974992e87.40.1797436789868;
        Wed, 16 Dec 2026 07:59:49 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:48 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v9 1/4] dt-bindings: leds: Document Skyworks AAT2870
Date: Wed, 16 Dec 2026 17:59:28 +0200
Message-ID: <20261216155931.420378-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155931.420378-1-clamor95@gmail.com>
References: <20261216155931.420378-1-clamor95@gmail.com>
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

Document Skyworks AAT2870 LED Backlight Driver and Multiple LDO Lighting
Management Unit.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org> # for backlight
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/leds/skyworks,aat2870.yaml       | 124 ++++++++++++++++++
 1 file changed, 124 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

diff --git a/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
new file mode 100644
index 0000000000000..26e36803860ef
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
@@ -0,0 +1,124 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/skyworks,aat2870.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: AAT2870 LED Backlight Driver and Multiple LDO Lighting Management Unit
+
+maintainers:
+  - Svyatoslav Ryhel <clamor95@gmail.com>
+
+properties:
+  compatible:
+    const: skyworks,aat2870
+
+  reg:
+    maxItems: 1
+
+  enable-gpios:
+    description: GPIO connected to EN pin.
+    maxItems: 1
+
+  vin-supply:
+    description: Regulator providing power to the "IN" pin.
+
+  backlight:
+    $ref: /schemas/leds/backlight/common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      compatible:
+        const: skyworks,aat2870-backlight
+
+      led-max-microamp:
+        minimum: 450
+        maximum: 27900
+        default: 27900
+
+      skyworks,channels:
+        description: layout of active channels, where each bit represents
+          one of 8 channels.
+        $ref: /schemas/types.yaml#/definitions/uint8
+        default: 0xff
+
+    required:
+      - compatible
+
+  regulators:
+    type: object
+    additionalProperties: false
+
+    properties:
+      compatible:
+        const: skyworks,aat2870-regulator
+
+      in-ldo-supply:
+        description: Phandle to parent supply of regulators populated under
+          regulators node. They all share same parent.
+
+    patternProperties:
+      "^ldo-(a|b|c|d)$":
+        $ref: /schemas/regulator/regulator.yaml#
+        unevaluatedProperties: false
+
+    required:
+      - compatible
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@60 {
+            compatible = "skyworks,aat2870";
+            reg = <0x60>;
+
+            enable-gpios = <&gpio 139 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vdd_3v3_vbat>;
+
+            backlight {
+                compatible = "skyworks,aat2870-backlight";
+
+                led-max-microamp = <27900>;
+                skyworks,channels = /bits/ 8 <0xff>;
+            };
+
+            regulators {
+                compatible = "skyworks,aat2870-regulator";
+
+                in-ldo-supply = <&vdd_3v3_vbat>;
+
+                ldo-a {
+                    regulator-min-microvolt = <1200000>;
+                    regulator-max-microvolt = <1200000>;
+                };
+
+                ldo-b {
+                    regulator-min-microvolt = <3300000>;
+                    regulator-max-microvolt = <3300000>;
+                    regulator-always-on;
+                };
+
+                ldo-c {
+                    regulator-min-microvolt = <1800000>;
+                    regulator-max-microvolt = <3300000>;
+                    regulator-boot-on;
+                };
+
+                ldo-d {
+                    regulator-min-microvolt = <2700000>;
+                    regulator-max-microvolt = <2800000>;
+                };
+            };
+        };
+    };
-- 
2.53.0

