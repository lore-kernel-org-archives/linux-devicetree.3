Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627570;
	b=Bk5tGVYXl27LtkiaG5Z6l8ApjVUpishwYZtgtfKVwAH9v4oIvR3nJ6CWsK2AtCN+7kyx
	 gTjvYZZXAb+eh6vA6C2rHoqYLrLEH8BY4xe960CalAe8z/VXNl+nGTGcVzkspiNNUz4q5
	 MSb/i/YFQLafOkmAg4mrJc2R6FAc2NLGYpS4AbzxUgLUwJ60kaxxC4BdPtNRBKXrZUl/0
	 a7iIMqSRl/Vyz+ABTqb6shrPqD3k+3OkBpfThg0kUybKLIBOuXX4dtbly5XVdovn6dPD5
	 +9AM4L8rIL0xoGDsWzpzjyHgb96DWjMMc26WOS51lqnuoy3ivVm5Ql2WrqvZW2TVSBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QW7fsBNDXwURmNyqr8Or/0qq/IwA8z54jX7xY9tONAk=;
	b=kzTE7mTsWIU/opxB5/yxKNr2BWyUhWr8sRtzoz4JePZMW9o1bd+oOLatN7+z31dgejFv
	 KcKNAqatSLPl+laGFEa8vpq6RcL+G8lw5k1CQE+8CacBYmHAfPXfOk51VJ4kZ/0RHLiQ5
	 CeMBdev0rmxA+Q9LquwVsm+6l3m36DL8gT6KyUwJpCUkLVMk4bx7Aw5KNI5XdxROPBBNu
	 8TpdC9/UvyOOu7wkGwvHf01bOAgSFRlyuiPBscgB3ufIc1vuWUH1kI/Yz2My5Rwua9C9J
	 U1JMzIq9AJT6HZFxSEdUrUR4o3Rb/LqNuITDul9VrAYreJcW8j9yzqYq6k2jTOb+CtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=etueLRgA;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42C8606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42C8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=etueLRgA
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6de557d8bbcso2990447a12.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627568; x=1799232368; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QW7fsBNDXwURmNyqr8Or/0qq/IwA8z54jX7xY9tONAk=;
        b=etueLRgAZO0jYRc5m+84XnOW7KnZm7LGsrptBBTQWSxQmJnzOiujcSMMAr8CCXFbsQ
         XbUiPA37+czJa2vI8eIS6k5l/RB+wdJNExiCW3eO5EISReMF1f0DuIXHdUtPjsNFkmmp
         siF2Bzp0YoLBB+Vuz6uwjk5gfJN58MLXSAZb1qT5lrWcOufA/FwPZ8MTOFVcEwWdkek9
         Jqzo24uS6xMC3Xf8JFjNVZcYvYsDCjjxp9TKjhoHCLSiQXAtw0hYo5F9QSFhViVE9KPX
         LOE9i3XJkO63ewACXKdgykOSnaPe36qpWjiSffe65BTcokLryyOEwEDK0Z5plNt0Qk8Q
         /esA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627568; x=1799232368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW7fsBNDXwURmNyqr8Or/0qq/IwA8z54jX7xY9tONAk=;
        b=viiVVj9LsaY70zsj7hPukcncs2Ks5GqnvbFhGha37jJImtMvM+tJSE86ocASMzI0iP
         YhLjq3Fr9s1cLpA9KKn07kQ6HHCZMZ53mNWWf78q40XBzXzFitthf2Y+PnbQajh2cfFV
         rrjSb0LE6Uj1c/ci3A+NbhmDcAbAujDbhmgpeB7ohPqFl6fh4Qf1OB2b3r1nD99Skg5g
         tXJDOZMKuFeI2Aj3zVUS94tPnfcaEGWwWoatnKnWHkdhtWqj4d+UJjO8YYsHbis9cv+I
         K45U3E6XRNDZCTzNMP3csgaBM+3Y1jAzCgIu3XExcuP7AihffEVqY9i/ZskBmXlmzK7r
         8Xkw==
X-Forwarded-Encrypted: i=1; AL+hErEhgIcTvJ4NgzVSH4icQJSEjR/IDIUFlsSd/NpgWKtYkJRLOExYRcnIHTiXSCVXGOXMdp8l5tI+EXs5@vger.kernel.org
X-Gm-Message-State: AB4q+uHKvQcbrq8Nt68PlIOsMDqjZaKCa3Y4GgnI2O0ZH22DkOo6B1Vi
	xDrltpWM3FS+MXYTFx5cWp+OGZdgV7zO2JVThWCGBX0qerAZt7jwRBQjUu+B0FoZPKQ=
X-Gm-Gg: AZFdTZew/6teiVfcAaoVfp45q9A5432B5+iAUAqzMr6lRiNfKZtbUe0CEbUgSugQ5vg
	UIrQ3a9OUaxKe6yQjQw25+y8jBNAK+zNzFRSltAApqblTkX3zRGxNkrIYmN7faWz3+cppOwEU7w
	1PnTOSwoyXxNrN6gukOr8I5iTPHkpI2oK6hNlruvn34dWuAU56wfZfPV+DrYnxfzA/FPnRaQYFT
	HwZ7a/L5XoZ8QkApDfOHLnKsRZhhv8TS2ALwkQFZ979JLW6pzGsiHtaN91ZVXOovp2LMSamWWRE
	/73VFaxxz/PYmaWjI5ZBdY+ZlXIA9CWMkOoVcP1PpxTWFll38mPQpPufHx+eHbBxzhCNX5PSK2t
	i1hTnUslQpL3Eipgx2IRjYDX32355Ve3V9UPFCV4Z6kg7ws4h+/qvc06ETwSaK5zsJTvLZ4LpT7
	YP01OIrEqLq1HgqDSI4FZSVs4lYqRCTOrJC1bSdWbYTxdCCDjNjmiTkimH5leIbXeJLPSf+H4Br
	RbhVmlPUTb/9Uqsk6RCWS1uuwmmslh1J56ibajniMb7M7o+7FNzxmZDgURlLQ6TkGqK4Rp70YGz
	a9WUTrwtzCDgt2oaey4XpBq1JFQNUqv4moVeAjDEhqvZ0eiRTfUSIoQn5HWghnK4Yy9ZwHIGnWC
	j+t/Qo6uxOVHzIRzfp15HbvRtENAyP4oPafcz/Lw=
X-Received: by 2002:a05:6402:1f87:b0:6c9:e94:a9e8 with SMTP id 4fb4d7f45d1cf-6d2ff4efaa0mr13603664a12.10.1798627568295;
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:02 +0000
Subject: [PATCH v10 1/9] dt-bindings: power: samsung: add google,gs101-pd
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
Message-Id: <20261230-gs101-pd-v10-1-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
In-Reply-To: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Add support for the Google GS101 version of the Exynos power domains. A
new compatible is needed because register fields have changed and
because power domain operations involve interfacing with the TrustZone
protection control on newer Exynos SoCs.

Power domains can also have a power supply linked to them, so add
optional support for that as well. It is believed that all (existing)
platforms could benefit from this, so it is not limited to
google,gs101-pd.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../devicetree/bindings/power/pd-samsung.yaml      | 37 ++++++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/pd-samsung.yaml b/Documentation/devicetree/bindings/power/pd-samsung.yaml
index 9c2c51133457..f0f018d8602d 100644
--- a/Documentation/devicetree/bindings/power/pd-samsung.yaml
+++ b/Documentation/devicetree/bindings/power/pd-samsung.yaml
@@ -13,12 +13,10 @@ description: |+
   Exynos processors include support for multiple power domains which are used
   to gate power to one or more peripherals on the processor.
 
-allOf:
-  - $ref: power-domain.yaml#
-
 properties:
   compatible:
     enum:
+      - google,gs101-pd
       - samsung,exynos4210-pd
       - samsung,exynos5433-pd
 
@@ -33,6 +31,9 @@ properties:
     deprecated: true
     maxItems: 1
 
+  domain-supply:
+    description: domain regulator supply.
+
   label:
     description:
       Human readable string with domain name. Will be visible in userspace
@@ -44,11 +45,31 @@ properties:
   power-domains:
     maxItems: 1
 
+  samsung,dtzpc:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the Distributed TrustZone Protection Control (DTZPC) node
+      associated with this power domain. TrustZone configuration is lost across
+      power domain off/on cycles, so EL3 firmware must be informed of the
+      associated DTZPC instance to save and restore its state.
+
 required:
   - compatible
   - "#power-domain-cells"
   - reg
 
+allOf:
+  - $ref: power-domain.yaml#
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: google,gs101-pd
+    then:
+      properties:
+        samsung,dtzpc: false
+
 unevaluatedProperties: false
 
 examples:
@@ -66,3 +87,13 @@ examples:
         #power-domain-cells = <0>;
         label = "MFC";
     };
+
+  - |
+    power-domain@2080 {
+        compatible = "google,gs101-pd";
+        reg = <0x2080 0x80>;
+        #power-domain-cells = <0>;
+        label = "hsi0";
+        domain-supply = <&ldo7m>;
+        samsung,dtzpc = <&dtzpc_hsi0>;
+    };

-- 
2.98.0.rc2.307.g244b56dba8-goog

