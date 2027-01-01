Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811013;
	b=kWO3Im8X6v4TteqP5k8ZdIldlXNnx3qMZtvemyVei/TA1tsbRR7r8pQxU0PwS60vFLx5
	 PQifUNanmobkQWvN7g6vxKVczpHvOX7awqmhy3v2mEUoW3NEbYhqGEunIwcrpsOnJpfvb
	 HPbqEFupP84IDz3QbsdSEgrtuFmtGIbq9DWwjW3b3Oi3pXhlROuy6rlO1yDdzP6lSXbh2
	 lQc91gCUE2X5kZkjwSpVyVe+/pAMtEJkrCosSyeUalPfNsSY4HFqi/DJRVIQWYIG/pybA
	 XAC3WbRPYdF9gtdhKe+kBWnFES4Hxe26MT4Q6l5NSViNtbMXo3sIT5GtPBxolQItH8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qsngg0IyIFZ1FvGZOGiRZ+Ti6jIEu30wqKL+aoIUMt8=;
	b=VC1xUJ2+qvqdKHizTXm0yIJHMgNxt728iDJ7uH6/80i/RwQcwVUxTYIVRaJHkx3rEruJ
	 kBt54tf9REUxWoRMzDEtyj2URX8MVh248m7DzvrEwxfORgT81Mg7VaPzEUTdT1r/yNmBd
	 Q0zx2RgJM5PHS3C6k978gkWYhBtfq2PFjhyG19vm491IlnV3xmvK81oi18FA5tUS15bZl
	 q/iuDOhAoNTaH1yuEbdRI5Mi/WsDJMrBrJP+CQyHFlh5mkxuo3AiF4fJ7nC5NpsGRMUt0
	 eKCSNhTFr2CwKUZJatmoDPiWjcTnTLVE3umcvw3oYl5Fwd4aCA/7E1IEPE5/5tWY5Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRD2jhqs;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD805606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 13:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD805606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRD2jhqs
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso16185593eec.0
        for <devicetree@vger.kernel.org>; Fri, 01 Jan 2027 05:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811012; x=1799415812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qsngg0IyIFZ1FvGZOGiRZ+Ti6jIEu30wqKL+aoIUMt8=;
        b=SRD2jhqss4g11Xr7f/SrPerUH4BXQQpK4mkJQTmgOET6WtsB52MTGtyp7s4Au9H9wX
         J+NUx9qt/kBOc8V0szDw7mLF4MBt27zeAhySXsy7Cuccekagar7J6nOAXNe0Flqhwsge
         vJLiGiCtEKSN+cpob8h0qvvhqzBY2cj6cG55FlpCEysZXMNw0gTfYYbq6hI2Hw6+TCyD
         dD2fzpHf6LmwiC0YXCWeaxL8BVoPwDx7LSQWVRl8dT+ATKxhhXBYiFG1CFfusMWmiRJ3
         HABEVOwkjNGM8kZ6UBOPFk0O9W33CNav2xIykWqxSa1ushxWPyaT0VYfAVkSt0smNMyN
         r0xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811012; x=1799415812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qsngg0IyIFZ1FvGZOGiRZ+Ti6jIEu30wqKL+aoIUMt8=;
        b=gKsGP8ZfbckPEYUxbym6r2S+3rox5oBcU4z6rxyzQWfcOBVoU5MDTfoSzSeI9VLYbB
         cOWWaXLhv7lKfvufooprypu6Gv/d8Xffa24odE7KIbCcsFy/U2XgAMwIWSVCyqubzXw0
         pIsU6hKs308cX1R/0We+woTl4JvloZ5Hb17uDDTZLwTulaJZE6n5USL7UJ3dtMA+5UB6
         CeKaPUHeqzMynL+2uLGITkQGtp2/cZ7Tf25sPwTTqj1libXfIMijyoWVGJSWc0uwRzA+
         07iAT9D2lHj27GuRcWA7cBu5pT4ZXUhxbkm58b+yudalJcwjhIMYx17ouSh5rcnX1WC8
         GePA==
X-Gm-Message-State: AB4q+uEs32RA4952zYyfLsApfNUG9RZme6/nULEFO9jaYiGZwvzVR1Z1
	D8hRe42nuPENbRPrsmOj/qSaFGqChGckqk7ec7w9mSGWGAW0Jr6ne6fp
X-Gm-Gg: AZFdTZfShgSeuIVZX1sCYyo34HeyvKIWxhkxl+mCVLgilMQc6jH364GG6eR1x8Mwtp1
	n0z2H2Gd1j3tuHnWwNzhZ4VVKxFmCjTm7rGVrmqo3XruVNHeblMCMfhxdJvA6L1xViwgR1M/Dlr
	gpq4jEENN7pVFwjPCVYUU+poueQfbmkLbBMEQkoPgKbHFYRQaLhocgFU2fCgo23BN268h4mlYTX
	Df3uVs0YCXKtME8QpGkATKOurZDXf2LIyLhAkSksAetLPaC5NMRJRyHE2XTQpraulj0Zly+1dOo
	kUxJxi6n4EjVSCnFBc7pxuvTpldz6KOwS8amFGhrUpESJgJXAP2Jw5kWSKliNinQkVznoz+hLtg
	tNY4nGSVsBnlT2ZbS64dm47X+vLrWidXHgtnIKWPflW3ZAWmaeIiK1Vbu0Bi9ft/A8j33x8/NYA
	1Gjf7aXYyHkp3WvxF+eyu69JF8f/5bN8Vpo9BBbdd3C3BU3GWkSvaoKPmNPFTvJwCeflNxTttRB
	ySSOkepRmPJ2jpwqA2pxQsaSoftk0C/mP6F00L610/iBb4kGJ629gAta0Gg0/tsLVb8xOlkeDbY
	OPGXuVzek5GIX2s6r5C3tBl7DCkWAVDEKWTeI212MEymHGEHFNVd/SfzI12DbuSAI8S7//pQj3/
	ZJ0C/y12jBJQSo1djjlfdwZMPrHamVto9ipeQ2EWJxvN81g9Peyquntgr1BYUacOILJa1efPIxt
	IgmWyFnZ7/leQiZqhpma7SwVkOKx5YJ2ft9BZdMdHZy0+YbkI=
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr49172499eec.7.1798811012039;
        Fri, 01 Jan 2027 05:43:32 -0800 (PST)
Received: from suraj-HP-Laptop-15s-fq2xxx.tailee6f87.ts.net ([2402:a00:163:2ce9:a125:ebdb:8813:f044])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm67957928eec.21.2027.01.01.05.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:43:31 -0800 (PST)
From: Suraj Sonawane <surajsonawane0215@gmail.com>
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	surajsonawane0215@gmail.com,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 2/3] dt-bindings: media: i2c: Add SmartSens SC2336 image sensor
Date: Fri,  1 Jan 2027 19:12:36 +0530
Message-Id: <20270101134237.167203-3-surajsonawane0215@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101134237.167203-1-surajsonawane0215@gmail.com>
References: <20270101134237.167203-1-surajsonawane0215@gmail.com>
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

Add devicetree binding for the SmartSens SC2336, a 2 megapixel CMOS
image sensor with a 10-bit RAW Bayer output over a 2-lane MIPI CSI-2
interface, controlled through I2C.

Signed-off-by: Suraj Sonawane <surajsonawane0215@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/media/i2c/smartsens,sc2336.yaml  | 106 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 2 files changed, 112 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml b/Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml
new file mode 100644
index 000000000000..ad0815e9c92d
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml
@@ -0,0 +1,106 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/smartsens,sc2336.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SmartSens SC2336 2MP CMOS Image Sensor
+
+maintainers:
+  - Suraj Sonawane <surajsonawane0215@gmail.com>
+
+description:
+  The SmartSens SC2336 is a 2 megapixel (1920x1080) CMOS image sensor with a
+  10-bit RAW Bayer output over a 2-lane MIPI CSI-2 interface. It is
+  controlled through an I2C compatible serial interface.
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: smartsens,sc2336
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  avdd-supply:
+    description: Analog power supply.
+
+  dovdd-supply:
+    description: Digital I/O power supply.
+
+  dvdd-supply:
+    description: Digital core power supply.
+
+  reset-gpios:
+    maxItems: 1
+    description: Active low RESETB pin.
+
+  powerdown-gpios:
+    maxItems: 1
+    description: Active low PWDN pin.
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
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera-sensor@30 {
+            compatible = "smartsens,sc2336";
+            reg = <0x30>;
+            clocks = <&cam_mclk>;
+            avdd-supply = <&vreg_2v8>;
+            dovdd-supply = <&vreg_1v8>;
+            dvdd-supply = <&vreg_1v2>;
+            reset-gpios = <&gpio1 5 GPIO_ACTIVE_LOW>;
+            powerdown-gpios = <&gpio1 6 GPIO_ACTIVE_LOW>;
+            orientation = <0>;
+            rotation = <0>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&mipi_csi_in>;
+                    data-lanes = <1 2>;
+                    link-frequencies = /bits/ 64 <202500000>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..95d37bc64855 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25882,6 +25882,12 @@ T:	git https://github.com/cschaufler/smack-next.git
 F:	Documentation/admin-guide/LSM/Smack.rst
 F:	security/smack/
 
+SMARTSENS SC2336 SENSOR DRIVER
+M:	Suraj Sonawane <surajsonawane0215@gmail.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml
+
 SMBDIRECT (RDMA Stream Transport with Read/Write-Offload, MS-SMBD)
 M:	Namjae Jeon <linkinjeon@kernel.org>
 M:	Namjae Jeon <linkinjeon@samba.org>
-- 
2.34.1

