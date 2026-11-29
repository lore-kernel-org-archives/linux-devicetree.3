Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963419;
	b=sYYvYOlTpJCT1qo2O/XjoqfmhtvC53LSailBoQq/MphJWYz8Sba8X6Vmv5Ekv0wQYMvn
	 tAwYE2ADEFyxlYHSUjD+fONPPtherT52L7ClhlB+l2J/x+j3CAZNX24vcIlSzBjhBkYHq
	 qRDtcUckTjHbBvccuIseWo/LADOXbElIA7VzGh1SZr3JMoK3n/C/rzazabrbWkoGi7xYL
	 1PyOKhUINwHD0nP2vI50evuYMeD1QtwNRnOqKczinYXMiZlAyRQ/loGLqzUQrOiGvSLzD
	 mfwlrY/ysuCbUoTZ4xODIwTPt8Y5N+1WBqayFc2wiH+3Tr1Pp3pyN9aOGqrX2D0VTHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YtPpwqT0RY3R6ujRgb/ym5DFrcjRWn/+cm9aN5vCi9Q=;
	b=Pi9Eg5eKvFkAUlZKltxZFYnNg7EaRBTJ0y/8UuQxI69XuH0LrUnMPS0QukVGpQWxcZj9
	 Amrt180uhzIRHG5niCZ6uKUbWzUlHCx8zbBIudNX9yk4jmSukwZp7qCs6wqcb7k1l/lLS
	 /qRWS0SpCFjSAFDZn+85CrZVYS4axUyDoqAIbbGtLk5iLz3OOJbLX8rFfuKhziOSP86Q+
	 6B1t7S40P2BBs1QVY678ZUItA8rRcSClQkFoFjc2trT6OQG3b4rCgqBlan/f9I5L/7kqC
	 2AtSoeC8Mfd+SDSE1i+YqmAOjLZz+96GzVU0ZAkMIa2qhh7LFk4l+c9AzIQaE5Zr8VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMaAEkGr;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BBF6606A32A
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 14:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BBF6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMaAEkGr
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so18224845eec.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 06:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963418; x=1796568218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtPpwqT0RY3R6ujRgb/ym5DFrcjRWn/+cm9aN5vCi9Q=;
        b=CMaAEkGr4WpNzgNeQXFe9MYnPBcBkm9XnjC5dEdtKkskvrGE/fYLxHwlRyYBY/Cqya
         3YDdl1KlNHlMb+TgnxHBwXFKMjqjEIO3Q9KBWAwxoOguoVFbdkdbJCumHDLvykz7USXj
         dbZLV5xq5nC7jWrDqIJpYvyUHIryeRzYs/SLE9FU1LuImLe0PNGbqz0Vwg2XnxGiv/zy
         gB9ZedS941IGd4PxAIqh5qH51VFtql6W9GHvM4QBQ8yfOZaK9yEtCM6qj5UbLCqGg68F
         98vmNBr7oDePIy4zvn3aq3Wodg79zXm2JsRW47sxvpI4nbV0smJHg++8/jz/C4tqenet
         l3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963418; x=1796568218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtPpwqT0RY3R6ujRgb/ym5DFrcjRWn/+cm9aN5vCi9Q=;
        b=Jjj99a7yKw1X2HpYaq/5A/zbp4n764uiAJmE+RPbNf5ObTgdDzz5QMI5ONzdng3aBG
         6fVhR9tZJpAHZyWVuhc3PwsqMwgIFwFRt+pKDKDMbJFUNi6y3glhkude87Lc9HxsvKd4
         PEvfgy1abAjR8ztLFmc6UxPb8dJjE8oGNo1m+WRCHUcc67DSLt7NzHfzAOZwwnoIk9kh
         Mv2SrV5RITHOSMqivXwM4FXbJfjuloGfq4XPMRiUe+uAIfHAW+vGdrr5TJwc5kWCrA+O
         IpYCbKQykFlj42S3OCb8iT+RhQCseUvAu8vqRxa4IdfF9IImecCLrrJKEPuh/6Z9kTyv
         Mw1g==
X-Forwarded-Encrypted: i=1; AL+hErEwjg/Y3JfQO9VpqQj/i+W/hiyipi8XBGXyaG035LPz1L/UpjxYsofOGuVhCvoXF1ytWkahNgwyKBMn@vger.kernel.org
X-Gm-Message-State: APuU4Z8anApWrgWj18d/JSmlRhxdYWA58muQOLe7tS9+BLzhlKimfk5/
	w+30PXpY3aWwBSa9XTKzYpVuPc+iOR9rLDj4G1L1xPuYNaTS2MAgc7NR
X-Gm-Gg: AZFdTZcI4Tm2pLUvJPGFlbc1psTREVGebpY6RR4LSihtQ1kYsHdhYNKJ7Er9yBzK6vi
	xwLIA3fme9msrd/Tu02AVlfWn8f5hFhUjU7+w6wxoIBhJheGLX7jb0MMaiLSbbltsU1eARhdWdp
	RK3GyiOpOYfr0bejmesM5snEMehQVul1ln0oK4JdV/pCxeMcMF6bvbMuBt6uFzEIjBBvSuSfgOf
	dt1m9XkqA/jy9PovGYPo2LPIOopnu8zaBkvZYyOt8Bj1wi1pCO5rBoflWELJMVeFEzSybS1hMkT
	Nd7i9Y6De/9Mu7MiTN/r5aiZDdhpVfc95y4A9eQeKI0Tkk34TuDFJXDdt9pbr4jUqvuVhRU3S63
	Kaf7tgGpx2GSPCdy+IX7O31n7CBwlR2Y8lIgmhDWwPhOrvqeu8r0rlmiDqvBmYi9IPyn8m4wgiI
	DoluhRyzeZIy0y4BbDVEyz/g+guW+ClXLRusBWka4GKyJSqo7VHe8s+T6TxwQ41WNEJJP4+gfHw
	zt0XKp31nDpnyOipL+Doia6TKwG30esMa2YJbh9XEP0gmYQVaTGv7YRLnxDuj9OXs+SIvwIX8SQ
	7wfifIHFMse5AGNHuti7GWX2UK/3N7ndN2OhKxO3MnZUkuyM3wDn
X-Received: by 2002:a05:693c:8859:b0:386:b494:864e with SMTP id 5a478bee46e88-386b4948821mr16591052eec.15.1795963418311;
        Sun, 29 Nov 2026 06:43:38 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm17465018eec.27.2026.11.29.06.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:37 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH v4 1/3] dt-bindings: nvmem: Add SpacemiT K3 eFuse controller
Date: Sun, 29 Nov 2026 22:42:48 +0800
Message-ID: <20261129144250.3212056-2-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
References: <20261129144250.3212056-1-duge1256@gmail.com>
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

Describe the SpacemiT K3 eFuse controller, its clock and reset, and the
bank-based NVMEM layout. Banks 0 and 7 provide configuration and
temperature calibration data.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
Conor's Acked-by from v1 is not carried over because this version changes
the NVMEM address layout described by the binding.

 .../bindings/nvmem/spacemit,k3-efuse.yaml     | 63 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 68 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml

diff --git a/Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml b/Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
new file mode 100644
index 000000000000..a7c27ed1e3d3
--- /dev/null
+++ b/Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/nvmem/spacemit,k3-efuse.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 eFuse controller
+
+maintainers:
+  - Jiayu Du <duge1256@gmail.com>
+
+description:
+  The K3 eFuse contains 16 banks of 32 bytes. NVMEM uses little-endian data
+  and places bank N at offset N * 32 bytes. Read access is limited to
+  banks 0 and 7.
+
+allOf:
+  - $ref: nvmem.yaml#
+
+properties:
+  compatible:
+    const: spacemit,k3-efuse
+
+  reg:
+    maxItems: 1
+    description: The 0x400-byte eFuse controller register block.
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - resets
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    efuse@f0702800 {
+        compatible = "spacemit,k3-efuse";
+        reg = <0xf0702800 0x400>;
+        clocks = <&syscon_apmu CLK_APMU_AES_WTM>;
+        resets = <&syscon_apmu RESET_APMU_AES_WTM>;
+
+        nvmem-layout {
+            compatible = "fixed-layout";
+            #address-cells = <1>;
+            #size-cells = <1>;
+
+            temperature-trim@ea {
+                reg = <0xea 0x2>;
+                bits = <4 8>;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 46c416cadacd..0a9eb764ffee 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26525,6 +26525,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/sound/spacemit,k1-i2s.yaml
 F:	sound/soc/spacemit/k1_i2s.c
 
+SPACEMIT K3 EFUSE DRIVER
+M:	Jiayu Du <duge1256@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
+
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
 L:	linux-riscv@lists.infradead.org
-- 
2.43.0

