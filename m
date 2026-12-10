Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.236.127.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889554;
	b=pUbHyrfDsNOYXw+zne9Dx/ndLIFeJBlHZ70ykEVg371sicXMAcr6ALGOGv5z7EXzW56w
	 B67LmdzHILjsuqFGQInfW6ZQCAuSCWYwKFsTsqdc4rNHTtcV1OUL+LhYJLVb+/4zIXgYr
	 QPBWXj0y8MzLs+6vuD4z4mokZceToHNhuXltNbL3yBdv6OZGdQTpzS22JwJ32fcgASyVi
	 /MurwroSbtK6+cXwDu/N7DJK25z+RysACRfHRdNfuyG0SxmHvtDyDkgNglMhV+YWjJjV8
	 BUuXBTfeb6Cze14UJCzVF9CLaAGh+eSdXM4uQc2wM5qSCbrpl+cayvYthIvIrxpJrXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889554;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=bdhfTO6CcgiLKJisLsaisaH/n3NoACiXs+mmRwa/E0o=;
	b=PC2kIuBNQL/XiP35PPcBpuR7SmShFtoxAjaYNEueUnojLl9a/U2gzxJptNhO4JBCVGtR
	 diZVzUP9LJghwTFMN9G+SdI9WQpiNC4tn4ajdqvLW+e51sxlYyPZ5MicJW0vjtr1bHUG7
	 oCX+rJLbJrCdIHG6S4Kta8QZdiFrdBccNYfi2McXHJ+ek5Ey2Fgq9WhI787cK+an/mnZH
	 4b/AzTDxDClalL6HziTSUsIkYWAaduTTsKBhnXUnswEBIOIx6YAXdmGYlEnn8e1xRWe35
	 ttg34KGxhpqCEyvzlR8dHM1q89p7eODeFnx7qYix5B8YwPRACbQhikLFiXAU0ah/6dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fTQPS3bH;
	arc=none smtp.remote-ip=115.236.127.40
Received: from mail-m12740.qiye.163.com (mail-m12740.qiye.163.com [115.236.127.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C902F606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C902F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fTQPS3bH
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706d16414;
	Thu, 10 Dec 2026 15:59:03 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Niklas Cassel <cassel@kernel.org>,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-phy@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH 1/3] dt-bindings: phy: rockchip: pcie3: add per-port internal refclk
Date: Thu, 10 Dec 2026 15:58:19 +0800
Message-Id: <20261210075821.3039234-2-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
References: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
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
X-HM-Tid: 0aa25ef6845203a4kunm0cf6f6ae15339a
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSR0aVkkdGE9MSkgYGEsZHlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=fTQPS3bHlALZ9hQza2ScEo/NgJ/vfusjxfLJxKtRjZ4xVrSy8rz+wLFAAb2rdG/GoFCKdE9U+4fYymr2Lu4O+jX0JipkWQwusP2S8qWAmzLng57E8E8FL+2kn8Snlb2MtuRDV6NNKaBtO+OgiHLjkpl2AUpbRcrk6HJiheuCIKE=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=bdhfTO6CcgiLKJisLsaisaH/n3NoACiXs+mmRwa/E0o=;
	h=date:mime-version:subject:message-id:from;

Add rockchip,port0-use-internal-refclk and
rockchip,port1-use-internal-refclk to select the PHY internal reference
clock (ref_alt_clk from the SoC PLL) for a port.  They are only
meaningful in separate-reference-clock (SRNS) mode.

Also allow the RK3588 PHY to take the four PHY0/PHY1 ref_alt_clk gate
clocks in addition to pclk.

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

 .../bindings/phy/rockchip,pcie3-phy.yaml      | 29 +++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml b/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml
index 554211d22077..d56ce6eeccd3 100644
--- a/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml
@@ -20,11 +20,11 @@ properties:
 
   clocks:
     minItems: 1
-    maxItems: 3
+    maxItems: 5
 
   clock-names:
     minItems: 1
-    maxItems: 3
+    maxItems: 5
 
   data-lanes:
     description: which lanes (by position) should be mapped to which
@@ -67,6 +67,22 @@ properties:
       minimum: 0
       maximum: 1
 
+  rockchip,port0-use-internal-refclk:
+    description:
+      Use the PHY internal reference clock for port 0 (lanes 0/1) instead of
+      the external reference clock. This is only meaningful on a
+      separate-reference-clock (e.g. SRNS) architecture, i.e. when both lanes
+      of the port are not in RX common reference clock mode.
+    type: boolean
+
+  rockchip,port1-use-internal-refclk:
+    description:
+      Use the PHY internal reference clock for port 1 (lanes 2/3) instead of
+      the external reference clock. This is only meaningful on a
+      separate-reference-clock (e.g. SRNS) architecture, i.e. when both lanes
+      of the port are not in RX common reference clock mode.
+    type: boolean
+
   firmware-name:
     description:
       Name of the PHY firmware loaded into the internal SRAM on RK3568.
@@ -88,14 +104,21 @@ allOf:
     then:
       properties:
         clocks:
-          maxItems: 1
+          minItems: 1
+          maxItems: 5
         clock-names:
+          minItems: 1
           items:
             - const: pclk
+            - const: phy0_ref_alt_p
+            - const: phy0_ref_alt_m
+            - const: phy1_ref_alt_p
+            - const: phy1_ref_alt_m
     else:
       properties:
         clocks:
           minItems: 3
+          maxItems: 3
 
         clock-names:
           items:
-- 
2.25.1

