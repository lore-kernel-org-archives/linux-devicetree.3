Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790006;
	b=ZOiw8Z84z8KO1PRfEZTvfB5y83K7D8jdx+bk1f1kXel9gwahfI7M6e8St0Xzg1NcNHys
	 huPRJH3idTsvdxXu8yiXPcZdvuo1GaKbYKuuKYyLGPDj7J5zROdmd8w8LO2RiFgnaKyoj
	 JQ+4/PwP7p0BiFq9WaRiRU/XqLlGYNEpuBvGd1lWu0PxXo5LyzEEXS4poP/LyOKJjVbF/
	 3GDuXS9Dn21TStWF/MZ+xfRsQo/LdI5ScJ4R0fUzSJL0sxYggd8Cmawkn/riS+6FWE1S0
	 4gCfzBwkrSe19OjK+MChvDEeAz8WEW4u2t/dKVJ/cC3tt/cN3EuVRjtMOYnAXamS4qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3cCZ5ch8AZXoYXs0kzMN7FK+tOdGcv8fiVkaQElOhSg=;
	b=RzHGn7AKpb15J3stJURvmefp/Olfrre0vivKAXZpVjV91JiH8WXwPXzLqf+rDtZVLRUb
	 GiaYNPlFYZrV6qvgxjbVtfUCl9KebYuRfqA03MeTG+OHxWpnZTQDBWIEHJSXKkM84H7bh
	 NRYI01W4OARNdnPUhwgugVda2xZlj/nyRfLsFzgMp5bAAQ7P0NlGjcyr9OzD3NuletJ6R
	 s47Gz6f7lpWNzwzCaybrUtPgo8XZ80HKCvn+msftp/cm6pfTvRnNWUHpEySD4qF/FZhal
	 Hs0GTYT69OFQA4GFaroROHv6vqogH9aX7WJoL20qGlfu+LGVCcUDxmxM3UHzUui2Hog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0XQ6ANz;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D549E606A697
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 18:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D549E606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0XQ6ANz
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so3429145e9.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 10:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790004; x=1798394804; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3cCZ5ch8AZXoYXs0kzMN7FK+tOdGcv8fiVkaQElOhSg=;
        b=N0XQ6ANz5E3pXbLEab1AMNt9izWutn+k+gJaFlQ1VtDfuvvNhcpSCtYaauDbVrFIoG
         cUsg1N8hnpAnfZhfy88FzabJttTH9GixvECgeEMwsSAkSg74sXH+oN+99P7WQ6ILc/9L
         dvAj07z0jwXzKtcI1dTcG4WDGSRepfTLTFjWlsLAG/rmUarpG5vEIZQ3p4IAD3ixM0T3
         gUYE6ADpwNvSVBXCjooXypUtCa1Zy5mB+8JDOjagfXehCcvz4SDdHXgrRfhQwNNUKvY8
         rxnLB0k/6qfBke5X7x2I2weO4pZ+QC7/g0cNfGOMWmOhGNpGh30KaNqPWzQhowV6Wqow
         6Nyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790004; x=1798394804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3cCZ5ch8AZXoYXs0kzMN7FK+tOdGcv8fiVkaQElOhSg=;
        b=Dn4tQxbjrE2NFfxHSx+pkEmJwtRN7hZnRUlvafG7SRkXWIT4arii9SCei6VZyJqtx2
         2H8OQkg/3AUJYwnPHYzFrmM699ItYHR8m74petuRU8+PV8vEsL1JnyefCBoi/dJTesyx
         ssHLo+Ru7MqNOr8M0pZomLiSbd4L6wbwWZkxO/1tMlCYj9JUKEVrg7nVfG2pPT72VL3X
         wpyD1+7YVkKGPjFGo1GAuZPE5EIq8vfYhIV+oTZ0pN9p3oxz06Ax8Dx96cJwuWzvyH+Y
         m/g4R5i1A/u0ZFtmWH4xQOur3QNO2eBwQxPgXRZKL0fIXuJBbksj+DO2zz/RKVo00d+u
         wZ+A==
X-Forwarded-Encrypted: i=1; AL+hErEsgv4j4K2fDSGf9VtlmM1As9Ls4/TBsMlMndDK3KlSRfOkqpdcIFITaliz10t8AKPcQ7SkoR6zZ4o7@vger.kernel.org
X-Gm-Message-State: AB4q+uHDTSQd/5Nl//QwW0041zNaCZDgotJxknEFt8NGKKmosqx8qDNx
	eK5WLXCRYoVRH/rB8hLp/HYfH4HD+YBM0ZHoKh3tUahdZwjl7yTBXPHB
X-Gm-Gg: AZFdTZfo6zjg6riRDGDYhqP4y1ah8CfjOqEzrDI9jDRh/Zt08FzZXOeV0Jg5THu4F4S
	maeH2A2jE3AG9Agyio4da4Wc//1YizpEFR6fCYGrqAaJDknbrnbwrEOwZRL/chtEJJt6soQ6bei
	oL45bV31XDGIzua4V4PX/Qk4XPxYrsmLiJOwbmZRmDcp6TR5tkuR8e0UGfX2Q4ZCi31fsq4zZeG
	iAnGlOnYmmnSk+2t+rMP3h3rsqaNOPuvsQhN9RlpG0MSTJ+abJqRT5tX/0fu0Fh8MUqvlv9QEvQ
	FWTPvzJtTmaFtnI6Hb8+Dhm1v2huUEVU4Bm8jVIi37eeHo2CRvRt6jcCTGv8secruk6RoIS8sSO
	svjCMM+9iwoNFh1MWnLo6KY3pveJYOr5/QZDgZUaEGykojCtWc8BDhTXhAQgTDHfO/TV4mHgL0u
	judQRY98Gu0IlDOgFKnfuPcA5PXp+6RZLXjHn3DXraXkcp4SsgkLdmXYTcGivP/eOEj3eC0jfAq
	/wuZKiE69Rb0C0FVLdhAVrCfe8ptpj/lGqlWDL/k99886eLSb4cWDTlItMT8t+DXK39dWSWQ+L8
	Tb78LqknLQ9teOxgCQp/xVOog0+P+NoYIjBrwbzwiUjXaLnuYXzTeUpMAsH1SYi9iVFRrLgj60O
	OtjzijY9sX7g=
X-Received: by 2002:a05:600c:a0b:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdb254b21emr83391205e9.6.1797790004181;
        Sun, 20 Dec 2026 10:06:44 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:43 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:38 +0000
Subject: [PATCH v3 4/9] dt-bindings: clock: renesas,cpg-mssr: Document
 RZ/T2N support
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
Message-Id: <20261220-t2n_bringup-v3-4-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=4529;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=wra4Q3ciFpFjZlFbJwj5/SDF0n+owvfvBmw5W+wpqA0=;
 b=fQFhAVZtinE+qqiYTLdNEFBX6dOPJwIbvUBISUh4o/1VjSB7ZpAHDZopBw8qOD3Zqr+zIBWYw
 S75mApdYgpzBJhE5J3/zR9E6m5Ri4fzJlaghPKcs6MIgTbXIpVIx3sz
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document RZ/T2N (a.k.a. r9a07g076) cpg-mssr (Clock Pulse Generator)
binding.

Unlike the RZ/T2H and RZ/N2H, which take a single external clock input
(extal), the RZ/T2N has three clock inputs: extal, sciextclk and tck.
Add a dedicated compatible and constrain clocks/clock-names to these
three inputs for the RZ/T2N, and limit the RZ/T2H and RZ/N2H to a single
clock. The remaining SoCs keep their existing constraints.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- Restore the previous constraints for the remaining SoCs by limiting
  clocks and clock-names to two items, and clock-names to extal, extalr
  and usb_extal.
v2
- Updated commit description
- Added missing tck
- Fixed the header with *_CPG_MSSR_H__
- Replaced the macro R9A07G076_CLK_CR52_CPU{0,1}->R9A07G076_CLK_CR52C{0,1}
- Collected tag
---
 .../bindings/clock/renesas,cpg-mssr.yaml           | 45 ++++++++++++++++++++--
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 24 ++++++++++++
 2 files changed, 66 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
index 655154534c0f..26233ec26b06 100644
--- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
+++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
@@ -52,6 +52,7 @@ properties:
       - renesas,r8a779f0-cpg-mssr # R-Car S4-8
       - renesas,r8a779g0-cpg-mssr # R-Car V4H
       - renesas,r8a779h0-cpg-mssr # R-Car V4M
+      - renesas,r9a07g076-cpg-mssr # RZ/T2N
       - renesas,r9a09g077-cpg-mssr # RZ/T2H
       - renesas,r9a09g087-cpg-mssr # RZ/N2H
 
@@ -65,16 +66,18 @@ properties:
 
   clocks:
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   clock-names:
     minItems: 1
-    maxItems: 2
+    maxItems: 3
     items:
       enum:
         - extal     # All
         - extalr    # Most R-Car Gen3 and RZ/G2
         - usb_extal # Most R-Car Gen2 and RZ/G1
+        - sciextclk # RZ/T2N
+        - tck       # RZ/T2N
 
   '#clock-cells':
     description: |
@@ -108,6 +111,22 @@ required:
   - '#power-domain-cells'
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: renesas,r9a07g076-cpg-mssr
+    then:
+      properties:
+        reg:
+          minItems: 2
+        clocks:
+          minItems: 3
+        clock-names:
+          items:
+            - const: extal
+            - const: sciextclk
+            - const: tck
   - if:
       properties:
         compatible:
@@ -119,13 +138,33 @@ allOf:
       properties:
         reg:
           minItems: 2
+        clocks:
+          maxItems: 1
         clock-names:
           items:
             - const: extal
-    else:
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              enum:
+                - renesas,r9a07g076-cpg-mssr
+                - renesas,r9a09g077-cpg-mssr
+                - renesas,r9a09g087-cpg-mssr
+    then:
       properties:
         reg:
           maxItems: 1
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+          items:
+            enum:
+              - extal
+              - extalr
+              - usb_extal
   - if:
       not:
         properties:
diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
new file mode 100644
index 000000000000..047a40641a76
--- /dev/null
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#ifndef __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__
+#define __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__
+
+#include <dt-bindings/clock/renesas-cpg-mssr.h>
+
+/* R9A07G076 CPG Core Clocks */
+#define R9A07G076_CLK_CA55C0		0
+#define R9A07G076_CLK_CA55C1		1
+#define R9A07G076_CLK_CA55S		2
+#define R9A07G076_CLK_CR52C0		3
+#define R9A07G076_CLK_CR52C1		4
+#define R9A07G076_CLK_CKIO		5
+#define R9A07G076_CLK_PCLKAH		6
+#define R9A07G076_CLK_PCLKAM		7
+#define R9A07G076_CLK_PCLKAL		8
+#define R9A07G076_CLK_PCLKH		9
+#define R9A07G076_CLK_PCLKM		10
+
+#endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__ */

-- 
2.43.0

