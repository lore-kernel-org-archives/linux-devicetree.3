Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317019;
	b=Crh6AH2wSZX2C4LYMPP9SXJ9fLmMcREtEV9zCBUe6edKBj4jHay8hsTqUczBsoyjOawX
	 jlq6efGgESQ7yXhd00Yb+K3QWqMWPyFP2PRLIa0XIi1qSPrlZF1DSJW6Tw21Z2VTMHxIw
	 Qm2C0K4GYWnLZprJYUXC0uRHPsLDNUlOLr0Wb1z0eYQY+QJIvMRt6EsNkhV5OQJCzeFEZ
	 TnYO/eUeyfw/UFp3SpcF9gbvZCOXT5Gx//TmnGwsMXyUoikqfo5F7d8/u28M8KSKv1eYb
	 msZ8tPokOlFVjTwG9XqwZpsBBMs3TzZxLGeKIHwqhZLhUq4qRcbRhuT3zPw4ZPvOMmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VqtHjJ/5mT8Jjnp7/Ht95u6mbWnT1xISQtMg3fhDueQ=;
	b=SSfgnfiRwZmNQx4CGF5GMW/Dwj2zdrFsu958h/dIwO+6oTZPoE1k6l7T8kTX6w4JDx43
	 VNy6mPBNuG5WqdVKK7ZwZATgP3YI1xKxOHCw+XRYLm2rnVHXrZBF+yrE16y/H3To3pH02
	 li2iy9bjozu3SmOad1sEtYJDu0Bx5EN3UOiubWjPzwbjRBo4NasQwfHrQhUYdX3zztSf3
	 zLtBKAhWfKLaozoW7oqjMOSiRDbktUvR7JKWeMdzS89hU/X0Yc/f2+V7h9AKIxa7rlVz2
	 fR5+W8zcY+FBEmoA65ROnepFDaVCnbe/97U3+ACfunWxoTe5k1L3Fi4ghlGBW/kVJeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sfzZrIja;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BE4606A681
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BE4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sfzZrIja
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so87089555e9.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317018; x=1796921818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VqtHjJ/5mT8Jjnp7/Ht95u6mbWnT1xISQtMg3fhDueQ=;
        b=sfzZrIjaAkYEZy0XqybpoqiBmctnL/3JanG9jxViXC4NWTxn9KX73AcntXynPRmA45
         wKvwofBbaDpNZQ8RPCSo085+5Eea0VTGL4EbZ1mQxtNK5wk1YGhbmTXV3c+QhkUIOCqQ
         0SP3RBZdKV7ZmDBSsja8vmQK+2cxBNVf9qJ8v17Xo7UHgxdqL/Yu4Keutoe8gT0I/lnT
         urx2duW6npMoWiC9FlDqvcQp3d9sk0XU8DDyM9jdxRZuOsqTLiVaCmM3FKgDdg0BfyTk
         MfDjvEEhSWmH/maIuKG1058lhPbsGSBt6rg8br0PQwavhtK3cE1atzoWEiSysZxeZSv5
         vYKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317018; x=1796921818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VqtHjJ/5mT8Jjnp7/Ht95u6mbWnT1xISQtMg3fhDueQ=;
        b=h7fkyrIuV4y0zreWwm/hXzGdDlp+hKFUkQKsVQNnDIc+P6477kLXu6/NKaswr1rH0e
         4ScOEfU5MirO9ivGusPWFGqdzrz/zDUFJ1aE9MyPFNQOUORQgP7xNIUVgKIZHZ87WRjo
         9mUQLBJwo5qP6GPqHklJKx1FdFzw8Ez2cAsvkoaDbeYSEkqlJB208cwoBuhqImG2eAoK
         qqSYOiK7Ts0i3YNpnc0p2fBBMu7KCgG9SfJrZlaWqWkjpGySauTKcN+TPklcEarmr4bO
         T2QenWG4KQrUhOnV2syjFDQ97mw67QUER9Z5cph3LKVNkt8s24YDdiN4f7oC9+N5oyG2
         uMFQ==
X-Forwarded-Encrypted: i=1; AL+hErGZuEqc8pWp1D1Ef5HKG+gS9BSMhJNPFZjtRMZWyVGgS107CYy7A6CyotWraO8Q7fVnBIUaJAaHhcTc@vger.kernel.org
X-Gm-Message-State: APuU4Z+OD4uhhqSvNTFiag/r8GKRcPiiIuTOrjTLK1HjSGCsTZ6S7bsM
	WYGGZh9TATL7WDx6MQADv6oJ6EubkYzHM/lWQIYmHmxZB6Dj1WQfcqqiEyOKEx7/ack=
X-Gm-Gg: AZFdTZcMlgVtFbrdK7x41M47Ab85iUv3ukrSdexQW/YOsa/sbDcR5YxpJvpeBl+sJoZ
	MuRHIgrjilbhK7lu4ei3qMVvudF1b+XOBW48YbuwmoymwIESlARQ0ngdZ7mLH5GLPz5lmEyizUs
	jVMRREc4nMxHaj7IfvPon8pI2CItvxle6LErHzabHEsB5y46BM8qZh9IExDf37OAOvaIGnoAong
	y4/vN1vjhqNgcmlfuk5allHhVg753mTvJ0tA3lmT5jv8g0ljfCLagrVch36aFjZHLtvOeH2ahld
	nMRD0/VMEUSWQEWPDpmhTfQeSTVmgarXeNO43sfyADKtapz65iZ4nk/u89lvzaIx5eiR5XkHNZO
	Y9tExVg/lFvuiwBYp3s/pIN0bIgsdi0gCsdHqTkp9AzJVoD+eR3vpsGTFCN+gsFmRH4kxKM3qkH
	x1I6Jh+1EuwOIJC/viN/PMU28weGTsSPIr06narl/2cEb/H0RjS8f/qQ2S0KF488cUjas00hgG9
	vvOumWxAW0P56zFW0U2ILR0t7eCKIkeWEYFfkESvQJR6UYnUNJ/aaILELxQcr4+W0tA+fGBPfAN
	JN8eA3yiwOI0NBU/zuCht7t5AmoqRvJI8/xhOMtohjo/F2N3tdPcrsA6k4OQylPQHAf6ibfebLV
	rCXpCPK5L2og=
X-Received: by 2002:a05:600c:3508:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bb88826921mr901463165e9.5.1796317017543;
        Thu, 03 Dec 2026 08:56:57 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:56:57 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/4] dt-bindings: iio: magnetometer: Add MEMSIC MMC5603 and MMC5633
Date: Thu,  3 Dec 2026 17:56:51 +0100
Message-ID: <20261203165654.54866-2-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261203165654.54866-1-gerard@teslabs.com>
References: <20261203165654.54866-1-gerard@teslabs.com>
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

The MMC5603NJ and MMC5633NJL are listed in trivial-devices.yaml, which
allows no properties besides the register address and interrupts.
Boards need to describe how the sensor is oriented, and the supply it
runs from, which is often switched on wearables.

Give them a binding of their own, covering both the I2C and I3C
connections of the MMC5633NJL.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 .../iio/magnetometer/memsic,mmc5633.yaml      | 61 +++++++++++++++++++
 .../devicetree/bindings/trivial-devices.yaml  |  4 --
 2 files changed, 61 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5633.yaml

diff --git a/Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5633.yaml b/Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5633.yaml
new file mode 100644
index 000000000000..423b8ecbb9e5
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5633.yaml
@@ -0,0 +1,61 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/magnetometer/memsic,mmc5633.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MEMSIC MMC5603 and MMC5633 3-axis magnetic sensors
+
+maintainers:
+  - Gerard Marull-Paretas <gerard@teslabs.com>
+
+description:
+  The MMC5603NJ is connected over I2C, the MMC5633NJL over I2C or I3C.
+
+properties:
+  compatible:
+    enum:
+      - memsic,mmc5603
+      - memsic,mmc5633
+
+  reg:
+    maxItems: 1
+
+  vdd-supply: true
+
+  mount-matrix:
+    description: An optional 3x3 mounting rotation matrix.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        magnetometer@30 {
+            compatible = "memsic,mmc5603";
+            reg = <0x30>;
+            vdd-supply = <&vdd_1v8>;
+            mount-matrix = "-1", "0", "0",
+                           "0", "1", "0",
+                           "0", "0", "-1";
+        };
+    };
+
+  - |
+    i3c {
+        #address-cells = <3>;
+        #size-cells = <0>;
+
+        magnetometer@30,4a20000f000 {
+            compatible = "memsic,mmc5633";
+            reg = <0x30 0x4a2 0xf000>;
+            vdd-supply = <&vdd_1v8>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/trivial-devices.yaml b/Documentation/devicetree/bindings/trivial-devices.yaml
index a8b2b9deade4..523c205c0880 100644
--- a/Documentation/devicetree/bindings/trivial-devices.yaml
+++ b/Documentation/devicetree/bindings/trivial-devices.yaml
@@ -261,10 +261,6 @@ properties:
           - meas,tsys01
             # MEMSIC magnetometer
           - memsic,mmc35240
-            # MEMSIC 3-axis magnetometer
-          - memsic,mmc5603
-            # MEMSIC 3-axis magnetometer (Support I3C HDR)
-          - memsic,mmc5633
             # MEMSIC 3-axis accelerometer
           - memsic,mxc4005
             # MEMSIC 2-axis 8-bit digital accelerometer
-- 
2.45.2

