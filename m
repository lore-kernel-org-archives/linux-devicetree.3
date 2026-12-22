Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938935;
	b=ayHQPYUjP9G7qvdtMd4p/saLeybBhsPDo0kztnxm7s/+pI442KaTKHm5zEmvdZviBQMC
	 /o4ZQVK73REQ+MDtGAH0PuNDfTztNyY43MB5k0l+IH5Z6zwps/Bc2rw3ypekvTikbXCWK
	 CNdy06eUnUmrJ/MLpnePsLMTTDURoWMSrDVRlOv59F94qyaecjKKs/j8sJx3rNNzzlOUa
	 f5oO8fPNPTir1QZYPzusZ01tZwA3LCm5lSxLekG3TmxjDXWOVppNANcs41DrhNuc+sJS0
	 zZ6G3pvpzvm0qAKw02xy7rocFONEDUG3LMYEA/Zq3UX9X/26YgMNSeBpRBTwHNRIYmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7As/nlc2oyACPmCwQfXKEy0qt9p679p9jjWVR4A9aP0=;
	b=P6x2PtNxvVmJVxqJVHrc5MxUAUHRg9V0NOTCxK32YJkEiRCZXERO1uM4Nq2HMbxSeqM8
	 80gULbbj9UGJixgqF4V/g8uK6A/eTVfkn7n6pT15XEkvusMaSgEViRnT32Bbr8/w1vqZe
	 yLPe6b60dVrzmuE+1thynT6/tjM/kolrqyrLg0qreplu8R3MnPKEZ6hd8/47ySPQoF70N
	 gNSTRKD3pi1DNyqLtNnCazm4sj1UIWuES/wK3stVvGalcEXtLo43XeFtR5vyxjDvJBjaV
	 J7IPBTMRj5G+vdXc5zoGGIaZgYNA5pjW5hRERRXpEujIELek1pnpm4SL2oWWTN7XpxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzPmVtu3;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383B4606A33C
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383B4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzPmVtu3
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so5486825e9.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 03:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938933; x=1798543733; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7As/nlc2oyACPmCwQfXKEy0qt9p679p9jjWVR4A9aP0=;
        b=JzPmVtu3NSZYeWyS2DlO4+IXcXzz27spv9Hc/P7U2O12mE01kX8kumJoSVa8FlNYi7
         LWhH/Vj04qybyIscsAlLurDijz/3tMilqcD631L6rwxjmOLH7jB+9qjkqmBHD78ybBNY
         ptEq1M+TEO+fQ6RePhGJKDTmCbzMPVo5LnX0DojcmyU/tHwq8vysmSbAjHCoSET9aMa6
         BPBHS8G/Nnw+ZY2GxzPR5WkmNZSOUxVnrRY7d1UFJZfrsoBChzRpRn2lG2OC/5rqdSzv
         fAX7q7xQyPpnxt3ci6Y5ljNH8GM5X2svqeivd8QJePpKcmzzYhhrfBHD2uVNz/CGccZg
         KBRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938933; x=1798543733;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7As/nlc2oyACPmCwQfXKEy0qt9p679p9jjWVR4A9aP0=;
        b=iHKg0YksPYvxpx753qompyh+CEPwtDDlOPmciI67RnAR0ZP74hEqrf2enzt2efkw+r
         EyIw5e8kA/AY0dM3WSIhvVYH1ed0ik0GnolQDla7dlPEcERBpqqi+pHc19/fpauJo/zJ
         VvP7Uw4YWSkw/JMo5/e5ZzW93t8U0E2bmVpM/xqUdA+ymcaw7Eofdz/4wqt+1ZIBxeR4
         l8O2DqPVdnLea3dGDlVGjmWOZ5WSqHI9Z/u2n+Zj+3wuwVbLC1jtQXdeDct8hnTtessM
         oAv8oflrUo7fJGGto/3LAnp1B1gVWh1SLMxcZsM1ZhkjrNYceMUL4PYbsY3HBsHT1mmm
         oojQ==
X-Forwarded-Encrypted: i=1; AL+hErEmDNGVlwl/sZ6SUOpFD8Ad/MOQv6J0Bz1kBCLUjHACmlfy6X6Hi5BoLA5zyXDBiBbPpnfR5lbQ57f+@vger.kernel.org
X-Gm-Message-State: AB4q+uGdsEcnrhx1WvNtvub/w7kncHgNiushrb5fWJmXsZfFosHd//Vl
	87C77jYkexBBSFYgc0SCqQCzBnkCPKQaiiSR6VtdfTgmAj5/agiDK78C
X-Gm-Gg: AZFdTZfvPm7mIT30rAfD8YniNtPIOKH7UrZjejtuJfsLfIOCekK3VzL8O6zSgGb2Xfb
	x+vQPG54oHhBYIZnnt4UnkIB3znmeZXWbYwt82K72RDpJcTOuDBf8Claux2CcC0TbCBFptOutit
	cfeEOisuio5LHOaGUoQOawh6NdIEEJlYkm+SpI1g4PmolFOKaAT/0CcfX7RV4OclrXbepWH6RBT
	OadVEHPxgPn7TqofJAgNcKcR5ZQu9g3K1f6HzNl9vj1BFbFwXyIxE/+yqaUvP924G7L9wbE0NgO
	f6xD+x53U7/GNEgVF8PrV2BudwPLeaM2+7ttvu23RxhCy3fWonGAAwzKuVRt6xI4gDEMYX5d+z4
	bTKL8Cbd/PxWsDILAVggzukNxN0ScRTLxq+Nx5x+DNi2TrIQMpfLKGj3dD/IBW1ajwn7UKN3P1j
	IGdUwmNnW2SVfbKrOPneQuSYMM8lOckX9xYUlXwRgzCG97W7l/3tOWSk/fVUyNeFF+cSzTN8zfK
	XE0hfSYoqgGCsmfh80YU0NnY5uDknO06QYzgyV1vjqf1HrqxTHc1TgT01DgGUVykETCYwT+WTlE
	o2u5kDCQx5M00K/H7NYeQafpOsTn+X2Qxw7HDCMMu0jwqgBqTGy14tmwOEwAmfspAWwRi4hvOkH
	3rZFIDX13FsHl
X-Received: by 2002:a05:600c:8b74:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdcf8916bfmr31365015e9.5.1797938933503;
        Tue, 22 Dec 2026 03:28:53 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:53 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 22 Dec 2026 11:28:51 +0000
Subject: [PATCH 1/6] dt-bindings: memory: renesas,rzg3e-xspi: Document
 RZ/G3L support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-xspi_rzg3l-v1-1-0dce0df2eb7d@bp.renesas.com>
References: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
In-Reply-To: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=3640;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=p1SplJ94XoO1K7S4N+bwKiYc/kJEUNIdsDBI7UDk3ng=;
 b=FLRiVJly7JImL8wUq1ly7mPSHs7CMhMj2yOpXKp68tTODBcPy2xxzpBi/zPlQ89hz++sbs7HM
 H9Mtdoih+/hBn+9AzUitpbOJLBfY7vdyQcCkubj9cr6goeStdbXhjtB
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document the xSPI controller found on the Renesas RZ/G3L SoC. It is
identical to the one on the RZ/G3E SoC, except that its interrupts are
level-triggered rather than pulse (edge) signals. The trigger type is
described by the interrupt specifier, so keep the existing
interrupt-names and use RZ/G3E as the fallback compatible.

Drop "pulse" from the interrupt descriptions, as it does not apply to
all supported SoCs.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 .../memory-controllers/renesas,rzg3e-xspi.yaml     | 87 +++++++++++++---------
 1 file changed, 53 insertions(+), 34 deletions(-)

diff --git a/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml b/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml
index cdeca4c795f3..eaf5ee9a0fda 100644
--- a/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml
+++ b/Documentation/devicetree/bindings/memory-controllers/renesas,rzg3e-xspi.yaml
@@ -18,9 +18,6 @@ description: |
   subnode:
   -  "jedec,spi-nor";
 
-allOf:
-  - $ref: /schemas/spi/spi-controller.yaml#
-
 properties:
   compatible:
     oneOf:
@@ -28,6 +25,7 @@ properties:
 
       - items:
           - enum:
+              - renesas,r9a08g046-xspi  # RZ/G3L
               - renesas,r9a09g056-xspi  # RZ/V2N
               - renesas,r9a09g057-xspi  # RZ/V2H(P)
               - renesas,r9a09g077-xspi  # RZ/T2H
@@ -46,13 +44,13 @@ properties:
 
   interrupts:
     items:
-      - description: Interrupt pulse signal by factors excluding errors
-      - description: Interrupt pulse signal by error factors
+      - description: Interrupt signal by factors excluding errors
+      - description: Interrupt signal by error factors
 
   interrupt-names:
     items:
-      - const: pulse
-      - const: err_pulse
+      - enum: [pulse, level]
+      - enum: [err_pulse, err_level]
 
   clocks:
     oneOf:
@@ -121,33 +119,54 @@ required:
   - '#address-cells'
   - '#size-cells'
 
-if:
-  properties:
-    compatible:
-      contains:
-        enum:
-          - renesas,r9a09g077-xspi
-          - renesas,r9a09g087-xspi
-then:
-  properties:
-    clocks:
-      maxItems: 2
-    clock-names:
-      maxItems: 2
-    resets:
-      maxItems: 1
-    reset-names:
-      maxItems: 1
-else:
-  properties:
-    clocks:
-      minItems: 4
-    clock-names:
-      minItems: 4
-    resets:
-      minItems: 2
-    reset-names:
-      minItems: 2
+allOf:
+  - $ref: /schemas/spi/spi-controller.yaml#
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - renesas,r9a09g077-xspi
+              - renesas,r9a09g087-xspi
+    then:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+    else:
+      properties:
+        clocks:
+          minItems: 4
+        clock-names:
+          minItems: 4
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: renesas,r9a08g046-xspi
+    then:
+      properties:
+        interrupt-names:
+          items:
+            - const: level
+            - const: err_level
+    else:
+      properties:
+        interrupt-names:
+          items:
+            - const: pulse
+            - const: err_pulse
 
 unevaluatedProperties: false
 

-- 
2.43.0

