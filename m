Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355751;
	b=v5c0+cl4kJQuBejSxPWV/cz7OZ0cYPFfZh2KwcAPEQ21PTXz5kYMf9Qpc2bx+8OLS+Mr
	 voR4DMmaKdrSlar1ZetOHbQX2HNe5r9gtAqEAoy+h41BMNFopB0VpguujXb8q3dL/MD5m
	 kTVN8pYpEr0Bei1x1ta2RFuggI4HVwp/SUfav8MYakRjrOzCSuTQFpWilgePrnVDKIzn2
	 nPy+QV1BR+wvqZUULkJdq1Gf0VweeqZ6QL8V2muSaVgRwrtYGnsyd379MDyPtHfgF8ioY
	 TkYdkGXBLr6lH5IB8MS6zaKLniXuQwYztrYdXuZLYtcHjRLV6vYACVKkCjMxits2YSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=zhE6QbDN/ib9Bx2ZXiQy7WEk8lqIlExPfbhK0TfY8i91tE5XxsHgl/bQfFzFa7PoT6kh
	 2yuRaM4duF5aMWpnsHZhRNpptE0sfwgXPvw/12P4Y+eKMdk7CADhxhnwXdMZ4cVThlDkV
	 /B7J/tSAMOFE3f91fOVspkC8cYR2pAb1EKEybZ+aPuGamITABI0IKtTU5jPwNqvD+x2r0
	 6HjpgXJ+DTyDTjikmnxywO/bl06ODrU7ZIsE/hq3FwNxCVELBF065H//4l3r2W28nVHso
	 Y3t8che4pJaNQsY4bQY5oSg0+PrsTQtAAaXyhuzU01n6RoCp7EptVZfsTPCk/e9nyjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lch004ES;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71A5606A333
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 07:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71A5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lch004ES
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so31883725e9.2
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 23:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355749; x=1798960549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=lch004ESHOk1IRZHRgEpX+CME1y0aGz91k5Se6soph+sGTtmzRVvLU1B6Gdatk24KN
         SP1DKC79oQVaoJBZWc7WePe+lUmNC9jEgyG4Amw1PzlXZPm7BJeUAedEG8Rn+zKLCPf8
         +ndogKsRkdUiKtdK/GCO+MRDI9Kjb0haTht4+9pQPz48UQH+SiCJPB/Ebx1VzpybNb9e
         153EidGttL9KStdnkBXLbDgZxU5hRki047diSa7Mzoi1PtOA3rxnjAJQvw/d2bYmR/eC
         tcK6yZzs1DY+y6AsgM7Vd8P7w+rV5/jpgtKFYvVrgYqnyUgjreYJvcRapTlF/NRz8s2C
         iYSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355749; x=1798960549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=n6DpNX9YKvS0wP40FPr5SH6T+o339eDYgSrbSGKlZpBygynp24CU52c8nu7Rh/DI93
         SL5PLpC5CU8YYKoBDc9yg7997ix3pmxSkGVIo70VUHRLy+6XvT0XPjNi9EizgmP5AIEi
         AvhbPL6FnX7zY5QFMupotWhxyIPveRPViOlQuXSN9Vvf6EqyO9P33vh3qk5rgEPWG7wp
         yA8i+EjmB70F1eBsnYMc+Tg/Vwi2JXDAIXsAQVRt18Tww2HoxQRAUQVqSWQt62duUtci
         5KBsPaPD7dnoKP8owyiFVTJEqJM6LSc5Alf8+EFMbSo/3J12kpjhGZT/Ii2DWAR5Ko49
         6E/Q==
X-Gm-Message-State: AB4q+uFtfvh4uuKt2b40ARNm9LZB4VE9pL8s6vuhiemmROhy2jOLHOcY
	gsjMiMz7RCTVEufgR3J1qodkyhtlYeehzvGhnr+TG6TaJwg/9lKp3gpt
X-Gm-Gg: AZFdTZeoUsPgfiAh6IJGJSPg9cQdsVahz/SSie1dGgia0Uam1JVtHXqbXSZ7Gt/ssHg
	d/tqBEZlPXAWTL9DzPvtmDsXQ7OUU4xh3h2wlglLYC/I03EVYGsqIeKpMPzup6uL0DINxmVzIUl
	Z+kfCMctEWL9DeiV1PDZb0bs9+HIAlQ8Q6M+0Lud/EEVQL+hg7trCpUTZQdjzZ4lS3S0mQHMD44
	+6wqXOZPp91428eqYfr2lQo//Q5tY6hPZ5QLEC9K4hnRHXdrpnt6X1GcWdpOqVnt0lgJWb2TJB/
	rNcaIltfeFEiY36mev+e0GmpxY12JB0laVlWnVmFgbQGpApM5DJhKaFt7Z4oFXFSwy/vCgZyipj
	4IrvS12HT/D0vO7YtljdlelLO7tknUVXPeRB04TJlUqmqPxHWMFbYo2T0fLAJwPKA1tOOcWau7o
	f7zlLmWzBmxCSQ35ibBr2n9YJdQiZCG4Neuk4Yys6E4mw0QdLJNNEW++hUelDBSbKRhhWMVXaTc
	Wk3Ey2a9i542KAfoxBRLTrVon3P2bnMot8M1OAqdGIMawnpwG/6SirYGGhiVpuZ+biX7qmeIbDo
	RC0y2sBKbo4YUDVbQzdLN8QLzFV7NJ111kfElIVL/3fJ2ykruljVuWNK8/w5ROSCn1W/xtFdLQB
	wLb8C4NRo5coswoyrGpCFIi6F77MNLuEQrPMpydcu/5lx
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr267157965e9.34.1798355749130;
        Sat, 26 Dec 2026 23:15:49 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:48 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 2/7] dt-bindings: display: panel: add LG SW43103
Date: Sun, 27 Dec 2026 08:15:39 +0100
Message-Id: <20261227071544.11513-3-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

