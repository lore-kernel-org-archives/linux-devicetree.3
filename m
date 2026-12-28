Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798420214;
	b=B660Htd2vxb0Iz2U8DcXhN7a0cYsDknz/2vF9JAoPNoDl1Ns8eF3aHTODm5q8zTGaO57
	 givzvqve2d2NfRAMY6Rx2GTaN5i3dDIKNK4/OnluSG/bWckz+Dw1dwEbfgKz7NPFGbheT
	 Q4EtvC/dMDkKxFysHxkoVXJyAhzgGh+RcGrH/FCRQLnbiIuHxeCGR2uFXRpQQ1OXGVfdK
	 cX/AD+6Ph4plFmxvUmfB9hiAnu/r9PyIZOjW0Xb8WRk4MV4GaPzIHjIE4+pxA0v7OAyRL
	 SIP2sodhAqHG9AIQ6OFYRHw6NHmcECaFvtkBemPBh7gcLCfOM8dRm1ySb00GgFcxWxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420214;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xJSM8JpzA7tLZKCnBGTj94f+L9kbMYxxNDh66xsPH2A=;
	b=vu8g/kW3SCe8APRczurUMF7pWzE3aHa6nXABxGaFYYvyjX8qG8QB2Z1BDO0FAqR6Afph
	 KVfmJVtw+POrKjipDMhFrp8SGouPPPzMwb69L673FOZYNh647K3h9A18XVEPhCqoBLsFy
	 oMOyxeWkRCwd8NQUFdaa0RmA9nhVq2GVo2a5u+J/7sVlxPL+rGTf9zPATSaDLCb6gNWXS
	 IHhB4LwLLY2gJ7f4uuzge7T2Wx17pQzPKiUpep/Zn0sWRUlpLJdR/ZJTV26Jm84PHF9dn
	 UvYmySecquLkt6rGjbvjr1ZoWT0B33dtE51IknWWi8IGnKyM7GQfir6ndYP65HNEMIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=wmoSL0qq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.64
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010064.outbound.protection.outlook.com [52.101.56.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EB8606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2EB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=wmoSL0qq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I39/95SVECNr2C5UcUqVWNnPh8yJY9L28O3zhFCasGOMKUMY56JNpds0tbmPx0aqHpEM39S8CMLcLsC4TRJf0HeRUjZuSefhGpNMdGME3sHSxF899kYB2xRSDoMW0jINEDpC+mn4WDC/8VJN36rNjr3TW5HS5l2lYb+rx20Y7gxeu5TUg9wuhHtcHGSboLdXbd0twQqwh42pWIZDB76nuoAqGDALBSqfzdXHjzk4lt40pGIiamgizwRdbloyApAN97FfwThIVk5U69w0Q1XgqyOv+kIWn9CVxUIGy2qAJ8iSKOof2elhCQB+C50gxmQLYvcoV6K3P51iniaGnKhM8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xJSM8JpzA7tLZKCnBGTj94f+L9kbMYxxNDh66xsPH2A=;
 b=UYspKHgnosXTQSfa0gQSky3bEXGVOVltoxDSptIrBBZ4r+Ukdp//6QFilrf7PI+2wzxwUMZxcWKuHKkIVv4AGz8/7hhNwVskCDdW2DKQJdeQekVbY1Smc71wWr2lIGnbVR61zHMygxU3BMTmGnNC0wLzbL1HRwnBIzCgjZT57cFC5wXftGfwJj+9N5t4WQRX1g9jNlFU9LAnXDKsclgG3xxnV8EGLRCpWrWuaHs1leYMvYlOtGOu2eBybGUWwUYlihsp0Bw1FZdXxJMoTNt0RXRU0ZRktk9TzfLXat/FM5lRT5V1JELdTBaQe++wkh9oiBLE1AMBhXqjqVOQVXQDMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xJSM8JpzA7tLZKCnBGTj94f+L9kbMYxxNDh66xsPH2A=;
 b=wmoSL0qq3pFJqey9/sKHVIESZjMJlYmyRa0MNL+CrhB/AblTC+i0OJXwwZxLgeW8He8oUf6xwQ8D1y8vet5+DLAKSrIdQ1LdCuuSJPdCDxVNJ5uZ+Dh2hf+abu1v6XE6uzr3Cz1XNCyU6bV26QuOxumzTfZSanpYezMvFYo/aVrI2S20fdIu5l1x7EacpqOihh5bAKhCqbO4xkm4I2YSzjwL6Uq1sUgQ6Qv6ze/E2Ja26CU37ORY5n6/HVN73EbW/+MrhJJA9fPYBTaBR1yDtNBIQO51lsQWuUMxsrg0o2EdsaBNqibegl/l+EkyFQ487ZJ9jK8ghGJRnPBlISAMKA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by MW4PR03MB6538.namprd03.prod.outlook.com (2603:10b6:303:125::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 01:10:09 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 01:10:09 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH v3 0/5] arm64: dts: socfpga: enable SD UHS and eMMC DDR modes on Agilex5/Agilex3 SoCDK
Date: Mon, 28 Dec 2026 09:10:00 +0800
Message-Id: <cover.1798419244.git.tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0079.namprd03.prod.outlook.com
 (2603:10b6:303:b6::24) To SJ0PR03MB5950.namprd03.prod.outlook.com
 (2603:10b6:a03:2d3::20)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|MW4PR03MB6538:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c6e9bd0-9be6-4d21-1ea7-08df647f510f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|261223233116899003|23010399003|18002099003|55112099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261021123027099003|261022105027099003|261009223027099003|261022075727099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|11063799006|56012099006|4133799003;
X-Microsoft-Antispam-Message-Info:
	QabFs9abqo3azGeGzmu0xQD2q9siviprA8xbUmfVzC46WBnlPNY5qQyZGtnFBYdsF5jUtOknLR6/mjs9nWN8Q4uHftHDxYV5ciCxUE69NyeJ5ND2L9Ed7wL2Muiiukt6VO2JfYw/z05eFz1sCrnO038CVeYVkOrElI/sqaRHZvkXwmvF1/c6CJWZY3VlBQslERfjdjjCPXgPv3W1h6s4/5EZ4/ebdKo6OewhYj4XwlfYELRM5+qmAwLH6XCeUskd5ZW0l7o50kVhKkJYuwOthq6PJ0lofAISEozvDUuusOJpwFDCMqc1pYmICfGkmG0vSF3uhEx5UpqVKvQZTdDnOQErnjoODR1grR1B6OpK9ma1pCk5E3pIpNFMm8HopWqb4OkE9ssre9EMDCvAQqAH5jW6+MheF23X9CL3yjHhPGAfmderQkLh4iydnRTZBfgkO2IU3PB1VkzVNqcLynM5OMxdsGJD9S+2G5M92nJ3ULkf/hqGGYdzOKgk2GBz8jMsP26XhP2v3FK5KeHT8VVcjMXnTntg0b5iY7dKquUNqKGn4d5Vw5bWo+G4fzcBKBHOtb+tvRTNZgQujV1q4NbYVmciVK4/IA8HmvfAlD0md2sIGwmau9KeUkb99pWHyntR
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(261223233116899003)(23010399003)(18002099003)(55112099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021123027099003)(261022105027099003)(261009223027099003)(261022075727099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(11063799006)(56012099006)(4133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BLhZ8qjZIRzrd9LYc8NFUJoM4BM6RTrylJ8ALJmRIirPviYdY2DS0VVDK3zE?=
 =?us-ascii?Q?QnjkU03CW98mQkJ12dn9NkrWbMB0y8BTqZPEnYDqkDC04wk3dGx9mCyAS31w?=
 =?us-ascii?Q?rqo3fVDtrua9RZm4G2pm2C+ZE6FRHqZiUbxupYMvuO98ws8U12e7Wfc2dkPR?=
 =?us-ascii?Q?pPFkAd6w/PWfwN5hUPEAjDnUp/VBBccMrQRPW1pK0j4KnMH3rpvzJzftvlJQ?=
 =?us-ascii?Q?p1p9APqDa1y2voo3oPTrjKhL1rgOsekO9FL0IUmlM6mHtWC2fb6qmDFgl/AH?=
 =?us-ascii?Q?WPyLoQmiDMloP+ekBWlgZu5LQt9wX4s5vEhCNZeUXqPDtB0+sWh/9XUdkjz3?=
 =?us-ascii?Q?0WvP9rSD1P4Q2aRAvWoZrLHxK4F/3W4dr+0Gb7t/iL8S1PnwlmmBqwBYTywF?=
 =?us-ascii?Q?h20x2bWl92a3/+3FxMDDpJnFmQW++QTAyjANQ/SL5NyNq/GNIRRhWYOEQnnX?=
 =?us-ascii?Q?rKUxuAdnDeZUI4x8qHnv08AvXFtoHARlhOcpe64IGhzApPlLqOeU3LIGtXZ0?=
 =?us-ascii?Q?RnhdptWddcQN4mZUqwIBHv1xmqFiQRCWz6Rj9+BFRGjatQkBlsJjptQXAhe1?=
 =?us-ascii?Q?AuTxbk2urdSmjUwHRmEK//8X+6WDO/G+hyiTh35EM/iTaq9j1wVIHN9eEXrq?=
 =?us-ascii?Q?p/UmifKYopnaRRCngZoY0fXE/EryHzteN2RHV483wp7RShMtIrhskTA0fCA6?=
 =?us-ascii?Q?rJJa4m8ssQ9oMOcXf2lqucgPlFoF5BkKZfqhbI8zLDNIlXrynjJIB4bWtuYa?=
 =?us-ascii?Q?dQuUGIiIjpb0a42TUzSjEdj391Ca1vS8nakacP8KoEM0Tm3A+MbSVLTqm2pZ?=
 =?us-ascii?Q?csThvMobaNzD/51/Eh5qv9qswAYndpMQDbeSUG/IaK1ZkvU8dv4AMWKm+ksw?=
 =?us-ascii?Q?g9cyHT2a1+jKbwB2fCYOnDaw+kHOqbM/3uClXnBMLxb9CH4zsuu9t0GlRyXx?=
 =?us-ascii?Q?mg4PXhziEg34Z4aT+nkQTKpI/+nkBXXg7ETBstTD5Z6qzbunekMDxEz/pQCg?=
 =?us-ascii?Q?isFXeUiBd08tfbwRuyIgvSXqZ8EgiNg+M56WUTc/xhVrmSEk+kltLwt5+9rW?=
 =?us-ascii?Q?BvBON+UTmJt2caJO5h83FkWd3JVQhS5X/v3WBkjKPEePiSV/fIF3sUvhtGDw?=
 =?us-ascii?Q?l9HIZuFu94aUib6TfmKTjNIhh9sgiIOBqygrOs1f77l36aFVlCbVnckfd7YI?=
 =?us-ascii?Q?6D2e4BKDc8yqALdBN2Qv6hEn1oGgxBbYpcTqLYjoCY1J+4RfbFnz8s9xCuCX?=
 =?us-ascii?Q?+2xVaxbPTIURg4kIsl7AOsIzLL/2usFgmau2Ab9mQToTB8r5fAiqs4IgjUyw?=
 =?us-ascii?Q?CEh7K0MRcfMwG7mAh02YKmH1+PWfX2lfkC8PaUcuNnT+cBxs/I1nNFYdrhHN?=
 =?us-ascii?Q?7diD7r+hnPef//euJCJZGw8aYdUc0ZjJH3QMi61GPOwDCrTp51CFj7EDZ8IY?=
 =?us-ascii?Q?LXQ/shGZUeCa2UudffbIS+qjK3hsaz6U1I1Pz0YFLqfs7i1F6cLblE2nieB0?=
 =?us-ascii?Q?uA78btQ9XkSbBPSuiRySoG8cuvnZddPXvP3JtCOKpYHFKQYSw56yv8GCXhBB?=
 =?us-ascii?Q?sFgzGZk+Zz+JWzCrFzBeHrZzhlJ9quznQdzgVp7uMDNP8x3gTtrHv/a1hK+8?=
 =?us-ascii?Q?4rG4zQChQ96dQV7RkzOW8IgFR8bnLnkDpOckQSXGlBo87aIk7UadaerCugnu?=
 =?us-ascii?Q?f7N2TAM9V6F1bVjtot150Vu9pt2WDMgOVwhhJ6nZfFGerAE0D85dLK7qX4kc?=
 =?us-ascii?Q?5+J5OusDTA=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c6e9bd0-9be6-4d21-1ea7-08df647f510f
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:10:09.7959
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nazBBfe946guOqAjBZg13GmIRgZcxqjMjJrwlFw41n3Zrh6p5+S1QsxSSGUAUJyJximhBRt6GnWzQpma+LvdQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR03MB6538

From: Tze Yee Ng <tze.yee.ng@altera.com>

This series enables higher-speed SD/MMC modes on the Agilex5 and Agilex3
SoC development kits.

Patches 1-2 enable SD DDR50 and 1.8V eMMC DDR (DDR52) on the Agilex5
SoCDK. Patches 3-5 bring up the micro-SD slot (regulators plus SDR104
and DDR50) on the Agilex5 SoCDK modular, Agilex5 SoCDK 013B and Agilex3
SoCDK.

Each board that enables an extended-read DDR mode sets its own Cadence
SD6HC read-path tuning (cdns,ddr-no-lpbk-dqs and cdns,ddr-read-dqs-delay).
The soldered-down boards use a read-DQS delay of 96; the modular SoM uses
a smaller delay of 24, characterised for its longer board-to-board SD
flight time. The eMMC variant keeps the recommended loopback DQS and
only sets the read-DQS delay.

The sdhci-cadence driver changes and the cdns,sd6hc dt-bindings that
define the cdns,ddr-* properties used here are already merged (applied to
the MMC tree by Ulf Hansson [1]) and present in mainline, so this series
only touches device trees and can be applied via the SoCFPGA tree.

---
Changes in v3:
- Agilex5 SoCDK eMMC: reworded the commit message. DDR52 has no data
  strobe (HS400/HS400ES-only), so the node keeps the controller's default
  loopback DQS read path; the previous "drives a real data strobe"
  wording was inaccurate. No DTS change.
- Agilex5 SoCDK modular: add gpios-states = <0> to vqmmc_io_reg so the SD
  I/O rail starts at 3.3V, matching the 013B and Agilex3 boards; without
  it the gpio-regulator defaults the GPIO high and the rail comes up at
  1.8V.

Changes in v2:
- Dropped the "add DDR50 read-path tuning to sdmmc" patch that placed the
  tuning defaults in the shared Agilex5 sdmmc node. The tuning now lives
  in each board DTS that enables a DDR mode, so board-specific values are
  explicit and the shared node stays disabled with no defaults.
- Renamed the tuning properties to match the merged binding:
  cdns,ddr50-use-lpbk-dqs = <0> is now the boolean cdns,ddr-no-lpbk-dqs,
  and cdns,ddr50-read-dqs-delay is now cdns,ddr-read-dqs-delay.
- Agilex5 SoCDK modular: use cdns,ddr-read-dqs-delay = <24>, characterised
  for the SoM's longer SD flight time, instead of the 96 default.
- Dropped the "apply the driver series first" note now that the driver
  and bindings are merged.

[1] https://lore.kernel.org/all/CAPx+jO-_0AX6LQ8ytkXbe8YZCx7C1dN9Po8et97=xQqjQ-xJGw@mail.gmail.com/

v2: https://lore.kernel.org/all/20261223052150.441213-1-tze.yee.ng@altera.com/
v1: https://lore.kernel.org/all/cover.1790151203.git.tze.yee.ng@altera.com/
---

Tze Yee Ng (5):
  arm64: dts: socfpga: agilex5: enable SD UHS DDR50 on SoCDK
  arm64: dts: socfpga: agilex5: enable eMMC 1.8V DDR on SoCDK eMMC
  arm64: dts: socfpga: agilex5: enable SD card on SoCDK modular
  arm64: dts: socfpga: agilex5: enable SD card on SoCDK 013B
  arm64: dts: socfpga: agilex3: enable SD card on SoCDK

 .../boot/dts/altera/socfpga_agilex3_socdk.dts | 35 ++++++++++++++
 .../boot/dts/altera/socfpga_agilex5_socdk.dts |  3 ++
 .../dts/altera/socfpga_agilex5_socdk_013b.dts | 35 ++++++++++++++
 .../dts/altera/socfpga_agilex5_socdk_emmc.dts |  2 +
 .../altera/socfpga_agilex5_socdk_modular.dts  | 46 +++++++++++++++++++
 5 files changed, 121 insertions(+)

-- 
2.19.0

