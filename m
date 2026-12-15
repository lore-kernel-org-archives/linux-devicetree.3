Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308854;
	b=Na7Z0jY2YemxSviSsrxA09qlehKAYz5sw1bHu3i9LUJNKtllHrlfQPOJVyRE42TjVVI1
	 GggCXHnCaJ7pcEOyMgh7PvjXfdHZDyhzBm9PoXgvTDrEYiwQw6lkPxMauRs5Fz6qSDmtr
	 4BgY0qkDqyPUf1Bj3l/XD6r3brsV+HEJDIEQeAFY3fxoMCvWeB0YKIoAySPzrK5ykUdm0
	 P9jyS5+kU2XpjhIZOGCXsgSno5Dzvb9QQMiyRhCE83RHJbaRFMjfhHS6fggrXXq+fsofN
	 jfH144G3hIgsgWseCmK0lwLG1ey1VDqlPP9UmE0ldd5mObhY5NYwng7Esl/CPX8yv/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=FY1dGT4eIu4qep0t+agZarB4wEe8MLqZtCQkWvyDaE/pwkGY1whNyuOCQ2dPMAvTTyoR
	 crdEqjeNJg83VFd7Xt/6SOsn3yBH8MXVHLiqHDgq1TdPyQAie4EgtZ1xznETt+hbNGGW+
	 yZG1D5Hc1xxAIz4QYDY5/gSvsL7h37NuHHp7D+rbPtpOoTHvbkmI/VD80yWAMnWSTITwR
	 apo46z9snnFDtmpsjI8euBHZ9oP4Yq2GNqHqCYgAWz0M7VC8quAl3wPPtRMg0FNdPAqHH
	 keC2sgBTfOr7GG8VTWBK+EIckM4QkDk2Sy5Q6h7X2PMmAg0KKKO+LTZU4CgZ1/wJ5YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POfd4XRk;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3695D606A336
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3695D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POfd4XRk
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so3087215e9.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308853; x=1797913653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=POfd4XRkLKCvl/KQiInrOMfoauJjfdQc6RcKyMhxboNu2wWavvkTsxrC1pSeaC5PsI
         s8w6OtY1WjI+8j4soAyAnaMoOnHVo/v3pNogTirvxEAHhI6KmSZND2ZRY7HBjNsK15Ht
         Jq/YYm4aeI821Xeh04syvV38BQlM40MKppuacCUqjs2k2VOd5oBjTQu6XuaBnB1pzTF+
         VAJDBZasd7b59Eoi7X9/Cr8S8RowhEtgi4a82weeil7PW7vV107c+cCZJiQtapKZwuYB
         yrH6/GoIXtPva/lfddLT8/RFq7Mh/9/FMXDYN68asDeJl9q0wjBRVgBOatXvDmSAkL3T
         m2KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308853; x=1797913653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=Zg/8mumXd7s8UcPhzU/OwnjjzL1Pt+v2AR3m/HP3ZAkVIhldVnm4h4wl9lzfX20XYF
         oTI/RuJUHD9oeLS8Y+Ow8eVMRKPgx0XhHmtXRFFQoBcPCkN6bTf8vJaMvY0g8OdYgWC5
         PyOBOAeCEdVJ8na3d3AAtGUFy0W39XqZj/7U64sqdJB9DkyBU54IX6OlCjGGTe6Zww6e
         4Q1du5Ff78ru7NUMwmqKYkFvILxkVNUOPvHCJnZv/vUL90isDseX/rM3B8zvuDdQmUhV
         JsOo8WAydQwzzN33zrWYZ6brta+9JDd3qS4gYHKX1v9y/lN7kp9iSABOICLXp9VfZu/j
         PFkQ==
X-Gm-Message-State: AB4q+uFjg+qvMFwQmTsQ3U2fpTwYP+Kf6oGYCqG8vRuJmO+TEy4oWiZS
	3HP1qHA57JddV1puJRPxohrj6I6TYYnaOpOFR5W0KV+3atI+KgRXKZvJ
X-Gm-Gg: AZFdTZdlISS7vIePGZ3t7efWO8gXbepVwXFmjetetCQnaT6fdj70I28+6IP2HQ5pkKD
	XZOjS9Fz0yQIOCc2MquseJBMIp4Q3kj0K4dVfsBt39Emb8t0hHh0rSDXRwdA0BM77GH40Vta3zL
	UooJceY05dky3FwsPLIvu40nj5g6t1OfuCbAgyMu7SubbSp9eXTDMQ5N43QeTEJilLuzaJhVJPt
	QZn8kw6Bwa1Ukfzg0TPoPIyY1FcHGRm1nINTXeAh8cWvUypg3XyLHdrDzGgSgjd2qUbAM+2kWr+
	wuVC2yESGhCiwHMLROXZSqj2OK7fbf0oQ84s9Wbxx2Y+xMSk9dXLa7PY8glnYys3fFueiEYBIgn
	NSskNAi3HeWTsSHZnzJ9kDE9kZvtiuYdsUfMvlh5//LEXdV6iKPJ9Ei9OkpN0infAAbXx+pflO/
	GJMWV8HMsPct6CCy0GvGddnQCXwWYVwNvhEniMH7cqfvEZGRdNqnYzqNx/EAH2JorH4AA1oPOJQ
	EC96E2GTlOCfNgQhbvDsXhQsbSZrAj/N3THj4vIyOzv8d++PdDiML5T6Ehqg27pcsVBdtMHtTK8
	OnJQYsPqLVRInKIasoA0jRvAX+jDG5toHQfMJTeribAOGDjU6/GmUMNLRupNYW2dUbF6HbPrpBN
	BOHDAxxLdDCIvMvfnPEgQS9k=
X-Received: by 2002:a05:6000:2992:10b0:4cd:b144:5cfc with SMTP id ffacd0b85a97d-4e559d473admr10344768f8f.33.1797308852542;
        Mon, 14 Dec 2026 20:27:32 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:31 -0800 (PST)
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
Subject: [PATCH v8 2/6] dt-bindings: display: panel: add LG SW43103
Date: Tue, 15 Dec 2026 05:27:22 +0100
Message-Id: <20261215042726.73674-3-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215042726.73674-1-rofikcoga@gmail.com>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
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

