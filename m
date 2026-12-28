Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798420219;
	b=NmrseFcAWpSgMd9I+tkM8WTacyf2HLga3VHiYLkPrwVpzCeT6Y0wa6RnmOgghrGd4P//
	 iRXXQQUpkJsqYlEB53EBo+bRDHCab/qIfczzwpPW1jy7pg/0TDCVJzMxFQ8V6E3aTIvsE
	 tebUHIhmMTglzs4LrIAtouc2lguhKBFuvPVYksf3tbA4yz+loeJxns1LYyiD/oDQAitCq
	 qpktK+w7Bc6zhaXsfyWooBZYK1yCMcnfKlXpOMJLyS9wHmhKj5spKvE37IVfBcFacgHE3
	 OdcOPif45BBgNs7g7pnHnCP0zfT41C3sUDyefBBrhQQjPTUfBtIEAddKowpuh/qPowQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420219;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=ViuFX8D+5IwIzoa6lhY2TbGYi5IrUkU0qY8vdOGmuMI=;
	b=h3maLmcC/AzyZei6HoCIb1j7tjqmsOWrXlvIqxvKXxwrna0aIQzDDblh7x7Y1JMAcAtI
	 3djW96H5nKUf+2rokcqb4dcg2X6LIy36DHVsxZztbx0nJo1hz7MNyv2etXq5BqokNahbj
	 d3UvGrFKkq+BaMl6uTmAqpZEXkXoaAps41LeU1swDUqJxYPxWi+QnVI4YWkgQTWGGiOqI
	 ETJ6G0LaLUHSf7sHn8ht+byudqUpKpta4t9XLNfkqZ2YOEjegzkZaKltumuqIb3A9K4ZX
	 Y7QhJS1QLtaBAK7hp2OupiH99xTjwMRUKpy0GQPbGDzMtxC5OoPyAJF7/H+3jDeilJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=jOS6GfGN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.71
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012071.outbound.protection.outlook.com [52.101.48.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866D3606A32D
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 866D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=jOS6GfGN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XUilJ72Wc7z8wnx2NtPkU/0iHLohzQlhTdxZQPA8AgqdNHjd0jh6ccHM97FpECYJ6coYuJ6A0rHf84QItwxrG4rNwKhhRLMeRAg7YpgbeeAsEDsQNseQ2V1dI82arcp6gCkxZCa3Or6pYn5ofUAs4mDzwuHYKdgHgNtAPj1kuZICedDjqq1gcNqo1wQcj7DgsEPz+xEPcFMP7OqIal2h7/1b5IMdcJpu4bv2Mn6H98Lkx/lJgccAcB0lFfs2E9Xy0F3/5dlcwugkAd7YFp+vQ5+Y8A0peIv0s+xf2scdur2wN+9KP2vqUcs+0XE0CnbZQ6o05rVIqGcuhapIL7diRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ViuFX8D+5IwIzoa6lhY2TbGYi5IrUkU0qY8vdOGmuMI=;
 b=MuW9cKjKqit5gMAuVXSAy/fms0KpCFh2MKFoRbgeaGRLX8nSgNewidKu5EFatDOFUjJ7W0OY5UIC55y6ZUIJaAxYlfYdCSWEmHrgA8RtOEoS6gMvI/soSF1R5XdO8pQXJX4foR8RoZSEhO2FtI8NWp2SvZgIDdTbZXyT0MApeiUa4icuXk2Pg5/2vUnTO+vTy2CV59l/TYJ4PcRK14tshup955cc1OvTOxBB8vo0CATej3KdE6ZyzqP0scUWPHx8GE1bbzVTSrT6d7k96GmechDDp6HRniqxiIuchhM+N17nr4R6rvti0MI+dLL8H+zVEiSyS3bW4byXzadtfCY2aA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ViuFX8D+5IwIzoa6lhY2TbGYi5IrUkU0qY8vdOGmuMI=;
 b=jOS6GfGNRfIWwuxuZ7pgO1Z+LJPaX7WgQMxAwJ1EM5d3OsVcIVvheMSIKblT7mCDEntxszXAygSXLHl1uoQIL1TKhEkktkI+y1VIHbNbCbTQ/F2mGdCaNvNJ0fXzSsJzdQ5V7lkkeZM028W307l3aSo7n7gqBM9r3okZZdrjfooaZTeLj+tT75/OK3msLSusupqVzqi1GxWXkx5CBpwC7R2GSGimO+JOTZXGBgBMF0hHzwGLbYQwmnpWGEpMeziV3NpowLQICrWoWzcazznlmiSqS3X3TuXr96rWP3zEeJIJAlLoubDGOG72lWonolnP89x88G1wCkm80r0AyQn4Bg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by CO1PR03MB5667.namprd03.prod.outlook.com (2603:10b6:303:95::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 01:10:16 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 01:10:16 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH v3 3/5] arm64: dts: socfpga: agilex5: enable SD card on SoCDK modular
Date: Mon, 28 Dec 2026 09:10:03 +0800
Message-Id: <cb959ef8c056f15e142617f991d79aea04a71c6d.1798419244.git.tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <cover.1798419244.git.tze.yee.ng@altera.com>
References: <cover.1798419244.git.tze.yee.ng@altera.com>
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|CO1PR03MB5667:EE_
X-MS-Office365-Filtering-Correlation-Id: a8f4f157-ae59-49a9-16f7-08df647f5556
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|261223233116899003|366016|23010399003|22082099003|55112099003|18002099003|261026140227099003|10067099003|261021121427099003|261022075727099003|261102123227099003|261021123027099003|261009223027099003|261022105027099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	yPvspx5mc6/GzX32cYpLO2WoOlv58MPpYhCWUsnvlXcMlwXjPTgzZo8a3zBdPK5W2+5c565uc7yhVPxQyitVHYRCxVM6H46LmXbHna87StA5JjLSFTbr6usRHAIJLZQ2AQfIIffP9IJTbfCQahoY+u3Jh6oPq/b1a5YYq5IxdhmnfNuF1eOTIeARlcbHEaRD+lBjniNJUMKFiEJuIIaJsUcohqoE0X5iVH1a7Cq5iHJ1VpDcUZrEHoL2zK+9aUMB2+WcRvIPqJHp31XmuN/p5mSfIDE+G7Z61fQQSViYHFxDELXlbjxDiv3CAf6dadveAy+g433p+OL0ICZ36Uh5nYy/6TfzzHZga0HIOzDpMGHHT82yYSNLfMXr4jsNdrkdQHX2iBv+FPicVfGy+6tmrDFr42b+DfX8c9CUkLg3ENqQkmhyBoSjmmDR5+8Mxk75oETGwZ5aJ8FZoqL4b5W8wxNTNBCuBRrBlkkezZsfB0WxyC6weJTC7gwbTd6KAJ9i5wizVEEeQcXXaozW859gCcjJ8MGCiWZETCQHcQvvucwcxq7ctB00RB4xUh+B5KYL3O3vdGbUJOi3voodwCXdBZjNxL5WGZflrxAHja5V6JBKKFgjANLYoZ8ScXnw5OKxqfnV5KbeA5wgpGFfhClmJoK/9XptHFTfQFuntO9W9+c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(261223233116899003)(366016)(23010399003)(22082099003)(55112099003)(18002099003)(261026140227099003)(10067099003)(261021121427099003)(261022075727099003)(261102123227099003)(261021123027099003)(261009223027099003)(261022105027099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vPKLDuw0fovmmgU2SWnWNK3jLqCs3YKzIm085aUxRNrC0JsvwnYw37Qu/Ezq?=
 =?us-ascii?Q?eiBep0mFinBHEn34BalYeOf7ECOBjO5VQb2T+ELIRhCUGsbeMrFcqGZgRuiV?=
 =?us-ascii?Q?i/9MtmZvxZnzWFLy7yQh6anPOePap17JypBDcywGZ6YGJGdNNmc/DmUDNEdR?=
 =?us-ascii?Q?ZJyos9PuOg7fb7kR6X9fVIk0h2WzNNNow53bcnya2KTB3Qz7AOGOoG+FKHJw?=
 =?us-ascii?Q?xJ6sHKLNOUZ6SXoP574BZxZ6fbZBnVjZAjq0Mbne4TR1b6LfJjhOuGbByhbz?=
 =?us-ascii?Q?AE93qLhCYAviX1aeIlFaGPKC3ZUl2CZNIP3DGzowgEW9iHIK8BHzFqxS8/1s?=
 =?us-ascii?Q?LugUVU38W9+qWFWhxAmyfad6JVyZIqKYorWdAYlcJIahPCff7MchJmftyH0W?=
 =?us-ascii?Q?RRZbUumQqKZN1aQixRj/NqOaowizoJro27WDxuL6PnlvTjatS4eh/u/mNZtM?=
 =?us-ascii?Q?nTqTzDVmIIWA5CT2yqKxM0qJDw4Sy1//CmDngL3IG7Rh4ZJVcPBALKmwzC1N?=
 =?us-ascii?Q?P5AS1DIKzfhc/0I+aozWlgItuMjqY05SClRjzkAGGZ21aAf5GOgb1h4xdvSw?=
 =?us-ascii?Q?BJnhnpYd6GiEwGg7W+b8jiyej6CLV4v6ulxFPiqn8VBQaaGjr/1E11zK9ezM?=
 =?us-ascii?Q?cYJDOt4Qur+LfFZo0HNp1zvjRdXZu+0sCKF7y1xIhjB7a3anMcbRqUMVPzMC?=
 =?us-ascii?Q?Xay06SGIL5k8AEmqkcktKNq3xilvtie3h0nJK87SzrhDx8UpyZjp+qWZHKps?=
 =?us-ascii?Q?xhVOjb9J6C3r5fmSq7Kb6Fup6zJhGzntPSai4ooNUbQoZdhaixY2G+hBrylD?=
 =?us-ascii?Q?Dgh/SIqIQPSEGFSHR7BMAi5lklnQTQhfVw3GP+Ueu70pn5CUSdzSFGpEeGyg?=
 =?us-ascii?Q?IHhRQMQsoR6lTAwChs9uCooFYU7E/v/nagn+mn+c9y8AWv3TgyEBHleGQVX4?=
 =?us-ascii?Q?MAj5cv3VExjrYwUVpF6CdElau6rWejihTwigcJdTA3jGnlsFiOySlnwhPQby?=
 =?us-ascii?Q?Gy/bZijxggUSKNBQCsQs3Hgj68zR599kAMF3I1ZXHR75n4HitCpAp1H6FI3b?=
 =?us-ascii?Q?0WINRSjfzrSMBY82G+PvVSRO+K3SmJ0ON0EWU5tPNVc8c16a/X1cheTLi0Cj?=
 =?us-ascii?Q?pr/pCJLxknZ8IcmDcZ2Ke4CQYCoMGWg9THaF4WnCurVaTdEDOGW2ceqaZhsb?=
 =?us-ascii?Q?+9VCg8R8OhzWbAxBtTwsAvNxNYPV9+2yQimnwZwAQ22VFyu0VWSiFWKwNfZt?=
 =?us-ascii?Q?Z8MxqRQYXgttaLHfRTYmdv546+e+NQ4jrxGsg/AVHrEBo9f1iRlDyPmNt7fA?=
 =?us-ascii?Q?RNMWJUDxP/AOYQarRRAUd6e3V6mCiw/0Tq1AEtF1scW1YjdsmzoYm/Mo4sfo?=
 =?us-ascii?Q?GyqWkfoyVm+eOGy3RNBNISoXtZg2kD7LFaKccM8BG7RVvk+IfTAa37elOQWw?=
 =?us-ascii?Q?qlR154tYzEZLmz0YSe0ePg6LxagnUBrwXkEbtJ+36kZVfGrBApPQjPoBlJ84?=
 =?us-ascii?Q?+9AMkAwHabz6c+tUO1GYZGAWkTL4cP41bU9b16L3WmbS97J4u5WuTrdCa8Me?=
 =?us-ascii?Q?0XZ/y3YR6B3n680olWpGKsqYDqCrCU+oqmyyQJdhwEWu7l6J5EqCxb9aP9X6?=
 =?us-ascii?Q?8Vcr3tSXuUT/LwQGUrARoI2qRnJ/U0w/jSzmLCLw4v3m5jGsC0aiMj66/GGx?=
 =?us-ascii?Q?PU9Spgnox+jReVv1XjJyknCVyqItDQgVPZORNWXe7gAr1CTOLkYnlA7o0jNe?=
 =?us-ascii?Q?y1oaHlqnSQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a8f4f157-ae59-49a9-16f7-08df647f5556
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:10:16.7980
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cKQWw0OfPlhFQZS4uf0gLbbtuvbeXFn9dFHHfWticYKTTVhRhZYe5rHdvOYeLlf69a5l0L4OMooWj+ayvNr7og==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR03MB5667

From: Tze Yee Ng <tze.yee.ng@altera.com>

Enable the micro-SD slot on the Agilex5 SoCDK modular board:

  - Add the fixed 3.3V card supply and the GPIO-controlled 1.8V/3.3V
    VQMMC I/O regulator driven by the on-SoM PCA9535 expander.
  - Enable the I2C3 bus and describe the PCA9535 expander that gates
    the SD I/O voltage switch.
  - Enable the sdmmc node in 4-bit mode with SDR104 and DDR50 UHS-I.
    DDR50 has no CMD19 tuning and the SD bus provides no data strobe, so
    select the fabricated phony DQS read path (cdns,ddr-no-lpbk-dqs) and
    centre the read eye with cdns,ddr-read-dqs-delay = <24>, characterised
    on this SoM. Wire up the vmmc/vqmmc supplies.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v3:
- Added gpios-states = <0> to vqmmc_io_reg so the SD I/O rail starts at
  3.3V, matching the 013B and Agilex3 boards; without it the
  gpio-regulator defaults the GPIO high and the rail comes up at 1.8V.

Changes in v2:
- Dropped cdns,ddr50-phony-dqs-timing = <0>, which the merged binding
  no longer defines (the driver always derives the phony DQS timing);
  the SoM read eye is now centred with cdns,ddr-read-dqs-delay = <24>
  instead.
- Set cdns,ddr-no-lpbk-dqs and cdns,ddr-read-dqs-delay on the node
  directly instead of relying on the dropped shared Agilex5 sdmmc
  defaults, using the merged binding's property names.

 .../altera/socfpga_agilex5_socdk_modular.dts  | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_modular.dts b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_modular.dts
index a2b707ae6e9e..2867d701275b 100644
--- a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_modular.dts
+++ b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_modular.dts
@@ -34,6 +34,25 @@
 		/* We expect the bootloader to fill in the reg */
 		reg = <0x0 0x80000000 0x0 0x0>;
 	};
+
+	vqmmc_io_reg: regulator-1p8v {
+		compatible = "regulator-gpio";
+		regulator-name = "sd-bus-io-power";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <3300000>;
+		gpios = <&expander1 1 GPIO_ACTIVE_HIGH>;
+		gpios-states = <0>;
+		states = <1800000 0x1>,
+			 <3300000 0x0>;
+	};
+
+	vmmc_reg: regulator-fixed-3p3v {
+		compatible = "regulator-fixed";
+		regulator-name = "card-power";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &gpio0 {
@@ -61,6 +80,33 @@
 	};
 };
 
+&i2c3 {
+	status = "okay";
+
+	expander1: gpio@27 {
+		compatible = "nxp,pca9535";
+		reg = <0x27>;			/* SoM expander address */
+		gpio-controller;
+		#gpio-cells = <2>;
+	};
+};
+
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	max-frequency = <200000000>;
+	no-mmc;
+	sd-uhs-ddr50;
+	sd-uhs-sdr104;
+	cdns,ddr-no-lpbk-dqs;
+	cdns,ddr-read-dqs-delay = <24>;
+	vmmc-supply = <&vmmc_reg>;
+	vqmmc-supply = <&vqmmc_io_reg>;
+
+	status = "okay";
+};
+
 &osc1 {
 	clock-frequency = <25000000>;
 };
-- 
2.19.0

