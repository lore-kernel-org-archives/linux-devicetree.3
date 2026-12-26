Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273527;
	b=grHWGyBDSojucQPvQMEqFEpPJX0ksVDKYBgb6k3hEnJLrNDmJkhMwsJ6cci4jlEG4Zel
	 yOlGYbqStdwESO8FlKH5DxNzjjHsGPOY+wJAPtiZ/KiRJoiW3KCXAgG4n32vkuLPzZx3A
	 /lnOenOdFjEo2yXFajLW6moAKPb1kwaZgFMi6gUGaEITgFxuhWB51ElTCWistS1ZvBLzF
	 t0G5MbSOgs3eiWjfHa1AzOHjyzFK2MWwOYyn86UuYQ13+jnqfO/P6d0ypyQ68q3aZ3+8H
	 EDZ4Uc52x6O/f2aZA4Ntuwt24D/iKaIwO1oqXc9gjkrg5anVnlKoP8ybD8k3SUDEpvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Bl1L3RvSCoCYb3X6v82uW0db/gBQCkxTkqmPYKMBvpk=;
	b=G7qTvN9qDHGQEFXQMk6l9mF46vXfExZ4XmtFhlWKJE2tcf0q8JGmdenTpV3HS5WXxbYE
	 Sjkm2zHoyAXtjczvYIOHNS2NNGTE5SkQSAPf6LLsRXYb1bQRWPwtXliPkfNxGEbpmEg3a
	 cuolyUBmTORCGOGiD9f5ZijMCW0jIll8xWv1dZLGzj6XXNC2IxG5WoJQU0VTRL6uW5j9D
	 cGKe1LG8+m4LvWIOxzIGtqPYplZUODUvL2QDh2uVNM+tTR2zpbBxsJS1MH2iNL9QG2yL3
	 8uH9Fc+1L+XSy+RhZ+R3TM4/uXEwjQQBjib8xoyCCo6DjRDtCzZNbtp8NjGZnbnbFkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jyrhA1Xk;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D850606A684
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D850606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jyrhA1Xk
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c566b9e2899so633793766b.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273525; x=1798878325; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bl1L3RvSCoCYb3X6v82uW0db/gBQCkxTkqmPYKMBvpk=;
        b=jyrhA1XkvOTBrlwF7kk6ZOUBuFSv9L5DwjrcO2IZOzd6Wf8xPiBkTknSEqm8IV9vCP
         5Oxb1KOmDjjyUsFov9Qu/1xtiJ8t+jYpdvpkTq/CSU4GwJH0z46ZFnA9PNl2tLb+hjoc
         0u4Sr6Iij8pdtL2+/98hwgxSe1cD756UTYBh6UXwwsAf88pUEhjNTkg/JGTyWU/5PkQi
         ovg+0BOOqQwt35PZ0GZrLG2KiMM/kKCmoJCNMjL7F2lZoT/4NboyBrh0R29xkjf4nhQA
         h8bbRUou0FNygX0XohbKxtRCxw3C+z2x+CAkNztlOLStkravhjPmJTmYPRylNKjHz64y
         BAVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273525; x=1798878325;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bl1L3RvSCoCYb3X6v82uW0db/gBQCkxTkqmPYKMBvpk=;
        b=GWlg1vONBXo00Py5liy5iLuhFrxAYgw/WcPYi2iK8ffjzy3f/7ej3wIb+bXrq1XiPs
         lwP45EE/wcmHhP9xEaYiEHsHZR1nMSr9Nx3hT1dtVfGqMUZTCjyq8ywMnREaraoOyIby
         +RL29MEpeti1qMssCkmzMw64A/SjkYlXNTkKRsy1XyYfVomNidSkUMpkh4feoNFTvj/A
         adbynPrwMXo+Qwqhuk/vSvxR1ZzMpprONsinEIYajQWBZORB0UK7y8BBPoGW4dyYxT/f
         HFnnz/SfNlddXTgg96YRQlqwszrm13vy0oTRjmeJaKlkzfawovR5MkwPQEOrNaF47F82
         Tx7Q==
X-Forwarded-Encrypted: i=1; AL+hErEaYob38ZQPq0szTXYfI+xniIkVTwR9n7sScfzPG5MGBQ6myOJTFuSfTXEMiaaKr1M5LVWRO4jdPJHE@vger.kernel.org
X-Gm-Message-State: AB4q+uElvZkds6nRLrSionFOXplqFEUnJAykAHUwNb2+qZ9rYTV9KMwF
	+xdtG+DBYVuk0QRTjbau+euoCHVSMACha1Hg/wMhs2UELHvjwyblTJMvncqNLf3JEQ8=
X-Gm-Gg: AZFdTZeO6cuVEAq4qXhI/cYKQBJX8o47qzD36NZF9p75Gw7/o3YfS72XQbKY8vARA0u
	RK/FwVMl7uCLMPawgydWOKMgvH3pRubi30MvQPFzG5TMZNZ2i84FNH/weVlbCL5iGbq87xaZRrK
	QXUx5sfeO3DsacK17zofLJ+VTQaU6eYWPKjN3z1J57W5l7HuurvANwsIczEiaNT38lIwmVjza93
	YvZfnXRti0IoWYQeRfdHjgSwLeeBU6QAkqrWHRHh61IqSolQ4qaLxdwI9rV9YZ0+zYIvcHXlMpS
	if739vVikDgcUNxg/XgfNcdTN0uFhihqqtGwMAvTDzHazs3VzYG0YmUckgIa7YfqM4WeO9XxHel
	3hDW91GVqGize0ptDz2sMjraLCJdTjANP40LREtQ12b344v61Ab9GlLqRFBdMB8Ez8aoueyHm6i
	K+QciTL1qV0q3w58coCkx1t7w9Q/JqAQmGgl8ZTKHTub2k/Q7z0xwYfOBqR6riTupXZ1N7lRCXM
	UGgZeCXM0a/cq4NYca2CWDsQSnNWhaOwF145RHJowHqs9yigIpavzFmm9DfJhMKwJhRDVW5CQA2
	a8339CI9K4Zr/M6P02ljRViKax7IHxKmuSIFl8KxuAxZL851vgbUdTJVPamvKgQ44hpWfozmBxS
	+dORFB0LBSfxvC90t/YYPLQoXrhuVDvjkz/TWUZs=
X-Received: by 2002:a17:907:daa:b0:c51:f492:3396 with SMTP id a640c23a62f3a-c59ea8193c2mr872200666b.19.1798273524813;
        Sat, 26 Dec 2026 00:25:24 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm579293966b.71.2026.12.26.00.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:23 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:25:12 +0000
Subject: [PATCH v9 3/3] dt-bindings: soc: google: gs101-pmu: allow power
 domains as children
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
Message-Id: <20261226-b4-gs101-pmu-bindings-v9-3-838d7d490cd5@linaro.org>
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

Power domains on Google GS101 are implemented in the PMU and should be
modelled as child nodes of the PMU.

Allow power-domain@ child nodes (requiring compatible) and the
corresponding ranges, #address-cells, and #size-cells properties.
Conditionally require ranges, #address-cells, and #size-cells when any
power-domain@ child node is present, and link them via dependentRequired
so partial bus properties without children are also caught while
existing GS101 DTS files without power-domain children continue to
validate cleanly.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/soc/google/google,gs101-pmu.yaml      | 63 ++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
index 9974941af439..ecc64b5932f6 100644
--- a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
@@ -16,6 +16,14 @@ properties:
   reg:
     maxItems: 1
 
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
   reboot-mode:
     $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
     description:
@@ -45,11 +53,47 @@ properties:
     description:
       Phandle to PMU interrupt generation interface.
 
+patternProperties:
+  "^power-domain@[0-9a-f]+$":
+    type: object
+    description: Child node describing one power domain within the PMU
+
+    additionalProperties: true
+
+    properties:
+      compatible:
+        const: google,gs101-pd
+
+    required:
+      - compatible
+
 required:
   - compatible
   - reg
   - google,pmu-intr-gen-syscon
 
+dependentRequired:
+  ranges:
+    - "#address-cells"
+    - "#size-cells"
+  "#address-cells":
+    - ranges
+    - "#size-cells"
+  "#size-cells":
+    - ranges
+    - "#address-cells"
+
+allOf:
+  - if:
+      not:
+        patternProperties:
+          "^power-domain@[0-9a-f]+$": false
+    then:
+      required:
+        - ranges
+        - "#address-cells"
+        - "#size-cells"
+
 additionalProperties: false
 
 examples:
@@ -57,6 +101,9 @@ examples:
     system-controller@17460000 {
         compatible = "google,gs101-pmu";
         reg = <0x17460000 0x10000>;
+        ranges = <0x0 0x17460000 0x10000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
 
         google,pmu-intr-gen-syscon = <&pmu_intr_gen>;
 
@@ -70,4 +117,20 @@ examples:
         syscon-reboot {
             compatible = "google,gs101-reboot";
         };
+
+        pd_g3d: power-domain@1e00 {
+            compatible = "google,gs101-pd";
+            reg = <0x1e00 0x80>;
+            #power-domain-cells = <0>;
+            label = "g3d";
+            samsung,dtzpc = <&dtzpc_g3d>;
+        };
+
+        power-domain@2000 {
+            compatible = "google,gs101-pd";
+            reg = <0x2000 0x80>;
+            #power-domain-cells = <0>;
+            power-domains = <&pd_g3d>;
+            label = "embedded_g3d";
+        };
     };

-- 
2.98.0.rc2.307.g244b56dba8-goog

