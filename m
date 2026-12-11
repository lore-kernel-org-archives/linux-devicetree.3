Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007982;
	b=uRTEq+leLBtl+7GRYwTGEjaxdrWRdgqhyXeR/NLqHhW9VUKDlGAvZZfjNqSZ+nmlcqoH
	 cIRMMWphhBBm1BWe5IxM83xmWuAkhX4ijlcFFYT1vxyVH0TpAePVa9HWb413wyZ9SXGC9
	 3jau8+sfKuOlf+NLKgunlH7a6YN+gKOuhOPfkmicpVcHbKI4LAwiMVt/guQ8foZyzsrGz
	 ho8iWZbE62cMuPEnW4J1E1xYxKZwUTeZrwIPbZsdgT51G8Fw8dr7tctIBhlYBKcjn4a3G
	 f4I0p2yRfvKYJ6ux7PeWgKx9C+xIFkkfaeBl0nN2NN1XFCIoliEGQe1ElQd/Gqi1Q/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mqtb9cX5hnfLafI8d4O1LSab9JBlyG4TyNSTPPDANGk=;
	b=DX0Gqcov1Bf+gNGf6JzRTSnJwwd4AYl5fFtnMt+4HHT2wywWL3DDeJm/g/+qzWNKEYFK
	 4+sYH0dWXiBJVAtM0mJ38iWI9XBjrVSJ0f183dhhZ6s7ig+JFThu2whnB07LuiE3ajwUr
	 E7U0R+2/nhHyqkHbCran6XnuGvgx/vbtIi8QBbS4Xx1CVDH0LNgvw5F3mz+N3p5yNpjHF
	 F8whlAJnF1kKaSTDAwb1YbqCnBexXgVMWvCaIWphRtr9AwX6rRCSr8x79Il5ltDkOi79I
	 +5b6/1wxnA5MDzEIwd3rVaqwn61m+08OE2R5l0sTw2L/anESbPyG+LZA106SSYBsIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=mAdDItFb;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85ED1606A32F
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85ED1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=mAdDItFb
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8643e92736eso608630a34.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797007980; x=1797612780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mqtb9cX5hnfLafI8d4O1LSab9JBlyG4TyNSTPPDANGk=;
        b=mAdDItFb3/oVd1IoMflnA6cxsd4JcliOMTe+4XkwHfO7EDkBLETab2QZ/4G46YAntX
         2upt+4t0+iKn3Xpmcj8geAsCWxM6stC9w3OOHGHVLPN/EWZpPWywqsMCTa5EZtc2178Q
         NWrVosp2c5Dn2Debax0rzhINlDrOMSJPsjI3QuF+MHUodbPZPhs0XJVy1tCkryQ1YhD7
         aDFOulZfpuq65mz7Ea7AXWYfKAez+q87V3xllWhh6FBhQXuxpeIaJnnzhZbejGMm+mey
         0xqp3eBKL5Hb9Iscj1xs9efY3uP+eIslMJQ2T0+cVe4oGoBc8jhiN/hq9+E0cCEwZEtg
         gFyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007980; x=1797612780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mqtb9cX5hnfLafI8d4O1LSab9JBlyG4TyNSTPPDANGk=;
        b=WIKKrrYo/fxOrKbyKD1S4zEuxZkE6emzIcfejtNA1vqBPad8yyoAfXAgmCAgxf4Bz5
         0sUBVgaYQwF3Jy3mUACcnpY5fkORg0Dfzz4H4b3LgjuQZUprBd6GGOWnBznj+ZMMs+TE
         fJFBuqWIHENgy1siFFhrw5PWgv+JRTIwmn3Uc84BMDKBC0WJvtwpLVkki8CsYOyggm5q
         7/ZBGQGavTGM3LEbTjPZUG+KeRramD6V/ZYRuKq9lOMNjZ1sTlMMPxi985uGA8GyHEME
         jG573z564PBohtV5dvVpoxC7IbjU/4MuxaDVNlO9pl3etxHUdeQ8CkI/L6ghS3bGWDVT
         /poA==
X-Forwarded-Encrypted: i=1; AL+hErFUzWbIwhBj49+rIAK97MIAgC4ZrhNHQZgNLK38HjQX/A0aPOKlTpgeJUlqncR6/Tl2Q8blwuCp9nev@vger.kernel.org
X-Gm-Message-State: APuU4Z+iJeOV7jlZJrsG+hEdiCYlaK+ihqDUpqFY7c2tiXqGsunCgSOv
	W75THgdQNbKqWrEmb+aNiv2hGe6qxEbkFdjbq10hCKCw+k0TIJ0ccrkJi3FrfpRuAlE=
X-Gm-Gg: AZFdTZc7hd/gDbwUgLXvMB0jfRARAs8Py5AocgJPts8HqiUO1DF0ZxDB+UuQSDqAV6p
	QH8zMUAHu/+6jkJ0yvB+h0OjS9YwO/npjwIGrsdFvYSPniT2LMgDIycg32+I44NVE9b+r3ofHAa
	zK9S94h3dggNAILKhTE81rJrPl5y8wcr6gejhWo2S5lx5QR2Wyv+t+6DR15d5kQqMN5FjG2fwRL
	pm5q6wdutb8k1rYk6Uy1DAz9EqZIeg34ZfMEAeOjAMSvOpFr6sY7xHKJuQaOHg4tKyI1tift3ZR
	gij/ua07m7ibkPI6KSNSf2fyyL5O5+KFleOCyn/dlZLipMndcV1ISnc+QDlOYty0JWPOaxLyZiL
	e4cgHaMiqXmIDLH1vEGP0aBDFUm/Gy7uJNEdmCcIDhXQw9Wr9xb+WlkgJEtlyfUQJ6nTrW/i1Np
	1Ls7l/lwprQeuKbI33If8vZAA32jI3CicGPGFB0ePSrLUOa+n01ZA7279LxZHJMG9cF6p4s6+dg
	dN/vYp1s2mkJpR4pr14F9+Isa7r3IJXmIc5CKv+TvrB8VOQ86Y5rdwlugKVDTUT0M7ToGruS3Dg
	HBf1qsJHYL5+npmYGSe6seo+YuB+oX1pMOTPn4lrFG+al8M5z+F0Fwleo6A=
X-Received: by 2002:a05:6830:905:b0:864:5046:a402 with SMTP id 46e09a7af769-8645bf08a23mr3950824a34.9.1797007980389;
        Fri, 11 Dec 2026 08:53:00 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d577e0sm1824447a34.18.2026.12.11.08.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:53:00 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: tglx@kernel.org,
	radu@rendec.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: p.zabel@pengutronix.de,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	danielt@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Daniel Thompson <daniel@riscstar.com>
Subject: [PATCH v3 1/2] dt-bindings: interrupt-controller: introduce toshiba,tc9564-msigen.yaml
Date: Fri, 11 Dec 2026 10:52:54 -0600
Message-ID: <20261211165256.3050979-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211165256.3050979-1-elder@riscstar.com>
References: <20261211165256.3050979-1-elder@riscstar.com>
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

Define the binding for the MSIGEN interrupt controller present in the
Toshiba TC9564 SoC.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
 .../toshiba,tc9564-msigen.yaml                | 71 +++++++++++++++++++
 MAINTAINERS                                   |  7 ++
 2 files changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml

diff --git a/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml b/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
new file mode 100644
index 0000000000000..fa427a5b46709
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/toshiba,tc9564-msigen.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Toshiba TC9564 MSIGEN Interrupt Controller
+
+maintainers:
+  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+  - Daniel Thompson < <danielt@kernel.org>
+  - Alex Elder <elder@kernel.org>
+
+description: >
+  The Toshiba TC9564 is an SoC accessed by a host system through the
+  upstream PCIe port on the PCIe switch it implements.  The chip includes
+  an embedded PCIe endpoint with two PCI functions that provide access
+  to various peripherals within the SoC via their BARs.  The peripherals
+  include an interrupt controller associated with each PCI function.
+
+  The TC9564 MSIGEN (MSI Generator) implements an interrupt controller
+  with 23 hardware interrupt lines.  It aggregates these internal
+  interrupt signals and delivers them as PCIe MSIs to the host.  Each
+  PCIe function has an MSIGEN instance.
+
+  Each MSIGEN uses a gated clock and reset line.  These are provided
+  by the clock and reset controllers internal to the TC9564.
+
+allOf:
+  - $ref: /schemas/interrupt-controller.yaml#
+
+properties:
+  compatible:
+    const: toshiba,tc9564-msigen
+
+  reg:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  '#interrupt-cells':
+    const: 1
+
+  clocks:
+    maxItems: 1
+    description: Gated clock from the TC9564 clock controller
+
+  resets:
+    maxItems: 1
+    description: Reset signal from the TC9564 reset controller
+
+required:
+  - compatible
+  - reg
+  - interrupt-controller
+  - '#interrupt-cells'
+  - clocks
+  - resets
+
+additionalProperties: false
+
+examples:
+  - |
+    interrupt-controller@f000 {
+        compatible = "toshiba,tc9564-msigen";
+        reg = <0xf000 0x100>;
+        interrupt-controller;
+        #interrupt-cells = <1>;
+        clocks = <&tc9564_clock0 2>;
+        resets = <&tc9564_clock0 0>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a6474e59d1e5b..5be3b76190aea 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28946,6 +28946,13 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
 F:	drivers/media/i2c/tc358743*
 F:	include/media/i2c/tc358743.h
 
+TOSHIBA TC9564 MSIGEN DRIVER
+M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+M:	Daniel Thompson <danielt@kernel.org>
+M:	Alex Elder <elder@kernel.org>
+S:	Maintained
+F:	Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
+
 TOSHIBA TC9564 PCI DRIVER
 M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
-- 
2.53.0

