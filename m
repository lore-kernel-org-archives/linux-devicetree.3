Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346789;
	b=GZrkNYipLv5lKpeVU9DGk/TvoGAf1wCqjt1IOkyjvddkL69HuqXoAnzEXvTHvqXt6liK
	 H7J35laB5l9wEnD3+r/ndRQebV5wGXTAJ8QFcoKV/f/vwxqPC3Zxfflwuyq+hJ9sSf1Zn
	 huOQ0Cx2Q6phnHG5WTmROAlmX0XB+5pj7dht7bcU3dwXG8E8NguxaRwjyRQdWT8S0MP3Y
	 41d4utG6Q52Pf7XzhzVjrMSh0HdHj9mJ9fU5Qa3JZxJ5Ys01sn/oGFqS2n9n8+dh0N31p
	 YAVZoj9+6eZF5IaFiIPUMRKmrgmJObDgd2a162xdy2dNp+AuYiBdOSehBD++u3KgfSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=4Bye1zEkINbCwuJfROj2hUuUcMAH4RrzWyfxGtPT1loPDJP0kF9LGdeAdBUH9HvXhQPY
	 KMli4hMBxfIr4RC/6effIZhQokOSC7qvI0fjLW0UXvtBaZKnZsP0xnF3OqOtS6T4Eiq4m
	 Q3bT0i+dNfxh+nlpV3LFyCH8N+hXmfA75k7867oIoiVJcDYiWUGFbWiQtsp6VoYraNJNb
	 hxTJZG6zRjOgWh/YZEqw+8yvyPJNcdrTf3FEXDugFbi1zAsKXQ8dJ5xgu9XnuDSJNMhzT
	 zx+TB16lHd8Rvsn5g6rCDf+q7LBQT5yqT1d3XJ4W5arDMx9KscxzqADE/U3IoWqfeuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyDKn3vO;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA26606A324
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 04:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA26606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyDKn3vO
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1903507f8f.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346788; x=1798951588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=vyDKn3vOoXZnVM8ohlAQrZYNAuVpNvLhfPbklcLtz4nIKjjFc8LcmqibVKakeDf7jg
         MF2leCleFlG197JklAtBGFXIpy7kZkurLLkBVpwUNJrEJGvLtYeTo7YfNrtTrUSAotMJ
         m0KMIOvuJH707t1QZhwu5ziU/d9sFq0YRzCqCO76slOySJNSAV4uv01ocFvP1useaY2M
         MNAyYklMQQmhDpNfgItDWPWJIyVwKyW4G/v3DzrHMxAb70gLGK4JeTXrLd/1ZjNimbAR
         1q5jBHy2c3UjD6iXGCllxK3agSEn3pbng/XGwTGOGb9G/pVFu0HTULnGRgZ8qaxy6b6/
         VrFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346788; x=1798951588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=U1aoF65U/xg8FTSpi8S4eEQg5N8HYkW7LjUjAigVORDIYUs9gMC0TdVy6IqrTCTM8Q
         Tt5kMfsbdDJxAEhFln8EiB0uTESNLksHjjmfztD+FL0dHPC3duQNbjpEnZbs4KI/MQaY
         0FMPajl1rF2uFVZ16mL1XL2ulCj3sIQT+V3TXcUcNQsxsnHxLPXCxfiIJlYZdrTBnEVf
         vBgp70F7oNVpbc6/dFtTfH1Erw/FYW4thBXBFKP/xCD4buJgfCfwFseuat2Ejf9bjPIO
         sEj4BppQrJzmivBQkdRrD7MB9G65gd+3cCSA2c+P4bDEbdqrEy4BZClfdYuJMAnBTdH7
         ImLQ==
X-Gm-Message-State: AB4q+uF4ast0PoPdtZKGDYBjl2FJxMZCRBw/sdTSfZkd9B3w9mGJn317
	x35beiBglgGw+iJnQKaFjMF3LrM+YCjmi13CXN/XtkbuzRX0v7nkUYOn
X-Gm-Gg: AZFdTZfPgIvdgvNBhHWNjmNCLXC3VqCcEY+tWb+xDzfO8dIZq/tYBuxNm8dSD6SIUwI
	Rdcv3Kg071Gx+dzapPw07EFdh10QYpLONwvp3qExqlRbQYXO5t1tI1kMhuCoeOeeMrKQlfLxnZZ
	E3N1D8SdflQSQa53QhvFRrfcoyGzCe0HZJGufZbkwwbi6H0Y7AituSQjqa49EmGFTjVax/zNwJG
	XLnsIE5C9GSsVhjZBjVfBiF6eNA76PnuAGahs6ab4NfQxeMDckFMqiwQ91ke6gE0LmRUacRhHO5
	ozj8wOdeRBFkXDgvHsKB4J1hF+/qiMwclQVWnlJgLv8xt56bV2pseHJkJPA+rOOurM6sWIC+hAt
	hVGM4Y0hnLg8Fs3KAqyF+IeD6oCutdZezOBUfcQslpX3dCPIRzp+IGPYu/vgRAkDfuDsuS5YH+O
	M5awuDN2INHSkr9MCDGQ8XR4tFqF14RXLCp3M0b5SdGoOFSKmo2IQVlsUwAN7lo8Ms4FbZ44N9Y
	ppaydYrjsCnQvpOUlU0DaxtPFz3WsEdbAZbG62Ho6UMFrHPDxsYCQVysrKw6Vj/oq/GkcUIX5aV
	lRQvtXlqqVtOZ8eJERnr3BL5YPE0ZDYxVD4qahq0W/wfB504a01rDK7trUE9iQbEmGytKr7y90U
	4SYH+XH0c+pr2LpYdT7Z7NC2aQ2DsDzzXimeX2IjoF+C+
X-Received: by 2002:a05:6000:4510:b0:4f1:53c1:2c8f with SMTP id ffacd0b85a97d-4f153c13119mr8262589f8f.8.1798346787987;
        Sat, 26 Dec 2026 20:46:27 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:27 -0800 (PST)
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
Subject: [PATCH v9 2/7] dt-bindings: display: panel: add LG SW43103
Date: Sun, 27 Dec 2026 05:46:18 +0100
Message-Id: <20261227044623.20952-3-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

