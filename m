Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273524;
	b=ZmKn6rxxS3uZvF2T22TNGRk0PNONKIrzfYdgd9YcTi6/fdjrsBJz4389V+NlJBGVuVus
	 7zI9BDqwrpKcIV527xIvhlIv5EDsB6zeEMd6mn97UzdjgdmaQ8LmfzviuUt6m2qv+GVna
	 lwU9TXx8nu3Myz0tQ3IulfIVPJ/PS4G9y4g8jLdipgyFir3hGMULk4Qkkzz/g6OMm8+rJ
	 8cMxlnHKX/F+olfTyY5Wm92AaT7UKzfZeMVC9oJyw+jDj8D+hU/EvMb01F0Xy8OcCGoyz
	 L3VKDQxZne2t62MUPVnwta5Xs0KNd6AL7RZEWG4lRLoiiVUF14D7P8nTiZlsCYzsOnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
	b=UnpZdGXu8oXJ8Vd5RduvknBRDP2EXJK979PKzmrfJxlkVvsJkLvO6WiN7JDn4eBXYGWL
	 BvRXzfj0Gkm3TcknITb01NXzQAzMBIDD1KYnygCaPkG/oW70GjR7wfVuWChcDFI5eSJIV
	 UYn/Wx6e0drQZ/3d23mAojiAjQ5TdviOGPf99clRsTjo763ir1QWygcasc+XbFdhp32sJ
	 sT2PZmoWMI31sAu3xs+xDom8KLaKFkCN/8wnckjamrI9e8eL5dl6NsPNx+LNhWvEqYc9q
	 GCtw38U2Hce7BAbGnWeoldXCBLW6Cd2cgA6OZfQUdbOaOIydosfXc1Pcmo+lwPCN0TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XGevWqL4;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8540D606A337
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8540D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XGevWqL4
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56b64846dbso732659866b.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273522; x=1798878322; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=XGevWqL4ss0WNpUHd4oIPInHKlQSAiueGzTuZ39dUAMjNz0b847ste3Xe75isbqpvD
         /omlpDskYsaDz+8PSyXCDDjJYIkHUjlsOqqZ5Ec4P0MPQu6L6J9q1c2IT0FyO1AsXJJx
         ghHuxAW4eMy0zNNnNePLk94/LmR+BUFGQvsC0CEsMifbJTmjx/ynWRnyLJm61WeFq1K7
         gvFithPfzEZ+QypYyrE2O5fqQb5gtOaaEgAkRGjHTDerT7Z7HJLN8wnAEdUzeyF9xkKJ
         YSAe0qKCrhpuilzCwtS1tpjO4bZQSpA5RzqTNHOGy2JC++YzNrTNuP3nUU4VVH/FJn1t
         rT7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273522; x=1798878322;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=FiuuvjjkDNmo0SeQJ5MeHED/K9qYytBw11uYbGpHR1ZNF3wEhnnwwRUz2EsDzOXSte
         tuaq4m8bLBg+O49OplIZafTOVVmboXL0YUo+uX6nDvgp7uwMstuOu3OuyZlaIhg0uvgI
         f+oNTDmrfjcUiJh/jVhuY23M8oVQiJZ1QPHebz5/+FQHsRSrA9u4ztZIafXPoJx/nS9R
         D5Vquy+BZChNW+BXGGyz8Jsja2yTkN5IH16/cHDy+CMZpTPrpSmJ9uBnEOHLFL7I8+3o
         fS64wDzuNK4J5BCQN+TBEDKfnhrclHl13jlw0J5bAww/RMYAGc1fw8LTCHYc3Nxq5MqR
         g7lA==
X-Forwarded-Encrypted: i=1; AL+hErHVKEIdXQCC6Gt8U2w8AkXe08zmafW2KiznqFfU+1KzvxiTBYvQNypIbXH17PMdiq5iT4MpNqCzq1iH@vger.kernel.org
X-Gm-Message-State: AB4q+uFSBcPEr0Tb+nehSDBECf1yCAiYbnW/H9v3Jr286dC007WfPMN2
	eL3Wjjq5eNcc/CTxRuANTIFisOc1lsq8bmhW4dHLFJF2FakCrliXL1PuXL3NIbwHuDI=
X-Gm-Gg: AZFdTZcrnJCVygI9llwB2X1WdBe1/snfTx2/cF0rlWewxkQwsVXynN4MOMzzE4UPO7L
	rlEQvB4LC081Uz9VARkSfT1h/6iHzCaW4ezgVAuUbWO2fyd3Pw+6ltOREf/fvVzVGFZIwfzZ5+2
	qkusbqxg5QDiQigq8ZpYmiUtrE90gUnqFmMMRALOgfldkAKqMYaxd1kRn5d1bWtZSjIDWstZ3yl
	EzXv2p8wzRrCXCURb9DnmnTp5lTKosJNv3SJpXm04232KXLa9RGxF4ybHYIagYoRyQUbitSd5qp
	HTo6+2I2mHLP//PdAnUDlZvJiaLpIhz+8GTo+0iXUCBQJydzyFGVo/dFDfl817YB8j0idSfIEOC
	LYy7ocAXSvM0utEVMWzN3p70DXY7TpjmCqbW3bj8TU9KzZcUO5Zwsj567n8PX/MkVBPjJcxI1+/
	xOpeSOdRmYh9uy8GzSFXDdAq+v5/qo9V8/4hSuAuyxRJQvhBrUlxq6fd+jVW+Tz7gEoqyJCy8p/
	C8cfqsHhXbQp8imgu8TDF2zwClAonl7ABPsvI2gK7mKAWSSRXkKZqOroUZxKEQbL0xSJ8cfBC4X
	E0Jdhhv+RO0oBLaVjTSfSHlxFmnHNiH4ncEW6NaXnABbZWVuIE42q1Qs4r3D50sowc/NYiQBPYR
	5Rd6l9ZS9eotStpW8RcrWjckPaSXJ+LNYlIVNPKpANaW40W9gHESX05mYzF+7
X-Received: by 2002:a17:906:9c93:b0:c51:34ae:dd7 with SMTP id a640c23a62f3a-c59e12c0d32mr921874866b.17.1798273521920;
        Sat, 26 Dec 2026 00:25:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm579293966b.71.2026.12.26.00.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:25:10 +0000
Subject: [PATCH v9 1/3] dt-bindings: soc: google: add google,gs101-dtzpc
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
Message-Id: <20261226-b4-gs101-pmu-bindings-v9-1-838d7d490cd5@linaro.org>
References: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
In-Reply-To: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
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

