Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114397;
	b=hUXiGNuRWhP0K34EDbfcSy1MB0dZuxi/sXEfKxajRcHRFA4ZbK8v0tuOjI4nYX+m9z0/
	 EvNIePSQZsq2en4AY8S2Hrg1cbvyY2VK8RepVMxTJYrAtZbiHLtbhKqxWfxMS+wju8ZSs
	 P4EzK0R2X/kTfvmoovmfuzHNOc4ptkuBi+hNgG+ogYFzsZsN1sIflSdmyb29NBIE6AG6T
	 IxjSr1KzZSdGHSytaP+pn4UwIYhT3v7RRXjO2HkvScuauX6TwkEULnEtz/+1gPGhEVR/2
	 38Qn3PlmjFsHSL5jKoo1Dnv+OAqM6th3oqonk2AH+fa0aOyMA76aB9gKCm/3hQBpR9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/AA68Og80ie7XPnbUqyYluUvROrVmKIGl/cglWlnJC4=;
	b=27Dl2nEUWWaqO7Yt6eyLhaRAwQeJBJ7fN+VweOXvJHbaHS2gg1rw0J4G3CH0dlykpO2Z
	 mkjQKHA5hj+Z3pbaDMbC6Kpzz0u+JWvsEqOWTrixpAaJCBe8BOPHqw3QIRJniloqyfSQL
	 M/7K7d771fgDoMcZcRe3Qnny+t+lcV9wfVHUgGGAtoORjgzxAcsr+33TX/n9zQSLmoMzA
	 xKAjbT1Uc+k1trYC/k0ui93fvhybvqfLOpR0OUmSfJdr4nJOIM8coFWyi2Xxinei9wQBu
	 Jr4RMtYKDk6VQ4TI//vgADmUvBMdgFbOUJR/c/bgscrgfafSKL3cTupEFA+nYMPeLJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jF2IGwJ7;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BF160A263F
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09BF160A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jF2IGwJ7
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso114604685e9.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114395; x=1796719195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/AA68Og80ie7XPnbUqyYluUvROrVmKIGl/cglWlnJC4=;
        b=jF2IGwJ7itJd96njNw1zcqkqjNYrp8gbNv3tWGnUJoEYmx2yfdNecURdOyHCIlmts4
         09x835KbycknGzBtXtU3IISXWZbdhVXe4Jq7bfnSKWBhQ7PWu72SC0T6SCTOJTzUG2jL
         45oDatFKQ5VWGckqbS6avLhbf4LQfgJR4J5fyy/HUy8f/qCuYX694qAKSMEHom2GZu9/
         /YvdqD3YHqM/Mrfkl754CZcPNnxG3OtOTX0dD2Hs+pecb5Nj3HC0sVzkKa/LdjGzUfoA
         9TkkJsZlvrEz/9Pm52X/xF+gswQPUEv5K20tuNJcEq9lCKa4vDNSLv3Z41ahD932CYVQ
         jwvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114395; x=1796719195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/AA68Og80ie7XPnbUqyYluUvROrVmKIGl/cglWlnJC4=;
        b=ExSkmrjvDGa9ngdU6k1nZ2HZYgnoJuP3TkpGZGtukVBomuQqVNBajYnL++NXiND28u
         ZIyn/S3zuuJQhwTXepPG2wEFAkE1kjOuUC/5wlHiVWM7T2sv26psGM7SgOVmPCazh2hz
         mm9UhABmULsRA32PIoqw+O3bi81+cqMZG+m+sfleE7Sl8pPj1CcZkAIFyIxvXq0yCc8I
         QnuSZpEI1KXPemOwE6PRfSRxfUknOAXdlCoDD6tixxrV/YP2V5UBFU1F2UHtZIqEopFG
         X/RZmVM5KzoDAAMw12VO5dQZxpOZCGHv+zh125HLiJQw5XhR82c+U5yAVVHUswqRCfLL
         yjOA==
X-Forwarded-Encrypted: i=1; AL+hErHG+FmNwyETRBVKAR7Q9Fjq+TcXkG6pRIr98rDLur2DQQpziJdaAe/jDj1DnKhrqIwK2lFrXh/TEpcn@vger.kernel.org
X-Gm-Message-State: APuU4Z9p3cg5mwK6pamaq3FWNDYbdpqtktvJhtI5LeYlGvBo7lCvmrAE
	PhPwlUeSug3XOHqNSmbbcz4b92oHEgBHxtZkl3z4C7UMPV8I0hVYD6Sxxt8n0Nx64Qk=
X-Gm-Gg: AZFdTZcMCpzLWdHIuojMJOWKerZIAhAbQTy7HXPW8bcyq/evZhIWQnjwUvO6X3KPkeo
	i8VcfQ4VbQLkbucFYVSxtct8P/lZQYB43nS4oSlUSgNknJtbEee03jD34jv3Jtvf2rmjnvpNwkq
	pAqnwem9CxaC2BxmWcwHKSCJ1lyZd2P7PLd/7AJQZnHvmezqWWvQbPfmGeOi88mg9tGjATkZaba
	9R6zYa0edTQWtxxYDYepsmA7ZwLvMOT5mbkOJcucs2tzUuwNKVc4iy8MgMFRpbBdm0yRn5v38vb
	8h+tWq7GFOf/B9yRrprNf5wjdIUY1b7VQJUR4opo3+II3xlmKV3iumywlJe8sPdwUQLNOcuOgxX
	v8uSkv5q/JBmKOkKOeKPpxcUdw8XYasNDOo2wS+I9gBdwhdK2Ze1p+F6fs6RRfuKR+3BuCBip54
	OLKltmGEdgMV5ENqt6zoezHJUSRjChYsW1+urldAw+C/kDXMX1UG3OMVQ/RBBTQtI1U6lNhego9
	xtXKVhz05HWT/ikK5oC98EBDDxeLVckeesGQT+Zy/IJ2rLNXzGt5TwMbgqKx/JRmk4tME3hUWYE
	Axq7PjNBWABz4ky+4PaCmLzR+HkMKWyZ6rvGDHy84hItYNnUtlq8VdBANVF8hT4g/lBcZIXqq9J
	6+MgZqtQL+3aAjCONJJHoMzqfWEhgXhfZY/TVcmRKGRKag9x1qYEi/OyR2LxnX1iwXIthOuoTy6
	jcXOBcUt0ZrI74SGH9NEKIXMARmCWRYjtjh7C+Il/fFPgV4klaSOJYS58l08cMCWDJgQ==
X-Received: by 2002:a05:600c:848d:b0:4ac:86c9:b09c with SMTP id 5b1f17b1804b1-4bb88811da9mr746605055e9.13.1796114395340;
        Tue, 01 Dec 2026 00:39:55 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm960125085e9.1.2026.12.01.00.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:54 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 07/12] dt-bindings: net: wireless: add XRadio XR819
Date: Tue,  1 Dec 2026 09:39:43 +0100
Message-ID: <20261201083948.2283803-8-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

The XR819 exposes one SDIO function. Boards may provide a MAC address
and wire a GPIO interrupt instead of using the SDIO interrupt.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 .../bindings/net/wireless/xradio,xr819.yaml   | 55 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 56 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
new file mode 100644
index 000000000000..64cd8d5ad0a5
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/xradio,xr819.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: XRadio XR819 SDIO wireless controller
+
+maintainers:
+  - Arthur Heymans <arthur@aheymans.xyz>
+
+description: |
+  The XR819 is a 2.4 GHz IEEE 802.11b/g/n controller connected to the host
+  through SDIO. Its out-of-band interrupt may be connected to a host GPIO.
+
+  Power supplies, the active-low reset line, and any host-provided 32.768 kHz
+  low-power clock are required before SDIO enumeration and are therefore
+  described on the parent MMC controller using vmmc-supply/vqmmc-supply and
+  mmc-pwrseq-simple.
+
+allOf:
+  - $ref: wireless-controller.yaml#
+
+properties:
+  compatible:
+    const: xradio,xr819
+
+  reg:
+    const: 1
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    mmc {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        wifi@1 {
+            compatible = "xradio,xr819";
+            reg = <1>;
+            interrupt-parent = <&pio>;
+            interrupts = <10 IRQ_TYPE_EDGE_RISING>;
+            local-mac-address = [02 00 00 00 00 01];
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 0cf311e6c4be..6e7b5f6beba4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7211,6 +7211,7 @@ F:	Documentation/process/cve.rst
 CW1200 WLAN driver
 S:	Orphan
 L:	linux-wireless@vger.kernel.org
+F:	Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
 F:	drivers/net/wireless/st/
 F:	include/linux/platform_data/net-cw1200.h
 
-- 
2.56.0

