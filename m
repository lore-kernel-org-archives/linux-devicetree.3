Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355754;
	b=b/f8W6C8vONcryWj4EJqAmZFNnx2iRBVweungktZjpsrO0JqtlzOeRJwjrR6lGvYIwKC
	 NKVB4uI3KvP7yvfj0sg/waH1GwQ2viGm9goRn9j2zDTnMeaofQOu7NHjEePu3zGCtr5Y9
	 lJbAY372BCNEHqsHc3T5VU7kcZkWGe1ChHyxUoRC5VeMrAv9Il8obDVY/ubxQPQpyBLNv
	 1vsnIwUHdSHr2TU1mx+EJcwKZINMDK/72EgffrzjOEp12GscaKCGBJhH7BeQcIssGH6bP
	 K8jeUOm7usAhiCpYZl7mLkuB1OO/dhXRlwMsANjEL0A6pnPalEaag9wduTYrgDWlPWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=TDG71DRN4YN+0J1PTUCwkwyDFh7QMvOqHCv9dZMdMvAWdoqVYYvmJcGjOGIxBqNoBCRJ
	 Zxk5msURaPnijYkc/ILzemN3stCu0dEQ2vBvJgbXugZRZ/GPbgGQgTfscAL7Ay5sun0+8
	 LBV0sLqT/BWo2BHhiZdA3E0WjycO43QY4VWvp7U3Z0RuXwm4o5X2ML/eqGUz9lgWVEWC2
	 RK4+nfzAvUrZShf9BOhyIELb9ksYV1lxS68537IH5n6v72z5gZAF+zsMZzfITwzKEUV28
	 FxW0bILX/eUx98l7z05Ig82DxJ77lNDwxNEwI6KXwS2mxnT8nTtZOxAm1GS/1KKUuwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXcngflu;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD64606A683
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 07:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD64606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXcngflu
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so26066575e9.3
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 23:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355752; x=1798960552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=cXcngflureHr7/4eVrzY1iohXg+ysFq/+nX8sG3blAoc0npOQQNyzSZk/YrltqlphS
         9agfGu3XNh0uOmUY6WRk4dP0DiAmKjpXlL/JTLrsyg1Oeyx9x8xdk72DaFbTQcWXm48t
         F44mJqWV6bWr2jS3lLjsTts1s7AAhs31/kfM2ewhk8URhOvfnDasjb3M7vbJooJ1tt2A
         iM5nu54k8sZZlUaihO2oIKtFTskYbK1+Sd8S5+DhH8Q+fX7z53NHqUoUGgjsBB8Pfpc+
         PkEK+XI1PXYFW+9/KGk77uGFU21uBl1va9P19mUINIAaRjKUpd5c/TtXzeV3vUT/lD+E
         is/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355752; x=1798960552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=GGIEUToXdDNFwoeCWSEPHqAMMC1bM7IaVKSvDwrCX/3kl8lj+7/aYisKgtWRbbpmPR
         ljh/2pN9Bdh/Ds6FzHeu2LIwKtzUELpSj1s+Qo2QAOhk5fp2ooKr4C1e4GNl6Orfs/9K
         /u8UytVKB7Hrq2OUhYNExqoVAURfHJn4G8IxODiOiWjxgeFSuYzI6/s0Vuy6NXl6yDy9
         94UIMnoNscQtICnBFrT0W2MnyXJ4Dkbuv7ed9Nm2+Zw06mH+8p9iOJV2RBG3XhPve49Q
         WF37kximkJrO51YRODAXgXsCOCf/oL4z0QjvZcQl05srBE2Fgoj4JatgehXdbT32zMWG
         1QIg==
X-Gm-Message-State: AB4q+uHqRdo2Jk32DlNoJVqIk2kOjMqKmAgukFI9iyFgjK4uQSm1Rjz7
	UDddG8b2nwf+9SlNd88CsyIMFSQpoJjiPk2bhg9KIjHLuyn2vXTLQHQZ
X-Gm-Gg: AZFdTZc2duyFn1z3JRNQeE78zpMMBOCszjB+J+HT8yEoU20z1jDWkE4eSB4D0g62Emx
	z7bsIONBnS4gYxujnqYxxt5JdvpttS0Pclfw/0ZuF++ZvZuZ+CPLyHntd9giNPvhA948vVlqbKM
	IwblJ/KJFMBDv8LP5uffSk5fePomdigvsHafSeS37CYGHmorZ+wGiN13KS7j68//EaRJhGHAb9t
	sCOm4Ktme1jcuTHDh4Ad/7CBewhT708BDxLJ+6EEyaHMNYo8gNaWd+o/ZuNzuyNVu8RZcImbWaA
	I/dzAPLiEZgf22OjQeJ8Mh/iOXv/esYFpgCyC2qOhZIP1lfEytorfX7c3bbTaqgBft5l036ZarP
	sx2ih0qQXTTdbDiuUIieCV+JsM//N40cEJ2+btwJWaGqSU9jeo/oq98/NGPgCGXv46NN7V97UED
	1Qvmn9Y/rsYxGgFTkwdin+1OEXndzaefQP5UYByudqOwfN+HgdM7NcrQ0eWvVv2oJ6JmlCKurkP
	srJJgsywD6LNsy3FED52LRwR4QiGhLkNaaQPqB3gUmLUaWqUeeN4dqk93dhsP8Jrn+HEmj4CO7B
	9NkKLyxi/oi4pW/5iqJLf4PCGUgvvY+n36JSe536NZQ/IvG91JtdNPSfZ9fBssnT4hO+BsvFAao
	7jHFo5iiHBZsRPdn2zdYyAi+ECBdVBU/IZv69y7J0pf4w
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr250668785e9.4.1798355751758;
        Sat, 26 Dec 2026 23:15:51 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:51 -0800 (PST)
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
Subject: [PATCH v10 4/7] dt-bindings: input: touchscreen: add LG SW42902
Date: Sun, 27 Dec 2026 08:15:41 +0100
Message-Id: <20261227071544.11513-5-rofikcoga@gmail.com>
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

Document the LG SW42902 I2C touchscreen controller, including
its interrupt, reset GPIO, power supplies, and panel touch properties.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../input/touchscreen/lg,sw42902.yaml         | 72 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml

diff --git a/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
new file mode 100644
index 0000000000000..e8ef2d325635d
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/lg,sw42902.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW42902 Touchscreen Controller
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The LG SW42902 is an I2C capacitive touchscreen controller used on the
+  LG V60 (timelm).
+
+allOf:
+  - $ref: touchscreen.yaml#
+
+properties:
+  compatible:
+    const: lg,sw42902
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low hardware reset
+
+  vcl-supply:
+    description: 3.3 V power supply
+
+  vdd-supply:
+    description: 1.8 V power supply
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - reset-gpios
+  - vcl-supply
+  - vdd-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        touchscreen@48 {
+            compatible = "lg,sw42902";
+            reg = <0x48>;
+
+            interrupts-extended = <&tlmm 39 IRQ_TYPE_LEVEL_LOW>;
+
+            reset-gpios = <&tlmm 38 GPIO_ACTIVE_LOW>;
+            vcl-supply = <&reg_ts_vcl>;
+            vdd-supply = <&reg_ts_vdd>;
+
+            touchscreen-size-x = <1080>;
+            touchscreen-size-y = <2460>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index a7dbaca40de64..b64e3ab9f81e3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,12 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW42902 TOUCHSCREEN DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
+
 LG SW43103 PANEL DRIVER
 M:	Abdur Rofik <rofikcoga@gmail.com>
 S:	Maintained
-- 
2.39.5

