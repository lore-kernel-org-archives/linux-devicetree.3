Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392246;
	b=KRFg7KyErCzlm9zKP/hq5Iwz+nJe0va1v+xdVTOL8eKQI/Ph2fkGyYTAfDfoeZBh3oX1
	 i2P696DugNT9uZ4gkekzdv0wkODmq+taq5lfrgmDDBEnvNGunXwAeHmAxihhUDhIm9mqB
	 ttC1cuWDi6kmVN2wDq3rgNlwUxt3ErJLYLzzDWmIPtTyx5T/4JyhhrGDlgsfcLmleTXuR
	 uO5UDuDcf/2s4RudMNcxTDDC1rDtyMfBd41urCxtAzJfHJyEZzKd3WF6rDAhGahnWXXsY
	 PdJcx2ydFzIwlWgsJryA4xeKtVXy82cNTT1cLKBm/23u24cNu3943wmPV1c0iQpPeqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
	b=yIxLOD17KOo4jCtRc0zeAKVO9iQq9yq4yDHHA6koYxMeMjiwdp4NAtDLcLVvR2nQo1zJ
	 zYUlsnNi+O6V+VnQ7DZGPhgHIgK66TUKYBo37E/tfG/MrzaZilPtGbg+NfqSfdgEqGcjf
	 h0bHrC1swn9cOdxImf0zjiWZKOayekkG9SDVV5XHxw0Q5sA+JGJ6CYmyjAG0VeIG2X4kR
	 mKTfDN4lpXPwoUSXSIIkf01L4FcT00jWopL+YwtugF+IoWt7IIBKBGbGOQ0d5PZXqj/qt
	 RCZZHkK9+R7d4AkOV1JveihKIWfxPCVxq4zsyrB3bESmEwNNjqoIuhbZajWeJI3ELag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNzl1AaI;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2121E606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2121E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNzl1AaI
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f0c6476ba5so111226b3a.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392245; x=1797997045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
        b=WNzl1AaIqfChU+187RIVnIsp27djhGK+Ppqts7fgXPGu+GeneD+cMBqQ3aaboVWb2Z
         /+dv6ZSMM/w601nDCksjL/Srv3gklWJfOjJA+aC1/+wp9V9nXgwTYWgsWP6/lHVVRYmL
         cH6d4TkYtalPM59Sa+XqJdV7Zd2nJw9Am6UybPwgpAJNa5HJCzk589TXStfMfqraoTcy
         dH5KKcRU7mNbweXTGgsrU4wrV7OXkl4VQxAzD1yFdH4mnOj72guqtJYLK2sGUAiC8gcU
         dbkFSFUYqn42gtQsWoyvtNKAbTquGYYxNKADo2HAYl9mGvADtVM27ao4X5hFz9uqc77h
         OZMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392245; x=1797997045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
        b=zOxHAGYeJXIqSS6oVaHveQdjGiL1SdgWGcXZRFP0ttfzlGziOBeLcLsffwhrwU01Be
         AlSwfZP8We4xAYIMD1d+frbsGWcn8vaOeO48SsDDbOJk+KhWtGWymaP+elo1opxXdZYh
         3eAN6zncQbJbmmmW1+BQKK5wgRwsaUx5eApMOlV43EvTaSYvX7y2CGmJ2gq8Pb9MCdAI
         PWHdo4OwwlzPNy6MS9ZUfpFv1NksmYbEWE1WKQXfNK8EcmZMu6clXPXapm07EFpNeIGB
         bwkrKG+5mb2lZ1VMSVzuHJww2NaQ6yba+3t+eoWYz2as1x56zp8GHyhkkDRb6toSqtwT
         Tw0A==
X-Forwarded-Encrypted: i=1; AL+hErEbT8YTkAxc211vBCNWuA7TdRdy3fu4Cz5Uqy4t6IwDnocnmbqIIIcK0ti6VwPT7hHqMCB8L8p8R5Uu@vger.kernel.org
X-Gm-Message-State: AB4q+uHrXQs05SGcwSz5FX4jYxB50HIyF9ZsqmXsXwYrQEs0T0Ld4fUu
	999+EuUJSgwUQSYto7FqYAa0+XBeidPMSvRPcsBua9yRC/QdtDwfvINF
X-Gm-Gg: AZFdTZfyLPkD7fgbA9DdsSxu9BcBxJn4uE9CUCinolYmHpWiw1MWUbvgpPhZ8DLZutu
	jYLW5+uhU0RtZpAMiZGF2HfTawzEepwvlExjcYwMQy5KzqdCbWjyaj5Mc98SRpmtIXFi0PEDOFK
	e3TJDPbsP92vuLsb80HPChctejrq3fWFo4Y4Qq1N8H9FM0fVzuCo9xff313N5chkVDoVpULSM/A
	IUFPQBQqUqxbgZDeUl8jSHMvRH5Z1TXC/KvJ4soyPnlYcLirPZiECV22ihQJPaDDfcMS3QYeEN+
	r+70aX6VAYrZhOcGBuGh1Zp2pUJcy3bh7FM/FXhoug1VRmDhvJGQ7aiENlUrEbObERv2C7Ul3OZ
	/4I7AfhTeM9uBRhn68ORr/c2s3AJ149lqnNkaVpDsxOU6eXl8OdfRHMEW0/FFOUCnFbmH85J4lo
	LdJHtlgzexX5cRpIJFpZlOcz4utQuQGfIZDU6wl0fk40oAQcnB7NbXJTRf1WUAIKIPR9wOL6sJG
	HI7FZWMzXPhSaiimlp5bgHi1HXR2OtGB0JcfPoigLevkhvxuoMN0Ff+Us/kkS6/3CKj89Lruu3P
	Jfcb7AKxycfuohpee/XkBhMsLZudLEnsu/A9sCl9SzKdywznmyFpilfRg6aPHjFrZoKr
X-Received: by 2002:a05:6a00:9a4:b0:878:34d7:697b with SMTP id d2e1a72fcca58-8f0a3133378mr730347b3a.41.1797392245385;
        Tue, 15 Dec 2026 19:37:25 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:25 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 1/3] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
Date: Wed, 16 Dec 2026 09:06:57 +0530
Message-ID: <20261216033659.46486-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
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

The AST2600 Secondary Service Processor executes from a DDR window
configured by the system control unit. The SCU also holds the core's
enable and reset controls. Require the SCU reference because the
processor has no separate register block for those operations.

An enabled processor needs a dedicated DDR reservation and uses the
SWVIC controller for queue notifications. Describe the transport through
mailbox references so the SSP does not own the shared interrupt block.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
new file mode 100644
index 000000000000..cdef0b55270c
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 Secondary Service Processor
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The AST2600 Secondary Service Processor is a Cortex-M3. Its reset,
+  enable and DDR window registers reside in the system control unit.
+  The DDR window maps the reserved memory base to device address zero.
+  The software interrupt controller carries notifications in both
+  directions. The DDR window registers do not describe a protection
+  boundary for untrusted firmware.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-ssp
+
+  memory-region:
+    maxItems: 1
+    description:
+      Dedicated no-map DDR reservation for firmware and data. Both the
+      base and the size must be multiples of 1 MiB.
+
+  mboxes:
+    items:
+      - description: SWVIC doorbell for queue 0.
+      - description: SWVIC doorbell for queue 1.
+
+  mbox-names:
+    items:
+      - const: vq0
+      - const: vq1
+
+  firmware-name:
+    maxItems: 1
+
+  aspeed,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the AST2600 system control unit.
+
+required:
+  - compatible
+  - aspeed,scu
+
+if:
+  properties:
+    status:
+      not:
+        const: disabled
+then:
+  required:
+    - memory-region
+    - mboxes
+    - mbox-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    reserved-memory {
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+
+        ssp_memory: ssp-memory@99000000 {
+            reg = <0x99000000 0x02000000>;
+            no-map;
+        };
+    };
+
+    syscon: syscon@1e6e2000 {
+        compatible = "aspeed,ast2600-scu", "syscon", "simple-mfd";
+        reg = <0x1e6e2000 0x1000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges = <0x0 0x1e6e2000 0x1000>;
+    };
+
+    swvic: mailbox@1e6c0000 {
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
+
+    remoteproc {
+        compatible = "aspeed,ast2600-ssp";
+        memory-region = <&ssp_memory>;
+        mboxes = <&swvic 0>, <&swvic 1>;
+        mbox-names = "vq0", "vq1";
+        aspeed,scu = <&syscon>;
+    };
-- 
2.47.3

