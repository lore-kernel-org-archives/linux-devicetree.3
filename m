Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918413;
	b=ucBS9dgCcaYI3ujOolKZJHKKKWogOfBvTb+ioppdDz6y24rcWym+7WxFLOCiirWg90tH
	 0quzPl7yWPYZYF1R0jR3aanxfJ7AVf4iklYLll+PlJzqfXayBtsUXOi8aCeQCatMGYpOF
	 m/ZVWq30Ub0Aozr47+BLmnIKb+ED5ZPZRhkUn+oo5A4c7iN36jJ9L0CWy8rVYMJQmeGEP
	 CO2eVkcITmryvi9G/ZyY06AH4UU6Hq7cXEzdik/WdnIfb2/bQfkZibBk5NZ5diLI1tA+H
	 8kb/KLPSur5GUiaSkFUNdfCqPE8OoHoIzV8F+nCdTmiSd8LyGtkOcvVvNyTUd7dLhDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FsHYVpUIgpbFXJwVlSKrxb5oXmrJVKANqVqzncPuom0=;
	b=pNILtAD4J7qmpKgWsHpQmCK/e9NMkqLGzfj+ypYrjVexM5TjsNu+6aShaXFyaT2xIxaR
	 fzcg3A+jah2PvXUux3vcgN37XeE/rnwhXGBO0XvIzdLB2UjL+ec0Z9BhCdzW5KsxUEnLQ
	 Wf79z7+0YusObBE36h1vAf6f/6u+cmlgQZ/AJmwCy9GwXF/YylXakD72JWDqa+h/a2QdB
	 IYCSl6xZiRFIUPVshjoT6wGRGfr0tvDXVC+lYg9Iejxx+nJNr7BgFGp1wXBB4XUvmEcuo
	 leXH9F7U1gaN4KKhHE7D4Az/2XSJYaekDddM+8385RcZnFw4xC/H933ddAkahRNxeQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qAE8Y/Ut";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53514606A69E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53514606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAE8Y/Ut
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso9188365e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918412; x=1797523212; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsHYVpUIgpbFXJwVlSKrxb5oXmrJVKANqVqzncPuom0=;
        b=qAE8Y/UtssHoJBKlsZ8btPBycS+/orQRjdkCqz/V2XRBYfm0dDt1hhTgzQvnnLQ5qn
         S52zwjv2fnVbkqouZbKXSxQ9Jm/Z66P30msp3LPCXbEQjg6iwsRutbcPmNYXkEmyGMni
         X5rt9636k0n2eYWnzYhceaRNXjGTG+umfELhycVcsrLjwrC3tg5FK0oe42XD/KTCmgh/
         Fjx0GO04VPOtXpQXudUFpFAxlviauYTw+gdr1i8m5Y4Fw1TfTczx8zZ9ftXQfvBABv1K
         XIZLKol3N3EyeEp6rhUQ1tupk/nhGYTaAs2MvdNeJWlmlqVHBdYDtSXyguDrDqX31K65
         vWLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918412; x=1797523212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FsHYVpUIgpbFXJwVlSKrxb5oXmrJVKANqVqzncPuom0=;
        b=hUx+RdYC9aws1TZxOPFsmTFiABCqnfJYnmxyo67Q13uY+57KNXsPXYoBGtUpo1AEXa
         e2TZHlXPsCpZ/3m5orlCnvvibVDYTLP0GZWGzcBuPhPgHTHqPNcaJKtr5s7R7Hu0HX3y
         LF7a69ybWxI/ewdfXZAlPNvlMHCv+CkSbHZLfTao+PfZbF0kolQ2pl75A97WBSkeNyiE
         zOIlistnWFga2sB+gbsuUs6gn8xQhP+35y7+pfH8Y3Cw166gYXCGbNnTzqPPZqfBPBIL
         S1yzRNcHL8iotUqM9PJf5iX3TtHumIC4bqchNJObuyp/juo/pFfVtgSpQBRvr53dL5GU
         /GFA==
X-Forwarded-Encrypted: i=1; AL+hErHG8tO/yya6GbTBMDDZuPuRO3Lxj73FuM03ZJ251g00eDPe1ZsuKq2shTfA0dkVfr7qi6XPDXueUrJ1@vger.kernel.org
X-Gm-Message-State: APuU4Z9MS5OHR26rNRmDTN3YyqckmNvQ5XB/Rp+TfNvbBRigF0Gpr0Xf
	enPxb4znRNlj9jkWIzm2ePMVQJoIP7cHqgozU7i7c7oryQgNVEF9crn2
X-Gm-Gg: AZFdTZdPHQ5kvOqACIqYL6SAWBdcSLRFK/EDC1G439AXk9be9DAFoNLOI978BItfTop
	0VzMo1oXr2buB4fHtxc7PCM0XZs+ipsWzpFIG7J52BPRoaAQxB+TZKkyMYlcSJAlZWKuTPHmg5z
	glShxVHYvMYpx9DQdM+Ee4LBE1DnzLDwv2b3Xy0h7pFGm6KRf7tvVlrO5vultZDkPY1cm933N4F
	NfjBJB3Q4sH1W7o842SJ4cSmv2cWrL0Yyw/1yx7NShrNWUvT9EuCCbcVsm7mdZnmDC7Ujt83TbM
	3ffRI6vz9mQvzF73UB0EnPbBAnDuH330XAeUBY+gxQJcZ2KIq22r6Su5dEUKHIWM0QDOlCh9Xiv
	jJPOqgi07nys2VB5rWwkTBVTRSG7AXT8uQi3AoFYwgesHHK4jEgAd8ugWT5JSgCjn4S39jGgWfA
	L/qlQbWxUiKwWlsKRO/GqKy5hphnCo/QugDZJgSIUJJwCTL4SJAL3Kjx1p0RbaYXbYFeRiwUT5G
	k5MEQdlDHYRVw4RMsVDtEOqKfWtPxhKnPa386Ft2eZ5f6vpuOM2D0NWKDKNQh74MqnRHcwueiDO
	kQebNMYNWqE7b71Y9DkXOsoYJz1wvK0GAjmWnXOyQ8oJc3OAPF5bgOlMF9N60zpzNcqcLLmmPl2
	wgKYxVEdDa8dIH2WHMjaMVEj1X5K1t4vF1CxFRthqxOsnhipX3Uw=
X-Received: by 2002:a05:600c:37c9:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bc0ed447eamr113807525e9.28.1796918411503;
        Thu, 10 Dec 2026 08:00:11 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13936067f8f.43.2026.12.10.08.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:00:11 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Thu, 10 Dec 2026 17:00:00 +0100
Subject: [PATCH v4 1/4] dt-bindings: connector: Add Toradex camera
 connector
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-verdin-imx8mp-hmp-camera-ready-v4-1-cdd99c8793e2@toradex.com>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
In-Reply-To: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Toradex boards route the sideband signals of their 24-pin camera
connectors to different GPIO controllers. Camera overlays which name
those controllers directly must therefore be duplicated for each host
board.

Describe reset, power-down, detection and power-control as
connector-local GPIO functions. This lets an accessory overlay remain
independent of the host wiring. MIPI CSI-2, I2C, clocks and supplies
remain described separately because the GPIO nexus does not abstract
them.

Link: https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
 .../connector/toradex,camera-connector.yaml        | 81 ++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
new file mode 100644
index 000000000000..27fee3defde7
--- /dev/null
+++ b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
@@ -0,0 +1,81 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/connector/toradex,camera-connector.yaml#
+$schema: http://devicetree.org/meta-schemas/base.yaml#
+
+title: Toradex camera connector GPIO nexus
+
+maintainers:
+  - Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
+  - Toradex Linux BSP Team <linux-bsp@toradex.com>
+
+description: |
+  Toradex carrier boards share a common 24-pin, 0.5 mm pitch FFC/FPC camera
+  connector carrying MIPI CSI-2, I2C, clock, power, and sideband GPIO signals.
+  This binding describes the sideband signals as a GPIO nexus. The other
+  connector resources remain described by the surrounding board device tree.
+
+  The nexus exposes connector-local GPIO function numbers to camera overlays
+  and maps the functions wired by a carrier board to their GPIO controllers.
+  GPIO specifiers contain a function number followed by standard GPIO flags.
+  A board may omit functions which it does not wire.
+
+  The function numbers are:
+    - 0: Camera reset, connector pin 11
+    - 1: Camera power-down, connector pin 22
+    - 2: Camera identification, connector pin 23
+    - 3: Camera power control, connector pin 24
+
+properties:
+  compatible:
+    const: toradex,camera-connector
+
+  "#gpio-cells":
+    const: 2
+
+  gpio-map:
+    minItems: 1
+    maxItems: 4
+
+  gpio-map-mask:
+    items:
+      - const: 0xffffffff
+      - const: 0
+
+  gpio-map-pass-thru:
+    items:
+      - const: 0
+      - const: 0xffffffff
+
+required:
+  - compatible
+  - "#gpio-cells"
+  - gpio-map
+  - gpio-map-mask
+  - gpio-map-pass-thru
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    camera-connector {
+        compatible = "toradex,camera-connector";
+        #gpio-cells = <2>;
+        /*
+         * 0: Camera reset, connector pin 11
+         * 1: Camera power-down, connector pin 22
+         * 2: Camera identification, connector pin 23
+         * 3: Camera power control, connector pin 24
+         */
+        gpio-map = <0 0 &gpio1 0 GPIO_ACTIVE_HIGH>,
+                   <1 0 &gpio1 1 GPIO_ACTIVE_HIGH>,
+                   <2 0 &gpio1 2 GPIO_ACTIVE_HIGH>,
+                   <3 0 &gpio1 3 GPIO_ACTIVE_HIGH>;
+        gpio-map-mask = <0xffffffff 0x0>;
+        gpio-map-pass-thru = <0x0 0xffffffff>;
+    };
+
+...

-- 
2.43.0

