Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358096;
	b=Dfshj505Y4kcSjrlkGRTc/5qbR1NZONT/xVYG9flzMiyZnuWM3k+VXQCtVOkbrNLRMTK
	 VTvIX5ZuC+XJhIajOAhwp+WbZbCcOojURJDyENI2B876Kku+GiDDJ0468mgfBeJxBY3oM
	 GGkoj+4/fdbjUAXSR1WLf1bhRyQ3qUoYVbxxPL8MA+O22yLbZ2T2zmwDPMgjD4L9AWdgm
	 8d4QeulhTve2NVNLlOndUOXzKSXWKH4D2of/9CZ8vpHj5tIb8bigrK1o0KTeo5w1JnD6J
	 Gm3AZp+CIDB9CiYZJdg9kgP0YCht5Pm43UIZaBgCuSos6SLAGThymtEw6itnIm0kgmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358096;
	h=DMARC-Filter:DKIM-Signature:To:Content-Transfer-Encoding:
	 Content-Type:Received:In-Reply-To:Message-Id:X-Original-From:
	 X-Lms-Return-Path:Date:Mime-Version:X-Mailer:Cc:From:Subject:
	 References;
	bh=rQ3+wNJXyIjJehAQj8kqC0Lr0zVnDuJnR9iDbyUmLZw=;
	b=MQwPu8ljCE6tlFYG/u/06kW4egNlptwJIIDBQcHybg1DgbHt0e92i2ITW2jDqWo6OZEI
	 vxaJOZrZLOhg2qkwKV+aTPEv0LZOzDoKKIgTLqHTTmcya5ys47MJ1RPcQ5h1Q9GIx8ji/
	 KqJujRTS1P6jBJLuKXkt0EOZrDu9AP2d41kXlVkmcpn++jBfhWwVQvGh2gVRIW2I3K4yE
	 OxCPzIYUsuriKxSn732IYbZTBCtCk6uLD7nULBKYjhOBHu4KUVvXRXTPXfdRY35TWPQKn
	 ydu5k6aR7t+b4AIYNCHxbm8S4v6p7GlMuqO3X19KyBmZE5kbx8ShXFWsoCa/jVDejag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=lFzy+Cp9;
	arc=none smtp.remote-ip=209.127.231.38
Received: from va-2-38.ptr.blmpb.com (va-2-38.ptr.blmpb.com [209.127.231.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F0B606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 04:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F0B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=lFzy+Cp9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358090;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=rQ3+wNJXyIjJehAQj8kqC0Lr0zVnDuJnR9iDbyUmLZw=;
 b=lFzy+Cp9SuxwpNmZyp/vojRTtzvmCx2IeuqFPXO/RpP7eDkUFRtuc2fSHaODvJSRH73nKI
 S2X1A4baWP9n9DzRwygVWASRIDk5Vk4RKguuub3vgKd1LA8Uoz+v8DKzpDiCY7CY1U1YmM
 vHja5H3UgglyVbp4eHoe8lgfDa8dm6eQ9/RpF8492fEM0mMkCneqwOWfovkuGVbXi4HPb4
 2OpHMPLdWcJXixfDViEMVcdQcH2Vtk1n9mb+lCdCE0Tpie51MUEOQkQqwOk8GEoktMEHGB
 oBjgDqu/0hAFetRtHlb6yIGWUr90gBHhlSLAQIZ+MrtYNu64WndpQdFbtsmuIQ==
To: <linux-kernel@vger.kernel.org>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:28 +0800
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Message-Id: <20261204042112.2985112-6-yang.wang@deepcomputing.io>
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
X-Lms-Return-Path: <lba+26b123fc8+5458ed+vger.kernel.org+yang.wang@deepcomputing.io>
Date: Fri,  4 Dec 2026 12:21:03 +0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.43.0
Cc: "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, 
	"Benson Leung" <bleung@chromium.org>, 
	"Guenter Roeck" <groeck@chromium.org>, "Yixun Lan" <dlan@kernel.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	<devicetree@vger.kernel.org>, <chrome-platform@lists.linux.dev>, 
	<linux-riscv@lists.infradead.org>, <spacemit@lists.linux.dev>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Subject: [PATCH v2 05/13] dt-bindings: embedded-controller: Add SpacemiT K3 EC window
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>

Describe the K3 non-linear peripheral window before the controller
binding references it. Reuse the existing keyboard and I2C tunnel
schemas. Keep the Google EC binding unchanged.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 .../spacemit,k3-cros-ec.yaml                  | 77 +++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/spacemit,k3-cros-ec.yaml

diff --git a/Documentation/devicetree/bindings/embedded-controller/spacemit,k3-cros-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/spacemit,k3-cros-ec.yaml
new file mode 100644
index 000000000000..fa9343e3ebf7
--- /dev/null
+++ b/Documentation/devicetree/bindings/embedded-controller/spacemit,k3-cros-ec.yaml
@@ -0,0 +1,77 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/embedded-controller/spacemit,k3-cros-ec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ChromeOS EC on the SpacemiT K3 peripheral window
+
+maintainers:
+  - Wang Yang <yang.wang@deepcomputing.io>
+
+description: |
+  The embedded controller implements ChromeOS EC host commands through the
+  memory-mapped peripheral window of the SpacemiT K3 eSPI controller. The
+  window uses a non-linear LPC register layout. Offset 0x00 provides host
+  command writes and status reads; offset 0x01 provides host data/results.
+  Protocol v2 arguments and parameters are at 0x10 and 0x18, protocol v3
+  packets at 0x100, and the EC memory map at 0x200. This programming interface
+  is distinct from an EC connected to an ordinary SPI controller. Child
+  functions use the common ChromeOS EC host-command interface. Devices on
+  an EC-controlled I2C bus are described below an I2C tunnel child.
+
+properties:
+  compatible:
+    const: spacemit,k3-cros-ec
+
+  reg:
+    maxItems: 1
+    description: EC peripheral memory window, at least 0x300 bytes.
+
+  interrupts:
+    maxItems: 1
+
+  wakeup-source: true
+
+  keyboard-controller:
+    $ref: /schemas/input/google,cros-ec-keyb.yaml#
+
+patternProperties:
+  "^i2c-tunnel[0-9]*$":
+    type: object
+    $ref: /schemas/i2c/google,cros-ec-i2c-tunnel.yaml#
+
+required:
+  - compatible
+  - reg
+  - interrupts
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    bus {
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        ec@0 {
+            compatible = "spacemit,k3-cros-ec";
+            reg = <0x0 0x1000>;
+            interrupt-parent = <&gpio>;
+            interrupts = <1 11 IRQ_TYPE_EDGE_RISING>;
+
+            i2c-tunnel {
+                compatible = "google,cros-ec-i2c-tunnel";
+                #address-cells = <1>;
+                #size-cells = <0>;
+                google,remote-bus = <4>;
+
+                battery@b {
+                    compatible = "sbs,sbs-battery";
+                    reg = <0xb>;
+                };
+            };
+        };
+    };
-- 
2.43.0
