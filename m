Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898559;
	b=rCwp+afo5d2VJ6vVFtthB04FoEii8yZEXpLdR5PQm56hrP/menCL0+PIvVPHqdzVC/Zo
	 Eoc7uwTfAYm5GBSNRrKhroOu045UZj+7lYR2NgVGnSu1OhrxP19+5bUxIWwFlcEgQSwJt
	 txRqYIPaZ/WZeEQK1j4UFDSMNNkvxM7D68uKITxiMrQAHGG9lMIwGVeHa+seBG53pw/OW
	 qgZJuVgzx/q18WjDD8tHwiTAAstQXGy4vDEVM8zeCXZnx7ink3DJIASdVePEVwD2dTr4R
	 dKZLtKPJrCDJtuLcbJmsiYKQN8sJVv0aKqVE/hyeRo74A9+jGoOpig2lauv/pXD3MoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9xdayb0W33+IfVit5aqXpybr6JqQN4b/2Zn3fy2HydI=;
	b=VVvMcaK2WUAQXjxo5SE2RIFN3yAdusF6BH7P2jQKblZoLJ8vbMvfFjFUI+PHhhzDhyXG
	 TplySQXOcxX2+SIntbGLSeVWgXfE0XYeNHPKRnijHGkYtToIy9jTgAqlG1D9Wc7eXT7nL
	 o/MyDn/n9+DsMTnp1deTApYoYhJK8EI2N2qmFkfMfrsR/QZxrV7dNjCreMDfFsMFmUqW7
	 FdKWRbjJ7FUf4prfeAT52vgXXkkmY0712XGFBL+w5nuVzi0db8gDXT3LVvlh0vMWLHv2J
	 Q3my0XumwjjX9ijy43W3MeKqGmT2JKtvkBSbZ9pQ40b/5IBULOnNjPZGQpmHUTObTkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCrq4LHQ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91017606A686
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91017606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCrq4LHQ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa699ce1cso16121044eec.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898558; x=1799503358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9xdayb0W33+IfVit5aqXpybr6JqQN4b/2Zn3fy2HydI=;
        b=MCrq4LHQljAqfZxxNDSzIlVtNvuAFiL5C1I29l6XrbnNvhcQ/pAXahae3yZHUuJhvo
         DTH0uQyjQrE4JoUqDtTWrBBk1Q62N3xeMSu7f8X41oWeCd5Ef4KbYBKcKF+wTSvOticm
         9Rkw62H4jkYB0al1TBm7nkqGQzTR4bzRtTrenZVX0MCtQgSA2v2+CE0yxlInyO37I8zf
         ueS4DnnB4TLdRxBFihseTn9T790HIuV46Wkj7n6v4dBY9BLHLMxAraHqWH63NY+SZNjH
         qEoW/o0LuHtLwkSgnxYBTPA3fIsfdkHLxkPz0o4R9rUdQwJ3R64ucyHwsWCfMaihxoas
         0kbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898558; x=1799503358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9xdayb0W33+IfVit5aqXpybr6JqQN4b/2Zn3fy2HydI=;
        b=gJ8Jy8h0zW5IHj9ptEsQUjA31UgUXUJtpCvz7AFLwj4ecRuYzOvYN6SJTz9GvTf9Xs
         eTM2J63bUJE3pU4aNkbsQ2pHcQ0Uecvn5AGGkCpBzpih6eHIzcmxiGsTLrbOhyqtu/cw
         gh37XJ7szy4KPzqk/dJ9Qrh//T6r2VU1f8mD/WcmY6ndpPzECDVSEHTf/8UY4pP46Z7L
         OO+KHCGBhnQC9gi0jKQSw/VmrSJ+HAiuOoJOJ0Y0/5SvUDH8DpxxBYoTbPfgpjYjBALF
         IHXZqoDpjtSQs6T7v95SGxYGqILYz5wfw3ucvrpo4kuMvn5WdDbB5kk5kWbw/746zTq4
         jmBg==
X-Forwarded-Encrypted: i=1; AL+hErHocSZe6AR0iqa1hHYmpOr1MZkwkFa1sTTjXlK44RlyRh6ezTc0sDTQzJpQE9iSuakd0rM30cYVPN+c@vger.kernel.org
X-Gm-Message-State: AB4q+uFPqqascymhfH943jRU4XYBCMDobxAV+RB/iKdhdAeGN5aa2Pd2
	tpU/4rvL374a1DjZhpbkUhJ6vaTe804Cj3IJRUqItiwzD+7JhhhTPq05
X-Gm-Gg: AZFdTZd7XRdGgN8rd0AuTPABfZkdJSkD+eVnMfnIXXp2+fII4NnIwpUf5ualnXyEfbs
	I0SBsz6CyVAiuSL9qFFeQpq0mWLTUXPHRAEdX57X++fMLxmy76BF1WL5kc43t2B2DmmXsqUu/00
	++aF0vlSf1oaHPd9wUMo/w0xHuYFC4O55g4wrgbxL3zLflnIiMNu0T3J26QrTcqsx77CF/AcMv9
	cR39CpXjcVB1SIkPKL8khzbIqH/Ieg+W0//hSyF5XxTmpymGBYiHTS6GRn+ojVV0Rzj7JTaY+dj
	M6U0z6rT9HiOrj/hYn3Hk5tHypaoKWfFy+uLKEf0MWeWHrGMJzQN06AA4t5FlgXdvdXRObF4oD+
	TQncAgp6X1++OKyQAu6M2slT0FRVl/nVAc/VLtiyO/7vmGrueWfZr+JpfeEMO0iy/ICCa8pg8Dw
	SefovIkmeJEHwu9/w7UN2pJn/wu7Q28chiCpTxOg4nS5CIFrs53gRCRF94Sq6TjwCuP2ZjeFyNp
	IA9u6ZBNzyFpbM8q5U49QywN/7EQdqdWUvG2ooH+/PsPeFx0yFvg/LY9wB/YCvDUSYx34bq1v25
	Hws6e+J3MC6kkwCEOx4rXJRL3tkMag8/rIdRG7/2TaHWhJ5HSYNTYmubc6WKbJpnoKjcZBqKUn4
	dBgnUnZwh4GJCN11P
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr50055606eec.10.1798898557519;
        Sat, 02 Jan 2027 06:02:37 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm93678492eec.23.2027.01.02.06.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:02:37 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Chuanhong Guo <gch981213@gmail.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Nam Tran <trannamatk@gmail.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 3/4] dt-bindings: leds: Add worldsemi,ws2812b
Date: Sat,  2 Jan 2027 19:32:12 +0530
Message-ID: <20270102140204.0a79062ee9e3c00b@lapis-mainline>
In-Reply-To: <20270102140204.027e74fabc082e1e@lapis-mainline>
References: <20270102140204.027e74fabc082e1e@lapis-mainline>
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

The WorldSemi WS2812B, also known as NeoPixel, is an RGB LED with a
built-in controller. Parts are chained on a single data line, and a host
can produce the pulses that this line needs on the MOSI output of an SPI
controller, so describe a chain as an SPI peripheral with one multi-led
node for each part, where reg is the position of the part in the chain.

The order of the colours belongs to the part and follows from the
compatible. The limits of spi-max-frequency keep a data bit of four clock
cycles inside the high and low times that the current WS2812B datasheet
gives.

The Xinglight XL-3210RGBC-WS2812B takes the same bytes at the same clock
and has its own compatible with worldsemi,ws2812b as fallback. Its
datasheet asks for a one of at least 900 ns, but the parts of a PamirAI
Lapis One (RK3576) were measured to decide between a zero and a one at
about 450 ns, so a one of 625 ns is read correctly.

This is based on the binding that Chuanhong Guo posted in 2022.

Link: https://www.world-semi.com/web/userfiles/productfile/WS2812B_V5WDatasheet_V6.1_EN.pdf
Link: https://www.xinglight.cn/uploadfile/202508/4726637b4f95172.pdf
Link: https://lore.kernel.org/r/20221212045558.69602-3-gch981213@gmail.com
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 .../bindings/leds/worldsemi,ws2812b.yaml      | 111 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 2 files changed, 117 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml

diff --git a/Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml b/Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml
new file mode 100644
index 000000000000..dcab64e4e051
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml
@@ -0,0 +1,111 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/worldsemi,ws2812b.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: WorldSemi WS2812B (NeoPixel) RGB LEDs on an SPI MOSI line
+
+maintainers:
+  - Utsav Balar <utsavbalar1231@gmail.com>
+
+description:
+  The WorldSemi WS2812B, also known as NeoPixel, is an RGB LED with an
+  integrated controller. The parts are chained on one data line. Each part takes
+  the first 24 bits it receives, eight each for green, red and blue, and passes
+  the rest on to the next one. The data input of the chain is connected to the
+  MOSI line of an SPI controller, directly or through a level shifter that the
+  chip select enables. The SPI clock line is not used, a data bit is sent as
+  four clock cycles, and the controller has to send all bytes of a transfer
+  without a pause.
+
+properties:
+  compatible:
+    oneOf:
+      - const: worldsemi,ws2812b
+      - items:
+          - const: xinglight,xl-3210rgbc-ws2812b
+          - const: worldsemi,ws2812b
+
+  reg:
+    maxItems: 1
+
+  spi-max-frequency:
+    minimum: 3000000
+    maximum: 3200000
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+  vdd-supply: true
+
+patternProperties:
+  "^multi-led@[0-9a-f]+$":
+    type: object
+    $ref: leds-class-multicolor.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        maximum: 1023
+        description:
+          Position of the part in the chain. The part connected to the SPI
+          controller is at position 0.
+
+      color:
+        const: 9  # LED_COLOR_ID_RGB
+
+      max-brightness:
+        maximum: 255
+
+    required:
+      - reg
+      - color
+      - function
+
+required:
+  - compatible
+  - reg
+  - spi-max-frequency
+  - "#address-cells"
+  - "#size-cells"
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/leds/common.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@0 {
+            compatible = "worldsemi,ws2812b";
+            reg = <0>;
+            spi-max-frequency = <3200000>;
+            vdd-supply = <&vdd_led>;
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            multi-led@0 {
+                reg = <0>;
+                color = <LED_COLOR_ID_RGB>;
+                function = LED_FUNCTION_STATUS;
+                function-enumerator = <0>;
+            };
+
+            multi-led@1 {
+                reg = <1>;
+                color = <LED_COLOR_ID_RGB>;
+                function = LED_FUNCTION_STATUS;
+                function-enumerator = <1>;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 0b3fecac6f3d..7cf298e2522d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -31037,6 +31037,12 @@ F:	include/linux/workqueue.h
 F:	kernel/workqueue.c
 F:	kernel/workqueue_internal.h
 
+WORLDSEMI WS2812B LED DRIVER
+M:	Utsav Balar <utsavbalar1231@gmail.com>
+L:	linux-leds@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml
+
 WWAN DRIVERS
 M:	Loic Poulain <loic.poulain@oss.qualcomm.com>
 M:	Sergey Ryazanov <ryazanov.s.a@gmail.com>
-- 
2.98.0

