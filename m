Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829769;
	b=ZdARuh6koHVGvEGrxEb1kpNWx7+scwk97qft51Gsa0h03nThHZGrhrNmmEGbxwHkaHD9
	 xkZ3A6aZs4O5FZC38/eOmlCq1woFL7oJ2YgyuHIQdbJmpbj5x+7cpEWHuJEI5epQL6ZrX
	 PFVDY42jKaOQZc9Cf3HF2/1qs5ODpul6Wo1TOsjUSZVviVTb3OPTqjBUEl0Kvbk8uglwV
	 FR50xamxTFonX/fhTYTNLGUrfS8WgzdHeC5w0x6vl42YJLv4+I3s/weUnWRJGc9Db3K1T
	 sPK1wAIAULyB7M9Z+78YXE2wg2Uq/HVGPgUBorowru98kMOmKsFed+l5Pj8M62ubZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829769;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EuT1PCVB1w4X6GqXOftIKJq8qLWxX23TcrCYBiyqL+0=;
	b=0z8PGwp7ztUyfUZRCF6tLj01MuY/xVozwByFequoHa+PtzTGJxLUu1ym1uiB9ks1mWaW
	 Jfq0jlzWX8uaMOqH4LUBlSNywHPwPmGEwz+aQ+fwk3tc4/CvJ4ppdCWF0TNFXxqOLKvnV
	 ypZHvArJRp8C5pk/5ov0qRhM4Fd3kOIt02rYQPTDrESF0njnarM/I9v5bvZID6JMbLFIU
	 GzQs6csSPeJ6/P+CWKTpWDC1xk8+IB3uefO/6BZMH4RIbyTxu8JBUv9X5NlMhrSq8duM1
	 xzlWQgYRSfwBvdXcbJjEbyX6N2q3PqzH5RDZEJG7A/yJF5oPWiWTUKvi4w0uKvfe14w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EB9606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45EB9606A334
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
Date: Mon, 21 Dec 2026 13:09:19 +0800
Subject: [PATCH 1/3] ARM: dts: aspeed: ast2400: Drop redundant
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
Message-ID: <20261221-b4-fix-ftgmac100-compat-v1-1-a29287f9f764@aspeedtech.com>
References: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
In-Reply-To: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, "Andrew
 Jeffery" <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, Jacky Chou <jacky_chou@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797829759; l=1851;
 i=jacky_chou@aspeedtech.com; s=20251031; h=from:subject:message-id;
 bh=3aq4OMXlhpaABTq2fvgzcaAgD3fhRG6wxuO2UCno4zg=;
 b=lsM8HJlDx/+VvvEpBzLgugexcf0HWdv3mT+LX40ZD/NwpMfsdYwfMiclP43YUwMFtXAwq1KKR
 qs3fZnmGc4dC04CR+0gVOnLZWnCHxrY97S5V3sSayBGT5uWhqkZUj5P
X-Developer-Key: i=jacky_chou@aspeedtech.com; a=ed25519;
 pk=8XBx7KFM1drEsfCXTH9QC2lbMlGU4XwJTA6Jt9Mabdo=

The two AST2400 MAC nodes are still declared with the generic
"faraday,ftgmac100" string paired alongside "aspeed,ast2400-mac".
ftgmac100_of_match[] has had a dedicated AST2400 entry since commit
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
 arch/arm/boot/dts/aspeed/aspeed-g4.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi b/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi
index c3d4d916c69b..201982055113 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi
+++ b/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi
@@ -129,7 +129,7 @@ cvic: interrupt-controller@1e6c2000 {
 		};
 
 		mac0: ethernet@1e660000 {
-			compatible = "aspeed,ast2400-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2400-mac";
 			reg = <0x1e660000 0x180>;
 			interrupts = <2>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC1CLK>;
@@ -137,7 +137,7 @@ mac0: ethernet@1e660000 {
 		};
 
 		mac1: ethernet@1e680000 {
-			compatible = "aspeed,ast2400-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2400-mac";
 			reg = <0x1e680000 0x180>;
 			interrupts = <3>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC2CLK>;

-- 
2.34.1

