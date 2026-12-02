Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207680;
	b=FNcFek1UIJzXuQSitXD+/XDE94nL46WN/DmKhncSkEUO0D5o/gKccAPTj1c2lIhKLdMz
	 WsBPcq4BTZMTtiPQ2sgwwtaw/08C/fRzPxOXonPPEgiZJly5P2zUq2A0PyxykYJEFhGwJ
	 LSHLOAZYGG2NfAgExrSJK5xMppAp4uEY5jbhwpFs+c1eWuXanH5nXoUikVl+CnckAPqMp
	 j7QTCyWpgBcXhesr9S0edMJJwb66j2m1g20SbxsWykXzoNW9F+QRvPCAN/jgByvgibpHc
	 tQAWVsYWkNDDZmpg64m1DaUtbpVsAOl44q3Yl8T5jYY32no/Ld45LBsKRhvjNl6KckA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l2+4potxOFcgmCVQyoxEriCF4R+qTKYaXDXzQ1q+ukc=;
	b=SoosTLHdzPcO5MCgeJbtbGpnjR5s3LEHqDZUWOzBZw+jw59wJlQbIz6Prip6viprwQPa
	 JoLeGgKsKhc+dKStFNhIWvuBx1Oap4ny+PNVzHaB0PZMCT7R441G4J46ylGcxJNUX9y2Z
	 vI7GmyeniCCTWTaZhTXNPgthkkIVFJoD4RgqJPtiR6DjtexHDEXcD9JzLtTxhfS3o6oNe
	 LyZa0nBHnnTprx+pelpAW1xrhlB+54Y8UfkxnBm6LMoyBlZJJdfE9xqw1HNgnqSd/yKr5
	 s4lBQXTGPBlq3852OwOPBgsGYhdKw08dUE1vKIpJrH4674uiKaxLbZAmaiK8WdNJaTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Oubg94xV;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361E460A3803
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 361E460A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Oubg94xV
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so67084525e9.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207678; x=1796812478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2+4potxOFcgmCVQyoxEriCF4R+qTKYaXDXzQ1q+ukc=;
        b=Oubg94xVHVHoaQSmkf4V0jOdq1tbbl8JSKIcjtfqqNw5axpAhUtBDg0AZaeU37B9jB
         UiiIeD7BoHKwxFTqnu1koUZTFLHWg42KpJhFY7q+cgETtgrp9ztbxPEgPAaDlc/SF+vO
         zjBa3YVPKs/U0LzNMusgmrSxnYeWLbeBc4YmWK4Lwjb/syaMz3h/a7ZMMk4PgqjT6FSd
         5v2vgIK1Ud63ai12Nuha39WYumal5EPN5HBZH4NpMKjaB9/RiH/4tNC+PN9xe9J05WE+
         3BXAMCVB70suski7Ivn6tsFdM+gJJmeYAnyrM7pZpjIRipcN3VZfkxqD62XoJmaGdIKQ
         5Bdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207678; x=1796812478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l2+4potxOFcgmCVQyoxEriCF4R+qTKYaXDXzQ1q+ukc=;
        b=JaZpyViNUtyRb9i6F31qgNRik4wYoWdfzsrmFc5+H+arzKS3eyx2P+DtJRZFd3V78c
         mpWz7rKAN6Bi3XlUzDwBZyLrR8TCAzknZlEw5pH4uTjrveGdJ70VgakqWOsy8nrXD+J+
         gixxMilhTLogOLpXA+XR70F5b0ON1nCAA0BddDZA6QbRtQa4hIbTXHLvZ1o9Wi0B7ITP
         Y0IVXgT/nO48eweDUNYizPln3kgHsaqbgw6C5Xh505FDJJ+4EN5ex+JKkxN4tZ/m9C3h
         kRCSBBts7k6fV3WnHsnnnm8ph71GXUiOa/Lk0/ZFZiNbz6+77tqurbrX6ne6cEDMvedy
         RTbQ==
X-Forwarded-Encrypted: i=1; AL+hErErvJxVbkUBl7ZiB11VIx5JwNiVTPPPsDQzDb8e0JbZLTfdHwHP8H4F48ocoQ3hpCzsgKFFkr1rAtRa@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ob3afqOtVNEIvEfCR1Zq9rqsJhvCYeYtU8/Fw6u0FsJNk9ab+
	ZNvBbHX/eMnsuvhgA4OSuU+NrxjEzM5KAyTDsmOq+wzAkygf7RQjVYNO7nxvVxzGVjc=
X-Gm-Gg: AZFdTZeDZfkHk7s1twkYgpZsD54GU3Ml/jPHlpHfDzrH3XGFhqvogUJOq3d6R3uh3i5
	5r6IyoU/+w2eig8Hp1JFj/KPSo09KfBfzAV3iG4Aht0uI5OkC+QZv9fc9Dje6bOB1vXKSB5qeAO
	hh+89PpbxOrZPGoQ1DWmfCnIsLil4OVomzgCxp1tX0vybBeLQ8iVxrs4gsj1OM1pxKZFREjCzX+
	QeA/NwvIksrn+Ls9wfRS1GYuLLW84CVDhAojDkdvSGZw2GG0nafV8yMWiOxBBHE5oWOtaOmQG+c
	4Jm1YegIyKrIT7vpm+UTSnMG3+YD74L5Q8HbMS4icoj2bq4U3+WFoqsPkuzn217vnCwEzNsSW/F
	yGRetsZQ6bEXUdPft6dR251JU9h/3ZlP1F7QdoameZ15BLr/qdP+cIMlCgiWARRsfrX9PQqO/rH
	tyApv0F/9RRqoRHUnbQVe3KJCOE09kk/zvqkdcP99kvQ0EiJYZU6iYiYY5o4I9+1s8/O+DwQdtU
	VlojzGzup1qEErSoxa/uF+IOvhZCfUVjBTAWELvwaI7b5V3rlKSDVSp9xI4oy3PNKYU1OZYkH7Q
	0PPdh8f3uwAtLtBXSbgS4PJ8e3EoIn8wAUt7I5+v8OxtoU61CnrcnEThcR20pzHZRot4jDERYxO
	DaSyXi4o3Tuh7jwel5v1b30NlAj6GkrfCqKuFHfQdhvfmXcsdlG5uEOv7dOezy9CFGnfdPMdBS4
	aYaorwbrEBdmzWckuyYq6t7EVYZY0iuD9gueNVy9r0nXJ01Tm9VTdlEg2tlsiO4wVGttBhEoQQj
	eXwpDuZF1/116E=
X-Received: by 2002:a05:600c:1548:b0:4a3:5aea:21e5 with SMTP id 5b1f17b1804b1-4bb887fe7e0mr810115855e9.9.1796207677570;
        Wed, 02 Dec 2026 02:34:37 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm77011795f8f.3.2026.12.02.02.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:37 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 07/12] dt-bindings: net: wireless: add XRadio XR819
Date: Wed,  2 Dec 2026 11:34:26 +0100
Message-ID: <20261202103431.3727508-8-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

The XR819 exposes one SDIO function. Boards may provide a MAC address,
clocks, supplies, and wire a GPIO interrupt instead of using the SDIO
interrupt.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 .../bindings/net/wireless/xradio,xr819.yaml   | 92 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 93 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
new file mode 100644
index 000000000000..afb640ebad6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
@@ -0,0 +1,92 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/xradio,xr819.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: XRadio XR819 SDIO wireless controller
+
+maintainers:
+  - Arthur Heymans <arthur@aheymans.xyz>
+
+description: |
+  The XR819 is a 2.4 GHz IEEE 802.11b/g/n controller connected to the host
+  through SDIO. Its out-of-band interrupt may be connected to a host GPIO.
+
+  Power supplies, the active-low reset line, and any host-provided 32.768 kHz
+  low-power clock may be managed by the parent MMC controller using
+  vmmc-supply/vqmmc-supply and mmc-pwrseq-simple when required before SDIO
+  enumeration.
+
+allOf:
+  - $ref: wireless-controller.yaml#
+
+properties:
+  compatible:
+    const: xradio,xr819
+
+  reg:
+    const: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    items:
+      - description: 13-52 MHz reference clock (XTAL2)
+      - description: 32.768 kHz low-power sleep clock (LPCLK)
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: xtal
+      - const: lpclk
+
+  ana-v18-supply:
+    description: 1.8 V analog supply (ANA_V18)
+
+  dig-v18-supply:
+    description: 1.8 V digital LDO supply (DIG_V18)
+
+  pll-v18-supply:
+    description: 1.8 V RF PLL supply (PLL_V18)
+
+  rx-v18-supply:
+    description: 1.8 V receiver supply (RX_V18)
+
+  tx-v18-supply:
+    description: 1.8 V transmitter supply (TX_V18)
+
+  tx-v33-supply:
+    description: 3.3 V power amplifier supply (TX_V33)
+
+  vdd-io-supply:
+    description: Digital and SDIO I/O supply (VDD_IO)
+
+required:
+  - compatible
+  - reg
+
+dependencies:
+  clocks: [ clock-names ]
+  clock-names: [ clocks ]
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    mmc {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        wifi@1 {
+            compatible = "xradio,xr819";
+            reg = <1>;
+            interrupt-parent = <&pio>;
+            interrupts = <10 IRQ_TYPE_EDGE_RISING>;
+            local-mac-address = [02 00 00 00 00 01];
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 0cf311e6c4be..6e7b5f6beba4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7211,6 +7211,7 @@ F:	Documentation/process/cve.rst
 CW1200 WLAN driver
 S:	Orphan
 L:	linux-wireless@vger.kernel.org
+F:	Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
 F:	drivers/net/wireless/st/
 F:	include/linux/platform_data/net-cw1200.h
 
-- 
2.56.1

