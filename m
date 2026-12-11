Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976213;
	b=EVkTCAZKZCUPN0Ue/PmR5d9HffcRY3yKkHFlJD4vbV6NiRirprv4vjoCxceTCd4YeQUr
	 4GAV56gVqQ86Q8l8Mc2IS+NJg9Bra6VABMjoPET8aV1fl1dkK2TFO18i15905LbGSvTWx
	 mmMHmAyJyPheyR8fNnkquVlemsxjp6320a543gRhKbpeb4zGl3ormKw0dLwzab9upHV//
	 h2buKmpYQfss6b5iJaFPLGOCDX3C/zcr9ePqT/c9NNHzkNGgsAdXxPrvOMPyqVjIoK8RQ
	 83Ip+ul2XnAuYuvthd8hGc/J5atgTN3duNfwHnh3TOaSXKHo4q1yPvjqx3z1rv6X0Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976213;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=atZYCaYr00Z+kpDJEfYxGil/l1cmBtjqAMkFLsK83Ms=;
	b=PxoE2zomfCMEmG06uoSe1D29a59X3hvZh4h5TgYCyFhYpQRNXFPJJEqcB+prjZzzBSTT
	 uqI5X3mqd7snxqB1g964MvgSLQPWHB58r4ndaSpZNvJ3oQR8brKGtBHktt6tu3U0uIF/I
	 u5i/0+4uX/k5lNTLv5J4g4/5MoKz/9bjllj2rREtwyG9aPQFWFUPVVLMaxZ2VKUCVwMkK
	 0byat68Wh4Yc5Y0fQt1NfCRcxJTuGY/PV1VPwBT94C7UIGBtxiHi7rGVWbJhaDNo+eFgu
	 W1Q2taBMlO3Q60B7PD+InpnQrthR5487qWi95K49bwgJV2wIhp/K7fDoejV/LEa2QcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=eFju2rPF;
	arc=none smtp.remote-ip=160.236.52.149
Received: from mail-m16023652149.xmail.ntesmail.com (mail-m16023652149.xmail.ntesmail.com [160.236.52.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC94606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC94606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=eFju2rPF
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7092d4d55;
	Fri, 11 Dec 2026 16:03:20 +0800 (GMT+08:00)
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
Subject: [PATCH v2 1/3] dt-bindings: phy: rockchip: pcie3: add per-port internal refclk
Date: Fri, 11 Dec 2026 16:03:09 +0800
Message-Id: <20261211080311.4020096-2-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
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
X-HM-Tid: 0aa26420ccc503a4kunm1bf4ae87219d16
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHh0aVkJCSh0aTR1MGU1MS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=eFju2rPFUvpTgCmEO2wDaJYQwinPiO8BciqisxURZBdvjKxq+lHBfKZ2FyEQ3FkEJNVOrRrIvdIV0uKYW7k6s8snpqNZvd20EO7Y29KQpZ7dz3CWGPLDR3Ebhac1xaLP/nuCYtiMzN6zduTgYIJj8sqvD8ut4zZNSYPXYm7R7og=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=atZYCaYr00Z+kpDJEfYxGil/l1cmBtjqAMkFLsK83Ms=;
	h=date:mime-version:subject:message-id:from;

Add rockchip,port0-use-internal-refclk and
rockchip,port1-use-internal-refclk to select the PHY internal reference
clock (ref_alt_clk from the SoC PLL) for a port.  They are only
meaningful in separate-reference-clock (SRNS) mode.

Also allow the RK3588 PHY to take the four PHY0/PHY1 ref_alt_clk gate
clocks in addition to pclk.

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

Changes in v2:
- disallow the internal-refclk properties on rk3568
- require the five ref_alt clocks when an internal refclk is requested

 .../bindings/phy/rockchip,pcie3-phy.yaml      | 44 +++++++++++++++++--
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml b/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml
index 554211d22077..00db6debc941 100644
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
@@ -88,20 +104,40 @@ allOf:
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
-
+          maxItems: 3
         clock-names:
           items:
             - const: refclk_m
             - const: refclk_n
             - const: pclk
+        rockchip,port0-use-internal-refclk: false
+        rockchip,port1-use-internal-refclk: false
+  - if:
+      anyOf:
+        - required:
+            - rockchip,port0-use-internal-refclk
+        - required:
+            - rockchip,port1-use-internal-refclk
+    then:
+      properties:
+        clocks:
+          minItems: 5
+        clock-names:
+          minItems: 5
 
 additionalProperties: false
 
-- 
2.25.1

