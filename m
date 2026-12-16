Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457971;
	b=4hTph/QX1C58507g/uVgYVdYf00uMtRoau/OFGUaTr2qgf75I3/VU6Gj8m72tYx8rinn
	 EIWZfSy49pwzhpOEZpTkpKH9x8Ui8FE5ODTgGRXmiPRYiJoAzA9XF3ZiccUQJfDKPzrfi
	 AYOUjfcPsj656dJ39pBM+oV7J2QxPQ0C2WBk6NjUYqGyvnpmYRBuMrZCxoVG9UxIVRMS4
	 Q5BKk6db0NqfacDIM8sbWkvIRSuiFtKpZSfwXRk70AGkBef4Fc2mseUOUxaemzm4cNSjj
	 jRcyxQtPqxkUo8SdueCXaxSBAn4Trr3+psSjNZFRPGdICdoWRFPtVgLcbAcekx9b0gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
	b=GIi9GM7SzHBTQEPfyxx3dTjO6eyRxFMG36+ninIwTSoqDV6HPr3qUK6aPjmE9kYi1PPF
	 vs01lnjHXd0Cu9955jBnSBnsKejPiEk2s/z9AVl8mkMt+ko6quyc7vsG6GRofVAVfS6vM
	 hbA8CgADrEQXB60viT6yR3hZXKtIyjzrb7eLajPrUFXDCbnDjVSX+PQVEd2MIWBil+K3l
	 aREL+hReDCNa3Ngamb3CF6/WTuaSJxFsRvk9FV5BMkr4lSjnjtLgnVMnTvGEtuYFyn2KX
	 KMSy+8xclYwPS+Y9iRtuQNAg3XprztmEbmuDDyGrUIK9xbpbL8IaABzFIpVcf8FyuPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwBSoKCr;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913C6606A699
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 21:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913C6606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwBSoKCr
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f06ff94acfso623395ad.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457969; x=1798062769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
        b=pwBSoKCrQlMpx5GSaTn2r4YF0aTTuJU4IRseYxRk+6izGarme2Fx4IVCJxWv1A4PGR
         Tq5/SCmbzgf+nuG9KQsSEsueSXDQdpW+il50uBKAVovVx/68goj7QN/3zeDdf2fE4gTz
         G8BnNoU5oLV+f/VAX4LQ2PBjkvReEJ8snzGWg+jsuP84vyt5XUwYnjmMBJZLVvJ6ogHv
         Tooyj/iRfr5CH7a8w4V6MQNfyx+I/36iq7KrqUhDJXUX0kBinRrRunmSO/Qtp6rbrAu7
         VwCjD2vYpigCJ4/ipy/laFz2zMaKHnjmrTKpeDMUFPNKsvhUQ+2M2GknEBTNlwadx8aW
         jyNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457969; x=1798062769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
        b=sxeR8aFGAbM0RGlymMNc7r57dBm+rAYEfIHzyjYdn991t8k6/ufzhM8w3/T6bFZOo7
         tD5eBjQy3iU4J6ahTFaPqU9UAJIEHIepsEe6mtyBjtF/nQhsLRXPCVDrt6EByf1cwbXj
         HrSLZMT/VppLPeRuhTohMGCRjglsaw94Ri7tNvbLOg84e0gnGBah4fvRxsMDrgFnBBQL
         1sKz1S17fYUIaIo6CIW57ws/Kz6ISkMqA4iNXKT+jWaYEid4pXya81++7a2ZtjD/N13F
         wFZBfdrVsbqHAH0rI33K98Y/SRCSiztSql8hSxFr7CFSjPP5p8A+/F3jaXCPYvvwyT4m
         Hufg==
X-Forwarded-Encrypted: i=1; AL+hErHIx6fAdnOfxee1aPeFvF0DQnYbVA96HJqbGERNo9t7lFl8vOkVaoy5HIaCExT8FuVEgJ/oi99UZlST@vger.kernel.org
X-Gm-Message-State: AB4q+uEO4fKud4i6yaTTm2fkNJFZ5v1j1SsDo5pfSMcp3RJfMrLDBfBr
	k9/mAlTh7hbFljYI+uPIGi0+9flirOfZm8WyaLCVFZXPbLxJU/6MHv1BBCbwIUr8
X-Gm-Gg: AZFdTZczq/lFKpxq4hLluTxK2RBhXGXkgMJ2R83u2K2ai2PQEOf1nkfVncCVhSBneRI
	OxyB0aBdhmrmtekSp79UTVFSdg4mZUHeYvIc5dzryuc1DkE7KVYkLBVGSzk6O1/lhIzB/kcZraC
	QvrPqBnhlnVi/mEUpl7sUhsSVaKV8t8m68NhePAoVlL02yhuCANmeIiwOvabcAZfk2wE1CAmJzv
	6RrreDd/6cKLitSrbc/7ETpXJinyUDZZCb1l/YhZvR2i5rYcDGUgINgPNErIWBiMeKfLXksSYkL
	dlDQUApujXxPnxXPUvG0mYB1If7BVMPVzM6s0saJebBLiPh3TYbKG7sXtkArZ9+LlQg/RaWH6gi
	i3GV34pPhq4Xvh6hx1+jU297SUSLkSxe2R08IpB6Gb0oIt9UDYSZ6bDYdyWTOpA+HwFUHwgQItX
	QCOPfso31IubJZmdmLHsuBq42zbgw0gfVuYMADrBG6uySJugFSmVUwrNBckYLx0B17Ew1MztnAt
	b4HOOwseP0+cVfWmQy5FgCGBb7OSTkjfGPmh0LoobLwkNbEAdUjzf94zN5euqHr1H3nScAOMNDg
	5zmc4u1UOBiZEkZ3FTcIahoe4hHJC0sC4hYtI6u/+vxp6hjCEoLAQguZtL7CMMf7XEZrP+IjdDf
	WYB40h/rCSZ3zPW989v5H2FT6vdbmFQajTQBvpSQXQLlFNVjvDVftGvhiHsrKTa3SluMEHArIUG
	2PIR+1MZII
X-Received: by 2002:a17:903:41c8:b0:2ea:19bc:2fe2 with SMTP id d9443c01a7336-2f545d6b3f4mr583505ad.10.1797457968940;
        Wed, 16 Dec 2026 13:52:48 -0800 (PST)
Received: from rahuls-x2elite ([14.139.157.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc028sm56060085ad.74.2026.12.16.13.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:52:48 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: embedded-controller: Add HP OmniBook 5 16 EC
Date: Thu, 17 Dec 2026 03:22:32 +0530
Message-ID: <20261216215233.1962-2-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261216215233.1962-1-theflyingrahul@gmail.com>
References: <20261216215233.1962-1-theflyingrahul@gmail.com>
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

The HP OmniBook 5 16 (Snapdragon X2) has an embedded controller on I2C
at address 0x76. It runs the fan and the keyboard backlight, reports the
fan speed and its thermistor temperatures, and signals hotkeys and
backlight changes on an interrupt line.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 .../hp,omnibook-5-16-bf1xxx-ec.yaml           | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml

diff --git a/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
new file mode 100644
index 0000000000..c87a378126
--- /dev/null
+++ b/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HP OmniBook 5 16 Embedded Controller
+
+maintainers:
+  - Rahul Pon <theflyingrahul@gmail.com>
+
+description:
+  The embedded controller of the HP OmniBook 5 16 (Snapdragon X2), on an
+  I2C bus. It runs the fan and the keyboard backlight and reports the fan
+  speed and its thermistor temperatures. Its four thermistors can serve
+  as thermal sensors, indexed 0 to 3.
+
+properties:
+  compatible:
+    const: hp,omnibook-5-16-bf1xxx-ec
+
+  reg:
+    const: 0x76
+
+  interrupts:
+    description: The EC's event line, signalling hotkeys and backlight changes.
+    maxItems: 1
+
+  "#thermal-sensor-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        embedded-controller@76 {
+            compatible = "hp,omnibook-5-16-bf1xxx-ec";
+            reg = <0x76>;
+            interrupts-extended = <&tlmm 66 IRQ_TYPE_EDGE_FALLING>;
+            #thermal-sensor-cells = <1>;
+        };
+    };
+...
-- 
2.53.0

