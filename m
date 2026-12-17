Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480888;
	b=sirib6hguM/t9ibrff2rp2U7+4BTFfCEcRKaVwQCnA4It6MfGA/5kKrZS3VTtvbxwhg8
	 1LeG/L2y7d4830hAhcEGvFkfBNC9X7m8jEIrd3tA4HRZrYeBvobzVpF03PRm6xCXDGxuI
	 VjLyMFKkgEnrSHKCmmitPCrOsMAkKSR/D1zkzUrCP3cfydFKNwwjmSPR9VWbx/CKTCsE/
	 tFIemFd60kUXRbwmD5Quhik4q0Ox6B09IU3Fo0rKDqsXRyuDUu8u5N/StIkKYn1LC28mn
	 hv1B7bXh4tP7ZwjJDL0uh7DzkgB/lKLXSdUm1+MDWOST5ZyWWc1jUYFk92w6id5EeXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G7EMSOj2Ra4wcJ7asJH8tJErjb8imbU/i1MXYKPdA6Q=;
	b=bFhVXcIjSuDILLLifo234EVgKruHKGLQgszJcLXYD+k4DmAJ8VceKRdhe+5w9qVwlrAp
	 4g55gU5PfvnJUsYxdtZmQu3oOaF+HfQ0tAiYdgoIi6TqDv27h0nBlLjw8UA9Arzv9qel9
	 23Gax1Pl5vPh3m9zX1RymPOIwSZQhX0z/me2m5Nj+TMI3hF8iQJ8ZeWwM5F65cOPJDE+c
	 st3lUgtllIbaT5NQiFFnT3eIfN5tl46V85bQsG1o6AKBseSuk3n1YqBqVMi6IhRD4yPQr
	 cOi4JSvwnMJ+sCeei3gOlYltwM7jQ2jmyqrawjqLRn5QTfzi97JRahDY3/uWZ16zLVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjJA2iCz;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8158C606A322
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8158C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjJA2iCz
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so359164eec.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 20:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480888; x=1798085688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7EMSOj2Ra4wcJ7asJH8tJErjb8imbU/i1MXYKPdA6Q=;
        b=kjJA2iCzXVZVNvscyIFyN2s/TVM0YQURxUMJbojDzeKfkT8MMd/XjhDy3SSBtxdqHT
         0HDh19LwjMienf6Lm+wsBFM2XW4g1cSKivDa7EMO4K+x+jrQlSjYbbpTsnH1944jf66o
         YYcmgPKQ/zsNmmFDjzcPiCRLvmna/ineb28zZb3TmK/bK/bv9xUOYzqYdphTJF6qzZZ0
         gHYxxO8JsgYt6hvk/egVOW5i2dIUw6CFtdEP4381enUq0ZVpVmjF3KVCC8H4tkUg0rL5
         5f+9x76+vUrKBXUK61nSpI64lCIC52NAOGoIyOwu+ikxJzEc5dlw73M26F6NbvbDbvHp
         Lu+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480888; x=1798085688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7EMSOj2Ra4wcJ7asJH8tJErjb8imbU/i1MXYKPdA6Q=;
        b=blr4bCXcdSP+9pL1qRo3WcXFtPouEMcxegR+lZmDP/xNpNob6VFOD5GBRBUEEn/jXc
         lNyNLPBYgjejx0SwQhAHwGEDte95BMsXP2wwLsuOhXE7kapTVggWkeXHuF+a4ymEgPsj
         pl3qQJkGo3O44w/Oudy6E4GvKKWBjxirsrRIqXEmt6k/OSYOLopRo2rSwxh+9jxRwRjQ
         HuWqvoTbsCzk8HutgNdiTHZPdoqqeLD/luAJA9u+MDOLkGgY33/UEU31TsbBwrzOSPAz
         Emq02yr097acD5txkDK6b+IM+MbuiagTMF2t7PQuH3iQXY+gS+fy1e+c++OtRqQ6xMw3
         EyQg==
X-Forwarded-Encrypted: i=1; AL+hErGw0Pr6QYcqeQmJTavsk8U69MTvjmhg03wi+iMXmzNXYhOR+ZMTeisTrHKI7f4b94f6klXfJArd/6rE@vger.kernel.org
X-Gm-Message-State: AB4q+uHByGhZHo4pQLog8Kqq3AZBjudImOSX+vEdxR9bthu9nk51XB54
	ambg6M3338iIbE/0MM0CK0XIIEzjP6/zV7HpmbdJKR8wGouSTC387i23
X-Gm-Gg: AZFdTZeXL5QGbXnwxNDOKomTcqzP9/iPQBgltjtCmh0Tsaa/EI1ApWVcZfEhRwMYYRA
	7ms19q/ILB8LV7TmGLC6ONw99PKobTdFoySMBUBVFpZJzTAcBBa7CV3kWOS1HF/DH0WhB5iOMeq
	ug2V3cI8abPugzLcqMawHUBEIK0ByuVjA+YAabQKHWI4ZnLnDBbT/CfZuywKSm6lHfFlhJ/NsuE
	m1WSTxJSpJsbBaIUsYXDTJcga3EsizA4W+e9K13kmCJHcTT4z+Fr+8kiYkwdKch+G2maVnCr5/+
	OMFScEVMjBjRi4mIfPNwU96m2BjAdTiMjyqmOPJ3iO4626q/WoZzg04RAHoHXI2EKtNrQMIliOl
	cJvmJmsmYjEo85mbob2BDtTzSHn1HSNgT+riqyaacy6urR7voj921NcyFGmGKVbH8fhgsRKcCF3
	07zgBxUU2GDJhc5AKZ33QmEjM/A9fil3bzhn9l8kORjEGzeQtwnYw0VDldwJ1xyWjcDFoibxBaX
	lCjcaxivVBehNxnSaARW2HD+OxAtI1jlnr3vxz4YRwA7+PoO46cgYHkaVJbb9z509sIoX6o5V/a
	lQfnTaK7nZlnlj3BfEuCXkIoILKKk6RDmaZfre+VILZ6aa0gBVYCBLUUhi5Eo8zHQUc=
X-Received: by 2002:a05:7300:7488:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-38a725df985mr636368eec.20.1797480887408;
        Wed, 16 Dec 2026 20:14:47 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:46 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/3] dt-bindings: mfd: rk8xx: add board level power hold GPIOs
Date: Thu, 17 Dec 2026 12:14:24 +0800
Message-ID: <20261217041427.926-2-yaozhonguwl@gmail.com>
In-Reply-To: <20261217041427.926-1-yaozhonguwl@gmail.com>
References: <20261217041427.926-1-yaozhonguwl@gmail.com>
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

Some boards route "power hold" lines from the SoC into the board's power
circuitry. Those lines have to be held asserted while the system is
running and released before the PMIC shutdown request is written,
otherwise the rails can drop and come back up instead of staying off.

Add power-hold-gpios to describe those lines and power-hold-delay-ms for
the settle time. The driver reads them for every RK8xx variant that is
the system power controller, so define them once, in a schema shared by
the seven RK8xx bindings, and reference it from each. The bindings
switch to unevaluatedProperties: false so that the shared properties are
allowed, except rk817, which keeps additionalProperties: false and lists
the two properties: it also references dai-common, of which it only
allows a subset.

The array is bounded at two entries. Firefly's vendor kernel handles
exactly two such lines, pmic,hold-gpio and pmic,stby-gpio, and its board
files use one or both of them, with an RK808 and with an RK818.

The lines are released from the PMIC's power-off path, so they are only
meaningful when the PMIC is the system power controller. Require that.
A board adding these lines is expected to switch to the generic
system-power-controller property at the same time, so the deprecated
rockchip,system-power-controller spelling is not accepted here.

Claude Code and OpenAI Codex assisted with this patch.

Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/mfd/rockchip,rk801.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk805.yaml          |  3 +-
 .../bindings/mfd/rockchip,rk806.yaml          |  1 +
 .../bindings/mfd/rockchip,rk808.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk816.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk817.yaml          |  4 ++
 .../bindings/mfd/rockchip,rk818.yaml          |  5 ++-
 .../mfd/rockchip,rk8xx-power-hold.yaml        | 42 +++++++++++++++++++
 8 files changed, 65 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml

diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml
index 7c714472..38108fef 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml
@@ -76,7 +76,10 @@ required:
   - reg
   - interrupts
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml
index ecd9846d..7c35e987 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml
@@ -129,6 +129,7 @@ patternProperties:
     $ref: '#/$defs/rk805-pin-config'
 
 allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
   - if:
       properties:
         '#clock-cells':
@@ -150,7 +151,7 @@ required:
   - interrupts
   - "#clock-cells"
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
index eb5bca31..5ca76ddf 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
@@ -136,6 +136,7 @@ patternProperties:
         enum: [gpio_pwrctrl1, gpio_pwrctrl2, gpio_pwrctrl3]
 
 allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
   - $ref: /schemas/spi/spi-peripheral-props.yaml
 
 required:
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml
index 50dfffac..d51f8157 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml
@@ -119,7 +119,10 @@ required:
   - interrupts
   - "#clock-cells"
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml
index a58d9455..c0c8decb 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml
@@ -107,7 +107,10 @@ required:
   - interrupts
   - '#clock-cells'
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml
index 2cb6d176..6207c426 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml
@@ -55,6 +55,9 @@ properties:
 
   system-power-controller: true
 
+  power-hold-gpios: true
+  power-hold-delay-ms: true
+
   wakeup-source:
     type: boolean
     description:
@@ -157,6 +160,7 @@ properties:
     additionalProperties: false
 
 allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
   - $ref: /schemas/sound/dai-common.yaml#
   - if:
       properties:
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml
index 90d944c2..c9b863a9 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml
@@ -111,7 +111,10 @@ required:
   - interrupts
   - "#clock-cells"
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml
new file mode 100644
index 00000000..6be3e1e1
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml
@@ -0,0 +1,42 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/rockchip,rk8xx-power-hold.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Rockchip RK8xx PMIC board level power hold GPIOs
+
+maintainers:
+  - Yaozhong Li <yaozhonguwl@gmail.com>
+
+description:
+  Properties shared by the RK8xx PMIC bindings for boards that route power
+  hold lines from the SoC into the board's power circuitry, which have to
+  be released before the PMIC is asked to power the system off.
+
+properties:
+  power-hold-gpios:
+    minItems: 1
+    maxItems: 2
+    description: >
+      Board level power hold lines driven by the SoC. They have to be held
+      asserted while the system is running and released before the PMIC
+      shutdown request is written, otherwise the rails can drop and come
+      back up instead of staying off. Only meaningful when this PMIC is the
+      system power controller, as the lines are released as part of its
+      power-off path.
+
+      The lines are released in the order listed, and power-hold-delay-ms
+      elapses once, after the last of them.
+
+  power-hold-delay-ms:
+    default: 0
+    description:
+      Time to wait after releasing power-hold-gpios before the shutdown
+      request is written, to let the lines settle.
+
+dependentRequired:
+  power-hold-gpios: [ system-power-controller ]
+  power-hold-delay-ms: [ power-hold-gpios ]
+
+additionalProperties: true
