Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391731;
	b=EhnWmEWU4zlj+rA92zoYIPVJ7TEev+vsgvxpWC3+BmcVwzcHibJ9Y/UWBWd61RmAn7d4
	 jMsc5KHP98epCk97f/Nv2IjMZ7OPCl64FD2Szcv0vbTYtxDsbzJ3LP0fhgWhL71NBhQBU
	 WHfpUlpbpCx6LKrwEjW/Wd2vw+NgD68mL4+vA5/TAo80j0BFK7EVF24uHtsBV4aaHo9Px
	 LW7bdJvDaQ5OrfDSkeAAgDGVa6YZKKt/SrWP6xukTK6qN6x2HsqQz+7LaUCSQcaHG2YeR
	 LKMQa612yWNGa9Dw4EO/UbjWUsP37H91c8OkI5wBlqvZypm7ddtFGfN8jW1B/ekY3bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kQCZxZZtO64lLfyFCXXBPJZfcDkUx+EdoL3x3RlKTNs=;
	b=UpvIKiYPrg3z49uPOXLLZzEB+VLHffZ+n1+HgKNPvKXC6ZNUzVxAYN0h9grbs+Qk8sLv
	 3uUqttKr5qwlu8ZrzDUTKeTenHYHZijWb6HsvuMpzlxZswg3Fdyfm43um8S3yDNNeZC2k
	 GOQ/4tBL0O301N8NEfT2Hnai9YVJc7YSHIFc2xyr/I96QT6g1KrxvcgsQeV7IXz885i8P
	 dFyuDODDzs8C8AkfuD/VoUhSLrSteVcn6GX+/jwbXOxjPuWW2JvfjaogOgM9uNAhrXOx/
	 squ574liwYEI9zLMzICem//n/HFkiDWLnoMIgWFOVs/USPlvBgXdc/pEwDdJ9OJ9ZrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAtlgkvG;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E5F606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E5F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAtlgkvG
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso867655a91.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391731; x=1797996531; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQCZxZZtO64lLfyFCXXBPJZfcDkUx+EdoL3x3RlKTNs=;
        b=AAtlgkvGQiq3k6fLTdFDiIvZw5gaxp9OAjHtArSLKsat8/Y/TXi2s2/QEuidEVmCY9
         07GO90qwbuiOjc/rceKP2/yQquxf+n6bdCYTiSOZC6+HafY+3fnYNB4NkiJ+IM3qvImL
         5PW5VCISu0LRC49mqAu+Xlo7KiMMohhZAmbacjChzleZ6JFqxHNzaTitYTvBdzBrRMol
         m02mjt6fnwIln21SZYOSF7r7tYyb8Z7txbfevuhB+LyYptw7nMFw2mtYHYVdV4CUYkCk
         H3W8L06W2pEKg6qkxTvIELs7J1jy/CX2Db9fz35/ERI437QBvwhU8iX10SyFiYWJdDVX
         OMaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391731; x=1797996531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQCZxZZtO64lLfyFCXXBPJZfcDkUx+EdoL3x3RlKTNs=;
        b=fTmi9XZdGgNnDTWqa14W2GFqJY9qsFbNfMaX8oqG+aGrM4wVMT8iTJ0odhlHM8zSBX
         Md5rAiV6ycDis2mqP5y45ygc80klN/ErAOkJZw95QwKNDmfOWa6o5peWBwuIvtdsG35P
         KIBZZXcXZIZX7E6QKAytL5SfyO0lfyD7TTHQbxLL5D4YLZRqW9dYa6ZlkWLUSeGUBhR9
         vz65PF/G0HbAen6vfN2UZV+HQo10x1Fm7P7fd//QZ3Y864CfdUhJ7Ws+IYsNbUyMnDjt
         KtPHe7UQSbtIJ/yg+eHSGFUG0pbiFiYqwrzULWN/ablfun4Xj4I+FvquEsjvCys5hgzg
         4sEQ==
X-Forwarded-Encrypted: i=1; AL+hErF1/B1113aokGXGEfkZWpfZ2pOEYOwGkA4xyL3Nqc67J19NMTtMpKJyTI7MKl3JyNqahieWy5sJAS2d@vger.kernel.org
X-Gm-Message-State: AB4q+uHTYFaX58vdgFfb9flypEQQXzWz51aFbv4l/Jf1Pvqz5kPJqzr7
	PwAwRq0pDw9g3LRr8WvARK1wauFGoKe2xb0KqlFCY40XDQDbRRLvwBPT
X-Gm-Gg: AZFdTZd18r02JkCLwQOsnkRda2Ddpn3TkPzpE7BMBEzCXD6q55CAeZ+I/Ks8vW76tdh
	f0pVpQWOQL+yO2//40lMnsOxIlJ9jMHyIHK2668/yPeG21dSvDnIsJoX143/zSJrB+uCT52iqEh
	Ozp4geYHvX/JDpdTcPz+cPbGk71xBX3geq9LQqDCgUqdipvlyjWWjdcJBlZaoDHgGLnRJf8u7Sc
	zYleVuf+A8F93zjA2zx31beSfsX4M0K3NwIynfWAcqQIcI4HTXTHuRvBacUXcKK4ulmd30SHBEx
	qK/IZrzi9ddsPxXjdrmTR+xzRqa5inZlQrb9lY5R/uJy4CV80MuD2Et2qc7ktNeHAU5D4cvoCfx
	nr0DY3BkyQjq34WWLXOhqQjRHz4+c58Qh9GRsNiwVqtKh4ZQLSM8oyhd32EDwNW0RrdgQSj9pyY
	En2c3eA280ojFKi1tM+k3k9jfIhuuIHEmvNYTOutb7oVGN3RcgDQq/c43g2L0tdHvTjVNHF40J8
	Svis70Loif/pNpzP0WLuqoITtjMC+7Wp9tLUO9Z7XIX7ewS9bv0rM61yiaIJ5UjJRN5WxFd3DZA
	oAyoxV8EHlTkQ5KmRSUx0AKvdPtlrpYFxpHB0wgpgl3hqbM4KMEk6f3LDpoq/OD+a5bJ
X-Received: by 2002:a17:90b:268c:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b94c9eaa8dmr551501a91.61.1797391730376;
        Tue, 15 Dec 2026 19:28:50 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3570831b3a.22.2026.12.15.19.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:28:50 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v1 1/2] dt-bindings: mailbox: Add ASPEED AST2600 SWVIC
Date: Wed, 16 Dec 2026 08:58:17 +0530
Message-ID: <20261216032818.40643-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
References: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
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

AST2600 provides fifteen bidirectional software interrupts between its
Cortex-A7 and Cortex-M3. The A7 receives each channel on a separate
interrupt. Use a channel index to describe both directions of a doorbell
to the mailbox framework.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../mailbox/aspeed,ast2600-swvic.yaml         | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml b/Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml
new file mode 100644
index 000000000000..db815696c0d8
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/aspeed,ast2600-swvic.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 software interrupt mailbox
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The software interrupt controller provides 15 bidirectional doorbells
+  between the Cortex-A7 and Cortex-M3. Each Cortex-A7 receive channel has
+  its own interrupt, listed in channel order from 0 to 14.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-swvic
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    minItems: 15
+    maxItems: 15
+
+  "#mbox-cells":
+    const: 1
+    description: Zero-based bidirectional channel number, from 0 to 14.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - "#mbox-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    mailbox@1e6c0000 {
+        compatible = "aspeed,ast2600-swvic";
+        reg = <0x1e6c0000 0x80>;
+        interrupts = <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
+        #mbox-cells = <1>;
+    };

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.47.3

