Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469539;
	b=cb4cFExN2dUCZZoS/LCw2kVqi+phlsoYD51Luz3whBZLfZcEhQZLPot3Kl3opZHYlAbn
	 iuHA5Xjc0ozKPflbh5vmcqPemhRg8JEiY3g8rKExAngSNQAasGOYTQvVj5FvUQP57+E8r
	 F59Wlv5Mlo8QosMm4S/TYD5wnSAqM84ikcI9e5jKBLMiv2uRI8v8mqFjxRCRUgrzq6Poh
	 54kI3OFCMOz5sqjNBXJQzflOVJwwLFKJJTtVvEOQOPwTMPPCO6gFiZ9wJvbZFHggxWUKL
	 6ILo/EbZX1H7dh7XrW8YuWUbPoZLO/BwvINMWaMgnHTuHqCq6pazSWk+/x8SBuXoS5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OTq3p2n1V8Gt+1Sf4ciY2Jrgh0I65YmUqBb+Ol+ptaU=;
	b=BOkcAKNmk5SBe+11jTqnNYY4tG+cqe23OVSL0v1HPW1VJY34qM+85tKMwrd9JVBM+X1d
	 9Rli4TxjQefFF3zeZdoMKN/sivCiObHssCkpQXTrIUd0Z3bvXwK+0xjR7fD1yAAMp/5nI
	 Oj/SvBH4ovdoSPNgP+tZXi4P4QXY/5KVW0VJ23J2R3hkTa7f6cseLcGolG61DY4gvkTU8
	 1RfH72OBs9hbaSIzeRMmgVYZFEWgJcCY3U9NdedHeX0sPkP0UE9orIFW1ONabPgjogDn9
	 Kz43DUlChyL36LKvw4wMXlFoeUUankBc5xGm9+w7myc5XhA23R8Y8CpkuZhtHjLk+qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RRva5gi7;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A119606A69B
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A119606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RRva5gi7
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so42239775e9.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469536; x=1799074336; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTq3p2n1V8Gt+1Sf4ciY2Jrgh0I65YmUqBb+Ol+ptaU=;
        b=RRva5gi7rNDwIpOGRdK+M3L3MdS6N1OA8DEtqsfCSOsewuLgcI9LZcI8ihKk1CVY6/
         i5vFr0gJ8zDzOxSqoGtJA1D7kKSj8gnuH59PkMkWNvbyrhrUDI8taVghDKdl5GbZwC+L
         NRf0SAHT+kVMlH7r+VUe/5wrs7Y9QMHdTong5YgFUZrTk4oyvX/F3bBcgyPcbokUEoGB
         kO9NU7eiySN5caSV49U0kezS+OxCvO868EI8/JOyvE922st1vqrco9Ox/AS5+va3e7sJ
         TISQV6etv9z8BRkeBEGU9tCs93AbsfmDfTuZMA0irMP8S9r1wIXo4U3Dke9EtMvfKnDc
         yIDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469536; x=1799074336;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OTq3p2n1V8Gt+1Sf4ciY2Jrgh0I65YmUqBb+Ol+ptaU=;
        b=vFMr1/66DpcWYrKdqyCrGPY3fIZDbZf7y/vgB8NLUlbkMOmZSUngB5IQG8Gm6LRQ0j
         cPJRnjwbxi0vpFkkmxrKJ/3GUNj7UGW0RFVKxDim+P0SB4MEdznrXnH2gbJPxAvWGVEZ
         yuO8Di219OE6DeQQWQ+e7BeWzifxytcST7UAEM9kWddlR44ht+rE5/GdqM6mFE5+vv42
         mLba3DvfhjuKvkEGmyRD74FmfY4CZDejJyJE2I1TSTqGLv3+jpGKJ0gUHHEDOqFwCDDS
         X40S10OpZCnVHVBgXmyNB2DurKc0aECtmU8MiLHpe8zFpe5Ct/7hLl/afGIH3yKbZmBV
         Jrdg==
X-Forwarded-Encrypted: i=1; AL+hErEec9xvrlhFgOQNflOjQTetHdyIffbtj3jiSOpDiJjRGXJCRSxl/lafDZ87pBMrVUNgpSRZvD/jRXBw@vger.kernel.org
X-Gm-Message-State: AB4q+uEljoJw5moFg81af6xb1k6srdW3fsW1YfwL5kF/shhpPZzbxl3g
	ac7bLlVpZToDiwG97CuzgtYt5TYHK11+Ws3RpNKLOJhbzII/6VaOzgY7+fEm/S8L/GA=
X-Gm-Gg: AZFdTZfWbFxD4HdN0dZbykR36Zn0RDRihZ57PSfjrqyg5EW4+NpPcjNyL3uz7l/4DoF
	jiwle1okbnB39WWR/ZKvzXdWqPPDFCyVt8P4eYsO8S8ks+dpO7rL/VwyN6mOyZ1l1ag/J5jDjUA
	Mclqz+5yOzby+DHsWmSyUvDh23akkrTlYgvKIMEgpu+r1yZglqaGge1KNPvBtC1V00ROrou5T51
	HVvdZY2pPy2Q4bhsb10cH1SuFCRTsMWbC+NS1splz5I3blurhlPYiEIW1VPTiMTX2lkRPmubF4z
	ghs6nCC6NqcaQMyuTja5RF+DSCWFMd4aTCr8yeTu6AdzHLe/VOEZvWRGPOTKXWp49fLt+sstzNH
	ELvleazcjxdW/xk7fK2i7kbl/XJcXyZ0H5nOJq9eCtA7xpQD3IWwoe3XmLzUAqwHVEApwwSe9Ow
	JebTnUI9amBX5awpn2j8DyKhJQlfYdyaVq39V4ZBPslY4xjr+S3XkjUaoOE+L1YZruzS7o1iLeN
	30JNaaRWlHEU5EOgxWKvmir3pjUBeTnzQdPN2uLlbXk707KFcI6IujrXLdRc1+J+OGlW6FCmVGS
	GCoCBEJHsZF3hkSgq4QOAM7F/lSkEKJS4teU3IhBUqTUyHQ9u8IiLLHye4Bt
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr294832675e9.31.1798469536436;
        Mon, 28 Dec 2026 06:52:16 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:15 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:54 +0100
Subject: [PATCH 6/7] ASoC: dt-bindings: qcom,apq8016-sbc-sndcard: Add
 MDM9607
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
Message-Id: <20261228-qdsp6-pcm-v1-6-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
In-Reply-To: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

The audio subsystem on MDM9607 is similar to MSM8916 with QDSP6, but
requires additional registers to select the interface mode. Describe the
I/O mux registers as a single register region.

Add a compatible for MDM9607 boards, such as the Waveshare SIM7600G-H 4G
HAT. The NAU8810 codec on this board uses the PCM bit clock as its master
clock and needs at least 256 clocks per frame. Describe the frame and
the active slots on each PCM link using the standard TDM slot properties.
The CPU transmits on the AFE RX port and receives on the AFE TX port.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 .../bindings/sound/qcom,apq8016-sbc-sndcard.yaml   | 95 ++++++++++++++++++++--
 1 file changed, 89 insertions(+), 6 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,apq8016-sbc-sndcard.yaml b/Documentation/devicetree/bindings/sound/qcom,apq8016-sbc-sndcard.yaml
index 6ad451549036..4dcdd4cd38bf 100644
--- a/Documentation/devicetree/bindings/sound/qcom,apq8016-sbc-sndcard.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,apq8016-sbc-sndcard.yaml
@@ -14,17 +14,16 @@ properties:
   compatible:
     enum:
       - qcom,apq8016-sbc-sndcard
+      - qcom,mdm9607-sndcard
       - qcom,msm8916-qdsp6-sndcard
 
   reg:
-    items:
-      - description: Microphone I/O mux register address
-      - description: Speaker I/O mux register address
+    minItems: 1
+    maxItems: 2
 
   reg-names:
-    items:
-      - const: mic-iomux
-      - const: spkr-iomux
+    minItems: 1
+    maxItems: 2
 
   audio-routing:
     $ref: /schemas/types.yaml#/definitions/non-unique-string-array
@@ -69,12 +68,24 @@ patternProperties:
       cpu:
         description: Holds subnode which indicates cpu dai.
         type: object
+        $ref: tdm-slot.yaml#
         additionalProperties: false
 
         properties:
           sound-dai:
             maxItems: 1
 
+          dai-tdm-slot-num:
+            enum: [1, 2, 4, 8, 16]
+
+          dai-tdm-slot-width:
+            const: 16
+
+        patternProperties:
+          '^dai-tdm-slot-[rt]x-mask$':
+            minItems: 1
+            maxItems: 16
+
       platform:
         description: Holds subnode which indicates platform dai.
         type: object
@@ -87,6 +98,7 @@ patternProperties:
       codec:
         description: Holds subnode which indicates codec dai.
         type: object
+        $ref: tdm-slot.yaml#
         additionalProperties: false
 
         properties:
@@ -94,6 +106,11 @@ patternProperties:
             minItems: 1
             maxItems: 8
 
+        patternProperties:
+          '^dai-tdm-slot-[rt]x-mask$':
+            minItems: 1
+            maxItems: 16
+
     required:
       - link-name
       - cpu
@@ -106,6 +123,36 @@ required:
   - reg-names
   - model
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,mdm9607-sndcard
+    then:
+      properties:
+        reg:
+          items:
+            - description: I/O mux registers
+        reg-names:
+          items:
+            - const: iomux
+    else:
+      patternProperties:
+        ".*-dai-link$":
+          patternProperties:
+            '^(cpu|codec)$':
+              patternProperties:
+                '^dai-tdm-slot-': false
+      properties:
+        reg:
+          items:
+            - description: Microphone I/O mux register address
+            - description: Speaker I/O mux register address
+        reg-names:
+          items:
+            - const: mic-iomux
+            - const: spkr-iomux
+
 additionalProperties: false
 
 examples:
@@ -203,3 +250,39 @@ examples:
             };
         };
     };
+
+  - |
+    #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
+    #include <dt-bindings/sound/qcom,q6asm.h>
+    sound@7702000 {
+        compatible = "qcom,mdm9607-sndcard";
+        reg = <0x07702000 0x18>;
+        reg-names = "iomux";
+
+        model = "SIM7600-NAU8810";
+
+        multimedia1-dai-link {
+            link-name = "MultiMedia1";
+            cpu {
+                sound-dai = <&q6asmdai MSM_FRONTEND_DAI_MULTIMEDIA1>;
+            };
+        };
+
+        primary-dai-link {
+            link-name = "Primary PCM RX";
+            cpu {
+                sound-dai = <&q6afedai PRIMARY_PCM_RX>;
+                dai-tdm-slot-num = <16>;
+                dai-tdm-slot-width = <16>;
+                dai-tdm-slot-tx-mask = <1>;
+            };
+            platform {
+                sound-dai = <&q6routing>;
+            };
+            codec {
+                sound-dai = <&nau8810>;
+                dai-tdm-slot-tx-mask = <1>;
+                dai-tdm-slot-rx-mask = <1>;
+            };
+        };
+    };

-- 
2.56.1

