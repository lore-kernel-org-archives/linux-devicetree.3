Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394216;
	b=DPuwh6h2Qod1DQaHiel0n9G9/BAjT61XlnIfTHjUtgwR/xl0lg5tR6c/BvFVJq3EgS38
	 EvjlfnR0fAP3fYMPL0vBqooT0BhMcFZoC8opX20DByhHUlOW0qOsl6LK3tP/sqR0Bpqu1
	 /NseDH6MxFJcKZZuj1BP1/lXrh3Opfk6Jgue7oWRzigg+iaOB/561u/KnfHGqhznpooqm
	 iuwMYA6O9bk2BAQ6ZCsckn/NIegbJviv4xGpOwBUwckYGE/yTXQgBAH2f/0/XTyF51kvY
	 JfCRGwiUtSJ8EZfUr9t3CUO18a3nXcdrREWuTyGI1h/Gmp+GJNIhKt/f9jkiW5nIupw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
	b=nE+1Cs2TE67ASUlKHnyiutCOgZDaV6fl3CQ+lp4M1pm2se7v6wAdpIDEf1L4Vve+SAQP
	 oNWFx0UqmsjkFFzpK6ca01xuzVIHSGE/Fzxdt3Pg9JHHux4R38I3YrSBhkRozy0CyS3Na
	 X5zaLjcwZLh6n/tNoah9GFM3tQBFbDJa0kz3s20eFXbeW3Ebjr38jsJQpqTmhMMSTiMXu
	 q3wQzO3Wl/Gy/87XGLrz6VhjCFG6KZLVIy9lJcXbJT9rW9MHSkonAV/XaCNfNdLeRmJZN
	 TfjHwIqDWCBRmXuUnoDX6xVX9LvXTQPb++5euOD5xOcMVWsXl5Kqf/F0I9qyliqKqiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8BvBQrX;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD80B606A332
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD80B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8BvBQrX
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so448494b3a.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 06:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394215; x=1796999015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
        b=u8BvBQrXcoMurie3hZw/QI3aOLnDZBWdQqPmcJtKA92i3n67JStccnr9zETCJfiLF9
         03Dkk6L5udp9935/s6Q3JXxY2StkGrRcEz5nGj3YZ9KL5QTAoUe+/uo3RydlRmKeZKlp
         6QH2WBIy+yfJSvXo6WjIMxy0WAtUqJkTM1/BVHrg23nchZ1vmRTel6CwNvf3O78Hy7aq
         eFyk1o9qUN08P5z/5SiMaHhe/os6vMzlCCAOxcAx77nKqaAisMv4az72FGcQHHJN6ZoM
         9NCTv4i6IVxobxtqfFzkiTVpPnpaLrh4Ldxc7vJFbggBYqP2JID8yt1C9TuTNpscWq1H
         dPOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394215; x=1796999015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
        b=vtVXQqQtzdlVFQwPpRkB2r8F08KNQtb4l2BEg8cuIm0JmQ3Roza+IbNgoeEl7OzN9W
         HU4XsDmHSNGM0lnI0JerC7CHv7l93DLUmqjd6Xpq0HEMFGTJjEjEmxN6Gt7jRKSxzEw6
         1Yttn+gj9YY5hZEs859bhjNN/bua2XTqbC9XoWIlaeWIW9flo6At47essYfu+gDkO23u
         bJopsl6xT2Blm97q4XTN/fO52iS74zZAdhG7pCRSkFKpdvezNXACjolgnfrKM8AoxYg6
         gKCyAfpPXcqmKyC7zZplDdzt+zdrVDw/YFlU8f8H8IUVptlYxT2wzmFogVZWwWuZjYgW
         fttQ==
X-Forwarded-Encrypted: i=1; AL+hErFs0Bln6JtaSlskLu58RYuB3BKqdMtbKIyJC1FY/ac+OuWCs54wSIxHIXosyfe1y0i8jURyOOhzlnz/@vger.kernel.org
X-Gm-Message-State: AB4q+uFbXKGxaniKOuMXxxm9swmvKa0Lk2jAe9O6kMOYdKmk1iA4HYZp
	mpep/ph/1k5RScTBQCwySn0R4e1IXHR3hSKjt0pFmY6WYQXhCeXKpWbX
X-Gm-Gg: AZFdTZfyNRW9VaOVp0bnoAhDiq/87eQEZmSBTaSVxN+WTKnLEtAJG8A1YOnyhZYwrR/
	aGiOGQQqaBir0ibSqz9xQi4eL/YGM/BnIlllxxdcg1ZVMvp7JOJGDcncXqJTmEvX6Gxu+IQ79ge
	wXra5ARc9p0WWWAYc8Tpd2kDKDVwL/khRaThtlsghq4dG+ufbi8pg4SE5ZsEfr3jP/erckpGqNf
	0bQskGTkjKWW8TuY0J8pFnK5VyDNdf9130WbGUEOeExybXam1yJOgT3LieNQwsSiZVIZh8pnxvE
	irgeqZxVZt/Kc0fJ1FjAF/BqdmygXByNTgEa+u+sOmsiKS2TpKujDfHRQ/WRM4/bdjcfpGzKC4K
	duKFG1Ikd37twQmdap7uBfGHJaus5c2QfQh+gyyO2HZ9Tqel/eGese2oggSdBSxgAhz+SMtK8aA
	LWE/l/XMFMjUaxCLfcZ1abR5CLSrZzAf5vBEXnqjNsl7TTVes/lkxTmX+xzK7pUZpELqP1Z11RH
	+JaLAoLUT0xs9OiFCoFaTdRJqqwAOTKOtBwmASzzfgGElSjk6m//lKJAtAwYV/FyyX9glUsMl1l
	dz3zqtSXVYCazyOTP8Y/UB0oHv2fvOHUxq0X6Odt8bTEZkfw5a0P
X-Received: by 2002:a17:90b:528a:b0:3b5:a3:4439 with SMTP id 98e67ed59e1d1-3b5e0604fd2mr1879034a91.26.1796394214872;
        Fri, 04 Dec 2026 06:23:34 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:34 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	ipedrosa@redhat.com,
	aurelien@aurel32.net,
	srini@kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature sensor
Date: Fri,  4 Dec 2026 22:23:10 +0800
Message-ID: <20261204142313.137015-2-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
References: <20261204142313.137015-1-duge1256@gmail.com>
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

Describe the K3 on-die temperature sensor controller, its seven sensor
channels, two clocks, reset and NVMEM voltage reference calibration cells.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 .../bindings/thermal/spacemit,k3-tsensor.yaml | 82 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 87 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml

diff --git a/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
new file mode 100644
index 000000000000..9eb72512bdd6
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
@@ -0,0 +1,82 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/spacemit,k3-tsensor.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 Thermal Sensor
+
+maintainers:
+  - Jiayu Du <duge1256@gmail.com>
+
+$ref: thermal-sensor.yaml#
+
+properties:
+  compatible:
+    const: spacemit,k3-tsensor
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Core clock
+      - description: Bus clock
+
+  clock-names:
+    items:
+      - const: core
+      - const: bus
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  nvmem-cells:
+    items:
+      - description: Primary voltage reference calibration
+      - description: Backup voltage reference calibration
+
+  nvmem-cell-names:
+    items:
+      - const: soc_rtemp_trim
+      - const: soc_rtemp_trim1
+
+  "#thermal-sensor-cells":
+    const: 1
+    description:
+      Sensor ID, 0 for SoC, 2 for VPU, 3 for GPU and 4-7 for CPU clusters.
+      ID 1 is unused.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - resets
+  - nvmem-cells
+  - nvmem-cell-names
+  - "#thermal-sensor-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    thermal@d4018000 {
+        compatible = "spacemit,k3-tsensor";
+        reg = <0xd4018000 0x100>;
+        clocks = <&syscon_apbc CLK_APBC_TSEN>,
+                 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+        clock-names = "core", "bus";
+        interrupts = <61>;
+        resets = <&syscon_apbc RESET_APBC_TSEN>;
+        nvmem-cells = <&soc_rtemp_trim>, <&soc_rtemp_trim1>;
+        nvmem-cell-names = "soc_rtemp_trim", "soc_rtemp_trim1";
+        #thermal-sensor-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index e0af83ecee37..b852a90873a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26531,6 +26531,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
 F:	drivers/nvmem/spacemit-k3-efuse.c
 
+SPACEMIT K3 THERMAL DRIVER
+M:	Jiayu Du <duge1256@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
+
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
 L:	linux-riscv@lists.infradead.org
-- 
2.43.0

