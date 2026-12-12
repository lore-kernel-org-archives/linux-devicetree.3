Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115820;
	b=NyFuYXtJb2Kz6mbgqT9Lltbuj9zR2GUTT1sUBz9wjuWdDGf7YkNWM19ZiC8b8LxSAWWb
	 YtwIS6WL8lhhnePsrgfF4dS+XZxwmjs7nOqkkD5S6mtjO+Jimm3nEnqf27I8D2Ov4Gnvq
	 CZYDiU2iS1UBBVpgeKpuJwlqYt2C+kvkX9WkcfaODxvCCQrS2jTlFqHpUU7kmTp235OqT
	 P1ZhcFPOs1/PjN5VjBTCqWbXWueNbtXhjAdueoiM27goEYappRWwbxKG6PLRCob9H0QJG
	 seHWNbxflt8v8j6e8i6dMOYBnbAdm3OixwfmL4/1/IcsN/1pHqnzpRvnZ4PPeJ6yQ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jy/xv68Aou7wPOPqgFF+Vn78RFNbXXNAmRyyUkn/ZdY=;
	b=4JrvEG36khSdSec/aPeKVW573XZbwepsItqXO9knVhsSraoGSU45qmlY0FVDg4wRleTa
	 R9udQSGfydBDyAdV7c+iR975Lbs1Y+mRu23w3pf2w1qLYlmsS87KFTILAYBpUusqpBWIE
	 dsijaVaEjomSSjxLSe3qBVeccnNBaSqS8PwRj5jkMdksecySwg5+sgcPi5b8OfTkABTj2
	 ttiDvYgZHeerUmofBAYxrflmKDZ/HhB5vcQf0LNQhsIasFf8H/dKhb7PM/pQLt9gcUu1i
	 qigF+9nOwdUAU+HWYX6mc9q3+5df01cwbkip+MU/YmPEXy5Zw+wCceMNSySo1CChlsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d5VywF+/";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46164606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46164606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5VywF+/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso22319375e9.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 14:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797115819; x=1797720619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jy/xv68Aou7wPOPqgFF+Vn78RFNbXXNAmRyyUkn/ZdY=;
        b=d5VywF+/KGn+l7bYvOoQN+gzlZSeIl9DP0Kf70QqpYsWa4cmD4DtWL7d6J2wHKMIUD
         pKIZJ8l2VXQevhU8D3gi0EokEASOhOi9CIU08rbDaFeNP9qRXHOLjQWGDRa+t9pVNhPm
         dI+vj6VAQEC/+cPP9hsysDjBFDwvsCdbBnx1AagZ92m7L7KAll+0hhYiwEqyU06CHrGh
         deouCG/xwvUe6/v5T64G9dVDw0h3/zWEWLLyCNclAIXEXic1s478IJNnuo/69Nz3vpZQ
         2O1mUVp9fz0FFeVfTpxxknLnyT5NMY9Xh6VW8whnfRgYL7lmEoX5GJ+rx/w8LAOgz9g9
         w14Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797115819; x=1797720619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jy/xv68Aou7wPOPqgFF+Vn78RFNbXXNAmRyyUkn/ZdY=;
        b=pSm1t7OXsf1IS3TYhXwr+McFkieCKwW/k6trhiQmAvR9Tr3qZMwfsfci+s9VuvcSZz
         Xe4ErFJsxXROxprINLGbDdzQKQRUoKlo5d0xkwxldgqivUeugoLBIt5jRWlY7oag1PEs
         NcW4X3uzCythWKKpht0I4u30JWCJOx62iURlt/stIfEkU1HL9utu2376u5xJvE3FUf9Y
         dzbHraBZgJZiQYpVFhSipJzlvekKeCNjS0NtkfUj2HLStmYpH70fWTI44j3nQC8CBPtO
         H8W4KzFxmv1qcJPtvQioAZiiyVHinO3PxAt+Xzlu0+Ipnvu6mTSNP8WUTFxlq7ytKk3F
         zuVw==
X-Forwarded-Encrypted: i=1; AL+hErH7o/2WQPHaASnLb4LBujHKY2LeBmtPf5y4kxjAvf1QqUPZCxjVFVHkzNPfsUwEOkZOqKuo0ca6beNE@vger.kernel.org
X-Gm-Message-State: APuU4Z+TVLGX79JcAACoaanV7+aV9j914R0Mj5XrNvDqWsAhNSunLdDv
	etpOKiqhUuekWhgOKaOSbv8FQaXyU0kOzYZON8b/4yj1FeDDdw3ZZMVk
X-Gm-Gg: AZFdTZdZjKhikwI3F1zM5SngcEfNPbrJnnoXkCmnQiBOC2rNXWmGXbWabDKxr+AACyR
	toULpIhyi87yLVJLyaKtCBzmUZ8KuxOInsan7QHVsrQNwIe9kSgpnzN2Jro27gdjPUCYfSNMBlE
	zMVUHJxIokK19gbKd95Q2lVbiQrppmbgfeKC7LlbjkgQU6Gf2QrHBJ62Wyi7UflJm4meDNYPmaY
	mS5aHGdrN7z611b8HG9y7bLYsseqCJ2xNrdKqeVSExRP1w45cucQMWXZfy770PFJC6enxvYned9
	j0B+j2LycrQPB0sV8ZUr4MBtUK0pC60cLP8CavzZcf4m1FIGJskObAz5vu4ZjPkrNmTjKqlrSBu
	5+2a9r3IZskEp7x2OWecDifYMgQPMWbtUjXtZRZTozojTCFsMBYsVzcXru8fg+BljjCHB5G9Ih+
	CqNTorTL7xYho/iD8POG0gFqiJ/RYhAl/fSkdPUcjAINcANGkM8Z2CYucIiitrzAsqZ8o5y5qNe
	6bfBeSwCuIlZQMOK3cs+t97a3oOWlf9YfFlxpLh/f6LIIluJFvpvkPSu/ZZnzcCeBweq13B/uZa
	NiiVinP6mmBSj5ALuHAnfTufLgsNDQwyhuTGvRlefa2/Mktq7AGA9XA=
X-Received: by 2002:a05:600c:b8d:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bc36816e5emr39632925e9.4.1797115818686;
        Sat, 12 Dec 2026 14:50:18 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm164040165e9.15.2026.12.12.14.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:50:18 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: javierm@redhat.com,
	devarsht@ti.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] dt-bindings: display: Add Solomon SSD2677
Date: Sat, 12 Dec 2026 22:48:14 +0000
Message-ID: <20261212224815.548589-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212224815.548589-1-pmazzini@gmail.com>
References: <20261212224815.548589-1-pmazzini@gmail.com>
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

The SSD2677 is an e-paper display controller with an SPI interface. Add
it with the Good Display GDEH0576T81, a 5.76" 920x680 panel as found on
the Veidoo E7 e-book reader.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 .../bindings/display/solomon,ssd2677.yaml     | 73 +++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/solomon,ssd2677.yaml

diff --git a/Documentation/devicetree/bindings/display/solomon,ssd2677.yaml b/Documentation/devicetree/bindings/display/solomon,ssd2677.yaml
new file mode 100644
index 000000000000..3c550a96f73a
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/solomon,ssd2677.yaml
@@ -0,0 +1,73 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/solomon,ssd2677.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Solomon SSD2677 based e-paper display panels
+
+maintainers:
+  - Pablo Mazzini <pmazzini@gmail.com>
+
+description:
+  The SSD2677 drives e-paper panels of up to 960 sources and 680 gates, with
+  2 bits per pixel. It sits on the panel glass and is connected through its
+  4-wire serial interface (SPI with a data/command line), plus reset and busy
+  lines. The waveforms are stored in the controller, so the panel model
+  defines how it is driven.
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+  - $ref: panel/panel-common.yaml#
+
+properties:
+  compatible:
+    items:
+      - enum:
+          # Good Display 5.76" 920x680 panel
+          - gooddisplay,gdeh0576t81
+      - const: solomon,ssd2677
+
+  reg:
+    maxItems: 1
+
+  busy-gpios:
+    maxItems: 1
+    description: BUSY_N, low while the controller is busy
+
+  dc-gpios:
+    maxItems: 1
+    description: D/C#, high for data and low for commands
+
+  reset-gpios:
+    maxItems: 1
+
+  rotation: true
+
+required:
+  - compatible
+  - reg
+  - busy-gpios
+  - dc-gpios
+  - reset-gpios
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        display@0 {
+            compatible = "gooddisplay,gdeh0576t81", "solomon,ssd2677";
+            reg = <0>;
+            spi-max-frequency = <12000000>;
+            busy-gpios = <&gpio2 15 GPIO_ACTIVE_LOW>;
+            dc-gpios = <&gpio1 10 GPIO_ACTIVE_HIGH>;
+            reset-gpios = <&gpio2 16 GPIO_ACTIVE_LOW>;
+            rotation = <270>;
+        };
+    };
-- 
2.53.1

