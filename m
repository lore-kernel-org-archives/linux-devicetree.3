Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046696;
	b=zE65rIGv6aYcr6q3FdPcHsKlhgHAkEM6ECSis+Ux5kxfeRnMQffmoWaKef7RGH8rXvG4
	 HaogjtnrrztaKzlwhRDd5sxaxdLAdnMweDT/Vw+ZeZyGzyOp5Ns2ym8OG1HNwchHwMW7z
	 CehUXs/vUkBhCyPOUXnQxsq6y/GIOV79Il0M7Dd141oIM8eAXxbUXMPru4t4MzVVhoKyk
	 00x1ea08YdliUIIamJuNqoeD3eddGSI83v23GeUGeG5Hzbdc/7Wi0pgizi4A0IJM//tgL
	 kosrYsGV5nL11aXwuR+IGopc4ECI0WAsPgEkU0lHJKQbBA7p5hxbAuNWh0zcQw7/KdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=2DV3oUs10jqrHzFFs6PsORAtqpO/5QsFKjNvgdLvmWrjD3i5kszmxB1fBSWkI4Ss9fe0
	 CfN+Qfv0bmmlfrwa86m4Ghjqcv02kvkotiJ+bPAnoI//BSA7otmBm5jnP07OozQHv9sxB
	 mKZHGUlSqjqOVSe/M9U/yXdQlj0WO+8tpq3eqzadRWultpiq1YyBb9P4j6OSJ+qhUYuBL
	 /1dJful52HFqJobA0VHYDLFLITGoF7HJhsSUNmaxs45dgj9BWx3CetHsuIyVTMgpzaPJ/
	 R+Cas7mjbxjejQNVtRLA52GqA12upQIjSrMtwDR5fXDYmctuE4riq1KO7efcG0xHFWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcRdu7Nb;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611C0606A6BD
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 03:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611C0606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcRdu7Nb
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so12023585e9.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046695; x=1797651495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=CcRdu7Nb6uHCrIZxLRTTLGiFDFtWS1h84i6x31zVw+ORdk38V7vNFHT34IQ+vuw3pm
         KhOedWkZs+LYSmx+k3J8RGI5rYL8YqWukDzyYtoRsIB4fTbLHRdthCdT6dwLNfveW2Bl
         1xfFQWpc+aRDoA5XyDobsAbur/BCzvkOdBybvmBrNfzPA9VKXXOSEJkxsb1bcNvsT+ep
         Eca15Y4u9MDtFw+A2ZQtbt/5zcCvhDEoGU7w2I0a9Mt4kUfSw062lYmsmaIsebrCBECW
         arlaNW0vENcCjR/Wm0adPPDnPVg+sZ1eOKuEDiz59LUtL/hqnIINrmhCPoJHWzzDisMX
         9MMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046695; x=1797651495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=CId2+qHAqJEpL61Q8whPrkX0ElXmykj3E5vLbZBsjnA7zoAgKTxOvhviuJ6Q76C+LB
         LYYhY2mZ4xMyFFkiYAIvF+Nk7X/4aG9okCQoeVJ63rkq83hUbsQMZN9mbojRYwrENjdh
         r1p48DMLr8zcHhoGVK5MS45fcGfuoefqEV+M+bHRoo3/6hkIM5R81s/BaatVq7BfJ868
         ICG6JrdoGj7B7KAxby4PNA/4/SRcXIJtci5cq08Di/Iscl49HKR5tpJNdxAh74SzGjJ9
         3AC67VTe9tLTOE/uutkbtpRsdirQC/8v60YGzXc2luzv73QsmuNRILCqH8RBucyUphsz
         0FiA==
X-Gm-Message-State: APuU4Z+w0KWfJUg/8NZk0LD9GRHVo82ObghF6sgl5+/tAsl1sKGNru/l
	EdwVm+R5xS55Wo6BtW7CxFWUlWZa0NUA3E9UFHTTQADbq6NEa4+N7kSs
X-Gm-Gg: AZFdTZdyIDf42CUNvWfCdALM3zzqSGB/viIi4PgCz0361+bRQqD3mpHzmLVICjQtxCY
	zAwGb/G5Wh2vh4t5SwZk254JZV4IUfk5NBX2XlGpAv07gLPwvdIgiyDeSRp81jl0xk33qaynbzo
	Vap1mQj08WAvhFZIVZmiSz5qzEkvs7HGDDR1tEWnZd1R3F135zuolOGLS1MWheYX9NdPZg9RlGv
	d6+jM+JBCMjoQ4DGf2zTiHBxNOI6N5jsXHSlnLXNlwLH3enAtcslXsyRxxJUBlacnVy0mKzmUtv
	4C7epF8CggmRr0T8E35Em5kxe1RLfeZciLVFhCURQdKIQBgKMauWuC08Mxpoudbj7yX4vnqVe8S
	8PH0h98h/O91KlTa6/9I5TEAJ91ulJs/fDr1vCk0ZGRIIXtTABTLxexYyLUrZunQfdcakutlw19
	fungW4npzHxFwukCtXzBca37oeiqSytssYOd2ykSQ2fG9Teadc1raWUMkdQKjElAUOs4BgeHvhg
	eStUEXSWz56nvxK7lw4iemCK7/cSQa2tnbmvBeUkoNkXB/ZS3HSBEcKyyPOaL01fs69OPUa7PeF
	ccmfYji38LMgLbwrTKngFMlYwHnWuwMpmmsPbvuzrqHnTC0Jsv1AsSq3pz+iCmuug/YeVyVg6uW
	I+HkFj436vZfmmTKLQixxXzHikA==
X-Received: by 2002:a05:600c:a110:b0:4bc:1aec:986d with SMTP id 5b1f17b1804b1-4bc27a0d90amr83605535e9.7.1797046694826;
        Fri, 11 Dec 2026 19:38:14 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:14 -0800 (PST)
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
Subject: [PATCH v7 4/6] dt-bindings: input: touchscreen: add LG SW42902
Date: Sat, 12 Dec 2026 04:38:05 +0100
Message-Id: <20261212033807.32422-5-rofikcoga@gmail.com>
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

