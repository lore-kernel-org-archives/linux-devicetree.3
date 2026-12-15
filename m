Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349468;
	b=bINjq4UA26YinUj7QkxRDHg4HdtS3rOpQQnDQDV+WwwEXFhicNk+J+LTWmlHN96M7GpS
	 KKUhV7peT6JL9mN9qaSWReEPa5qNt8wjIx6K/hFgD9vVlxLMMGr0WX9KRe7Liv2IOaHyl
	 BRHDeVGq9uS4W3NQY8YwghMEGke+/rrHLT74jTcyyZXmgU10yxOKBKdsp8577mrX11228
	 Z0AEmrSzmJwhPDrvZwfHLFBSy5CtMtGOMJ2MLWjoc6r6b1jTr21IzbsgBcQfjQSduwaz8
	 F3aIgJtg7uRu8lTmogYcEVEfteUcVOfKi8c1y+ue6I1Wf6JjnVlwPyTPH7zvfm3kZwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
	b=RS3ydckN+Ud9bNXJajHrBhyUCNoMcbAajWuHS6BiFvmpeA9KoANlVqUS351xcTzWSzUJ
	 Yy0JaAYnsU8voRcCXEBQcKkeYS1ExvKffrsd5FIyThuWpr0k/cL3WBnj46C8JuA7IXC3D
	 NQ6rixjo4B8DOhJFDUrSKRSj7SH18Kaz6tOHffwg0qMNMeXYE+wdSn4gI8bpqiR0283FA
	 peqx8HiBBv/BFc3N0+qmk7qTfgY0GHBhu9VnbIhzeQoIQKrpDKKVjgbWAtg0wC5nPo7to
	 JMbNdetGKmtm/AJh+nPZUsB+uxDUe0Og3R/K8rgPCrWpn8ApCxZ2qYtEKmz/8LgbFgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x2pUXhm4;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD74606A33A
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD74606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x2pUXhm4
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c560b2eaa55so144792666b.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349467; x=1797954267; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
        b=x2pUXhm4k4lB/nYB8OZVPGXzDPAd7e10uNjcb5ecrtKNUDi2xK1kHwSmLiU5uTY+3p
         DPLIsS5WJ1/4eVWzvHLRtl/wbHrvaGI8LfXB/ur1pVT9OeAs94Y8sGAJLnd6aWp8POpp
         gn0XsCf0pS8LaH9o4NEv22Tc4iO6rS9iu4SnIw0/EkAUgzGtc8ITU94n7MMf0NM2XDl4
         VEXIcy2vdjxidlF6AbxVnAq4BkMVWGYUX3zOcI2FbbO4bN/7bEvPu6g4oq+7dnuFa8Fb
         pLvmXAQWPtTVgiC6J6udT0bkJ+RAVzv16HGapsbEbqihMLsAJnrtYNLfR058sbAsVTTf
         1v+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349467; x=1797954267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
        b=kqNZ46UqA1XMUa33OHgOebXQRw04oi3MDNcaKxrGyHBWnIEKo9gdTFebPYnO0S/Gfe
         WG3nrkAhf4jwY32PWga6LOj5R3xZi1wVHJ8qJ56o0JeQwRLfe3XtzYXjZGK+EAS+17zv
         Qq+N4bRH+mzZrVtJQoR4I8IADcCaiLt3buU7nafC18YSWvZLoN77qhIpG68m5LS/cAm5
         41SX3f9UKDNfF6YseyhadHJ6WtwGKqqgBl9QyjDkKL2TqyJivpf+btFj/CZtHYucD81b
         NMVilFPPWMM46DgHKWUx4NlK0l1u5xIPfp4jhDNUOAVh+YQTKDKjz/yWi2/OqUcO6rs6
         Cpeg==
X-Forwarded-Encrypted: i=1; AL+hErGpI7y5gaAdi0wh8XRpTxY0lVxsME6UvC4YKw1fh/tlnOe6bx+ypvl1/DOQEZyeBWTBrky6Gj/bsHhQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHP7rZOhU5gb2gEXELuiuHQVdtvkNs0ycBSUrC5J2Fqk1/pnfGZ
	nDhMoWkWISDTuZ7HKp0mwJndfMrLH2HaHu1nnkT63rzeHvX5n2dWfkAJU56DFE/0A5I=
X-Gm-Gg: AZFdTZf1NAGAhHo/WSzURrqF/8u+RvvG6iJSp95JfaGVgAcXc1iJ1598BeyZ6W57I8Q
	zFLrWF3FnlqRhvt/6p+aYQG6WXmnQby3PE/T/kVsvYQbdVIwxnqzyqgn6mhR+dsVvrhVblIxLr2
	qISdneDUvK2Ox+Z2OC2Tcs4rTWYkFoWMuTUArTIz3g5MQCYSDMdk43gD6CzCzO9sEYL8hmjW7SQ
	5GGhxPgq6Fzt936Ee7zBPnyCT5x23zAYoD/vu6yW8P5/7CcvmhFRVtXE+n6yuf/MnFBAoufvUia
	QvtSdsTt1J2/OXV0ZyMb18K9DcBsb/slft9Q1VZ4uRa71TLUzulWZaywNFSEvjMCnhxEZ51r8q6
	M4HFhnPhZi8XD+5mKrAilLyMxyR7vohU5JESN5rZlZxp0nkb3r7ofVU3tJlF9gTHzysppXvNKDQ
	mSdoIH10p+u0ELpC3acQYsgBfsP2uAMdWcgDXZRk8XTOcscCx2GlEqFppMBBYu7Oc6soFJfxv3T
	Ln9Y+TiffCJDDyv+JIetlPzsE9+gPxLRBTQeRaGO6mHb4RAY6KWMrtK6D12BaFwttBNxYGAPTnl
	vc8qr4gCUx8luIj0DVvToERYPKJJxh2AFWLVo2fmZ9J9Zc2raU43vVQ1+sosZS0ZInTWSPWJvfX
	xbz61nT+BPGfW959PuSOIYx6tpO+pqwKtKn5Soik=
X-Received: by 2002:a17:907:2d29:b0:c2e:317e:d711 with SMTP id a640c23a62f3a-c55f3971ba4mr768620966b.27.1797349466858;
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:13 +0000
Subject: [PATCH 03/11] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-3-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The Samsung S2MPG10 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg10-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
index 0ea1a440b983..7c1815c64063 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
@@ -30,6 +30,16 @@ properties:
   interrupts:
     maxItems: 1
 
+  power-monitor:
+    type: object
+    $ref: /schemas/iio/adc/samsung,s2mpg10-meter.yaml
+    description:
+      Child node describing the power meter.
+
+    properties:
+      compatible:
+        const: samsung,s2mpg10-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg10-regulator.yaml
@@ -76,6 +86,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -95,6 +106,24 @@ examples:
             clock-output-names = "rtc32k_ap", "peri32k1", "peri32k2";
         };
 
+        power-monitor {
+            compatible = "samsung,s2mpg10-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@2 {
+                reg = <S2MPG10_METER_EXT2>;
+                label = "vsys_pwr_modem";
+                shunt-resistor-micro-ohms = <5000>;
+            };
+
+            channel@b {
+                reg = <S2MPG10_METER_BUCK8>;
+                label = "vdd_mif";
+            };
+        };
+
         regulators {
             buck8m {
                 regulator-name = "vdd_mif";

-- 
2.56.1.987.g2ec0ab4260-goog

