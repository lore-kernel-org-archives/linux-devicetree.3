Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273745;
	b=EUJ4NZ20egH+AvkQtCRe83k3f6FxQ95e38HykDLvgVWAm2ZePES4ymXkMnR/XvoFaJcI
	 hKFyD7wGX2rfP5MOYFg92FGtsOkgj6Yn9QEAq4EbMFIFpwRrPCLzmC3nR1ISkfp6nbBre
	 alQJy/mfB/jCmJJ4oWM8pCb0+7XJs6x1gB/7rhORhi16Zh4YLzGgMTTrNxMzsMIYhkpZq
	 cEpWH7962+q6DKnLlj8H/oFLKW0jsGM0/IurPgWUfGfK2YGnV/iFHKz4FOhmhf+6fLM1X
	 eCnQJkEZtr6Jf1ZbbTX8DgkblD7ikm8gywyDQ9X8U1YZDCB6doEB/WJZAbuuLnc6fdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
	b=njGzTIJq2sEuAor3yNeNnyZuzctNoZXrQKMOP57Tjuy6GfTt4Lktdz+4lLLZbKDCqOXt
	 PvmOIHa22BnWI6Gi6aVTqK4oc5NBCdgUtF+1b9OoR1SuAQPoTCwJmzl6trCHqf2UBB3Nn
	 fqvMdoeF5Ajo64flSWHT15LwjmOUlM9KmP5gJJYH7WXw/f2HxdvLxou4jPW3cgj+5yG/s
	 ohpCDCcbKziJUEj27J8Wq9x8myG6lR1CdBE0rrHYDkl+7Y0tkOIbJnfql79ISf6JtkM5Q
	 rfHsTmLXrYur9UCWcANyCQxtHJi6Yf+MXnDyCRt5FDyk/X1VId5yFRLzqdNUrBbWUIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OIMcytNV;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F3C606A33A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F3C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OIMcytNV
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so5389661a12.2
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273743; x=1798878543; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
        b=OIMcytNVtc9/tj9D2rI2DzLvocROINELGyW6at3ryiQOPk9Prek26s3xc2ByPeow4L
         CA7IKW+vo5JAeACiAQGxU9lsgfPMJ+SV2/1xSGOxGP+i2SZrii7a/m+nvlBp8eu315Vw
         O4Y3e9wRk8cde0psjdV1Ml/WaYkDDxN5fAOtlLqxuCBHRT71+H8rF7GC10ZS3xypQxED
         KgiqYzTZazYkhdEdUKCAGK3ASbPmmWz4LkfBRmGoIlm6v8ZK+ARB1TK95SG2ypiKChou
         YTJNAsxn7VXGntvIA7uH3eXxdCsHChHdC5yF2u1yFofRq5vioIklGXpJK6pyI0sbLVM2
         pMtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273743; x=1798878543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
        b=1rGGOKoi9EUu0MluWVJkxA0j9ZsP5JEJxneNwEE4xEvQdqEcw6JBhzNqNT/A5YUaLt
         v4y1gJ8k22X8kaa0FkR5QGArYRB7n7oECrCei7G6IfwVShsat4F7vDVlkkok8IgjHEIw
         RshcEa0Peqq2I6xaJOEbLJFM+ujWjmX+OKlU5ifNsOASseCVSulqpgtGJaa+PdXtpHpI
         J22hoc2XJGcZ2Dal9GKGq/4pMEaKLaJZyqT6yEq7Udfv03lGmvnPCkEdGsT5k7On27Qh
         1J1peXFcdmUHRuHnh0/O2+/Ca3NdlfhHfHccs77rKMChh6gxWHxW9MgP++tddqmoUqE5
         DRvg==
X-Forwarded-Encrypted: i=1; AL+hErHVyYeXcL25lzocqZibubQdepmwHuzp+DzlOnLJM9ufWFglcf6Megx5xA1wuqgWYM7nrwirgUVO78Wt@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ/Fx/+LTlr3rUley9aygf+50cKKJyDQmDxkBI7d7bcG8NMUjo
	ge2xzH7GuOw6EF5oG3tad4gLkbiXKYlCUxfo+oV8e/LQ7qP6Zo58XCis6VVdggBBhBs=
X-Gm-Gg: AZFdTZf1kPs9oR4wsIN8//PeUeXLPzKOVPMG4dpt2Oz5NxYSYU1UJSW0lx03cedfMum
	MzKnHf69i/pit33UtHoYxaF2pGEZH530g+sAJh9mF6jG4AfCmrgeJ1NA5WdJtxyPx2Bm21geoZK
	Fkq3CpFR5VXAYRAHS8lVrSqnksO90jxvf8KUKCCrv+YOvJcJdCPLcRiagslxfBPtcJF9sU6e/NH
	c0BSmDyYGeiH76zsQgfmw7p9Z2v2Uv1mNjHX7ztLf7v0zQDYAUPzmr++VvngdBLBO5Bcfum9jxS
	FEgCyiBw3HGEMmO41XLvJ/6NBiFhwRSjNjk9bORwwJVyyS8cKJFfr9f/j2knb/ylA1jUaDwT3vR
	RBUUvDoFRg7KHmrEnrSJ+zSYJpKEQfxY8f71HM7p0jtIZLrJ4QectjZ1p5RkwcA8P8LhxCwNbth
	i6CE8h0N1aVaB+rgfCKze/gNBGzwYtA5W8aaT7KE+rIlxUDWs5yZJavwc3uuaDVdFtAwPrQHiLO
	BHsAuD0lDHqbbZkpiZgd80Mo7DZ24wG181iU5d96uEPnsabDm+6KIO1aBv1aVpSdzL21lHtfpIq
	R0gAjdd3BJxXEhC1gCLbNknnwPoESJYWAo0+jTY27AN+IAeFdzFnXUHKe5+gsEwYWq8qJyD9v8i
	JoZViCr3iMvG0An+hK+T4E2dL9wRE2z0se80fr8k=
X-Received: by 2002:a05:6402:3552:b0:6c6:547a:1393 with SMTP id 4fb4d7f45d1cf-6d2fed37cabmr8739129a12.14.1798273743646;
        Sat, 26 Dec 2026 00:29:03 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:02 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:54 +0000
Subject: [PATCH v9 1/9] dt-bindings: power: samsung: add google,gs101-pd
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
Message-Id: <20261226-gs101-pd-v9-1-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
In-Reply-To: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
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
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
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

