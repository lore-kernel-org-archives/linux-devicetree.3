Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639472;
	b=tZ7vEeBhepXpUHrayVqUrpthVdnoXbEBr/tLc+9uG/DlO+0mNr0zaiAux6xSl8cFLA+y
	 DBEmqfUe853NuySbeSV+awxWK3SgTMbfjQu+YqYpI5PtuU/kzf9m/lUAf8EnObWVPdweH
	 PcJ6/SPhhfpi11vgYOwsT2SZm4sM8kuJEJIjBfF3prg4HC+8xQJH1DRrJg/S6QSqrhp0G
	 lrtFY4aHcKPN2gCpTu6OPEEorTWdVS3ymCK6qWK9EXxS96zQpQrxest6Qoe3gLs2kEm78
	 96oVsyungu7ydqXHeaMd1Pj8/ta/zO8dRfCn98u3Ez/AmwexMA1qrJnvHn9ZqY8foiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CN9mbyjyE4+xYo8yMcTikWZoP4D97GTZgNtQSO7sZYM=;
	b=buPTPaeFC43rkW3zoHYod5OJ7dQWSindT/C64RmW8pfGWY5o+Dp4RkKOgk2y9p0oqp+j
	 W9QC1ZW/T5mVfh6qQb4nDc//vx/3K2p8fcTZZe6qDdC3P69Aw0kXVJXYIchZMlR8qaaj+
	 jBO3itxxGTVtpKiNiYxRK/OJ/SFZRjJCD//h7GO1GWSz3M9ZHQ8P697JL6ZwgJxk9PqFC
	 jbo4rq+j5ultTr4NfV3rvOpfpB0zkaRYC9oiBr6IV/MHqZp4bca7hCHZL2YXHt30lq01/
	 pmeFzs3hA7R4H32T38UeQjgXoUb5CDcIoO8hUCz1IQl0TiLeIBsv/3CdK/pw7p62kJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Ikxzl3;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DAD606A68C
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 14:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4DAD606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Ikxzl3
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so42703195e9.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639470; x=1799244270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CN9mbyjyE4+xYo8yMcTikWZoP4D97GTZgNtQSO7sZYM=;
        b=00Ikxzl3LRa9lrZ36bpd6c3k8qTGLIOMSwR+/fHhdJfXkPALJKakQQu13RnvBqZwOn
         cZdIqzM/kwvmx6zsSXAggzAElgBpQC1GzabQvWYG0M7T6LIfPV6fuCfcukzQVNfC70V7
         W4KLv6j67XtXDuToEOUHt292bWaNsL7lV5xGmravavup5jgEaKsjz5khZwSAPXHz5nqR
         qMvY9TtfQMxcAPcSzmZ426oH/penqTbS43A6sYd4r2r11NkrFkZ2KvTsJBEkDMzxJ5EM
         Uq1fmq9KwGZcizzij1preU2Cv7sRWcCaNTqbfEWvSHaXAnuUh4GTeQk06hZyf0ugGGvh
         Ff4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639470; x=1799244270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CN9mbyjyE4+xYo8yMcTikWZoP4D97GTZgNtQSO7sZYM=;
        b=Gx6YudzwhUZqcTtHfH/J9LWTGuTXQoKxVTuaDzl7/FS3y+GqVB1KKCByKmx/+Uyg4d
         pl7S4nQDFU1vx+3Bli9aMaeanOtaqSFP/sDP3cH3/YVkctXEUrYJmQBHZi7wJu2MBrQj
         TQx0nXsRZqLWdZP3QfR6RpH1z4GItW5Y5xAZQB+0SaCXwtXOQcElMidHYwsD9eWQpNqu
         JYR2B6qpb/uIj3zciFambvv40etZJKFc6nquya8r45buby1WSA+TRPJuKh9vWJVGtlv9
         w+JdfBrk1Co5e6yOboMxFoVRAMrIbzdHSKHERHv71yzffgt7nM7aQ94hzqZdPLjIugod
         v41g==
X-Forwarded-Encrypted: i=1; AL+hErGwCOiv95WLgEDZpUleBlf58W0MGCAKAqEqIzh8EIbnhZaqAynsGyFCwVy7gz6CEfXnRU6pCda//VCF@vger.kernel.org
X-Gm-Message-State: AB4q+uEy7gR8XGUhba8CGGTcugrKTEW7tGdArew2h3LDqsRw1XUtZptd
	rq/0wjwQSRDsFbOy7uIpLj2J9uz9THDkpFNFO+p1JdaKWC4SN6GL9Mtb
X-Gm-Gg: AZFdTZfebu9r7iphNGn+NFU8z3l84l2e9cJR7+KBNVaZ3GrsH2Rw4SLJWd+jWLCHaf/
	aF2/oubpv/aQiG2jm/A2r1cAuGbu/JbheWS1X4dqeWlRHbHJ2WgJCg3GxFD7VooM4juSayejo2G
	senqHPw5fkZTTvNQbLbxnJV0tTNtEjWzH36SIirI6k98E6n/y7WSs0DFcoySB/yRpyogrutmb5U
	bXIubwpmtLr2R1eM+OJgSgAxy33QZ8uzUY1u800EypycvP3z/CzuX+XKEA119DRQE6X9xxUy254
	WRcB3d4LKPBHSbOXsbG8gS4Qv0jS9lCmqKkDVIfxv5+Ve+QStWCM30dx57RBTh3tMA+v345c2M4
	X4/uvzYfDLHf3cKrqre4fbVReo4OdbauO8dCffRMLQeuO0Z4O/7XZA7ahtJClTZ/z8pbpuSuP0X
	O5tJVdXMGAl4hZ+FOFre6/C9TfJTC7SxvYrubE3ux3SRyBuSu+2MA2yINSE+m/W3rY1HcMGfE2Z
	gyBJ6eQMJc2JSFs0sp0+LUbKeKvLeAai4+oJbuP3f9QmpkDArpywvC0Ga5kGt7HGy15uoV/E+K0
	GOwHQB8iY1o3WuDauljRXGk18VgXIpmyU+E5vtk6vQ==
X-Received: by 2002:a05:600c:e552:b0:4bd:d2be:c881 with SMTP id 5b1f17b1804b1-4bdd2becdc3mr332898945e9.0.1798639469871;
        Wed, 30 Dec 2026 06:04:29 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:29 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 1/3] media: dt-bindings: Add OmniVision OV13B10 sensor
Date: Wed, 30 Dec 2026 14:04:05 +0000
Message-ID: <20261230140407.72041-2-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230140407.72041-1-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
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

Add Device Tree bindings for the OmniVision OV13B10 13MP CMOS image sensor.

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../bindings/media/i2c/ovti,ov13b10.yaml      | 125 ++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml
new file mode 100644
index 000000000..eb909f6af
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml
@@ -0,0 +1,125 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13b10.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13B10 Image Sensor
+
+maintainers:
+  - Arec Kao <arec.kao@intel.com>
+
+description: |
+  The OmniVision OV13B10 is a 13 megapixel color CMOS image sensor controlled
+  through an I2C-compatible SCCB bus. It outputs RAW10 Bayer data over a MIPI
+  CSI-2 interface using either two or four data lanes.
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: ovti,ov13b10
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: External clock (XCLK/MCLK) input, 19.2 MHz.
+
+  clock-frequency:
+    description: Frequency of the external clock in Hz.
+
+  reset-gpios:
+    maxItems: 1
+    description:
+      Reference to the GPIO connected to the active-low XSHUTDOWN/reset pin,
+      if any.
+
+  avdd-supply:
+    description: Analog power supply (2.8 V).
+
+  dvdd-supply:
+    description: Digital core power supply (1.2 V).
+
+  dovdd-supply:
+    description: Digital I/O power supply (1.8 V).
+
+  port:
+    description: MIPI CSI-2 output port.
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
+            oneOf:
+              - items:
+                  - const: 1
+                  - const: 2
+              - items:
+                  - const: 1
+                  - const: 2
+                  - const: 3
+                  - const: 4
+
+          link-frequencies: true
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+    required:
+      - endpoint
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - avdd-supply
+  - dvdd-supply
+  - dovdd-supply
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
+            compatible = "ovti,ov13b10";
+            reg = <0x10>;
+
+            clocks = <&ov13b10_clk>;
+            clock-frequency = <19200000>;
+
+            reset-gpios = <&gpio 93 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&ov13b10_avdd_2v8>;
+            dvdd-supply = <&ov13b10_dvdd_1v2>;
+            dovdd-supply = <&ov13b10_dovdd_1v8>;
+
+            orientation = <MEDIA_ORIENTATION_BACK>;
+            rotation = <270>;
+
+            port {
+                ov13b10_ep: endpoint {
+                    data-lanes = <1 2 3 4>;
+                    link-frequencies = /bits/ 64 <560000000>;
+                    remote-endpoint = <&csiphy1_ep>;
+                };
+            };
+        };
+    };
+...
-- 
2.98.0

