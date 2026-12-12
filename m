Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046694;
	b=Y7MmiiHDnPyiNb9DzQvbcO1cAwXj6sVXBy1FuwXSHjfJrU5KYGs+VtYWCE/K48bL4uJA
	 ezB/szY8yNqxD0+NwtrmgQfZs6E05kkDfuobSUTdAsw6/uevS5TOo4AyxRwrPqbH4Hv6V
	 wx6S3Nr+ahMQo0VvzVpFKhf82z56zpQUQKap3oYg/gN9S7kucOZJIG+QnZTQB5HtWcUCc
	 NoRV4ae7DeDweInegES9VGe/hYK9r50odHqgSJ7zOmLSpt8WgR01E37ojW6ZxY7Ff+3Uw
	 wicV+qFDfEx7sgdU1naeaONTpHShew2WENOhnaSENZH+JMGymPz8LSG6idL+WJZfPgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=OpMzyJZxQ9PX41KEsC44uJVfSsMpRlg3crZ1cWQnERhmwxnVaaZV33DHu+vhuOaBBiII
	 FXYjocvPGn44qtjQNIo0E4/Jg66BwlVGnys44V4nk9aRYLcdh9v1gz1TPlNI+NkmuEkjC
	 WaiWukErHtKbGY0JC6IKmgoXWYPpUlhekuNUklW6AULRIarxCA2twWK4t8pUdT9vpKDUT
	 jE1E+9VoeQ2pGxHS4QTmY9MJr7lpbPCBa5vjHN6AEAcKK4FUr5TAV3lW5hYs6Ct3QzPv9
	 WhgvVrgziqIxKYyfyMGj6Ykkom7Urtog2G3Hkl5KIw1gQIxFzUALCvrFirF4HlmKdtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uROUsi91;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C1A606A69B
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 03:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C1A606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uROUsi91
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso12907445e9.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046692; x=1797651492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=uROUsi91cp3qUP4lQTF28Hz7Lc1IMjH03czO8ioO5uectJ1TLWlv0jolamXCN5x8JU
         41ct7g4toXo7AWtMO4K6lbnt5Taj0QZrVjM+4IlBOVEG6haPZOGs2NuqA15l0CtEBI5n
         DYV2/AtWNJawO2o/NxjBWgy3C0hCO+6q7egKHgKeIk2riB2CSJSIHCZWBks4Hnj75SAW
         qR77jqrgeAveuBQSxoQ4C5W2w8PFAeqMyuSKT9oSbCINp2LVmc4bnNvbsfhGxSQVQLEc
         jwN483e8hGkXsg13LeoMlvbb+egCXMlZ6FAuyFDoJaOqacwYvSWtd0KrWKEQSVqa8WZn
         jJBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046692; x=1797651492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=yA7w98a/8xVmax+0MwxZU4FW6qxnpWzzSh69BmhmGV71k2/8lbuZng7yMmbfmoGuNw
         4uZ3E6GNgiSMBCNL8/zyYwkDog5KheAMuzFygsfqFGClXyE54xfQzZSL7lxNIce325o7
         yyPPP8Jc1+0Eu+752lTCxyeWNt3Qfdh/5+AuoGIyttyRvuXflmbAOqWAp7obmEM0O8+n
         XivJWfE/TGyU7iAs4asXvDgyRVV99o09ksblSeus0sT7PVOGZPQh/ivy18jfJ44tsKeT
         qcHsr7u3ycoG1hdXSuiEBifopxUzfbY4QuTSGcC+X3E7yZRNSbxp4o8cwBtk0uAtB7e9
         hmXw==
X-Gm-Message-State: APuU4Z8lHIXAkTvP4KjniCs10eQibcZr7+UiJQ+qVSv9R7/cBLwmp6pK
	gy1yjy0Ru4fICiQ+Un7rKYctnDSJeEldT+XSg17D3X/OmymInw6zlfr4
X-Gm-Gg: AZFdTZdwPD5K9C0Hve1qpCJNJS51jIJLoLOPKtfzP1sGEQ7pKr02icm9g9FeiEw8RNr
	8TLvAldunbVy0VJDtfuIxCjeI9px0tsOOR5KKcM9paSdVto7dButoJIosP1xw1UXI56PzdC60W7
	QGkdFj4kBTYiFdTYFMR5MeIQ5MJ5GlwhQzahHvhYsi+65RQ8/Q3RC7p0VSpwQSF/MGk+B3KL19Q
	QXJR6ehDWCDuG3KHR0uKrX5WbcA4bfxlhuEn1eS9lSgnR9bTomu95tYtrgDo49pzedvIyjmxtmS
	7Oa9ofGTQy+192VJsbDjRMYnbTZz4ZG44AQdcxspqpUyZ1OJLVvUR8nvziPOJ1go+PBDu/rC1cd
	211xS1RtROlNdF85BqASNcrTQ7/dOvNtkVW6/UOyMTnrrI208vjSYsonvpYth9DYtf5k9uPlr5L
	xqC3S8vL6Rnl+Z2dPlhN8B5yYsdMW53XeUscYrZ2AKIwnxHQVBrNn7a3S+aRIdaiKiNgLhrvNbs
	FtEdKUa1cWgYNlDW4msrlwsEud5ttBNQ0CIjKdrgBZIZR9Wd3Se8CQpw16NBSnfvBSblc4hA1Tw
	M000u57unB2TMOgrCO4zdGbUmrqs1PcmoYgMiPIsAkqiVvWZkPS7kz5qsjjSTlwQ1R8vkIOBmvr
	4Y9qeV77lTGFELtCkBGfye3I4oA==
X-Received: by 2002:a05:600c:468a:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bc34d8c542mr5698795e9.29.1797046692411;
        Fri, 11 Dec 2026 19:38:12 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:12 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v7 2/6] dt-bindings: display: panel: add LG SW43103
Date: Sat, 12 Dec 2026 04:38:03 +0100
Message-Id: <20261212033807.32422-3-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261212033807.32422-1-rofikcoga@gmail.com>
References: <20261212033807.32422-1-rofikcoga@gmail.com>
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

Document the SW43103 FHD+ AMOLED panel used by the LG V60. The panel
uses DSI command mode with DSC and DCS backlight control.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../bindings/display/panel/lg,sw43103.yaml    | 67 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
new file mode 100644
index 0000000000000..971547c48bd6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/lg,sw43103.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW43103 1080x2460 DSI cmd mode panel
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The SW43103 is a 1080x2460 command-mode AMOLED panel used by LG V60 (timelm).
+  It uses Display Stream Compression (DSC) over a 4-lane MIPI DSI interface.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: lg,sw43103
+
+  reg:
+    maxItems: 1
+
+  port: true
+  vddi-supply: true
+  vpnl-supply: true
+  reset-gpios: true
+  enable-gpios: true
+
+required:
+  - compatible
+  - reg
+  - vddi-supply
+  - vpnl-supply
+  - reset-gpios
+  - port
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "lg,sw43103";
+            reg = <0>;
+
+            vddi-supply = <&vreg_l14a_1p8>;
+            vpnl-supply = <&vreg_l11c_3p0>;
+
+            reset-gpios = <&tlmm 75 GPIO_ACTIVE_LOW>;
+            enable-gpios = <&pm8150l_gpios 4 GPIO_ACTIVE_HIGH>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&mdss_dsi0_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..3b8ba73aa2bca 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,11 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW43103 PANEL DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
+
 LG2160 MEDIA DRIVER
 M:	Michael Krufky <mkrufky@linuxtv.org>
 L:	linux-media@vger.kernel.org
-- 
2.39.5

