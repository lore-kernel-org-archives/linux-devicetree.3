Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161119;
	b=HAzm+Rm//40XZch6qKR8hQLGiFYzw9mGcZSLKBoT29G1yNU2uVdrRurdKiwco8FTHmsu
	 pZyjSV9xenC1VxLop9ggWVoPz9tM/H+IqdLpwtKPfGETcqo+6RDmHMxxChJ3sgxF+w9jj
	 tNb3O+x68LSmIyBCHLmoOH1M7WhAhPln6Itph2OFYOJSGYJMWgQiKmfVKFRffxlTsQJfT
	 SvJ4b3I+Tq7p7UoCmiyf33lUa7gk5GqduLFyzoexU5NQ31bR+s8QK4ND30vehHlnrT6Gw
	 9J44jyiJXOYSz/i/HZjIZDXznRpN8A7CVWhzKh/mt5zk8Iua83Ziln/Bd53JGQwAjTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161119;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
	b=py2nCpMrBH8ycaaL75adcl+8hq//f/6JPvuMO6QL8ynCi9oevWzZx9GbrlDvNLtJOpue
	 dk72aVwJ1CmCOr2zDgkhBXalFcbIQ74zfrh7UuCmuJZeCTM7N8DMU5DS/ClF7FTIFclE6
	 r9mW0Ly6drcQj/wFBIadkedXyIHjxKmLDVGRzPcnI4pm7vhRWMxApJBHyGOvoqbeVIMFW
	 8Em6TR52AmrVzZNC8k0esE/d2JV3NhlFfLoSB54H5NaPq2sGcOula3nL0h28Qny88RMf/
	 OwjWdOOdL4+kV2Wi5aYpxh3FsFKZV+j9ZiJtOMGwAWQoxg0eFgPX004/89tyqyzFqJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D169F606A6A9
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D169F606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1662570f8f.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:25:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161117; x=1797765917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
        b=N6do7cACku24FpnIFrc8cThJH24hF3EJ9sb+4pACygzHbEwnuceEYA1thgw2NHlJrc
         Mr9kFhIUoX9nO0WJdarFhPebpjCnsbwcdC06v4dlsC0lbDa0c596H4zszkU9UTQkCCkq
         i6MCl5WLgAwWaHZjrMguthLKEGeGI4wwBCpcDUpkEouWYZ0Z52TmiWqKV0hhInc05Zpy
         dsGQHbHdEu7ssWjU4HdNsIiKxa5KGsBw+gZU3TrqYB3BkBfz9ZqI7uQDEBNzsiKamu/y
         tLolkWvodoKSU32bp8HeCkgiO3HlTtqvQTP0g2djZc0FaIOkFL2QOukGHTK/xnhlCcU/
         MTlA==
X-Forwarded-Encrypted: i=1; AL+hErGDOOzXut5elHLpwUrZWKDLalXCsdiBctXTz8Bmy0HL65h65s9RGsF79EJbWya2/AJAVZRYpNmSb+Xj@vger.kernel.org
X-Gm-Message-State: AB4q+uGxKi95q/0dTkjga/aomi75DzJ69PKqHwjlFj8IUbvi2BSdLroj
	vU5nKe1jXq3HuCJhubRa/RydKajiU/2o4aDbvlElzoUfue5LZli57wMi
X-Gm-Gg: AZFdTZfiQoH4PemHbFTTZA0fP3zK8phUmN7UERvDor3oq1Hj6B0dzsYYn+CdtMvdtfP
	YHNG9zPj2574omeARxBwZ+EP2AbkoqD9AlQl6KWZ7H/oHWyzgnVXLhMg5C8FqS5FULD/lf7nTqP
	H2eBQ23R+P9/bmMoV8hqTR2+aeNgqnQpsoihaA2YKu4QzQWJjiGFHMPhrJDk5MHfVWsnTLt/y7D
	jXhaB915ymJJmqRAKRoguYu4Tn9C7xW7QCZQBGnyJ0NW9s4hXtOQAfq6yqBYLWvm5HW8QiicDc/
	GlmwUIJdYEfWkcgrKz6MEB7Uj94zGzmjwE5TR1x5rpjAI6/T3oBSzsTqHc0viEA2zdTQzNgHdWL
	6vDqO0ostHkicdsLv1SpAwmuKOJetipUl9BHb8e7uG6SMZD8lgIz2ZyGT9HG/5Xg+Yar9x9kH3+
	vC/jPWDcCwDd0cVVQ1236ZpUP2mvCRujwuUK75fCxKrhF2n4i1pK17g7S0H3J4z0EiuSoA0MnS+
	50NC3aSqfCAdCFMH1V0geC0nZ4o6RJB2Zw663hzeE9Ok2ySOUJNG7T0p9BJS4yMjWpJgFBM5sMJ
	rrDoE4lk+VUyyNvupMsmkWi9fsiJgD+OrFwLx7TkE7YfvORVZdhKeRQ9KrgO0A48Fbb535hDcBI
	0InX6adF+VjamxdUZHjDV5FW1
X-Received: by 2002:a5d:5e90:0:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4e4e6d753a7mr6179558f8f.45.1797161117117;
        Sun, 13 Dec 2026 03:25:17 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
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
Subject: [PATCH v3 07/10] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:06 +0000
Message-ID: <20261213112510.961141-8-tanure@linux.com>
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

The Amlogic T7 has the G12A USB3 + PCIe combo PHY, but it is not
described, so its USB ports cannot run at SuperSpeed.

The T7 PHY needs different settings, so it needs its own compatible. It
also has a second reset, for its register interface. Its USB 3 lane is
tuned through USB control registers outside the PHY range, so it takes
them as a second register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       | 46 ++++++++++++++++++-
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
index 1a5a12adb72b..63ac68fe0efe 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
@@ -14,9 +14,13 @@ properties:
   compatible:
     enum:
       - amlogic,g12a-usb3-pcie-phy
+      - amlogic,t7-usb3-pcie-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: USB control registers
 
   clocks:
     maxItems: 1
@@ -26,11 +30,16 @@ properties:
       - const: ref_clk
 
   resets:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY reset
+      - description: PHY register interface reset
 
   reset-names:
+    minItems: 1
     items:
       - const: phy
+      - const: apb
 
   "#phy-cells":
     const: 1
@@ -49,6 +58,29 @@ required:
   - reset-names
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb3-pcie-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+
 additionalProperties: false
 
 examples:
@@ -62,3 +94,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <1>;
     };
+  - |
+    phy@62000 {
+          compatible = "amlogic,t7-usb3-pcie-phy";
+          reg = <0x62000 0x2000>, <0x3a080 0x20>;
+          clocks = <&ref_clk>;
+          clock-names = "ref_clk";
+          resets = <&phy_reset>, <&apb_reset>;
+          reset-names = "phy", "apb";
+          #phy-cells = <1>;
+    };
-- 
2.56.1

