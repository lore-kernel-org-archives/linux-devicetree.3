Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229398;
	b=ctwLjkaE5izSzO4Y4l9ev9jBbrgKmSLdLgoYZtd/uKGqmHcDYvbkj9waq0f4lhvyH02d
	 oAFRcOFTFiIi6Zu4Lj4oE6rxaT+KVqbL7yGPICBARN+WDLiCSoWL2GV5n/KHWOXXJWhcl
	 wiFG0/0341P+BYVleDpCAWA+sI7Q+DhxxopWrKLwJ/wA5X+YdeyRX/DByvrS8Qy04eefL
	 sQYxzh1o9c+z1BTsDCu7MiCkTi/1JF8UMF6LrJO+WlLrMBeun9uxDkxFVPN1HEPBdL9qA
	 WaO54p5lQR+XSKfJbMQNXJTK3ysyNVArBmg5gcPINkzE2JDr0dTE6sNTco5gzbnsunA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
	b=2skOZocwmudSTE4fGkshXIuImJ0f0LdMYtowNKOYX1h6KkhcR4RaQl9xJg4x5U32skgb
	 02DY3jbjWs+BARdbNLBBLXA7QmD32nHbHA7rtReVHgkPR15V6v0shkFAwTSBtzdWg/P/6
	 kc9yZHu94D+UaVqUDbJTvmuo9mihTxrfRX0C006f4lhW6V+R6P1P4PrlMAboMo+NGP2Gq
	 x2mWNbgcspI/geHacBneGqTnV8tI7XduODgw1iosx5266s5b2LQ0Wo2FPIwnDC4bxBwbu
	 3FTeL6xoXHmMPeDFwI2yqITUb/3R3/QRxR7LVydEBckvUpCZcxH27bwWh5NF5qPEF4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfdF4b9k;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2B2606A32E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C2B2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfdF4b9k
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so2054621a12.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 22:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229397; x=1797834197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=qfdF4b9kfMNfcB1CdC3THUJW0xUd93IjQ86ZAmy/HXh2ynC43RNKb+bq6ikOFuIj3g
         iUdBhYrO8qlJbLXwJzqIB5OkWJnH/eblqDMpS1ZC02SO9jYBWLyTofa5CtiNhHKF/IIs
         NoIeqzwZv+zh/i/dgxuVlgPLx3tqfV4i3jQkvKO3vROykS0mH4nco6KeA9WauxfX0ao+
         a+ds9vU+eLPDG4cmR8SjA2T+CruL3dJyBd5IV2ZTvIX/5AO22BElPTKWI6GtyqqNNon7
         aCY1/o4RJ3tJ3BfkUJj8bk9GCwvKLMrGzhW1WbSQVXdehuWbIDWSbj9HtYGQMxlmjHCh
         Ch9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229397; x=1797834197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=W6UNCaETij2XEAIuCuUS5yVYI9ri/Ft46ddeIxD7Se9dcmVEnhtCiEBx6DSnLbjLwU
         ew3ve9gfbYvwc4I+Fw4d6/hH2VOIO4N+FZtl6NkRxiChvxE43UptsOry4Btu5c9Saf5a
         QdfhhvJtTkgEAhEFqam/44h2VoEYPQBgm1ODMkzzkHcbiCsmBzbSspYPtMpfYZGVdk5U
         ydLN5M5xHMJNCQYjGevpa43g0FV43fSeUkxobcM+HHDc2f0oiC8L4ETwdGtCgJ+u9aJj
         v81yy6L34ttBKSljCW5+/3B7pXWNQpcJPRtGGgmSoPddskjZRqY5IKqYnJL0IZIU94PO
         1WHQ==
X-Forwarded-Encrypted: i=1; AL+hErFBpU2W4LxYjWWLoeg79CQHFONrTQ4gDg6NzdsIKBe7bxq94l8sBH7foTyOl1vtTftMRnwOmpQQKRlR@vger.kernel.org
X-Gm-Message-State: APuU4Z/hBCgaQGd20ojSMrz7VGGpUcPgqUdo6cYkgJGO4aTiUJRURKNX
	VV0W2hFIOzFqp5y7tlN3FqsiG0RYcYB5oCbvb+2Uqiyxt9SudgaE3bKR
X-Gm-Gg: AZFdTZcnj+nmXnFPJUR8DHOx9PFuC8RNTwSZ1ngLW7MnWAyePprmNna4W3zZ1lNNId7
	rRD8keAPAbx9nmXOsYwU12amlpk1LWe/uNNeHrquus/F/cMoG8yCdCywKIUWjbR0W8lQsaLpfrv
	ms2ENhwQT5pXu8eTRtx2LihUIIEEtNbNrKlB0EvLTi7l0oVpG2puGSDU6ZLK0Z/krXGRQ+7bNGV
	UDH4tBb/9Vd/uFDpKTacgYNpBjCkW+l3l1l3JWrfX/ULLDiXWFNCV9jE+QqqaM8XMRJbJlBFoY+
	vQzlEsh006TWWuUhT2SCgQnk0z3n6N+FEEckQrAwboMKKo6Ppa2cTCVVGFaU5hv0UuwS8Zjsz1f
	eLAcroWKjTHOvjHQxxEnPZoiVFlLdtXln5xn+ch0g0yZVFsCRvi3RsKS7Z3Jma+PRTnJaWCYg69
	Zo/ehJBdKCAr/QgoOcKunaKar8bP9EkNQr1cKOXJku4/zQL2E0RD48Pbw4dgKVrfK02yL7uAf0H
	PNULD4zUl35bznZm9RN4AjGOXHKEB+pHUuZvn9vw/UcjjP+UaFTr3kNXuh3Ns4kmQ/DlcsYoMtp
	UQslx9oQBBuVJPgHlLsAv8J+OF/pyhbQLtHYtBkwDP6ndZjUgmY9ZNcqHIBfyqGdNhR8gFyUkrS
	Du5SKqIiNaU5oKSg=
X-Received: by 2002:a17:902:ccc8:b0:2e9:5c55:c46a with SMTP id d9443c01a7336-2f4a91f3325mr39065315ad.7.1797229396655;
        Sun, 13 Dec 2026 22:23:16 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9586bsm32261725ad.56.2026.12.13.22.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:23:16 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v5 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Mon, 14 Dec 2026 14:23:05 +0800
Message-Id: <20261214062306.1936887-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214062306.1936887-1-shanchun1218@gmail.com>
References: <20261214062306.1936887-1-shanchun1218@gmail.com>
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

Add binding for Nuvoton MA35D1 PDMA controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
---
 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml

diff --git a/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
new file mode 100644
index 000000000000..d05971662a5d
--- /dev/null
+++ b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/dma/nuvoton,ma35d1-pdma.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 PDMA controller
+
+description:
+  The MA35D1 SoC has four Peripheral DMA (PDMA) controllers. Each controller
+  has 10 channels and performs memory-to-memory, memory-to-peripheral and
+  peripheral-to-memory transfers.
+
+maintainers:
+  - Shan-Chun Hung <shanchun1218@gmail.com>
+
+allOf:
+  - $ref: dma-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-pdma
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  "#dma-cells":
+    const: 2
+    description:
+      The first cell is the PDMA channel number. The second cell is the
+      peripheral request source number, as listed in the reference manual.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - "#dma-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        dma-controller@40080000 {
+            compatible = "nuvoton,ma35d1-pdma";
+            reg = <0x0 0x40080000 0x0 0x2000>;
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&clk PDMA0_GATE>;
+            resets = <&sys MA35D1_RESET_PDMA0>;
+            #dma-cells = <2>;
+        };
+    };
+
+...
-- 
2.25.1

