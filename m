Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161669;
	b=jiRdSP3M9gWlBJts1S82rFUCKVEaqtlJ3QB0oGalhOTX7Xg7S/sp77595dU2ISyn0yI8
	 wC1URFBXkBeggg0Hlf0CcZqHzTrIDGg2lCfAgFAau4OpzOP1+z//Q+YWdF/CDMfDHXlpA
	 HN1EPdQREk80v4Ws2mIvwo/NDzQH1GPF58kRc/QbkfOOGEvffVrkB9WP6Ke0Um7j1Zx20
	 6Ap5RbBTDdsgB7HM/jSaatPvjvgHukIQP4ZnARTWIgrRpi1u7/vQgEIXNgDQgO2jNLsLQ
	 2Vy71rlNfujhDE9knADVaNI75cc7j+HbVJjdt3YdK55e7TZ8KoDC7nyhs7/bs1YhW3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
	b=DEdVVM/ItG93dIQnr9zE1TCquTl5RznNA+HEihn+3TJqti1GLPLeY0pe/Da6AKobAtTP
	 /OrspspwLUim9OmrvzhrH95MKsEekVDEcwxggV6F4E9bTCAWDPOidnmMwAFuE4mVmfVBu
	 igODMy0HTuQjaliu9JZVyOfQRfWUoNkGZcGbY1yYnBKBn5omeloFlnH5J+AEootw9k4J8
	 WqMcnp82j2E6VVh75X8cutQRot9nlkypkorC4yOHuR/31Hlo5hZv6i5WY5i8zUOAjhqi9
	 GrFqZOSj1crmqMLAqBmrsG8bqfarT1k7irXb0m+dm63cT1O+lxj453tpYr/maIwc/2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFdcLwk4;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3FA60A2619
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD3FA60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFdcLwk4
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3057896a12.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161667; x=1797766467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
        b=bFdcLwk4a1wXWLJlowvMxe4SfPr8D0alay4quJaIuwHhOFxWldXtVIc/c7d/dXc4p5
         43dtNnpX35906NRWeLrOBGadgRbCXqhAgDtI41Bp6VZQdByiglPG9ASEbIjyhFoHu2vN
         Qt/wy2NmjxRaI1tkSfonvrYgtKKTZOQrjiteenEbrLl/W6bXMJQvKxLCVL/TLxJi1t5R
         yxzwEcXQcEV+shP8FuLNTBtL4kL8YMph3I1mk5qPc7bXcxl44yw6tAOkCHfDn5CSbWLR
         ajcTLSvvSnXHloWC3d3tj8yTv3pSDwMvv+TqgQvK4xaalbDxkPCIREZSTkgLQ8+9VGru
         Dxkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161667; x=1797766467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
        b=Y0yDorB1XH6Zsw8hTZxD6WuXSfRaRntNT6bhEAzeDIisZ9HJ0F07OpxZ/PfIH5xdw8
         e1QKaN3ZSKxaokALRPHgPy63x4tlDWewpyJtrrI9YGRspIN2TlGiROaqjqjWjdxcN1Zs
         cTTuYViavzEVZ6ao3iLHairEMspTDj7RqDg3fE76FWdN/ursRgudZX8LGSlYTz68qDEt
         D0IgVHx2K1WQnX68P4kGa2TfmyXAM7cfhreQuqUOFJoMcz2Ot0GorKXEJU3X8VrL2D/k
         s7qjQISaT3NZwQbNcBpQR/CnLL8r/2+v6Rj562TfsOcaoGtt4hF4SXec2aQMWQyVHKR4
         GsBg==
X-Forwarded-Encrypted: i=1; AL+hErFumh3wBJkVefj6UYET1bUh3dpprWPYprUiOlSbx4I2SvkQ9gb4YMBx7/GXYu7zNlYvAtln9PPQBMvK@vger.kernel.org
X-Gm-Message-State: AB4q+uHbyUVOsrXyoUJSDt5dhAGUy59icI2Uu731+HIKnTgQtH7/rs69
	j48vM8T2pUNp36VDfRy5z4nYw5dQzOW099XlzFjwCjCns7R2bo/Zo1qR
X-Gm-Gg: AZFdTZcw2Xu9W36/q7iDMs1wFWt56/VCoG+J/5W/SG3Ism3pj/H67A7TE7GyoaIu8Oe
	ZSFoXN2EMUQECtWJscQW4L4/YJ+z3MnTmK+FtitO6by/dA6irnxKAhdWO1BQDWMQOoNxudid2kI
	eFNGP223G5w2rSHUv0IVsDu/zaoJI1IdHlfKjU1kW7r41HxVvfb+Feed9g0LBm79ax18AtaheGZ
	rgdH+detQ0/rsEmAxU1zVkTKvWLvJg4Kp5Ffd9gJmOO0pW3Rn17c7BBaA/nzyA+qjz5w0EvktTa
	zF6P0XSmaUoLo3CKSLMh8pd9bY2xw3HS10vZXf8gFSrM1gaBtIsCTt9XOPJ3Fo6uYJzBqhpWTp7
	B1AqfdG3fZSWNo+LizG1lfcMb64XLGLcmnUoLGoorbujUWvhWC+h/dyvK2HSR5PITk/VdwbQ1Hg
	qyoe7QT5lkD+10ziuB/EFfjf355ny2gzcMqWvnvNU7bTE97H+GPzU3x4EUvR8o8T19lDWYLfBIe
	Lpfq0Ow2U3wFT8RNEshW1eBPmLwqLe6milguBv4LymY6DnRWTzS3b66BMad3JLvKYn2G+jbCP8p
	Rh3S8zafKe8qa4Rb2MynH9dU/w==
X-Received: by 2002:a05:6402:2351:b0:6c3:a4be:d6f1 with SMTP id 4fb4d7f45d1cf-6c3c78ed8ebmr1429305a12.26.1797161667073;
        Sun, 13 Dec 2026 03:34:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b1dcsm992329a12.7.2026.12.13.03.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:26 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 05/25] dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
Date: Sun, 13 Dec 2026 12:33:40 +0100
Message-ID: <20261213113411.2139181-6-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 61 ++++++++++++++++++-
 1 file changed, 60 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
index 14a59b4828b6..6aea7898e817 100644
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
+        - power-domains
+        - "#interrupt-cells"
+        - interrupt-map
+        - interrupt-map-mask
+    else:
+      properties:
+        power-domains: false
+
 additionalProperties: false
 
 examples:
@@ -100,3 +129,33 @@ examples:
             #gpio-cells = <2>;
         };
     };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/soc/bcm-pmb.h>
+
+    gic1: interrupt-controller {
+        compatible = "arm,cortex-a9-gic";
+        #interrupt-cells = <3>;
+        #address-cells = <0>;
+        interrupt-controller;
+    };
+
+    pmb: power-controller@80320100 {
+        compatible = "brcm,bcm47622-pmb";
+        reg = <0x80320100 0x20>;
+        #power-domain-cells = <1>;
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
+        power-domains = <&pmb BCM_PMB_WLAN0>;
+    };
-- 
2.56.1

