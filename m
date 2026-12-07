Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668322;
	b=S3nMUwQBOvgjqPvtFK3k3g5P+ugklfE4zK9PJeqv0RjN+Z65dI7K+SJa/fXsohj11jpy
	 tCoapIo5y5gmB9/ZF14DYIv+v46GwGPqZ973YXcO+ZHJFBanNh1qonNIKUrZTLelUbPy4
	 Wi+NvAqTJyCNMkR95uKVNBar8cnTxxD41lqiFKJ+ZZZIar8pBjZ4dIBSokO/DL+78UAj3
	 DSiJ6CXa0d67VOzLW3A+IpHWA6Xcuuk0vrHm7dqWqpd1cjDVdTHxNz65EqErBVRFfEAEJ
	 ftRTVCxf+gXuIMordGDe08279KjNtoyagkwp5yrJwGMToat97WOGJ86a8l1/2rCONKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uhlfBwvc4Egv2BGtn/0jmo5dcQL20Wsbloo17YTw7Kc=;
	b=E7SFJ5yqxGq6E6JF1aJY22peL38R57ZlPJJppLW3LW1SdXWJtNLqGE0UuzgJ7C71JwYt
	 5FNeSvTyZeTC8eQKnbIgG0p0GvKyadEJW2+FSyMxouxYz7ghL3YKmnT5bYh69U4bjrmIp
	 NgNtpcpVfnSQt1boIHbaR01vOWtjkvIlM3by30/jj+gWjzb1FaoiMF5n88sCwmfUGHlr0
	 WvU6ZYFWPN3Vl2Df9rKi/tVP1rQbCL/YKIBNMJp6YOWQiY9LDeqDf5pPlu6J2NuCvfgvn
	 bhB3Mm3j8B4MBJJLZarCE2v62/49qffpyFcalMnr+fSgfvkkqQM3lCHqXRcV7+aQFeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrRr6X0X;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448FF606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448FF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrRr6X0X
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so3076269f8f.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668321; x=1797273121; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhlfBwvc4Egv2BGtn/0jmo5dcQL20Wsbloo17YTw7Kc=;
        b=VrRr6X0X/x7Esi/QRGEoxiBLVIteG7OUhBR9EMosxb0V43BVbLiyvzHeS+hTTjVv3J
         GkggirkLr2Ez2f89n3IuEYUWawClE6ZCrCU7QhK5OKEEB3G4yCtB7zc8zHrdWDvuHyQN
         5XfBR2MbnoqPBIdZK2VrGXNXX05ukl774dL4j28lXl1loL3lbCKMXRnlbR6gLdHHNRFf
         VwTkYOYpuKbdUHS+gGnwS29psb2uIDUIVPh69shUWER6ei7KC6LtQPTc6HJCTZHdNKGU
         SE1wAHmD9jnc/qLpDG8cNg8ZEFW8vaXYm9mOy8HfWEYZrkapydlcMQF4MzcQpfbzjZt3
         T79A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668321; x=1797273121;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uhlfBwvc4Egv2BGtn/0jmo5dcQL20Wsbloo17YTw7Kc=;
        b=IltkiElo54d/NCyZrpFDIa/la3ZBeN4oC9Yok7VIo1hk1EvVAtySgpda4CzQ33djpM
         p9XXtf9fSd1YaIP9/7bH3nH8Cv8iMuG493AmB3v6G4Y7RLeB1oFhcuWuuk6KB4YbKqxd
         gyQjV0racfGiyfL2u+uMQWFE4m0TYeVHoUr9tTz5kP3vbTii9vvdXR84rzwhD0ZI0tmr
         WL0nacu8h7zNqcaTDYjXyFhNPzqoD8SNWOS7EYt2Kz1ivGzmbykK7KDnFMeSIg2q4O2r
         YMt2NUwdepB9nzaW70Vr7ErSGztl7OG4y9DnwrVez53of/sm02HYlmLzkZWfAwsR+RV7
         d/mw==
X-Forwarded-Encrypted: i=1; AL+hErF21re9XLBfWfCuBuzLD3IJOMjFh3/KJcIdzghzt8edaVLM+GDwdvVls9ta27fmsMoMVlx6VVVQ3o36@vger.kernel.org
X-Gm-Message-State: AB4q+uHx7rOkWgkkqXYKNQYjnr6KVROrhLB8FXe7wzGAVeArXWJtBhzT
	JlXMIwCHuNYy8VK1Kq1LQXPa88m7XszmiSTvonrSToDF5Z5Iz+GiTuGM
X-Gm-Gg: AZFdTZf+dxagk535kNalMcYcXe1UrwGJEgtxpQdd58scKzFujrCDjcPRa2lUoMmV+Xj
	I2/NC3O1/ur3PVFHfbNoB0k1YT8s0DNU5erI+p2wP2x+I7hkx4eKPMah+qdLEZ0ZojnXYNA0+2W
	3eHqcnDpg8NtCQX9uWBEn7cFD860aTvn/zGyUUCf8XWgF/5Hzuq9RAXTyY9g+eyelsfrlqdCmz8
	l4eJxttSduy/AfWTPGeiDrRcvQ9/0XUmz80bBT4qA2QricJSpPXIW4vhUga6HmBLAO33Y87tFG1
	ylJC7SQMLhOz9JDHov0nIFAn40dk4fMwJeEWdgQddxPYB/xP1nGRlCBWRctmXTieKO7FduGyHBZ
	9Udc3afPusJF8DwXvtsYUOeX63W7Ef0SIcwDtJNcHRsdg1taxrsrIB2bD41a1tdMfSNu6PuoD3K
	bXCqNX6sn/Z7Jt2Ly7etmc/NWal1c4v9R+62t91LVTm+pN3/KpM5UY7v5lXUzx+7ATC2nskEW6s
	g9oFtmu/jmQzkjfSbJJbgfTOHwAf6IoLNNXX7XCh1/r1cUnOyIWMqstRQFQkWeZWPNrwlxtSxX7
	+LlyMIex/L2e/QGxCv6ebriKEH7ITv1nyhlf/NPPD3bdSVIrL+4yPNR1sOFbi/Ur
X-Received: by 2002:a05:6000:4208:b0:48d:df08:307c with SMTP id ffacd0b85a97d-4d1eb7d712cmr20412827f8f.44.1796668320599;
        Mon, 07 Dec 2026 10:32:00 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:32:00 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:58 +0000
Subject: [PATCH 3/8] dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N
 support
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
Message-Id: <20261207-t2n_bringup-v1-3-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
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
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=3283;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=Yg9fFwclZyxHo6LDje29mC4I0wH49wwPY9oeyyzu4cU=;
 b=syUPh9QF+xkBMJ2vXulYQ8Dt0cOYKd4rdAj1l5XBBgawoYMhFNMTxYw46b4rVPTdqE9pZS3w7
 Jbe37ncxgVLAYA0yeIB+npfyyaPy+9Se0+7KtqhSqcweFEEsc22XWsJ
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document RZ/T2N (a.k.a. r9a07g076) cpg-mssr (Clock Pulse Generator)
binding.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 .../bindings/clock/renesas,cpg-mssr.yaml           | 30 +++++++++++++++++++++-
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 24 +++++++++++++++++
 2 files changed, 53 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
index 655154534c0f..1db1d1c70229 100644
--- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
+++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
@@ -52,6 +52,7 @@ properties:
       - renesas,r8a779f0-cpg-mssr # R-Car S4-8
       - renesas,r8a779g0-cpg-mssr # R-Car V4H
       - renesas,r8a779h0-cpg-mssr # R-Car V4M
+      - renesas,r9a07g076-cpg-mssr # RZ/T2N
       - renesas,r9a09g077-cpg-mssr # RZ/T2H
       - renesas,r9a09g087-cpg-mssr # RZ/N2H
 
@@ -75,6 +76,7 @@ properties:
         - extal     # All
         - extalr    # Most R-Car Gen3 and RZ/G2
         - usb_extal # Most R-Car Gen2 and RZ/G1
+        - sciextclk # RZ/T2N
 
   '#clock-cells':
     description: |
@@ -108,6 +110,21 @@ required:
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
+          minItems: 2
+        clock-names:
+          items:
+            - const: extal
+            - const: sciextclk
   - if:
       properties:
         compatible:
@@ -119,10 +136,21 @@ allOf:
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
diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
new file mode 100644
index 000000000000..d554106dec23
--- /dev/null
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#ifndef __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__
+#define __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__
+
+#include <dt-bindings/clock/renesas-cpg-mssr.h>
+
+/* R9A07G076 CPG Core Clocks */
+#define R9A07G076_CLK_CA55C0		0
+#define R9A07G076_CLK_CA55C1		1
+#define R9A07G076_CLK_CA55S		2
+#define R9A07G076_CLK_CR52_CPU0		3
+#define R9A07G076_CLK_CR52_CPU1		4
+#define R9A07G076_CLK_CKIO		5
+#define R9A07G076_CLK_PCLKAH		6
+#define R9A07G076_CLK_PCLKAM		7
+#define R9A07G076_CLK_PCLKAL		8
+#define R9A07G076_CLK_PCLKH		9
+#define R9A07G076_CLK_PCLKM		10
+
+#endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__ */

-- 
2.43.0

