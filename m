Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476396;
	b=trhLUEKm/zvLjcBO4RDr7WveM18Z7EJrlAGLtRKyIsIbi51H42L8Wli81nXrG6ePTAOR
	 67Q3pN/y4sLsdKAMqEI4CRNI9XdmADoC86OqoVw6yjTOEPT516jLfHt3Xz7qEcRZGBK/i
	 ueAMYZZqMcCXV/3smESQEeR3YJ1pVIYPe8065XNlvNbiRBD1RNOqgRzEt7dKoFqB96rbP
	 yaM8I5UtUopzcBD4nnqW/DonQZPTi4UnkhudfFZOAKb5eymkXASGzj0S87snFYoX6OfvV
	 U6pV+i4TOLH2jtEtYcvw7QhfbKBDfMctWJ6dVwHe18wrwHkylG6HhutQdvxX0SdJVuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=C5MjLP5TZVeJ7uExk832vG6OXpwqZPWEfjB+fBaED+w=;
	b=Eh2NnG8wLGfxMEkiMssbkpMvRHzyVpTwkKdOjhRlXXym8TivHHBovyI9xF8xGTBW/QSQ
	 s3GAT3jd3QZ5SFhHPbtysB3R1wb1JF+zL/2kJsLNnYET/4S0Qwo2Fyp8e+lf6KaLuCpkM
	 2rMtU8v6wl4hbSxg4UhGZl0gF3EaXKx9oLYrc02mI/KNZxoTdbu36jvywHUY8aYaiQFPG
	 3U5rVx7+RdGfPt00zs+3OOvaALNuTtPQ76laasqyjlqe5GW+G9e9mHe7SkYcdgohQEzcr
	 Ny+OYAjeEe3uGg00/PbBPxyiCjlWEMfQ0vu6EgS6a+d8/WwIGeCNYxkAqRLpN59ctfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yhZtGBqc;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C220D606A684
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 16:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C220D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yhZtGBqc
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6de3e578338so720993a12.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 08:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798476394; x=1799081194; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C5MjLP5TZVeJ7uExk832vG6OXpwqZPWEfjB+fBaED+w=;
        b=yhZtGBqc/0tKONmsRevYvXA0XPpF98PJWXGdmPnktlths9hrF1fGEGZhC+aiVOUSWm
         l/wRNTNdXMOs6z3fJMusa4/dH7DnT+nuTl1eq0Szoc85PxvHPLdpkzRBfEsAmWi+aNaN
         9BYlcVCazpbuADbrCeHzN8sWv/zWk4kBhAcuSftk+9WzzOqs4WL2KbDuMKxkYP2A4DEm
         V57IUL0Wgxp53QU26Vviw1iU90Uz6zhIJRHsly/p2McfZFhZUARgVjVrPNC0rovcYgur
         Jn5VtdodITwtPw59TeNOY/pA1Uz3uL62xKkmAJy9TTH0fHN+L8AlL9Q5RkOsZT8ASHBT
         GZFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476394; x=1799081194;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C5MjLP5TZVeJ7uExk832vG6OXpwqZPWEfjB+fBaED+w=;
        b=AT3EpydhXT127OLqo5JNXtUCOhF4hz7C9d60gFV7ZDPREqEYKxQqXqrx8+6uygKPPc
         hrlogtQfZdG6tNjapQQ0EvVm1YfH2QcIQbPTk8miqvJFmjko2LUQFep00GtayvdaCqj9
         5R2LQboKySWyHRMZXlSP4G8TONRHLZpOJ5HMNiZ8DjLSc1JEBfMwFDl5vqeA8u2Iqanl
         sa/zch0lIqcm1w59/mhs2u+DQh8h/zrkfi1F2qAI3O71r8uwHmvYm9JQ2X7keeO40HlU
         2uAwsEG4rhIbjZJj8BE8qL3OgrPHXPu3WyAv8cqvUogg3NPTXsxsS2rFZhH0rx8X2eXO
         LjxQ==
X-Forwarded-Encrypted: i=1; AL+hErFrk+k2T92+te3MC5rl8ACeyNfrZKXXljsbDhzOwJbEE9fpLJkRQEY7utJjDrPff5z93sp1qJdmGSFk@vger.kernel.org
X-Gm-Message-State: AB4q+uFPPpnkDCrbE+Mav/+q6LAB09NzgRQK9a+6WNrpzJok8Q8ILJm9
	xV72CtUNDlSCCpmwkQgFE30VTi/Wcd4hEfepMFYk4lozpHd+p9KuTv9Pgk1M2BcomgY=
X-Gm-Gg: AZFdTZfWZvmSecUxaHcLB5263lK+LdC2WmWMwV/YOQBD+DtZ50DvqmylGgTOCSzKgd7
	UjPofEmpyvYNUlT7X0PzH+Y/zoOtZ1xNQp9X8Iuu/Xk8dCE/DYeUC7fFXzrJhxiMpv9/E/nP/sb
	ym920BUpqhlH7crp5e+axCPHjE+6EWnu1TVC787kPwPA2796y0L8KhCP4rXZf6k+CBwj2veYclG
	vvO0D3j3z7h/fKM9UIcN8yL4r+veQUp0PTeTgVnnTc6TVibH2JECwt4gGcKBP9hv+HOuRLOzHOu
	2fJZQTFMFtyh4S030m8m7ASyszsBUCOu4Py4S+bkhJQZXi0b9pJio61IBZXJBi4gRQr3iQl+V0P
	tODROrWxO/KuqGXKYPFz3YXUIQ951WatjA6S9Qp20259uJ2hyfkeJXVB04Ax2jh0cAqa7Y/rIGm
	qRDSk5s9I+8ushYiGENcJEh6+LLH+BNKaL6keyASGZa/zBwkJpBLUxVymGvyoqgVwZpRlO9BkjP
	JR7a049rGehF0u0J5BLHdE+QaFez5wZOgnmje1h7AThS6XiHUrM3SOLnhCtYTd+IoBBVGe18iuP
	+Cwbo+Uf1vxMEj1VPVLEUnvJJr8yGr1v04ByfVNZQYOdUqTuKvQuVAmB58I6hGlVzM2DiY8uAw6
	Ku8eax95AykyI5aNAtUfEAs9WHAhGef89lgysI94=
X-Received: by 2002:a05:6402:916:b0:6c6:e89e:ad13 with SMTP id 4fb4d7f45d1cf-6d2fed38233mr10687231a12.13.1798476394179;
        Mon, 28 Dec 2026 08:46:34 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5c4af2867sm4246729a12.33.2026.12.28.08.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:46:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 28 Dec 2026 16:46:28 +0000
Subject: [PATCH v10 3/3] dt-bindings: soc: google: gs101-pmu: allow power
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
Message-Id: <20261228-b4-gs101-pmu-bindings-v10-3-7147996543f4@linaro.org>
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
 .../bindings/soc/google/google,gs101-pmu.yaml      | 62 ++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
index 9974941af439..4b48da7f1fbb 100644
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
 
@@ -70,4 +117,19 @@ examples:
         syscon-reboot {
             compatible = "google,gs101-reboot";
         };
+
+        pd_g3d: power-domain@1e00 {
+            compatible = "google,gs101-pd";
+            reg = <0x1e00 0x80>;
+            #power-domain-cells = <0>;
+            label = "g3d";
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

