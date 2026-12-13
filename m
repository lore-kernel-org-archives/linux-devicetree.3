Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161114;
	b=tTGfYPBOD54+/e0D8VQDFZtCbORKCM2nuP73ZTzEAahN7JghFxvsGUoMF08PqMzGH6ss
	 Q3YbXAcwtjxZylgcpfJ2yN6IMxm412DK8MKpmCrt3K0WAvthzFvL7vosnX6IK9tJIFP2I
	 11t6pt4IALCU9KEG8a/tzcwU05rHr/7256sDTi4tXBxP5U2GTYrEPwvH3ODym1DtFM+Hs
	 9VnIq3SZxQ8Sz66SShpy3TN9uurvEtlYJMAAnnqU8oyeMEmTLZE2rPziLAwkNvHcdmMan
	 m9DU6Q5atdyC8BG9OoDDcFEpdkIEb6uvU8Q/Q8XGut1PmtCTYafyQqcBN+A8fAfjM4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161114;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
	b=COdEmxvone6sNzkUzYSA7Lh/BVE78d/CSKxpfwqUfVbpFyn1MQeMHhXTGtmZ5TtRyHFP
	 XCval4S3OHL99Vj1jh4SXbhSD8Eu50EUzzvoF0t636h39uB1yk6FDU9cLLOs5H5TFETlx
	 h6dJIqH5yRZam9RfVhlUy5930X+zPXrbKmgwmL6v5mtzJaGvnaIK0AtRpPmXFEW2pasr+
	 LS+ol9TwY5DJwYYvR/YS/ja42k9sjbWAf0GvXFMxzWoH/WYFWeFAMrxaZlcHjIgM8S2Eg
	 Y28FAsE6Fa6pXLj2JlEIiGnFuj7JU1QOiq+3aK0EVlywNzq5hrHbSRqwa/Mgjz+mUEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6062606A338
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6062606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1826815f8f.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:25:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161112; x=1797765912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
        b=qTdIC5sIRx4Fyjt9EA8rf2r1i9NUEqOMS+acdo0l0XTMnmkjupoukj4ij5nZfH7fGX
         ak9/Dj1aJpdNmLkR8/Gek/8Fn+QG2W95ANGb+ZHrfQTi8FQFGiRIX+82BgApqjKx1VyI
         neuPu8H2DZAxjmVmGZZDJEtovNKyE1GiKVuC3AUKaIJZzaTiUtQVBIwrFgIIZlt0O/8z
         CCm6hX2bu0GIziZMszicbOZiaWxL+B4Hrm8iVCoPi6ILTr8Kdw7UglJFVFuyzqox7GLR
         ugenXqQsXdYHwm4gvV0pw8BIt+8cvA0+kfQIb79J/3h5fGz0F/a35vb+YBgbByCChmUE
         bk/g==
X-Forwarded-Encrypted: i=1; AL+hErHYmb5cmIH/TRcRAAWse21DfT7RKxe16E7oGqZRybILbIBlxmMe7yEbH5FGg2qXnp9HNOwIzLjqZLYq@vger.kernel.org
X-Gm-Message-State: AB4q+uFZiZn/M3AS/ABFzudRhex4wPgcGp6MfQwWa0vam18zjriD2tIh
	/8Z4j1pICazj9dLXcWJUojT7FmcPaItwzSikcp7Asdz1Smt9kV13etFV
X-Gm-Gg: AZFdTZfl119NuQ8Odp9ThgIPWpiCRr31gMfo8WGmIPl7AY2PSJ+o78tEDXSzkV0ejTM
	0eVtggAd1sO9q1kV9GvIZtgLyi/mD5XBD8Wlrb7srW6h4OkNMopxH8CdQl1D7nJlz5cVanIXmry
	UNJSxUHfE2vpP4e/RfnJ+uZun8o1KCZvRKDF2xFVnKt0hszhznhUqtUtyZ4Jd8eMWQpdZJsHerq
	FG+BGI8TLhyg4w/P0J9jmVuuQCT9Z4DlKCa7fvPgbaQla6GuZpvjMzRvT92f6+Wz+TZr/wHSGJr
	pX6E4nYdis6LGaLPlTDJQm922qgBBYWWckVKVco4AuXd/KhRYZsrs3O1BCrOCGoduep2+D0bXJy
	RRMdJdlUbaqTNd0nfXStftAS0g6MxRXXvCp+oodlIi+Yv1I1wvrWyJRTmuoDJ6V4qhIoCSipRiB
	+TCugxj/wQvTxeMoz9Jbi5in1Rhr6o+C8OAz3ckaNpqNi2HTPU5SWWDRhfpKVEWtizRZAOvV4SO
	65UlZ3722vZnpMthYI9O5q14MPMGRXg+GCqE/I2s+cWjeIJkBj30+02e5byJxus4R7D6cd3FYxf
	IwnUiyIxyZTYckS1EPHz5cr2Aayt+BNyZfGRZ8IvLdYQCPH7KAes+19mUP+zjflPnTmIYGtXvx5
	Xbtbykpv1pmE5YdbL46p1r/3C
X-Received: by 2002:a05:6000:2006:b0:48e:6419:ddf2 with SMTP id ffacd0b85a97d-4e5582402bcmr5342098f8f.17.1797161112129;
        Sun, 13 Dec 2026 03:25:12 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:11 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 01/10] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:00 +0000
Message-ID: <20261213112510.961141-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
so it needs its own compatible.

On the T7 each port also has a small block of control registers that
take the port out of reset and select host mode. They are per port and
sit outside the PHY register range, so the T7 PHY takes them as a second
register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   | 53 ++++++++++++++-----
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
index 54058d2e6053..d80821ab8eab 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
@@ -16,9 +16,13 @@ properties:
       - amlogic,g12a-usb2-phy
       - amlogic,a1-usb2-phy
       - amlogic,s4-usb2-phy
+      - amlogic,t7-usb2-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: port control registers
 
   clocks:
     maxItems: 1
@@ -54,18 +58,31 @@ required:
   - reset-names
   - "#phy-cells"
 
-if:
-  properties:
-    compatible:
-      enum:
-        - amlogic,meson-a1-usb-ctrl
-
-then:
-  properties:
-    power-domains:
-      maxItems: 1
-  required:
-    - power-domains
+allOf:
+  - if:
+      properties:
+        compatible:
+          enum:
+            - amlogic,meson-a1-usb-ctrl
+    then:
+      properties:
+        power-domains:
+          maxItems: 1
+      required:
+        - power-domains
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb2-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
 
 additionalProperties: false
 
@@ -80,3 +97,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <0>;
     };
+  - |
+    phy@3c000 {
+          compatible = "amlogic,t7-usb2-phy";
+          reg = <0x3c000 0x2000>, <0x3a000 0x20>;
+          clocks = <&xtal>;
+          clock-names = "xtal";
+          resets = <&phy_reset>;
+          reset-names = "phy";
+          #phy-cells = <0>;
+    };
-- 
2.56.1

