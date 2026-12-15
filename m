Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374356;
	b=r8GokvbONW3yD0cqVbNghijqPlDqndzmaoc3UOAIsqi2BvpCL85qX4RBc9z6Oy6q9Eb4
	 3L+L7s5CkKAUz9Lo8gtm4nHUkbzU1MrHs2rrzjAKk7CO3Ov6Vw+ox4Ru1hv+Q/KzdQwMv
	 Zi+OWpFtBdQVRLRbLfSKAkImPgv0cclNZN2UqePth3RhuAtGSeGEIDZNSVXrshfXVz3hg
	 lJV/1n7rwU4/EgjQQGMyXEE7hKhv8mf7ws628Mlnq0Ok+/dy4v75vFJn27yWUhRLf3jTj
	 +lrrlxDfKYfxL+JHffEEmMRNP8horbZl6yCgdJ6iZnP8selJUZJg/4b4flFHKmDGAmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wh325NMQvR4UvHagIrpocMMtMb9iv0lS1FO164U11Ak=;
	b=qtq0fmxMIR2VsYZC9D0rmFhmiiN8nsBWf2pTsVjJ3x525gjZv0tsIGN/emPGDlnqbq9c
	 L5SWIpo0iWJbiL7uFWdqk56mUF2w/fBwLIVbZNZ45q11kKiZ/wjh5Hk/9mFFWXQj7vn7f
	 1JXks3ON1FMbJrpemsBLSsWEjLFwoNZVUl1yX568LJnReACHKbiwJx0EqClGHx1+gsoQq
	 k0vqFAAZtE7nKJcT3TlFX3nsTvONFFW/k4UX/ZIkf+60g8Gq+mT6phuwLIRIbMsdlob5s
	 Z7JwnAqfDUn1Fz+8hoF7Z1fPVx37ZxvYZxIpc2bLtA+Lqy+3+3TfjgS/9qDISEOAwjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMZ6sCvA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277A7606A326
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 277A7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMZ6sCvA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa5103so833948f8f.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374354; x=1797979154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wh325NMQvR4UvHagIrpocMMtMb9iv0lS1FO164U11Ak=;
        b=LMZ6sCvAoDvath4/512N9JW46394ByJnIsWAr4YS5CoyBce46UGobARBezWXwPh8Na
         LWTLcsHp2UlBrLPoTor9Rf+nAvapKnQC/Ylg3BOQ1gEaGPS3eCPbF4P/xBX6Wp36ZRI1
         gLu/lLE468vVhjq5ZRiAqeqlx1Jp5qRtjniL82xJGPqspIC64AZsmJeqq8hfID43hYx0
         acy4Y/j/JTkkQdmpyzzrTe0QmM96u/2TMBQ5A+HqzyRWHDpuFdU6r2mR5wyydPYuCiUz
         6mws9rf5HPYrQM6Fm5fc7nYdwJahpbbBMTGlHBdyK61IV5pMtSZGb9CIf4k+yurh4ta+
         aV4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374354; x=1797979154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wh325NMQvR4UvHagIrpocMMtMb9iv0lS1FO164U11Ak=;
        b=hKele1DgXNSUR278TlMR0eyfY5Xz0T/OJpPSnnRbqKSB7T/91ZXduFetovmlZmN6HY
         AmeUV/cZjRSTtcJaTMhl4o/RqIhht3EAmRh6eTW762qoQHy3BbZYCDTr6WUwiJ9gYGCE
         bkzRuUaOyt0lSiXbh56JssTZMiDziA/19splMkqwBKb5uNnZFoW459REEjjdB6qUK/DL
         fQugZlhlIN1DUlr8MBDEpJvzgTsolNk9xi34ZunlWACL/R+39DlH5FyEjrbXvcmwOhl9
         qxCMXm48AzL60/+GV1G2+/9gXseqBIJ66dNT/VqT4cOTKrZuXj1UYpq25umlgD9X39nc
         jA7w==
X-Forwarded-Encrypted: i=1; AL+hErF1CQqnyXtoBgaXnvMDb3oZm4Mwq9gFLWTcQBGhuWeJm5k/1rybWcgF7c1x46fyNjG75nISwkYWwCEk@vger.kernel.org
X-Gm-Message-State: AB4q+uEGHBUEViG+GYcUizpf6yL2kzRs2uUnRDTvvVZfkLqaQzo43iv3
	GW1TzEUUjrYs9yPO9CxMSFVnqPaHdZCEcQGNzLBGK2Vw80mHOPOCkf3e
X-Gm-Gg: AZFdTZexhRFmB8lzDQxIOTJjTkO56+nZWNuYUqmZu/0fmARyvZM7aYrYylc47mz//Ts
	QMn3jUxfptsXbrI1DmBIFIi1r3UhQiHghrFn60IhMomLjnYphRzEv9gWzdvYuisTXm3NNMR3H6m
	QV/Zvv3V54unG2Qd2nCbhCTYg4YCbkbnhCLaD+twNPQi56fwKCkBHwDFsh5sXDmr3Qv1/pQsH3O
	3mRWd00/cFkmBC/hsqUeR3QrYDghQ0ByV4VRQ1dwsTsWvTZNwGaPHtopMGmC1OpeClCvMk1WEG7
	/EnVLK38Bz7L0+KBVj03t+wguUiOPQWFSUNbV4LDnoxPBuA2Umj08xN0uy3LzHS8Izim/ZjG629
	YZxecT8LA/xn+yU3AXHEiK11QmbKxUb9UFk465br16mLvIEjoj5j4/np3QMdCFb5fOBzusTQ/H+
	BR3omBlrFtjny3m0aPEhgiuWAG5qGhKW5pYMohR3mgC46aaDt0MEn+N4JBduSTcxBsT2ywCqJjO
	5gOzbruGSTXY6LzWqf82zJN9UVXL2l1aVh/qbrfWvCjxOJbGVsj6p1sdAisFRtGTCIM85OYsniK
	3XhHd+ajNH4tIlJeQRdu4asYiA==
X-Received: by 2002:a05:6000:2087:b0:4a7:e4c7:2775 with SMTP id ffacd0b85a97d-4ea7dd6a0e4mr478033f8f.45.1797374354577;
        Tue, 15 Dec 2026 14:39:14 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1254287f8f.20.2026.12.15.14.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:14 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 02/10] dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
Date: Tue, 15 Dec 2026 23:38:59 +0100
Message-ID: <20261215223908.177979-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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

The BCM47622 has two WLAN slices. Each one is a small AXI bus with
its own ChipCommon, enumeration ROM and power domain. The ROM uses
internal bus addresses, so ranges is needed to map them.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 53 ++++++++++++++++++-
 1 file changed, 52 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
index fa2c59f1f432..82e14bb3f0ac 100644
--- a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
+++ b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
@@ -26,7 +26,9 @@ description: |
 
 properties:
   compatible:
-    const: brcm,bus-axi
+    enum:
+      - brcm,bus-axi
+      - brcm,bcm47622-wlan-axi
 
   reg:
     description: ChipCommon core registers
@@ -47,6 +49,9 @@ properties:
 
   interrupt-map-mask: true
 
+  power-domains:
+    maxItems: 1
+
 patternProperties:
   "@[0-9a-f]+$":
     type: object
@@ -57,6 +62,30 @@ required:
   - "#address-cells"
   - "#size-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-wlan-axi
+    then:
+      description:
+        WLAN subsystem inside the BCM47622 SoC. The enumeration ROM uses
+        addresses of the internal bus. The first entry of ranges maps
+        them into the CPU address space.
+      properties:
+        ranges:
+          maxItems: 1
+      required:
+        - ranges
+        - "#interrupt-cells"
+        - interrupt-map
+        - interrupt-map-mask
+        - power-domains
+    else:
+      properties:
+        power-domains: false
+
 additionalProperties: false
 
 examples:
@@ -99,3 +128,25 @@ examples:
             #gpio-cells = <2>;
         };
     };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    gic1: interrupt-controller {
+        #interrupt-cells = <3>;
+        #address-cells = <0>;
+        interrupt-controller;
+    };
+
+    axi@85000000 {
+        compatible = "brcm,bcm47622-wlan-axi";
+        reg = <0x85000000 0x1000>;
+        ranges = <0x84000000 0x85000000 0x1000000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        #interrupt-cells = <1>;
+        interrupt-map-mask = <0x00ffffff 0>;
+        interrupt-map = <0x00001000 0 &gic1 GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&pmb 6>;
+    };
-- 
2.56.1

