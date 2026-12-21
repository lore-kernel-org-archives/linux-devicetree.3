Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829771;
	b=cEcV1Sl1G9oZdHPx01h1h2eZAofQP8wja07368Y9ur67cg9+IMjIhW4qsyN0ZrwzxhxF
	 +1McO0YS4ZgdqbtH4uQk5tA+NntmqhlGQJl4RYgOJy4tPT1Nq+R0M6u6RZt7vYv9Subs7
	 Ndy5ct6ouGXDsuT0AhNm/lww2/ugGVJn29UupV2nYHcHmJazjkUJaEv8/pnhpG1Mv2YiP
	 jO6DrrSaCWO8sAS8H0mmR87asbZ++zWPuCGyvEo5ird6L+HjS3+3Auo8Kj7g6dc4J6ua/
	 vhOB16gKWyQcyuUVR/VKYi1ORpfyX9UQhBmBk198XLDY0TobKY4O0Yl42PMd8LurDYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829771;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SZNandrzA1bfeWC4Dgn+vgK9v3+0z2YPBmcJzw1Sgs8=;
	b=5Scu2oasUdKnuPjR5GQ9fe/qFbLxqfJppXqQcj8thpXnUuFfpA7lvV6CHLF3UAkBhmCA
	 RMwmEi4EihKjb/C6Xdt0hESpHVmp1QEAwNvh45utGSyXdPhrodKJMQbh/0iqtnCrQFuJk
	 dQUDcvKLz/q8Es16qgcylHZCrNkEINR64Lc4+XS4dYyhoyUBTRsYQDK1xiL79U1Kgf2CS
	 TBCzNyogte7d9kH04nasV/1/eb5UG4I9KAnC4eUvhyfEi7UhyyrnsJU1Y/eyMXv6SwuU2
	 AfV1j8lAzpHxSHakEgbJoeCbnFzUe0tFF/xQFIjGktxO6Lh5KC4Nr6WSaO24QmaQcrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F5A606A33A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F5A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 21 Dec
 2026 13:09:20 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 21 Dec 2026 13:09:20 +0800
From: Jacky Chou <jacky_chou@aspeedtech.com>
Date: Mon, 21 Dec 2026 13:09:21 +0800
Subject: [PATCH 3/3] ARM: dts: aspeed: ast2600: Drop redundant
 faraday,ftgmac100 fallback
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
Message-ID: <20261221-b4-fix-ftgmac100-compat-v1-3-a29287f9f764@aspeedtech.com>
References: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
In-Reply-To: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, "Andrew
 Jeffery" <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, Jacky Chou <jacky_chou@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797829759; l=2537;
 i=jacky_chou@aspeedtech.com; s=20251031; h=from:subject:message-id;
 bh=4MqwRB06kxgT4VbLQ0OUeGRL0tRKavEZJPsg2IHQwag=;
 b=Dm5DPhSP09sncgBQk1KBb3FIk+CO0Xc1e8Hk8sOh4DTG+ojrPzvshQ0D6C2VUAF4oJfPV+D/T
 /pztON0ra1rAk8XFvIoeIuYOJ/fSO+vk1uU6aSDk8iILFgO1w9VVuxm
X-Developer-Key: i=jacky_chou@aspeedtech.com; a=ed25519;
 pk=8XBx7KFM1drEsfCXTH9QC2lbMlGU4XwJTA6Jt9Mabdo=

The four AST2600 MAC nodes are still declared with the generic
"faraday,ftgmac100" string paired alongside "aspeed,ast2600-mac".
ftgmac100_of_match[] has had a dedicated AST2600 entry since commit
03a2aba50b2c ("net: ftgmac100: List all compatibles"), so the fallback
has not been needed to bind these nodes for a long time.

A pending dt-bindings change makes each Aspeed compatible standalone
and drops the two-string form from the schema, since it also adds
per-compatible clocks/clock-names constraints that cannot be expressed
cleanly while straddling the generic fallback. Once that change lands,
dtbs_check will flag these nodes for having too long a compatible
list.

Drop the redundant fallback now so this file stays clean against the
new binding.

Link: https://lore.kernel.org/r/20261208135455.GA3751271-robh@kernel.org
Signed-off-by: Jacky Chou <jacky_chou@aspeedtech.com>
---
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
index edf4b74f5aba..0deb5f379604 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
+++ b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
@@ -240,7 +240,7 @@ mdio3: mdio@1e650018 {
 		};
 
 		mac0: ethernet@1e660000 {
-			compatible = "aspeed,ast2600-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2600-mac";
 			reg = <0x1e660000 0x180>;
 			interrupts = <GIC_SPI 2 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC1CLK>;
@@ -248,7 +248,7 @@ mac0: ethernet@1e660000 {
 		};
 
 		mac1: ethernet@1e680000 {
-			compatible = "aspeed,ast2600-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2600-mac";
 			reg = <0x1e680000 0x180>;
 			interrupts = <GIC_SPI 3 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC2CLK>;
@@ -256,7 +256,7 @@ mac1: ethernet@1e680000 {
 		};
 
 		mac2: ethernet@1e670000 {
-			compatible = "aspeed,ast2600-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2600-mac";
 			reg = <0x1e670000 0x180>;
 			interrupts = <GIC_SPI 32 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC3CLK>;
@@ -264,7 +264,7 @@ mac2: ethernet@1e670000 {
 		};
 
 		mac3: ethernet@1e690000 {
-			compatible = "aspeed,ast2600-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2600-mac";
 			reg = <0x1e690000 0x180>;
 			interrupts = <GIC_SPI 33 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC4CLK>;

-- 
2.34.1

