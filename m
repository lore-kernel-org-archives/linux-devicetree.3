Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953846;
	b=NeFJAmY2bDPUN95/Lig0f1/au4Xy3Npm8NMON94mvnhAsgr5FZGyc8FfVu7jnhUh6SyJ
	 X/rcXDIDcFTmwX+3N2YuaSDxK5cy8zkh+e0d3IRIQ3F0d7olsmy3yaqR93CzJ+qfSvbJN
	 +j9usBNetQSU7Q5ALlmsnwUHoH/zmKkVn+bMrTjlscdRTuhoB2mTVKl1GjK1fBoCp0zo0
	 84CZ4FmKT9z7fzAxCq5rHCME1XxKSQfWbpNR6t5QtMIIEZzuYlCJGDNcbkfUEt5eRmWmP
	 YrSsmcnUd1z2CiwuLpUmbQf2K53TDjZL1dZYqrW4JmALCE/2b+lmmq8pKilsgTfMPAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OOKUi5XAofHVC/PWDRdqmFy9FXKi/ajxtVDWjQlOkTI=;
	b=OmwUi9CM1SBrDBDP2E6flStN7IfRoNa2eCRtGZCu4PsoWfVQXNxrqxuNJXdhLwkb/JJ6
	 6kk1DDSibAZ92F1xTXed5dlO0r+2/3tOGnHfkmdM5heroZsXsI0qEWmI98DZPplW8qBH4
	 Q0UuGIG1AjTdL+uU8+Q2hyuo3XSyhZSSQ3gvMDySy8+Wv1s+H/BVt12O5XBujYHU1eQzx
	 2lfmUE7HTccyKgPiJcqL5Iw72mE03rWM0jL1BbhpMgDlGUTJbT1WpZ0mUuB8N0/GAbiTA
	 Iv/NLOMKNpm2ZuOYEfYs1Cg6HToPbfxqGp25bccW6PqU9ULeE99ctHhlfrFY8OqaM5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxyWOOXb;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B72606A682
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B72606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxyWOOXb
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so5896475e9.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953844; x=1798558644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOKUi5XAofHVC/PWDRdqmFy9FXKi/ajxtVDWjQlOkTI=;
        b=FxyWOOXb2cFzqZnTeuDAm+Rxq+pSitWWvmt/fk2IWWFmcdQ0J5aBLvgm7avw+FTSPN
         QxYOpHSSWvWHCSsgOvxdVeChPQm+xoMmXexasl4+CVt29uIlAeXEgJ3TLCieIh7HYu9P
         rbyKGT+DhzD4P0zPED/6w4wGBQk7vR9fDCCOACqWWuk1+SRKeoCpvCCiBZFq6p1Gi2ou
         xvCQX8fipfrR5+SQvxCe/Ie0GzD/mucTk9plnb9LYyVK5DPZ20qRZo5no4t22VgbgpDw
         qbR9mCl3ac6iK00gGYCKyeOGXHehdGhstykc87Q6BUtt7o9mWISs5c65DMbGvxEA90aL
         P1MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953844; x=1798558644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOKUi5XAofHVC/PWDRdqmFy9FXKi/ajxtVDWjQlOkTI=;
        b=LpOSo2Bv3chmZD3n1AQV10DpTlhfNFgrvc6u5dcapVeIXWfJIkGqX71CO0CyPo6r+A
         B2oN60D1ZCWd6JXEgNO9O/zQXwGHJpgBmi2CDKGmrt3F+b6rMUmMKv9rMoNB/tGJPOc2
         833U3F3iCfJUHJWCzqKfy6Rw8csGRdFkb0tMdW70cymm7wiOO+hQPn0YDwEPOqy5RfhX
         lY1V+24+3rygBpRYYaaPQq49c9FS04nldpE0KzHrijNwqt6+O9bbPUEKnJMHXw1jLj4J
         HGqb+Uf+VFdbTKZlSsJSji5AYkiGjchHOTaNOkiTUZx1fi48nT9uw9yWDWO6KmY5eMNh
         zOBA==
X-Forwarded-Encrypted: i=1; AL+hErHFGNPdfYnR74qhJ4W2wuwqKgDmHd6dNp4Oht+jaQ0KQvfVuU9Ve2JWjBQS3WaS4pOcqLYl/29Hmivx@vger.kernel.org
X-Gm-Message-State: AB4q+uEPz/LJ6pvHtzYhrxj/q3unfxDCIbOZkoJtlC6w+E4wKHHTqTDb
	MAMSFGSrrlrVeIwXNfq9F9EV57kY7+wce0UFkZXvPmB7kjNNgrsGIReH
X-Gm-Gg: AZFdTZc1ERfC5HwjJXmE9bbLYxU5QMMGzvNA2eqUltsqEZLiEru/2j3CorsbGcZCR4w
	VHXPphKte7T6jEBwDrLFQUdYnGhX8Dm5aFbbSofLKTqF+L6XC5Rfl4gE8Hbe4LnzuBSywJAIM8R
	Mj29ZWtX/i8w/KS35Wb6h0c8hdblcgRHtI5IoNl1Hl5FdBcw5LqyQMtho4h7DJrhOtIGPY8cHwA
	wJEK3NfTZ0401L5iDPBQgX58QBFj196Ucj2vMIJtl3729UBC1ob7+YU6+r29m9tDnh/v2xepk3z
	znCH8+7Z9LSxf6RQ+yylV9PcOqj2CGWZGhZ3nuO/idwNkNkWWu97JnGayy2qo+rBPivk+G9pr+5
	Z0ULTodpaSRPHzWA8WVFRDPuVJ8Ft71xGUyLKeQajJzrQ8b4Cs1Qe0ogrOKCRUogdmu0G7iFM31
	d7fGkjHfslySlWWO+z/Lwp0J0kMsdSsORsVqNaf3somQRIyKuryfMpsJx+i6DO0Vc3gpA57G1L3
	+VSSaKp6ZmENhuxPnuXPGgxMxpFrE+zvDRGU2JPrKT1rLN/UZI8B4Mh2zC+0XGr/wsFD9dA9BP0
	LYfUx1ojVBJDMGIZtJFlhdAuOhNlJX3oOeNDJnfPIdeaw8bt/0C6GXjhZ+bVsPk80wtDmQN/7YS
	HT4QTDYNgEGER5KQNiMugGe7rGanbMqX0BoCmUjp1yNQz4HHIqYPDFKKX9o70FCSN
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id 5b1f17b1804b1-4bdcf8e3bddmr43049115e9.29.1797953844507;
        Tue, 22 Dec 2026 07:37:24 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (ip157-104-231-195.pool-bba.aruba.it. [195.231.104.157])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm251430705e9.9.2026.12.22.07.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:23 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net-next v3 1/2] dt-bindings: net: airoha: npu: add clock and OPP property
Date: Tue, 22 Dec 2026 16:37:08 +0100
Message-ID: <20261222153711.369425-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222153711.369425-1-ansuelsmth@gmail.com>
References: <20261222153711.369425-1-ansuelsmth@gmail.com>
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

Permit to attach the NPU clock and OPP table to the NPU node to permit
scaling it with the 3 state of idle, nominal and turbo mode.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 .../bindings/net/airoha,en7581-npu.yaml       | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b424..105ef76efacd 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -23,6 +23,9 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    maxItems: 1
+
   interrupts:
     items:
       - description: mbox host irq line
@@ -64,18 +67,43 @@ properties:
       - description: Firmware name of RiscV core
       - description: Firmware name of Data section
 
+  operating-points-v2:
+    maxItems: 1
+
 required:
   - compatible
   - reg
   - interrupts
   - memory-region
 
+dependentRequired:
+  clocks: [operating-points-v2]
+  operating-points-v2: [clocks]
+
 additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/clock/en7523-clk.h>
     #include <dt-bindings/interrupt-controller/arm-gic.h>
     #include <dt-bindings/interrupt-controller/irq.h>
+
+    npu_opp_table: opp-table-npu {
+      compatible = "operating-points-v2";
+
+      opp-400000000 {
+        opp-hz = /bits/ 64 <400000000>;
+      };
+
+      opp-600000000 {
+        opp-hz = /bits/ 64 <600000000>;
+      };
+
+      opp-720000000 {
+        opp-hz = /bits/ 64 <720000000>;
+      };
+    };
+
     soc {
       #address-cells = <2>;
       #size-cells = <2>;
@@ -83,6 +111,7 @@ examples:
       npu@1e900000 {
         compatible = "airoha,en7581-npu";
         reg = <0 0x1e900000 0 0x313000>;
+        clocks = <&scuclk EN7523_CLK_NPU>;
         interrupts = <GIC_SPI 125 IRQ_TYPE_LEVEL_HIGH>,
                      <GIC_SPI 103 IRQ_TYPE_LEVEL_HIGH>,
                      <GIC_SPI 109 IRQ_TYPE_LEVEL_HIGH>,
@@ -103,5 +132,6 @@ examples:
         memory-region-names = "firmware", "pkt", "tx-pkt", "tx-bufid", "ba";
         firmware-name = "airoha/en7581_npu_rv32.bin",
                         "airoha/en7581_npu_data.bin";
+        operating-points-v2 = <&npu_opp_table>;
       };
     };
-- 
2.55.0

