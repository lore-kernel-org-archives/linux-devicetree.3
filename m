Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649862;
	b=RXGi3s/fub7DAbSKSILdhaX9QD0/eBaRAYMEXo20GlrQuvbhjvcxhOHBsQEgpU29kHck
	 XkIYHVqbgoDRaYbBzlFBerhl0gMbu4pJxR9ReN+GZj8iOfxX9B/BJBkgK6u3fYk2iRZZa
	 D5XG4ITXJk3cP0THAr0LdqYLDWi3edyDbUrcnoPVEE1cRXDiXBIyBlL4XZVeezIk95wh0
	 QOk2cf930f+3sinTDrorUjM1bc+dYIybn77vBoWuA7sWQRCFmadD5sGCql4SMT7gGj0MD
	 r5nWb4N15/km7/axVCVA/IrmFSyuyFwqYvXHc+3AIC6UsmpAEB4AyJy6UvH6buYK8NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649862;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=cHoLTr20TNoRgFReMzNC0oks3w6e5n9e1A1fhh36y4w=;
	b=ws+bC67F8MaKrIX0Y78ML6Iax3sU9jJikilMF/yShEQwIY6hAwcaQNm2uYJNzxmA3D5k
	 TgYcf+Yrh6BZj+ePZrNHKkYT4c2b0Fz0Q7HIvDt75prdFWerXHU2+/obrqwznvba1bTnE
	 qTgNW4vQ9atRxO0ltAZ9eKagfS49PnSyaNaxlEAhNo6upSl5xcMJHCogyFG+ThNa0636e
	 RUyDMxRIYUU6isOu7YrzwzuYS0Xabnm409NEvCqANd64LHAGp5Faw1ZF4s7XL49+vCtI1
	 vAg/gZUwFtU4/JNw4B4KKp+/OkEtOptpnWhV51lycVc7MvvxoSRT6tD7Rp5q8rdRwdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bshg.com;
	spf=pass smtp.mailfrom=bshg.com;
	dkim=pass header.d=bshg.com header.i=@bshg.com header.a=rsa-sha256 header.s=selector2 header.b=lTpXbQLQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.38
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013038.outbound.protection.outlook.com [52.101.72.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03E6606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bshg.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bshg.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bshg.com header.i=@bshg.com header.a=rsa-sha256 header.s=selector2 header.b=lTpXbQLQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gjGRk3JgPsEgXfnO956NVz6C/lQ2OrSVXmM/C5/HyPCvDdU6MVBPNKP0QJZ8foKck0veSLNyJTguXknpcSuhoZxFajkQvJ4GXqWAd4PjwvMiuWR9xlvaGo8yKgqZSZbFvnGuKzKryF4dL54+MqToIW7k/l0fb/5wSYc4TGbJmnSVJfBB9GbB8rxmWIfrmKa2C+G1aoHAnazMTzLYAWuD1aTnThghHeUCUDyGgfE12nkAV0HNwvBJTwSGEj3q0zMHvQcKjg7kPk9TP7xIK4hf/bCxVZq/dsqcxA+lH4VDpZecvN+bp27qsZ+i+viNuGm2mmLo5cZUIJof3hS6mHyENA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cHoLTr20TNoRgFReMzNC0oks3w6e5n9e1A1fhh36y4w=;
 b=qnyCNyxIFofALcHpI7E9rpKQDOVnKIM/y52GmQ4UiYc5aFFLMAGllAivyGby57e8TEcQSv8ZhT43eeI1SmE/yPva+mARQ5OWyutS/u8oPpz0123kESM+syT4uay5fF0gRl7PvxzQNCbx+5cWqXZWOOEb30Xy7vZ0Yt5YxinkIfJBODvfaZjBkkhAKI7DqpQ3xxv7VoULek/hpplyKB5wZjNvZEFlP2cXANlH2t1ht56DvGXxcTWvqjmfhf/LAaM0k2H/sUT1QjEcKo9se/6pUIiNuOVQr6TPoUUxPVp8M97aHABI4VHC/QsKjhwFT73+R5v9bFCOm7AYfDWg/ZIFlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.205) smtp.rcpttodomain=kernel.org smtp.mailfrom=bshg.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=bshg.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bshg.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cHoLTr20TNoRgFReMzNC0oks3w6e5n9e1A1fhh36y4w=;
 b=lTpXbQLQlvqGlHJVs0HDKYbv+cWqE/BJJ9XwU4zvbyI4QNsMMwle8GrZad08P+KSWvzXG49cys0gxwqf3FVvU04ED4gm0PVGnMAG60xHR0qTN7aM4FcGylMsNNFlFImsGKpPZWCdijGj7Z09bOyV7BgI/UCoTbNGA/fxTTXIiNB73wRmNFKSmc5HXuKMaZe27rOtxLWQ2hwl1m0lh4/WiTQptYHbmLG5FXsrAL2MP7G4Narb0ehFzQVlD4KV3xCjiwg5daWQAymE1cUFcpCiMvZh4nWmJkI+Cu5ezCQH6u9QlCFymLb4ACOPyhNbi9XTVMx9tArX8BqAxQM4+aKSQw==
Received: from AS4P189CA0054.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:659::18)
 by GV2PR10MB9722.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:350::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 13:24:13 +0000
Received: from AMS1EPF00000091.eurprd05.prod.outlook.com
 (2603:10a6:20b:659:cafe::92) by AS4P189CA0054.outlook.office365.com
 (2603:10a6:20b:659::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:24:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.205) smtp.mailfrom=bshg.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=bshg.com;
Received-SPF: Pass (protection.outlook.com: domain of bshg.com designates
 139.15.153.205 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.205; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.205) by
 AMS1EPF00000091.mail.protection.outlook.com (10.167.242.88) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 13:24:12 +0000
Received: from RNGMBX3003.de.bosch.com (10.124.11.208) by eop.bosch-org.com
 (139.15.153.205) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 14:23:52 +0100
Received: from TRTWCN12235.de.bosch.com (10.44.106.233) by smtp.app.bosch.com
 (10.124.11.208) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 14:23:51 +0100
From: Waldemar Rymarkiewicz <external.Waldemar.Rymarkiewicz@bshg.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
	<s.hauer@pengutronix.de>
CC: Shawn Guo <shawnguo@kernel.org>, Waldemar Rymarkiewicz
	<waldemar.rymarkiewicz@gmail.com>, <devicetree@vger.kernel.org>,
	<imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>, "Michael
 Trimarchi" <michael@amarulasolutions.com>
Subject: [PATCH v2 2/2] arm64: dts: imx8mn-bsh-smm-s2/pro: keep SDIO Wi-Fi powered during suspend
Date: Mon, 7 Dec 2026 14:23:10 +0100
Message-ID: <20261207132310.120964-3-external.Waldemar.Rymarkiewicz@bshg.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207132310.120964-1-external.Waldemar.Rymarkiewicz@bshg.com>
References: <20261207132310.120964-1-external.Waldemar.Rymarkiewicz@bshg.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF00000091:EE_|GV2PR10MB9722:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ad15935-c960-43bb-8bf9-08df54656273
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|82310400026|376014|36860700016|7416014|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	3i8uTOolNdVYuOWVMO0ENSuzCgvzz6vxmYJeyLaIb4GsZKIybgBHgOJSY2Sy1vZc16z707A5lSV2ssu+O6cDRZq3VM/SD8W/PvhOY1iDhklObAlV9RdUtIpyW4ysIyi6ibm3JX4X5POhPcOnvKdo338oJ28/ItTFlvBdC5YUKlcJ1qg4wb4Zl7dHugC9Yh6eQqaUTSiseoSaJuOuHlKf8D0OIlQovN6XzkuUDwtXnciKi8dRjOWZ81/pttGDQKadnDKr6Ea+uvySAskTRd61p2mxbCZ4xNF0iU9QDKpgyr9BT7RKuYu++9M5FkkodUgMhFqtb80EDqxL4ZEDv1kSKFA+whZ1X1oMmX5A/0jdlQ1pAj6GKEzs203GiVcxtUQi26Y1y8mG7qx4SHyjHiTUtSHhQK6oe4g4bsWXWxWHStkivRLsYDpESl+heZzo+n8drdKNg6Rdn42PP5BpeDgwZG/QWrxNzt480T67/CaRxPsrU2SL7KD24xLDb0h1/tTKYtejyZAvv4NDBLeKvTJhbr+ZwLTr1L35rouW48udPlnMo+k4+DOrU3odISYOuaftoKXRkop7pAhMGoWjqTUHiKitNvG1FxIFs7RV+aOYpr2YgHwgNZ5B03qpRfKnPVlzWfx9vYX7lTTDs7Mtge9t5zzqtBg7kjOkY1mYZvBGWce3Ag/LMW7pUL/2EGCIlMjYYFyrnSzVEHdoA+QK4+zkJQ==
X-Forefront-Antispam-Report:
	CIP:139.15.153.205;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(82310400026)(376014)(36860700016)(7416014)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	upDNvUptvOcMnShhI3ryezBGvH06B6UYjVpuwPzcH1kKEMCfIe53NI+j+YkXZPzrX7A3o0Acqq+/+sCNb1JRQeWOsYDa5JsccOLksqDc8sKnGfqCvVERhF/tUj5/ncvNZVE+F2EbXnJbY/MWqTVeqhhSjbHqo/lk+v/qtQKL/19HkqKldxvRk5ts0otIWevvaNp1jYJuTNZ+mnWP8o5ysVgm0etBqsPSUUM2fkxPjP8aWA4+yNwJw6ncmlk6XlLd/3HcmsVurjiM0BwTeI8vg5CPmO8/Kx0XZ0t6xw+i8zvbLZCNw/jCoUWipWpPpl7RWUWsox6ZlQH796xKmWiRcdR1Y8oOvUy4KJbXUg94gRVEinXQnubhnmdcNWfq/qhFSYidnkKz61GqfqauSZOWyqbDc7Ql+u0aeSPi5MI23zGxyGROg6GOmBUS9FVRtWxG
X-OriginatorOrg: bshg.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:24:12.9398
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ad15935-c960-43bb-8bf9-08df54656273
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.205];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000091.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB9722

From: Michael Trimarchi <michael@amarulasolutions.com>

Add the keep-power-in-suspend property to the usdhc2 node so the
SDIO Wi-Fi function driver can request the card to stay powered
across system suspend, which is required for WoWLAN.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Waldemar Rymarkiewicz <waldemar.rymarkiewicz@gmail.com>
---
 arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
index 67c4f3e364eb..dee126fbf4e2 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
@@ -264,6 +264,7 @@ &usdhc2 {
 	bus-width = <4>;
 	non-removable;
 	cap-power-off-card;
+	keep-power-in-suspend;
 	status = "okay";
 
 	brcmf: wifi@1 {
-- 
2.43.0

