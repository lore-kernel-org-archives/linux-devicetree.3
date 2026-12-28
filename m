Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476392;
	b=v8RJv9+yrA9d29hkA1UUe4g5JSReY0OvPKw/5CNFhGZwj3vpOFxAJp1FHJNnQuRDbASZ
	 3IIhvHeRV1VzxCMLDFTuvYTgT2PJKrzgX0DEopxXwW3iD9WW+qx/hvjDMoKMNLwookBQ7
	 950M2KWcA02y9qPKVegKShS5SloHmRRzBF3t0stWeUanGtQS/vF5uSCAVxwgkaiDXGjGU
	 NCSYfwz9aH+l5bp/jIntKzey4f1rjS0iWXFgP9DpnduQBAYg0ULQck3OZI+oQwnXZEkFx
	 rBvdcTW71qKW9HeLX9+ghUCWUr4XfgV5gho9Yg+ajugJEy1cdUm6ckD/7mdbyn9S5TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
	b=M/afXoJR8uj/tpieB6141UyiYinZgAJpGObA90oxSNEtXVxHJJMsVN/dQArPvxw8PBHw
	 b8GEv/iTx8TiRfOV2ckflneoObMKNOxDT3Zsv6THNASBNuT78YUdAWYcQlk8tsDoFpMz6
	 wycXqZoLRxQwsW3USIuR4+64Q5v+UDRvJF8Y1qQSz4nkEp+0+XU+QLr2fqCQroOOoscya
	 VshDDl1rZdOg/OlAxyF8iAqrL/ZR1o1YDB4CWBWhsMAotO8c6IM55QxLgzZpEfKbvfk1Y
	 UuTQiQidgSJ0pkuzCfMoAyjiHq6pRBZJe0snHRrq04VZt4WV26USvBSysyXKBzbLebg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="X/eq3/yH";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC49606A689
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 16:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC49606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X/eq3/yH
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so3344955a12.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 08:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798476390; x=1799081190; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=X/eq3/yHiAC8ozJCFBzBP/TXHrAS4NvirHo7RnOU+7V56x8nPXyCgIOCi6VUm3dg61
         8i6UDyyV0QtbWQA6PuTBzlI5VTxyH3d0/I3FxVtLIcvCdhCbFr30Yl0N21JEtyNIM/jw
         T2d+Aac0haCX9UL20D0XodlNqX316Gj1UwSvguK//oWH0q181jsSPbd6XN0giXXX3az6
         4wSIWYrg6yPsyvOs9Rqd+E6jCpnIg/Ztnh/zRYArkvJW0G1F5wyX2OWsmWVlVot+dYKy
         grW2tTPREOfRJZknWxsoI7aUJae//0uIK8YGcefP9EYFVwvFRQYIJKHI6Fdo6FysU0hg
         afQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476390; x=1799081190;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=xzELaktSz2iCJEpu5PIIZuORsagu8PDI90XkYrCWyi+jKoo/8bzzYHTskQA9erF9y1
         8H8KVbLZQucDA4f+LjGv/rAF3F+cIiH2AeS/tseG/fBhkG8ohCvUg/EZqFuRgsq19RS6
         5oleSlXTAYmrhAaJ16Gmw/ATeIE/ChSmfSXdy34wzB1HvopU7xr0Rdx9q/TM+L6SQmxy
         6L9MUMl0HL9YRudwkLfAd1TTvACm3wBfXvTZ/A0oW7zcC5sn6/NDL9+kQR2ZNVNFxtHp
         pOKpEjU+MR4yNvJCsFVgz6zJm2RkWcIBytiM+RLfxS4AD0l2t+oADZ0bkv6/Lia5GLEw
         mPBg==
X-Forwarded-Encrypted: i=1; AL+hErEt8wslQKRWYLHnAf6sOkfl7vug1x2UFdsMjmxYZ3e8ORcaDGUnrbLFc7U6+Ex33xCG5StDA/GYPk5M@vger.kernel.org
X-Gm-Message-State: AB4q+uHXiMGJUQUh1dHV2SNCLeREeqfJmpAuGMJMn2oXk9DqZMn4iyqP
	JcOagu9EAspk3sxM4cLxtffJy/iCP1RrPodQGG5ZRCdK/+DMkbYw+C22yqHmWUjsH1Q=
X-Gm-Gg: AZFdTZdBHJJlVnjA8FzcRbL6UE+yHvdShBJQMadg87kp6a4K30X6QA7HhYRLs0RIfcE
	OEJs2dRSH/P+qnZou9Wpis1b8M5ghWnlY4K2uSzsMIOW61eJH5pE5ZbItvBsxbnllnlpHcbamux
	esB6vnxU281KJi9HKFb7rj8F9MLzJT9aO6pDjJGnVxOx+Yy5Mv6EF3J0CK3ws5yNcTOhWGr3Apd
	B9DtQNVQGCp0mBaJZX2D7IoVnn8UY9PrT2KGFolSAEAnh4RQgJN+Z2SzOyVi0YrhhmFTfLabhlf
	ykGC9gpitGeLX5pWVQJZH/JvwuZOXKnUgL5rqzQ4AYpQ4/o/74mRsz5vxFvgcXAuSIb5jl2l47z
	xVvIJ8Qr7tKJ14jctwPfHX7fC0+C0gaS7rN10d/GQqJXhLSzSXOOzS4QtgrLiioUGU1dqWhGCh3
	Ccf/uHC1fYNLfNWyTJRwSrBf+MAlAydVIy55cIoLKoZt2fc4xOvA0cMTlVC9iZgGDfe/k+hjAPF
	uPBXyYhaUWQ3dF6/59nyeqo5GIR+BpPOILvlueIQBIvVSAmj2AWEO9u8RQFQDisnFXcZZFMWHej
	lSJPd6HBWdoWKuVhxhyrums3zCIq+s2ruOt9u41KngAz4V0foHuj/3DRp0eW7unRipWHE6LcEFk
	WwnxZ258V79Cv10koPDQAvJ3hGpZYFaIC30zyvLU=
X-Received: by 2002:a05:6402:3643:b0:6d2:5323:921e with SMTP id 4fb4d7f45d1cf-6d300084ebamr9616318a12.39.1798476390524;
        Mon, 28 Dec 2026 08:46:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5c4af2867sm4246729a12.33.2026.12.28.08.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:46:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 28 Dec 2026 16:46:26 +0000
Subject: [PATCH v10 1/3] dt-bindings: soc: google: add google,gs101-dtzpc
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
Message-Id: <20261228-b4-gs101-pmu-bindings-v10-1-7147996543f4@linaro.org>
References: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
In-Reply-To: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

The Exynos Distributed TrustZone Protection Control (D_TZPC) provides
an interface to the protection bits that are included in the TrustZone
design in a secure system. It configures each area of the memory as
secure or non-secure.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/soc/google/google,gs101-dtzpc.yaml    | 42 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 43 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
new file mode 100644
index 000000000000..263d04af4e06
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
@@ -0,0 +1,42 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/google/google,gs101-dtzpc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung Exynos Distributed TrustZone Protection Control
+
+description:
+  Distributed TrustZone Protection Control (D_TZPC) provides an interface to the
+  protection bits that are included in the TrustZone design in a secure system.
+  It configures each area of the memory as secure or non-secure.
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+properties:
+  compatible:
+    const: google,gs101-dtzpc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/google,gs101.h>
+
+    dtzpc@11010000 {
+        compatible = "google,gs101-dtzpc";
+        reg = <0x11010000 0x10000>;
+        clocks = <&cmu_hsi0 CLK_GOUT_HSI0_D_TZPC_HSI0_PCLK>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..5e5417a48d0b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11614,6 +11614,7 @@ C:	irc://irc.oftc.net/pixel6-kernel-dev
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/

-- 
2.98.0.rc2.307.g244b56dba8-goog

