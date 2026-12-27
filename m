Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346792;
	b=FpV58cJAZtBKQ4hCryg6A/nOoAErgEOecsjpoQAj/ak1N+mc8YzvhrDw8ELcyZqTPSC2
	 qyjjhazuKJZcEv0QMyH6LvFWt2zhVmVyMnDsD70kKXJRBweakfATBl/oHNhfkABDRpJTl
	 eAqR+2zPBjBeoCU5MhGvl+J0n50lm56z+s5zx0G85NWTfE4ZHNKY7jhmR+L2+SJMGOk29
	 wMpsoR+V33/fIwv7weHyGOCSh7g8CtDaamXJgaqFftTTF2wlDd25KShFbG/e6S3OldcNF
	 r8ElXw1lUut/lj59YH0VtdtFouZMyVxEUVOpX9dXTteARFFYXFBcMKACj1am2UzZf7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=2uD2cm58CklqPzN9nrmm0irvJY8E6g69RvfUzZ2fIMKWGBXmFAUtLcqfbRet1G6m/7Wx
	 Gezcr3CuTMAo5IGPbBgsOA0hba69f1wwPd9jRYRZ4ot6iYXbyrFXm7yHoc4MnEJh8Ax9C
	 ASARXQy6kS02Y3fBfsnpiFf3AmHXd7jmNDA+b8kvrEOSyvQG3eJPdjek1WHwI9ijvqWgQ
	 joBnUyNPvBmwOikCke9JyyAYlBrSg6QYT45Q36hooabqZrY2A54ytpzjJDz/nyJqiabyE
	 B9VrYMgSHLHbsL1pawhe+kSWAWzsOGpYKFXHFnW6uKmnU2ue9/YM0NkE6/xt4roc1Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7fBGRv8;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF95606A698
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 04:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF95606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7fBGRv8
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so24913325e9.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346790; x=1798951590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=t7fBGRv8sUjdJMXCxe3R7KYbQauVpviY+EUjPDF2saZa7CzmS/TFCYV7icacyUh+La
         FAz/n4szMm4Wy5+m/MnCSoI5glUYkXFXLqOeEkbLe6LtUdDN2/+EyxO6Lem05KOE/SYD
         LQhxKkDWe7lBf6rO/Mwndfz32v608PW3fxHfMUBaTfMrE1kIuUxt6V2SHRWx6j7joPYm
         6+UCdDp2B7vy7Yo9STP2vz0qV9fNeWKeYg2j8+TV8DO7tGlMt69TzkxYhfNMJlzGXMtt
         XbvAChyZ/Xh6Tg77y1VpBKK8YfEzL4hKcXsXzjNSisL+pXwhU7v284ZhgWAzqmHniIkO
         3YsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346790; x=1798951590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=OhK+o7o6duQMEohRpmY6wikU6Yw/Lh/Tb4gG1z2u3hbNo5MRLIbbmAyaqO/zHz8c7f
         4qsMCuyuxfMM1iW+RFVLe57QuJ37Z87BcJuk1cn12DEvh4LUociWxQWKCofdm/N9QHG+
         UPMxbw7W0jGcJDW+/B4X5egrOzSHj5ZlLKAyCj4p9XpjjWDp+d49x/RXQ1Xy04RPqh7C
         dEnYYz9cBLvPguqbku4HzHagx2EWn6I3/KV0MqB2glUr1gN7BlSUGlnmep6W6jhUnYU4
         0xN+5B6GD+iUfnJZRBs7Evctm7oPE27m6EwC9nx7aqC4nWnJkOEiWYgy7qxNeaKnUEHD
         HmVg==
X-Gm-Message-State: AB4q+uH+QMFkDJf0qp72STayUgEL510Bcfsgr1v8OJnr5ZaacqN5yO06
	FkB9mh90gX1R/JDcoXOgP+jAiXr2ujrz/XJ0NsXl0cVCFOUNkk6amo0Y
X-Gm-Gg: AZFdTZerMnsLLM/J4UBoMFCmiPNe6rPzT5KmSZnUBb3TWOxTgfwi5dcLgmPpePUa3li
	KY0fbVZOuIooRRp/VagjH4gMxzr/Rsget3qwyIeTj8OmUyLwB1pTwmkooc2cayJ9BpISIv5f1SE
	5PRgUZ4TcE4x99ZnEPsUGePGdinLIaqg5dPqReut9Efr3BJ7lP+inXBIX0reU4eJMzd9Dhm8hEB
	VCO56iDE3OQvtix9tO8Gyckd7xt/lJSXiz74Pg2vjz48ptbyMX7oS5HXnDOdMsm5JQtNpUvfR/h
	tPGfnQrIBj1JqWptNiJeqqp1nnsQMUdrEpp+JClErfooQgCS54S6LgMTc/ngF3s+e1jvE4C58C/
	EeQw2iN44y098EWlcH3zuL9vLQsZTC9eKrmgkyZASZQZ3e+4yUfO1A0sJ/tYz5zvXMl3wWFMN/Q
	nXycmnDt1yhN1k2ViuydIuziJr6bfBeKjpwPboie1GK36Xo7YsMz8cytKBXClxyaeNGKLzkvmrr
	tVhhMN8WJJOrDSkNtMRQcVi5JXn1z5KBM7058RvUv3S99EeYwArNvb3+ibf2LwfHJn5MTlAuqXM
	nr0qjefuz/pKhs/RsEro7mmzHteJWWRRzmD3VhoxkFq0+ifoCwhtCecFnurnQDb3/be6YL/Im7d
	V34N6sfHcMLKGSA4PqmosA0pMTwAWU3c5Zl4niclcXvNMOdcZhzLifK2M4ABsTrhSAw==
X-Received: by 2002:a05:6000:220c:b0:4f1:5fa2:f8f6 with SMTP id ffacd0b85a97d-4f15fa2f9cdmr7636942f8f.19.1798346790367;
        Sat, 26 Dec 2026 20:46:30 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:30 -0800 (PST)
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
Subject: [PATCH v9 4/7] dt-bindings: input: touchscreen: add LG SW42902
Date: Sun, 27 Dec 2026 05:46:20 +0100
Message-Id: <20261227044623.20952-5-rofikcoga@gmail.com>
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

