Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308857;
	b=vFmUxqB8qvtZIEK+Gz6r0M528FwmT76ne4YR+eM7q4fXUMTFzcMQE4sRRdCBlgKQf9LC
	 bDVzGb+f4dz5NErpL8xCxkMFCvOxKdLynhIsNfL6Hy/WFGgkDh14QxArTA19H5PIItgWw
	 svIXPsOd82A0C5PxMht42OrDvAf4bPBazTy79vUBtEqvDgzdm2Q5f6tO/wtgvcV2R95uM
	 c6uy5FTa+CWSfiuLEPCP/AW5KnU0v+AxAXdaILtFRt5NuJMGSVcAUf4eDDiMCh3JNkmc4
	 +TmXEhdTtADfoEHfr1cw7dNmIjHvBaVJfr4+KUyICLnLVK06qBywdLodcL45hVEHHqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=oXvn7wquqTb6bN/VjM8TnX1ua92iPBFUf7MRD+VWmrL2v6VL3Yw9rpC1qofhGjIZS15o
	 4iKwfqoD4/l0iPJfaxVwiTeguPj4K+cDO/xJW6Kv9IkeJq1qOw/+KJQ/YUzTMtuW1gdDt
	 uMC5eDToCto+J3mbEA+EFXOQ9RzEvKdIlfW248SVJCebeDWUBXIUcuopRldm1sNHlX+LH
	 TodQex6aoDl2sddPBPOqLRPig/zssgqXG5mHHW5W6gFC7zXREVvojFlrk4Vd/5vE80YPr
	 Le9wCT42hzstVNxDWxQ89zP0K2UNLlrIRFz5n6YV5JG/NeS0dXI2/7nHAZkDT/tmlPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zMNJfaE;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4465D606A686
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4465D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zMNJfaE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso2916285e9.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308856; x=1797913656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=0zMNJfaEAXc5C0F/TXIo/IY4gbZjDZ0o7FVMpDyhGzqMT36C18cpFHoGGc35ZwxjWh
         ZN+cm3TzVeu1VO5iPg0pFvVs6DFcjUM02fDI9H7j27h0aYXdOMewWfwSZFOn6XKj22nb
         OX/7SMH8QtTp+HPwTEhzgLwlXoUNHkpyt+aim/8gHa8IwEv88MADQi8KSd8ej8fcttzu
         E5pYG/jCkv1ZgGwZazhgLEQYHcxiOwp8a1ql333jJSBtvNTdf/pprXk42CBb/UBTOdfz
         52UprSNWIGtaXDCJsEMZPA61jPZ69m+k6rDvJTTf++WRplk93t0NE8sbj41ncs53Tc8E
         HoZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308856; x=1797913656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=ZdQVNSrxL2TJU+xyWgsYhYZwsdysNNkvMq0qMW21UZ4i5j6NltuY2bjLBA2kXYPI5V
         WdxODpdGz49NxdyeqedwUyeX9LE2TYaHQ9YXWu3x2gZ0+S4osRzzFtKwT67z8tNcf7hB
         Y0jsJWB7IKpl1UsSp0aV3vVSP4qDayL7cFqeGQ4hMKwyOFFtsoEUbiGOH2e0b9csSP9u
         jHROLpwKFZepwUyMEHCfcSMVPazKvABILeosGRrKp1fIj6Ct3s8T2qqIG8qdQQklJ1iM
         OIMNGzbskQfev41cNeDBuEeSiWeiLBug/Q6Zj8jbn2xl5ZHQHmUnb1ONLdiRwLSQLp/L
         67WA==
X-Gm-Message-State: APuU4Z/v7B2MKSLjrEA63MjSTgdz7nqgUByxIuHX+YlpkAUPDidUDWb2
	mEcAwkN6tUvSguj8qH5981GLwm0g2Vicc7r/4tdlJ8D44Nt5Fni89jCJ
X-Gm-Gg: AZFdTZeHe4GB8qIBkSvcqBCdecrLB/HSYqS0ez5t405BFJ5pL7+xT8Qp7/H7qJxCTuK
	Qm3+Pb7noEy0XsHXmmGDaBj7lYX+x0XeDXEKVr65cSGKGGcUPmQF/kyIRqbsmm+EKKt2WXz6d/S
	vuN4o6PlxRShlQAXeM2d18AJe6w3ZdQXcYhtcOsqcATiodfdJ0eLu8khPHWqd0F6vX7sbTnPGDO
	KD84yIdeAOD6HVT1ABx3i0QQyem4pEYuSG8KHSN9+vGlT4VJc2r9TYovDbMPKaPp5i9Otb12g3P
	IpcboHpyN0/h7De4L+orCXonf5su9T6svqZKn6DEZRR0XIgbMTl5MolCi8/iARsIzb5mER/lTCD
	mYvyDuoqsophAqwDRN4mj7eeZgq3L5vqgCeyOrKsLxKzGG7qkj7RwUiZMjRQgMlNgShUCfcciXo
	T8a0W7El29A26PLesh+il+WFGuVvDgFa57xBbsa87hAc4i93zSgL5IJMJPXlvLPpVl4r477rJ+i
	2+iciEAUAgBHe65fex5fZHWD8eEORrF68dhZM02lc1TXDITZBZoJYoB0nSaUZXTCqmRVFuxvx1d
	oWFn0xvWTNsX+IkAKC900kSFU4hZR0lWOcsn1cDv227/4fy4pWGpdIas8WzIRlR7myMs5YnRkTE
	izihvMOFaEZ+FYCPEx/8304k=
X-Received: by 2002:a05:600c:3e0f:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bd8c2eea07mr12285065e9.18.1797308855541;
        Mon, 14 Dec 2026 20:27:35 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:35 -0800 (PST)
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
Subject: [PATCH v8 4/6] dt-bindings: input: touchscreen: add LG SW42902
Date: Tue, 15 Dec 2026 05:27:24 +0100
Message-Id: <20261215042726.73674-5-rofikcoga@gmail.com>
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

