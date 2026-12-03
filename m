Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.111
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286959;
	b=Rlub46L16GNRvkJOdP10ewBqZORStLvfQoe+iSKI9lomrR6KiFxMUgXR9OAhlJPF+EpT
	 dwcFLcJdzNGOpQ2ICvcbl+ZU+2+JDai/WrXZBNWPDJTW54g7dqLanyA1UdVuOVFbvlIkm
	 AMvZEX2hCMaldcQPPj1pPUHvFCFBT6kPJt4FXOQeUFdqJkJHUK/P01PAAajkikbd91Pcg
	 GGhFcIWomtZouCsM5dlaRezNGtQVVhN4HmnL6yW2x8GwgMctd7Ev7Ee3JVKXagMRRjgkX
	 YP+Yskw6fy9X+BA4RWEm7YCUZWTxPs4wsqyWaTk8dL3hOvgVq0hOyseOwld98d9jQMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286959;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=5RXM/Z/LTimtZRTZoOiSWqsclK9lHbkt+dKk0IzVYzo=;
	b=kR0Rm5lR9iAk4yCsGFSmqDyUYj6QPoB3023gDdbW1+10/t55+rHyltIWN5RGBKcNFyWb
	 WYRSH/qDdtuRZSA91jJ9dKJnDDsdtdr/+xNMXodiC7L10kJZi10tMUTI0sLnXp/3QHzeC
	 TZL2gFNpdRbdKw2zfeytGUl7UHLiroM6AIW/Jnl2FF/vUSxTTya3vSCQaBfudmcMwBjw9
	 7nHfrR2nVLJBvb87sCO0CA+RhYqYCrx0V8J7Ti31l54QG+mKjyZPz4hZz0mg8Qc2Bvhxk
	 BREfwRAXF20NF3rbh24bCtsdCNm7v/GRZT/yLlE5a/+hgsd3MJOAHm8Mh0A+qae4XGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=phytec.de;
	spf=pass smtp.mailfrom=phytec.de;
	dkim=pass header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=dqcmDQSf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.111
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023111.outbound.protection.outlook.com [52.101.83.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8FB606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A8FB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=phytec.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phytec.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=dqcmDQSf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nmugyaaW20Y4eLwO3mINy4wkMYGnV6WSNRHyy4yWNBKMa2nG3y4jyPWJqq4khJ/ibmQ5qn3MUEjokS2dh84mw2ENgY9CmLsboIOwO3/JP/tQy+aXtuojEGqRW9tPdoAo7KZlcUgzRnnncdQqSef9LcdOexked2D8utMog1vN4Yx4s+dSFhEa/j/DGBWIVZiRQ+rUwgZErBRp45HR/O+hcl8xEZGjcmZxJ2k20tGFu7f+nhD9851UhBhtKDma18ym527lvijG/bKIMa+Lr4+OziBYPE/O5fphyP2sExSc8uEwlVffXY8qI8eyPnAkOwTul4Lj8FIvmmLq+K1zFPVj0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5RXM/Z/LTimtZRTZoOiSWqsclK9lHbkt+dKk0IzVYzo=;
 b=gmTb+kBaLiFV00OkEjLh/b13y5aDjlrJt/OmuLyKe+uCo/2lFtQ1zYNs3wy4qyaRDYtwKiAzKPSMLF7Zlri+I43T30Wyn7GtKp92Ya21CpaKnRC/h5sa8LZ/iWKDBrRPbslosJvYGlu4gzSExcBacsIiKicn0B6K0+o+NQWI0+F9MgeCkgH5/ny2D4v73jxz1VpoRbfYqYvyzDHTRMR1DLwnd4HRkM91FxqXZJfWaGaQhU9gnIKsHZXPbMspg+Mbq0MbrToKJrqzns6xd4InlaaLwfab1X2Rh4fwpV8ZQzMHc3oOQJqSRy6ySkq9VYpSzimdbmiL6n3wJRHZx6xKEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 91.26.50.189) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=phytec.de;
 dmarc=fail (p=quarantine sp=quarantine pct=100) action=quarantine
 header.from=phytec.de; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5RXM/Z/LTimtZRTZoOiSWqsclK9lHbkt+dKk0IzVYzo=;
 b=dqcmDQSfDAV9MQetu9lxSUBxaUBxuHZZrI1Q5x3NvlMbsz8Ra+OB9l/KoEpGyakZ7Kzrq+FPw/Yd9ZEtVX42eAOAywB3+EtoeeRDR7mAU0rPQeeB0oj/LmrzdGXruCKKsBeQ0tqDVUWvf21NhlBQyUdBBwLJU4VkXkxS3PdXiAojG5H3URKNUr5/027+VNbNgBoU3ouG7kNVo6BqdVUHqAtWLA0Aaloh8Ste6ir/KjAKXS1gAsflnV4Y9s8A5smUvxYFYLcelfJ501s+MNP2AyOiXQ8p7mmplsg0f2Bi/Fn7/IvKbZO0V+za94IdIQxwT3TlPsfUkEY1ZPO/0S3StQ==
Received: from DU7PR01CA0004.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::18) by PA1P195MB2538.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:102:463::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 08:35:52 +0000
Received: from MAD0EPF000008B1.eurprd04.prod.outlook.com
 (2603:10a6:10:50f:cafe::76) by DU7PR01CA0004.outlook.office365.com
 (2603:10a6:10:50f::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 08:35:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 MAD0EPF000008B1.mail.protection.outlook.com (10.167.241.133) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Thu, 3 Dec 2026 08:35:51 +0000
Received: from llp-stoidner.phytec.de (172.25.39.157) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 09:35:50 +0100
From: Christoph Stoidner <c.stoidner@phytec.de>
To: <linux-arm-kernel@lists.infradead.org>
CC: Christoph Stoidner <c.stoidner@phytec.de>, <Kr.Struzyna@phytec.de>,
	<devicetree@vger.kernel.org>
Subject: [PATCH 1/2] bindings: arm: fsl: Add PHYTEC phyFLEX-i.MX 93 devicetree bindings
Date: Thu, 3 Dec 2026 09:35:28 +0100
Message-ID: <20261203083529.22273-1-c.stoidner@phytec.de>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B1:EE_|PA1P195MB2538:EE_
X-MS-Office365-Filtering-Correlation-Id: 6dd44803-fb1a-4786-4664-08df5118708a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|11063799006|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	B2CViJB3J+3WDPyNasp7WIGIm5bMYH4xno8YvlGa8a0A2jxaezrstW1ATVjrOvuL8n87zcN2ELRQs28RiJdrsPuZNNXMLagf8JJuGwBArrb9EtJZYNWGKqUbIxQpoG3vY9ppnvFS2temjtiozR5HqoMsOyJl6HC0Wr65x9vzeWUpFXxp0VClahoIEKlh2qCNmg6X5S6FEsQVqNg2go3OmXikMLT9cYqhbKIXfzlaqMaPHrAFhj4jmzyyixChFpTiY0d+O9+QxepvKfJat7J3cmzGzqfUzZRLsePVDqzMuFPOT6UvzrhnHgEZA/kwiS6In6IJ0goNBT90c4lOa6QpGeuOreRYSfgmlKerzrNa+zXtR34L/tJZpnlBgKg1Z6LRvwbykI4jNLkiQA41uT+THJ6GrhGXxYItqwnuNbbWTowFcRSeOHu2PssNnyzE/4QGyQvCJxp+5eQemqUaWW9A2qXDkNJPM5omUsgYk83T94siBWS4P3ggmg1IHzHzaxDCdGbV3RJPeansbXfzJ9QqqUn5x2bTa/ayvRV+Iz38mCEju9WUfy/xiCVr8kCpb8wOoFUtG37cLNNWx6jqzGD/mJNs9gUAT2XhFK8CB4m1lbowxugxQUSt9rfU6GHI3UhFY2zxYMG3zWCdUcO9GuUbp2qP0cuhVwFXgS4WWih15ls8AEStVoll+1K1E9MpqMmugi/nq8zRHcY5T8q7VfZ4Lg==
X-Forefront-Antispam-Report:
	CIP:91.26.50.189;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:Postix.phytec.de;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UCq22qAJibefx2AOlfEZ5scLJuS/QI17VOlDrBOyAw1HOT10RnjxsllDop7NGxiU85m2lhgJRQ5m6iryVm7VkxgFFTP/i7RzomPDI6TK+IYePxDqgnMkIF/ZeRfjN/hBYsncQrob8LPr14sYaarHf6+6Red060Wok6ZNos9gge1aa3e2WjzvCTruWqh/avmL3BD0bU4ZQFkQToV1peAsidwYjd4GGpa8mTsCNlBUp2rP8Ut3AOqAup5nDzUMHqtb6hpZwfZEJyEs5to0/OZUlW48AGOcBsWBMSX07tfSxtpwa9vt8AedQ+MsmRrLpkToORj3/jk2gLC0K62sv8Cch1Op9M6WimomZg/t8Qa0C+fj8D19fQW3DEFZNQGKBMqmVbqBCW7zeyk6r+aKp4SuYokjZxwhZOOLsiFEYWSxsBgvqN0kDVikKY6mIc4dOYya
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:35:51.8197
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6dd44803-fb1a-4786-4664-08df5118708a
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29;Ip=[91.26.50.189];Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B1.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P195MB2538

Add devicetree bindings for i.MX93 based phyFLEX-i.MX 93 FPSC-Gamma SoM
and phyFLEX-i.MX 93 Libra RDK.

Cc: Kr.Struzyna@phytec.de
Cc: devicetree@vger.kernel.org
Signed-off-by: Christoph Stoidner <c.stoidner@phytec.de>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index 2963ae4885f0..5410bfedd355 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1743,6 +1743,13 @@ properties:
           - const: phytec,imx93-phycore-som # phyCORE-i.MX93 SoM
           - const: fsl,imx93
 
+      - description: PHYTEC phyFLEX-i.MX93 FPSC based boards
+        items:
+          - enum:
+              - phytec,imx93-phyflex-libra-rdk # phyFLEX-i.MX 93 Libra Rapid Development Kit
+          - const: phytec,imx93-phyflex-fpsc-g # phyFLEX-i.MX 93 FPSC-Gamma SoM
+          - const: fsl,imx93
+
       - description: Variscite DART-MX91 based boards
         items:
           - const: variscite,var-dart-mx91-sonata # Variscite DART-MX91 on Sonata Development Board
-- 
2.43.0

