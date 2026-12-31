Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683213;
	b=BLzWSHEqW4zAMwPvTAdHHsBEKo3g2koeQQt7Bmm5sVrH/a/FJP18p/UWAmGAJx6vF4zO
	 W/gNPG5udYVxupjk2RErXcIx8C9A//KYJtH+3dqIMyARSIHpfnkAEnKSLa3ajaM8z02Op
	 BFHHyJY1Gd05KKru1qa9IggrQd1RgEPTiYVIz/kWEUopACuKUQiACv07/JHNp2bbXTpL8
	 vTaQTX9/ydUen42Fh5oKh0ks0KnUNY34QRrh9DWdbqEYFkWRsAu5RzaTvkmQXJhyPHi0x
	 FY5t7PzRC3iCsqHGU0bCAr9erGcCBx9Tl47vcee1CGeTU1NDUW674nLkGlyGhb4hVxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pU4zeR9E8rnO0jm3Sj2NXvnZs4UuZlkBkC+lOHmhSrQ=;
	b=OTGvsQ8OPbaTOV2a/qTO+LSpBwtDTMD1sHpCzy2jakys89wH1O1u0rw/tCvPJf7XzHcI
	 5AL1kH6jaXMexIUTLmzgZU53Tf8YzWnOy0ystrxD/M2jvw9RTbAabjwGayeJ6yUYS5m62
	 +tFgSknGpYFYPYSgiogKm5zb4BsKtOsCmd5n+abHsmcHjoThg76MZtzZf45O030zTtPmj
	 7Fdx3suA3CSwGjE1VLIEgHL0/H1CdHuoMrPGhNH45/jtUrTyb91RIjAkHBBOaCLFUUaGe
	 J5h1qVtmyBExCXbEiGB2+HHyLEcjdnxAn/Kmwz5nI2Bk3FwylCOK+X5+dKADJkwDWsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwiSMfFJ;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12D8606A69A
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12D8606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwiSMfFJ
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-951589aea94so757704685a.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 18:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683211; x=1799288011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pU4zeR9E8rnO0jm3Sj2NXvnZs4UuZlkBkC+lOHmhSrQ=;
        b=zwiSMfFJbdlwzypc76l5LuVXqPv+Uo2NfVHf2CXc/BXp/Ay5RQWJSXDn7j+ZsetT4W
         NY5QbQ15v3ta80YonsuyMvCXnLfnvD0x2oB0pDa5EUX7CdnmqwB05z9AuxFRp8GYejMb
         YKNpHkEIfJYIwS+O5ZfqzeoESb/ehqeWHpaeiBtDvdGEChUqLd14y/krkOdh0fmsMS0N
         E0PiLp781awNFVuwcXH8kFtDMqYTfLd+QsNm4G7TeJHse4pdq7sMo0N0Zr4VCXscuivs
         Eyo1cYaxq2+tCKlx7fBIkkgpK9KB1LJER6VIX5sIOgZ/nf50Y2d8up7ATFdh+/lYXKvQ
         x8WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683211; x=1799288011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pU4zeR9E8rnO0jm3Sj2NXvnZs4UuZlkBkC+lOHmhSrQ=;
        b=PeLJftkjebPNrXfe1Sk75VTvgVrB89maaXDgRZyDmlNdYM7tWDFy8GxEsqboIKJDm8
         L7ulTjb/MmVGk0XLIUZ0B5J2INMWBs2utGPr4EQ4MkIG7ZJxGgiPsCnwMaES09y5wEly
         FCdKcjZahSMK+Jau2+IZtyD3bR1AOVfSjKjWl2tkwFFU20fFNtGf4oEJLABUI1yexHsz
         K7OPWhGc36YbNS3f99Lp/o+X7fkPtDAlNxtwy+HWe5yCgpeJwPwhDh5qIWi8ohcT8q9T
         AFjsbsVdtb6i2BCJ8g7vG1fBSwk/tcEX9kxFmuQr0E4HY6icvrMxpwx9cYtgdn3HhRDq
         A+Dg==
X-Forwarded-Encrypted: i=1; AL+hErF9bjdnvndvks6x3eXNAA4ztuf/X3snmL/84zwcPfSDp/GdRNDyPI0rTkpFvBC1vt1pRk0az9lcxT/0@vger.kernel.org
X-Gm-Message-State: AB4q+uFDU2Dzh8jvBAfF3ZsIjxGAU4LWCrW2v1wQTt8InPqAlgTHtTQR
	9ojrunKPE8YDj/aszQ1J0kFnn3GlIA9wIvhNzzqqymBYi+StafK2qXPq
X-Gm-Gg: AZFdTZenjfUV+QpXGv7+jqRSSUXkt6ciDgrqlRJxKutdEvn1kb4/GJcsgfMebvjQezz
	jb6EaNOKx/rdRKe72g9tOQpjH9lthTjC9adRMfyQVAxOCneDHDKxKjY+fR9P7+7cFI6J/RDI3SG
	HmVqcThaVnQcrilA1q6Ckut3+Jy9JX/YmlRk6KOKZYK+HqbaIiGlZRIOGhZK3ww1Zeesy4V7QPp
	u7Kpcmx3R4++5rTh3IjTq1hZukbf4hobrBqDo9Y3zWZbMdt9MTeDx2rrduK+qAyn1Z2TQFMayyR
	kIbvNCvJhnmbQ0poQwBLIUCxXeKvi/zCH+fTqobTPb3Wly83O+tJdrXS46hWwRXJKDOion6/WQ3
	tveWwjuc/VtRntsLPnlrdxscrMLnbuz1Lf1ye8/DDJ2gC3tcXLfBzeWMehorW7SOMGc5JfY+/ln
	X3NQEst6mA2x+cc1nnBeG9eWtdFgxcBLfXCIHpsh1JBrBEeMjHTBBuzvcY5SLKNDRP+Z17GGRL4
	xx0kUzA3hFO/gQhdiGfJM/eEsYSVkAwQmXEcYWXGTha09C9BCgpTCGvJKNYBLBJhhtiH/dWrIe3
	aznE4vSAgxs1DY2dRhKAjHkoELWmI1uYufiF/TgTWs1X90KPOekoB83ZXwmuz+nQoj/o+QILC0v
	kLRUhWooqSw0DI2o/l23b9SpA8Osmx4VVMo2Cu4qgegxiRCOJE76ohVEOUbWWUw==
X-Received: by 2002:a05:620a:1729:b0:964:5f62:3943 with SMTP id af79cd13be357-9645f623a76mr2178240585a.66.1798683210776;
        Wed, 30 Dec 2026 18:13:30 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm2681632085a.20.2026.12.30.18.13.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:13:30 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: sboyd@kernel.org,
	abelvesa@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	luka.gejak@linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: spmi: Describe an SPMI bus on GPIOs
Date: Wed, 30 Dec 2026 21:13:23 -0500
Message-ID: <20261231021325.365078-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021325.365078-1-trijalsaha2012@gmail.com>
References: <20261231021325.365078-1-trijalsaha2012@gmail.com>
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

On some Google Pixel phones, the host talks to the clock buffer of the
cellular modem over an SPMI bus that is wired to GPIOs. Add a binding
for such a bus.

The host cannot detect other masters, so the bus must not be shared
during a transfer.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/spmi/spmi-gpio.yaml   | 76 +++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spmi/spmi-gpio.yaml

diff --git a/Documentation/devicetree/bindings/spmi/spmi-gpio.yaml b/Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
new file mode 100644
index 000000000000..77e8c75269a1
--- /dev/null
+++ b/Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
@@ -0,0 +1,76 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/spmi/spmi-gpio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SPMI bus on GPIOs
+
+maintainers:
+  - Luka Gejak <luka.gejak@linux.dev>
+  - Trijal Saha <trijalsaha2012@gmail.com>
+
+description:
+  An SPMI bus whose two lines are GPIOs of the host. The host does not check
+  whether another master uses the bus, so it needs exclusive access during a
+  transfer. If the bus is shared with a modem that uses it while it runs, only
+  use the bus while the modem is held in reset.
+
+properties:
+  $nodename:
+    pattern: "^spmi(-[0-9]+)?$"
+
+  compatible:
+    const: spmi-gpio
+
+  "#address-cells":
+    const: 2
+
+  "#size-cells":
+    const: 0
+
+  sclk-gpios:
+    maxItems: 1
+    description: Bidirectional clock line, released between transfers
+
+  sdata-gpios:
+    maxItems: 1
+    description: Bidirectional data line, released between transfers
+
+patternProperties:
+  "@[0-9a-f]$":
+    type: object
+    properties:
+      reg:
+        items:
+          - items:
+              - maximum: 15
+              - const: 0
+    required:
+      - reg
+
+required:
+  - compatible
+  - "#address-cells"
+  - "#size-cells"
+  - sclk-gpios
+  - sdata-gpios
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/spmi/spmi.h>
+
+    spmi {
+        compatible = "spmi-gpio";
+        #address-cells = <2>;
+        #size-cells = <0>;
+        sclk-gpios = <&gpa3 2 GPIO_ACTIVE_HIGH>;
+        sdata-gpios = <&gpa3 3 GPIO_ACTIVE_HIGH>;
+
+        child@5 {
+            reg = <5 SPMI_USID>;
+        };
+    };
-- 
2.98.0

