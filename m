Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394531;
	b=12C6z3gytFK/QIoFuk0okaoAGGSabTagSi2V7i07lM4QoDA59kONyGcYcVIw79iIL0Lk
	 QQwR75eBcGYtrmqfWyBwh0PlxNgiwQXr5vEBQsWJgFG35IwRX63U5h/32ZzEX5dR5Hstf
	 T8TMIwobTxFRaZGnWN55I5NIIiPaNP0Yi58APRWFDCgsP7Fp90oCQiZAhzdJWC2HyGjHj
	 8MxaSWJkHfAStyR8C19D+Gb45LotB/9ov1G4RyUHHFF+e1gidTPkh2PC/OwJaseLVHURG
	 efHMfVFcudOnNFqxzO6AYedz62d0v7JFhMbXdZbkP2eMimsgKnkf7JR/Ma2AAgS9LUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394531;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=iQcrj1Z2D+KwDkNPYJVOt1V3xyTIYQC8SvlCMLqwpNY=;
	b=vMHI8qVAG2Y+yOLfIb/pdXyf7pAeVGWQ+iGRAjfTESnJ621AkhOyfVG09KGXwEfCTv71
	 NbUlRBUpTgxqBjsoQ9xQpKZIhErVVbLixQgcYdKJsdaLFHPcmxHhtvYjvZEIS97tscElB
	 OVVSlRHbyn1I2SxQScljLoFecclh/pg8B17Bx0ATAv6SkTkWGt4HNu4+w9D6XSRgWpTuh
	 e53HwEvMAxq2zp7zvd/k5lhpQR4tFkBGd/Fklas+NcvsbUoecBhI9MCy+1yez8LG4ps3n
	 b90f9a7vrBghBkaC21/ZYFl9ebDPQ+4YG/XxSKyG46LpvyHagwjsYRApqnVAXj/Gmdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfI2n3eJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D85B606A33A
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfI2n3eJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28D321F000C2;
	Fri,  4 Dec 2026 14:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394531;
	bh=iQcrj1Z2D+KwDkNPYJVOt1V3xyTIYQC8SvlCMLqwpNY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YfI2n3eJvsOoI+bFqUHkohBt6fU6U67nh/io2PdaHV8nL5sGX/OU37NtMBAxb7gM7
	 wdpZTsk090aAZFX9I+v+b4rvUsPGDEPQObzNjHQu1t46Jpa1SXOAjKplHfmWV88dcG
	 K+Cq36eL8ZQ/+BI1RiXrbg902GKnGFZ+X6Ld6Q1IBxVH7EK0ohn0vMFvnT+1znSi4i
	 92Y9ZA5K/Egf//p9DCcbp7ueR6x/G0d6n3NOKuYyalXW5vF7E4ohHEwVE3rIOr4YcB
	 PAyH9aPb0qN4p9xbf6ypGXVRBgBxpwFjoA9tjeDogvTy8j7VunYTq9hpMZjZck2ltx
	 SO8HBXgEpcxEA==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:45 +0100
Subject: [PATCH v2 01/20] ARM: dts: ux500: Give memory nodes their unit
 address
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-1-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

The root-node schema rejects memory nodes without a unit address.
Name the memory banks after their first address, zero, on the HREF,
Snowball and Nomadik boards. Found with CHECK_DTBS=1.

Fixes: d1b8bfa342ca ("ARM: ux500: Create a DTS hierarchy for ST-Ericsson's HREF boards")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-href.dtsi            | 2 +-
 arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi | 2 +-
 arch/arm/boot/dts/st/ste-snowball.dts         | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-href.dtsi b/arch/arm/boot/dts/st/ste-href.dtsi
index 3150e1d2f656..a85b2c352c69 100644
--- a/arch/arm/boot/dts/st/ste-href.dtsi
+++ b/arch/arm/boot/dts/st/ste-href.dtsi
@@ -8,7 +8,7 @@
 #include "ste-href-family-pinctrl.dtsi"
 
 / {
-	memory {
+	memory@0 {
 		device_type = "memory";
 		reg = <0x00000000 0x20000000>;
 	};
diff --git a/arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi b/arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi
index 4d37c5fb553c..b90c15352c13 100644
--- a/arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi
+++ b/arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi
@@ -9,7 +9,7 @@ / {
 	#address-cells = <1>;
 	#size-cells = <1>;
 
-	memory {
+	memory@0 {
 		device_type = "memory";
 		reg = <0x00000000 0x04000000>,
 		    <0x08000000 0x04000000>;
diff --git a/arch/arm/boot/dts/st/ste-snowball.dts b/arch/arm/boot/dts/st/ste-snowball.dts
index 1607bfbd9f56..3b629dd7f798 100644
--- a/arch/arm/boot/dts/st/ste-snowball.dts
+++ b/arch/arm/boot/dts/st/ste-snowball.dts
@@ -12,7 +12,7 @@ / {
 	model = "Calao Systems Snowball platform with device tree";
 	compatible = "calaosystems,snowball-a9500", "st-ericsson,u9500";
 
-	memory {
+	memory@0 {
 		device_type = "memory";
 		reg = <0x00000000 0x20000000>;
 	};

-- 
2.56.1

