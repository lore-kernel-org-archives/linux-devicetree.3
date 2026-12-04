Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395025;
	b=nN6apBloe9oEA8lvWNuZDPMq1CxHxoA8tSqqlRGUHyWeYNUkFDwQR5ywL170NwtCVGgT
	 iPmQDtiy1fqXJhg3ohtckhgs/k3ewk6aF7J7AgOCpR6JvC8Rwk4g+SyyQnJOmGjSIIxW/
	 vDEHxEmdmu1pJ+9P4I7ODLIEiHDfiB7AXSHBU5CZ1lD0G+H3XP6yU0aO5yoLX9jtCFn2S
	 2HNHV1tJpornq8Gfv0b+ZU9e3e1OrMaKLtcYRDdmqIyqtqd0gaws8NvqhtyFyCWNsBM6U
	 YY4gxQoC6uIZU61gmxzco0SNMTFC/5BSKvVXXI+gjdNaQ97VoRN1Dm9M/0qHpBkWiHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ud3SmUL8kWVBA3sKUKwSbhfVDtWZuy4HFDu7eFD0yfg=;
	b=1UyP3BEuvkzVUgfOU6rdQxn+4sU55hg18U8M4gGmAuu6f6M1Ty+AZ6H/Ddwt0ofThLjK
	 rZ4nDKf0zLmLqBaxrUZDlsLTDGSiWWYK5KB/yz5YcVE1wGkiihQLc55M+8i2UVH5unyVC
	 KnFvqTeokQRfUusBTSNjejZ2vqMUXTguZJG9001tosdVj6qViIPgM52Tk0fBTVstVR53I
	 TfINFQ34Lz0htXJj4zlvDKEXULR6jrpEA6O3k8W/jDGWcPMLUdwUfo+MinRgJMdgPVLL8
	 /qon+QWntrQdDVhw4B9I0TisHlBy69OGsmZPZi98nYSB+YbOtvYrsQq2ckXXJxer7OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcHmcf6v;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A164D606A339
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A164D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcHmcf6v
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so1159492a12.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 06:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395023; x=1796999823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ud3SmUL8kWVBA3sKUKwSbhfVDtWZuy4HFDu7eFD0yfg=;
        b=ZcHmcf6vdgZrpHeNmOoYPR7VNZMYbiRqpzGXZ/YEjA4bTTHuHPxU5MIBHC9jinXgIR
         n2VhGwjbnYDU2KBy0xr2L9dU/Un2110fbYC6+TTT4azt1SY+M90QDwdlPnKBQMaMVCSR
         lLJ2ZtMkNCLZRcAlSPulfmI7QsdOr98kUo3fBOoOXMm+bc1uG8QfijNwo1ZjF39LUmCt
         isxG56q6RQTRk5f/2/o0BJ4NIVsV+YUM0Mzuh2ITQSSneMILTT6CAXcgqEXG4VqSbPIQ
         nlC7DDOuv4YjTVBkWP74eUkiIBdI8toI2mL5WgVqsfLUF1jQgOvcLHFj30hQadNupfUS
         T8PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395023; x=1796999823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ud3SmUL8kWVBA3sKUKwSbhfVDtWZuy4HFDu7eFD0yfg=;
        b=27Oo+m9Q745bUDUmtJHmHL69qgR5mUw497yNafvuyGDQPeRZNGiMj23qtILKEz37dI
         s9aTOtt6zg1vJqKK0+b6xjaN4GDs9N152pUB2Zrq4+jLU0eS5sz7pYk6eJgI+ttiLUOx
         zCBK2I7VVYwp+fawzCc4ZGUsi4otaTSe7ZSdUJfZtKsBwZugBD6h5OZEG7MCdbaEcaCU
         HRxO25TylP9iOdzA+8p+7TNjFrzxINyUufuzBCYP63rE0cqrOrlVbQcAE/gWfbBazior
         vJ/MhIyHQc+X3qrq2yIUvM5GarPXBu5VW5JLsJ8KCxjwDGOptilZr8TeO1YRotarRrYq
         cLug==
X-Forwarded-Encrypted: i=1; AL+hErEn+GLX2Gn3zQi9117j1NfCLSbtKYAOmDu7xk2OIp/N4QksjOB113SH6OW0tOvPTdF1c8ZP+DR3zHhh@vger.kernel.org
X-Gm-Message-State: APuU4Z8X+sQpTnu/d6X63yMDweXF+JTXuBFUmzK1CWFHN1w2rurHEWtj
	4Usiq3TaXofHKnTtLiVQdRaadmjZ5YGL+VVZf5ztqxK9hDlAmzREzW+7
X-Gm-Gg: AZFdTZeIFNhC8pi6fY/mJRcDT0Rx+P+qpSR+8ER5urkNS2FJXH21hGnPfuRGrqtMkUG
	7EWQg8TXglWGwrgKlMsePxZTwcHZqnL5ixuB6o16mU1dABMpzwgTVeUrwGRkmyoW/cQgUzsBNGV
	P7YLHN/0PfioNX8ENodJ3rAXNskDYNIXMXcaMQ+oyfPcFEWh4NFIE+TYcGgMej1UxnsscEYn6Rc
	U0g5JaZWwv7bILO4qJ7zfAck47j1pxsMcBHS2IHSDL7waMnPDMxYdd2r5h+6sowkOcg17q4TiBf
	wHwhY54BGZvnIwoHgAQ+M+cHyk6ddVqAh89Ba7poPDIx+lkQXK6/9i+Hn2wQ7p2z9GP85oX2Wkj
	Xf5BGDYA79gATeclisnJp217GHQAL7Icq02OiU3tyFkQBf/eGXmiLmLxyIcGyD5jjvmSVjv9KOA
	pHICdjhiMkiNajzINy8K52uN/13sVsdg7jaKnBFESm3as3Enn0+jA09h4Cdnz3ybwca9aD88JqV
	qKbuWnZ+8OEApLp7wY756vrwTZ1Ri2sPkdYTDkwKZLIS6mQszciBveaK4Ox9qhxIlDYKjdj1ufW
	JF3wQ+Wa+0Zj+XIYFy6wAcuJpMU=
X-Received: by 2002:a05:6402:1f09:b0:6bc:60a3:3e6b with SMTP id 4fb4d7f45d1cf-6bcc1d0a67amr1311088a12.15.1796395022956;
        Fri, 04 Dec 2026 06:37:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa2ad7sm930077a12.10.2026.12.04.06.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:37:02 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH net-next 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Fri,  4 Dec 2026 15:36:51 +0100
Message-ID: <20261204143652.386911-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204143652.386911-1-wafgo01@gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com>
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

Add binding for the SYSTEMPORT Ethernet controller in BCM47622 family
SoCs. It uses the same UniMAC as brcm,systemport but the DMA engine is
different, so it is not compatible.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../net/brcm,bcm47622-systemport.yaml         | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
new file mode 100644
index 000000000..0fcb6d086
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
@@ -0,0 +1,57 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/brcm,bcm47622-systemport.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom BCMBCA SYSTEMPORT Ethernet controller
+
+maintainers:
+  - Wadim Mueller <wafgo01@gmail.com>
+
+description:
+  SYSTEMPORT Ethernet controller in BCM47622 family SoCs (e.g. BCM6755).
+  Not compatible with brcm,systemport, the DMA engine is different.
+
+allOf:
+  - $ref: ethernet-controller.yaml#
+
+properties:
+  compatible:
+    const: brcm,bcm47622-systemport
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: RX
+      - description: TX completion
+
+  interrupt-names:
+    items:
+      - const: rx
+      - const: tx
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - phy-mode
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    ethernet@80400000 {
+        compatible = "brcm,bcm47622-systemport";
+        reg = <0x80400000 0x10000>;
+        interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "rx", "tx";
+        phy-handle = <&phy8>;
+        phy-mode = "internal";
+    };
-- 
2.56.1

