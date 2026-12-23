Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798003324;
	b=T7c5lVoMWjL0XkDRqDDWVVw5rEf/xZJ5w1kl0IVd6b0PYKhDEGfGQ4zg1JKtcuq5DCWg
	 AFGrX6FV2rZJZsTEZ24gfSaRmIYhu2BTDiABGxzo3uhJTxHE9Vyr4l8nmomjGUqyMmQet
	 AwqLqFyDfp+W8dN0FAt5e/i+2j5+jucFxkPUgl/jUk8iwUrAqmPCizKzgJcQIFC2KTgIb
	 IjRHRNjDjYhV4ndTF0iGsqYv/EjMV5+Jr9uBzL1qBILsc7G5AfnjRRlQmNCi3ICBCKSuE
	 9uUnNlIV8B/W68XSb8/SyP6JpY8LMgtXdGbbKysFIIBalxCjSwRWYdzyMdkwTDs0HGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003324;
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
	bh=zeW5ocp+55j15BHN73IQa6VtNNd/ovuQiuVJx/R1bqw=;
	b=pp9//sPK9yHJ73Do2vp1rIqAwt8t7N0VwSf5wXTIVPENCLwGusbMgDGTCmGNl/O2Jxqo
	 tZG9EhSOEEoxNYekpP6h2Eov0NY/q2C9rtfu748Go0GYZ9FojtBVRJoA4JVQ1WpWB3ozR
	 oPwEvtxXY3f0Kl/4RhpNCDoBFxg0b3UtsRGFUa9Cerl160RLn+NNLmDNsjtWHg1AjiQSZ
	 +fFQtiM2y430e9+bsanNNNHu8RytYf/SEqiXlm/HN0yykLWwAAX74oHsZLcSplTIWJ0IH
	 JIQDlP1HoX2SOrTW2iAxudEUV7K04izhviIn822FbBUZpGq9wjqM1nb+CB0qT2+ztdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b="dw/hORHz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.5
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010005.outbound.protection.outlook.com [52.101.61.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B43D606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B43D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=dw/hORHz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MxPuys8+HnUtqbsp4Uf6HQrXl+YaUcxZf59o6mVdtJfsUYyyv9rdjW+tjwrE6GrqXSLVvxLJ+zXQpZmQfRSlc4XSkEAJNky9f4uFmKN//3Cet6limwb0613X4afw+QWXPTiBfnu+QDYbjUIyhBArnq1JbmCta8ySs3w1mNe90aUW9Gu0TtkfEEM350ePtZG+bvnFGEdCGaqmMU45iN8rFe0U4yf7Ra7E//7AO6hXX8lfxk1XnGHABeP44QRnlam7i00aP+anJ0VR6deXs7jCx2SERUfuWa77m9kvVIeMGwfgBcncHM5KOXsRMQ8FNNP6F3Crx+iHeQyvvJdRVLG8ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zeW5ocp+55j15BHN73IQa6VtNNd/ovuQiuVJx/R1bqw=;
 b=Ytij6pzuJLJYtbQuYKIwE+qJKDAlPsiaftcHb/zekkarHZLD4UoXeSrhAg7xOveFZ9veJVqCmrHHPacQGT48LFBfTEictUS46mcnAZPy62XK4NUToNhXQL8388B9lXRMA645ZruM8VYHL8SaKuz4xYTIWtX/3AJvSehW8v0viaBZan+6eY+sWdSCkxG1hn/NKJ0Xdow+63oGwRvJjx7WnlRlOkEfj/uGptX81gcFmnVikSQf5k+zdOdIb/oinCpyImlM6t8UWWWZPR+6ia0+ol/mwCve3KVUQ+tcMwh6NMCzwQHrcOitQpjgkDKs5+Ki2u2bhmTmuCgb0wbQ8PQbqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zeW5ocp+55j15BHN73IQa6VtNNd/ovuQiuVJx/R1bqw=;
 b=dw/hORHzcNuv74vbuyCHJ7l6OAHjwyelyHm78rLr1hq1Mn5T91bqYJBFpPRmXxMTv/B06M+aH9GwSl6nGxGHCwLB/IgQ2XIWJpaBy+jS66J3PK3BtLLGlmGuEiJEB7PPXUlqzUH8aLfMYRXx5OqyI+E9PdWCID85d15t4fzKK2lPBqZvj5xbrRqj/TrrYbXQxPeFi1abtAYXg357qxWLci3VCgIBDf0PbdxDCNJWY0Bh2X4hFzcHd63smHvWyFRRp44uKYDa+qo1OzVNQdeTvwMe71fD3K3LPxtjjakVPZg9sFWpZjSbVZpuCT969WKrIvTp1zowpBbHZhEy+3pA0g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by SJ0PR03MB6237.namprd03.prod.outlook.com (2603:10b6:a03:305::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 05:22:02 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0731.009; Wed, 23 Dec 2026
 05:22:02 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH RESEND v2 3/5] arm64: dts: socfpga: agilex5: enable SD card on SoCDK modular
Date: Wed, 23 Dec 2026 13:21:48 +0800
Message-Id: <20261223052150.441213-4-tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <20261223052150.441213-1-tze.yee.ng@altera.com>
References: <20261223052150.441213-1-tze.yee.ng@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0051.namprd03.prod.outlook.com
 (2603:10b6:303:8e::26) To SJ0PR03MB5950.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|SJ0PR03MB6237:EE_
X-MS-Office365-Filtering-Correlation-Id: df13f312-aa03-40b4-68eb-08df60b4acc4
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|10067099003|261022075727099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|56012099006|11063799006|55112099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	CI9w2lQXltiDHK9oZ8Y6widkJc6V9/t7zB4tg9WcMMIciHGSdQ4a+qMCwwz9kfiuizw6MQCecV0YelqpPPFDjmCZKKxWA14YrP9GZnIdDSkxrwQe8URXoBSHdj6xNFJKgoHqO3K8Pww3eX6eOnfS0rpH+4O+In2lNZWHyVYH1c4JeSjm18iQqsa35qHsAL4i77oAhOD9y7MKMMCgxUm2mB+W4SxhbOMLFI4MpfhCl7T8L7gGunTP0xqeF15moHxF97nPsFgznzEmYW9Y0XFzLxHcVGH8m5v2K6A6WMwjN4sZRWt5kPvv3B2KvpQfgSGc0BlI2Gx5xa0Eibjx5HejatwTE0ToDZDy2GGPwnMTwHpGk1tiQ2Z4IMO6dBepQDSCdFmTz11pjlbqet0oMeGDrwwuE+UHTdvX3i6x8pSrPGzwovFNK1dhJ0e2ws3r5A2/h9Z/ExgEOkWjotLe40z+XY//KDMxpOfDAUzUrQvEEhbeQJ3vO9lje5xX3+R+BrBlzpja6us8Gu9RizM8ecB047r6fdh6awpfkCDPbnW3QFIq7GxelK6/LdcysCly+1hRnbIBRHiCvaNtH7Al/BK/a6PZ1N+TV0hhq4fBK9eYKTxHPCSsTcU1IffQyKXuNsVpEl+Kqe9yH+WIG4N/IPTl1Tzxf6/XC0H/KIZtga8oaDc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10067099003)(261022075727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(56012099006)(11063799006)(55112099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QN0Wr98GNAvYwtNZaUjxh3wPirGYr0B0mQUPOlx1Lmb/L6zRIo/xkWGwqku5?=
 =?us-ascii?Q?0u78W+WnWKuzTcnlS1a8qpZ/CC2agRTocZvgZc+D1AZJVl2wuoaqpLfBRVxh?=
 =?us-ascii?Q?jYcsDS2rNYtVNKQEY6tkty5D1bxZ0zUCKW1U8PDdza08BMNo2BLRi7Rf3X5v?=
 =?us-ascii?Q?Plth8AMy/qDlfelqXdrAOhX6BURgqrll1SMDcA6H/LUt6b7s9wCK49/z9f4k?=
 =?us-ascii?Q?i0Z+PdvY646O4q/yLjMTkyRKTGsLybSj4xFyvNITMCavmpdiV26phxJ/6Vv2?=
 =?us-ascii?Q?dzVxVQhdTkDk4iI3LE5ZHx8TBaOPcyWRMPexsTCNKXQJGjqcIosqqpRS6FHb?=
 =?us-ascii?Q?5wl36c1fmdztZHymPCweVEtBo5phquUqCuJLz6Ammbi2Uxi/5BOpQ5Ge/jf6?=
 =?us-ascii?Q?S8bju2JR/iEt8PJGj9Kd6c5xw0OwCRpZ6eEsPV41JYZ9QakrLydPUNLWkmgZ?=
 =?us-ascii?Q?q66I4RHLO7mNf9Cs/LHvk6zeU9qmS77IYuMKthWJAZ97+Dpbr13o6JmphL8i?=
 =?us-ascii?Q?8HeJLvtiODgbQLADaRLYH6RPpneasp9IMyt/BTE0nYmZoVBX2Wt/B2hNa+ua?=
 =?us-ascii?Q?G6PxbLsXUtaNBaSWLm/qTYDcWg5VoEN/rh6ZajoTvsUZ6R93FInkoEqHKl+w?=
 =?us-ascii?Q?K2KFkVdI03x5ck/Q/BiPuEDi/0Jw4jkZkV71c8ZIZ0e6ses+f931JCwHz2WF?=
 =?us-ascii?Q?z0xRLBbUx6WnQWTcPNJW0e3CgEmMBkBy4s5RUUFuFBIZ7vogmqfC/rv1OtMt?=
 =?us-ascii?Q?D/isI1GWxi+4joIZ9iMjr8qiLKZaTcmgrBAfZ8qh+SfNppM5HWsIxg2fO/ya?=
 =?us-ascii?Q?F25ImFqAZjn9eMOMvBj2rZwk1XlU8eUX7ksm3h9xou0hsTwKFgZAPibftGqF?=
 =?us-ascii?Q?aL9B21XmeuA47TlG5Ji5kA7H+srtaojlYvvoEcDIsUVdiHYoBnfJ6ClSG9UB?=
 =?us-ascii?Q?LS5IbLi6Tn6VkKON1fiAKKiRv7CwiXzFeA1OeLYB16ElbIjNOKTjYUYdfk8V?=
 =?us-ascii?Q?RmSaezDOUrQnKxxV8NxbUUPymS326wxFhuUOaQXZX3mYSupND6I865wVRvZP?=
 =?us-ascii?Q?9Dbw4QxRqImr3kQaNLMUYv/whqXS6MXZkVqZhQ0ozEM3LCwtc5rTsSQiV6pg?=
 =?us-ascii?Q?XT18pZg3DvS9UdSataXdBY5mEuilADAkgyUiMarMY6i48RMRhGxIRx+8AVhv?=
 =?us-ascii?Q?v5fnCLr/FukPijsVpYX++LDHHB/79EQTGZy7AYHMq6VCPtEHwadjBXBY1YZL?=
 =?us-ascii?Q?oqEQzzYE88lzyGb/9CWWefPqIlE6K7XHKnCE8QqG6YZkB118UcRIFr+jothv?=
 =?us-ascii?Q?drLSUx0gKo1dug09mvADCcbfYo/e+ffHcwlGqvXcT2ug2xE9IeT9Gwtm9Pdj?=
 =?us-ascii?Q?XIDX9tJQ34bFOTRa+/XNp6Hr4UTmdIedGMJe477sCXBpWBbxeI9sHOhx4qVV?=
 =?us-ascii?Q?edumq98RFn2oiKyoosSPvCuPQPmEeW4UT6+oA9BYcOcqHk/nNPek2uQZklcx?=
 =?us-ascii?Q?CqOwoimTU8noHD/nrdj2ggPnABVqRdhz6GlKdr2xl2fBpzRY1fUXDkdaZi6D?=
 =?us-ascii?Q?LunSE2C2TSbkZSUibdYWtDl1I1mwFNPFEWWuTa+APxiwTXaqQw/I7V8DSCsH?=
 =?us-ascii?Q?ARIilz3H4RtOUoqANY5kR4G7gny8ANyPN1KIgBxCasaurLUu9XPCFLUiOPik?=
 =?us-ascii?Q?AFHbfrMe9KYHGiS92B4j5CcciHRumtqRYF7w+zUz60WbnOqvKdsjXTiUdLty?=
 =?us-ascii?Q?Y3+Zplqvmw=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df13f312-aa03-40b4-68eb-08df60b4acc4
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 05:22:02.1752
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2Uao0Veu2y+cdJ0hN3MbL5IFU9EsrFkYMgrSmRQYemlyy04g338SnyvZuy36PsTiG+dWTw79muYbvZJWd46FUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6237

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
Changes in v2:
- Dropped cdns,ddr50-phony-dqs-timing = <0>, which the merged binding
  no longer defines (the driver always derives the phony DQS timing);
  the SoM read eye is now centred with cdns,ddr-read-dqs-delay = <24>
  instead.
- Set cdns,ddr-no-lpbk-dqs and cdns,ddr-read-dqs-delay on the node
  directly instead of relying on the dropped shared Agilex5 sdmmc
  defaults, using the merged binding's property names.

 .../altera/socfpga_agilex5_socdk_modular.dts  | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_modular.dts b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_modular.dts
index a2b707ae6e9e..067599f33191 100644
--- a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_modular.dts
+++ b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_modular.dts
@@ -34,6 +34,24 @@ memory@80000000 {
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
@@ -61,6 +79,33 @@ emac2_phy0: ethernet-phy@0 {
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
2.47.3

