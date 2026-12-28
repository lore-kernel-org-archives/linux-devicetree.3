Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798420215;
	b=iZ4wFgaitVJ48+ORkN5svUbra85+L6JlstUGmdYFRkKGt/S1D9zJ9bh3dMhXaa+vBhFM
	 GzZt826VKCi767xZ5GKMuC3eW3j9WLpeABT06ghAPKSCSKuS9KMmqnfawXDdTXOzW/w6f
	 ezs1ZFk4/7ioissczNsDl16LftHz33jdamXdnXrzyIlNzsELOGw9ktUbowtHYU1Xujx+Q
	 pLL2lKAGRAPz1BLmSLZwHMZRFwBw1UBPm5HhapXhj8otJYfVax+DRMpM7Tfv4NTuMoYbE
	 SM0Hb6qgjcVYTLAlQHrlV9tNkNVeW1uLK37HoX+TiIZCReJyPJM0DAgvFqOxGF5oYZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420215;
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
	bh=6TTkwdzPrnKAaT7tzAzrPL5ebe7lJzwOXy5MQ55ElUc=;
	b=dlysghcJY2YQOKGxGL4NUr5a520R0gw58qvYWn4STcJGhj34k4ppcHSu1xh23tzN9Xu1
	 ce4SLZr2YFPjQykQtjvpqPmHMXVy3U4Ics+4u0sw+8PhxaPzvLOgAApErgyyCsQO9F18z
	 bRqKOP/mlAhT3LIuTssCwlrKte34GT6D6v8cbr5eh75RVGsAgXxmKKaNm1pPsstnMwbCu
	 OnawCYWnBBtRU7IxAeBy89WbiKNqXsLvBriuSo9Ry660FzU6e19apsfKlOku+FT0frROd
	 A2ZJdakbL3kA6BRsOPs3UZDubjUFm8FVwpkbiS+t7Ns6IO0B0twp9VPNRBs7lUIZAag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=GE2E7Vgm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.64
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010064.outbound.protection.outlook.com [52.101.56.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A76606A32D
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A76606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=GE2E7Vgm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kQFI4nWeYsw7nRcFwiKv7bvl14pgAhB3rFDWIU5bQo9sahYaP49HdG8cFFZWT5IAH9RrtswEc1kF8AVyYxPkvfRDcQM4u2fa1C8KNPV2AY7dCBb+Y3a48R9eg6b/5doH7Q4zH17q6VQhBH5TF9XQTNGPBRK5/XKetafqahATdo06VR953lsc+lq8RbAVUUGZgjfIODp/HIWPpoRSM3IR69cUpylDuUdR68kXWhTrIvVaLIb3h45VYZ9x3dwn1gcEw50QTC1+KRbHciaisvWSScufNr9UjyemXFsERM8vMP9iEYHyPX423ItBaTGisrS+h51h2bsEK+8KNOfqEiVEUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6TTkwdzPrnKAaT7tzAzrPL5ebe7lJzwOXy5MQ55ElUc=;
 b=IlD7z9dnXBeyhCl3uoqZ13gqRpPCq5loqeYIeH3uTy/r+LcCuNqcVw49kTunzMRgRyrxmDEEcOyLg7v/Sr6iJtAr6hf3MBB2+h/n6QTwKv2+Tn9GRobBT/95neSSNM7KJmWF5yfQxzEauBeyquJp+7mF6omGQS03Lmq6YpancIWyBKffaFQ0epk8olAhmBPnp4LSno8mKHs1WnXqwjw7AzGf3dg6kBk8FMl72JanVDC6tuuRPea4NF8Fv+KAfKVvqcjUhL7VLho298+0tg0jtWgVFRkpLDBlbboCNUAdU8axvXDS4pj64KOjzFHFnEYKNBsYScP1BBRTQgQnExOErg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6TTkwdzPrnKAaT7tzAzrPL5ebe7lJzwOXy5MQ55ElUc=;
 b=GE2E7Vgm+BebD825/taTiTnIWBvJW43zItrntk6s3tq5QOFboTzKe+TrtNHWQjiZA5ixoHKwKmoYY/SUUDkIw32XvvLzRhOtbE2tAyejLtmKNYXbEzqfTX6FZHGszd5H1Xaon7k52G3HomGslKBtGkFFGd0wMgYAM9MaiUdzEG5sghyZZ8+kbPT6k64m4IUj0VNmAv7FPgZkc/fB4gLgw6f/xxwxmPUIEp64piUQgveoPmmI4xTtiM1DY45L7OrnJi44m4pnpDs7agD06Wm1OxOJkEC0M9MNKxdOOevtwkN38f3FDANlqQSLXR4FCc9/VwZHxTrFGHSFBfL6F0rCrg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by MW4PR03MB6538.namprd03.prod.outlook.com (2603:10b6:303:125::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 01:10:12 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 01:10:12 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH v3 1/5] arm64: dts: socfpga: agilex5: enable SD UHS DDR50 on SoCDK
Date: Mon, 28 Dec 2026 09:10:01 +0800
Message-Id: <1fcef5c1b2527e04e2edc888ca21e494252c93fe.1798419244.git.tze.yee.ng@altera.com>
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|MW4PR03MB6538:EE_
X-MS-Office365-Filtering-Correlation-Id: fc577e88-7ceb-4d6a-1656-08df647f528f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|261223233116899003|23010399003|18002099003|22082099003|55112099003|10067099003|261021123027099003|261009223027099003|261021121427099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	0g83uBJcWPA1RseRk05KCQ6+Wdzd2Nao8Njz+1toLJOjDMhK2EmO7jrAzwfIX3H7sahEc+sVI8cwJ2aJkS5E5OqKQjNNdHA7imLyUoIe6CoYnUgGqWDWRgxiH5ZylW0xIliEuixWbb+frytPiyuLxD7bAagp/wz9nmlhj6GSIY7LWNIrkImFXziSmqvHTNkuiXYrZAYiDFFeJIRciRxwoGsrAesvB+mBVFt6MnmhYyouukmpDpFvvzB6fwCdLManFt87VodJ1Szw97qPDVUBMw1NsjoiFJI5PsJ76QOakHPigNWwbmXTDhj89YopsB4l06puvK81UgacAZuttq4h7xla9YPioiWQjWWgh7225Mc8jpdPShECyaRvfdSjLRqUKc/WCNn2LTO0y/foHDMJrCo0XPH/y1HFJwEruYseg49KqUDXFN7+W0pHF8Y79fkCcmWDJIdml0NxyHI6oHECrK9PFmj7ouzEFSKK4QoPt4RR3FV1XeNMEuFNt3GDqVRbbYvi8l/rMcxOkFJEtlOqcjdy/eD2PWQpwSoRC2Jek1oBUl14RJYkc67g6PBe1HMp4Pculh2nJnEyLz+PMLsIy3UqIFwjm2TIzcNydA3+4z71ebuiHWYBaSN1IF/OzWdRin3w+5tcuMUPV31wjm/RFbFgd8mmi2TV3T5raMZMPcQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(261223233116899003)(23010399003)(18002099003)(22082099003)(55112099003)(10067099003)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?n2zzpouRddDDyhmnI+gp5gZcMRKOLd97w2sZ5IkCRsHCXVto8i2ioDDpxkZy?=
 =?us-ascii?Q?P7/6KXolwzC5vS3BYuT0OUxxOu1Ew/EGsHbvr2mlmnE3EQnow0jdoOoa6bXz?=
 =?us-ascii?Q?/8SzfEZUwqA3D+uvUSsMFDI6/z7g8RvbOqZT0O+G4SKfOXRmUTCMfY41Zrpe?=
 =?us-ascii?Q?TPK6zq53ZM8YDPOJSzCadHwREofOMzMV5v6981tNPUDrJ/wrxyBs7JniHwRD?=
 =?us-ascii?Q?7qQJ1bJIN+l58i81wPjSJOR8FGVjv5spruCBA3QRJ5eahhY7DKAGRCUfc7tw?=
 =?us-ascii?Q?J/7e3fcRymjW4myv2wPGGGx/SdNy/STtRXeDHzMDjutrUi1quUvfPbKqddTH?=
 =?us-ascii?Q?+I9ref0rVYgWccWRJAJMdMqYcKcfxILLDxMkjhZdGHHEph+6xvspnRv3Zfzu?=
 =?us-ascii?Q?oUhgKyi2m4oATKx7oreAKd8RQ8DeoNPLIlikmHpAuU5xP0iCJfWN/Fxz/Wut?=
 =?us-ascii?Q?930iVEH0ATgZbqgQN2S117g8h+V4X99dDsRmw2PrwQC8tbtXobpJhZHf9IfA?=
 =?us-ascii?Q?ege3dvN7/OG6ZnE+YcGg/ms1FxmuvD7ClQASGWmPp40bzwI/AunJED3JXiYF?=
 =?us-ascii?Q?plGhscmgzOR6BtaonNWGHvvj5x84T4ZyMQkKjCAn0qqE/WGJsy4x8P3wa2qv?=
 =?us-ascii?Q?MiUzqiibwMeLL/b8ZvPdNYL2yEjlAexjtX5mm70vg5KkGJRZlzactYfeSh4Q?=
 =?us-ascii?Q?xxw22okghMnODY3//8W7V1G2LBejluNGW52q1iEDjFs/C21/LAbbSt33gtlF?=
 =?us-ascii?Q?3CtcopgYfJ+LUyxV/wr5Q2glyrNZGLdGpXGRXKBJlrQTlw3s3YiTkHck3TlN?=
 =?us-ascii?Q?3htwD9cMCXuQm8UOLUo1+2SYW9ILYyBYTV9FWlg0ReUPuDibmS4Wwmz/ZZ7I?=
 =?us-ascii?Q?6WWvtQD7UqSAdWnbEmQcVsp4cW3ypMr6wYLVnzSdM4A0pzqtonvuhpGBLFWY?=
 =?us-ascii?Q?9s0vh39Lt1jhCJMdiNXsP2xQyA502ZLcGy7SqaiW1ycd1bLlSsyUFaNNp3en?=
 =?us-ascii?Q?WZEBDKbHRMxLW169lkYVK+VzDp3/TA7ABuF3Y9tzMbB4KCz2Sm90fmBYf38C?=
 =?us-ascii?Q?qWmt+mC+k/HD4qIQuSvyh97rCGEev6pGrIYdDRtVeHo/xeYzoOcF3h89VbI0?=
 =?us-ascii?Q?AfB44kxcWEMHnyes0lsKLHUBKfnBLeSvcdiO9DTZhUKB/ZzTPqnWftQBgkZH?=
 =?us-ascii?Q?9yrtp3wmN41g2wIeRNjeR2fFPQuQ6l/zDV3QeddjNOCOpkI7sWBB+CcavDrh?=
 =?us-ascii?Q?4B1kdfHRh+rfuuc077ZxpSZrTnspPqnpPY+vxjEXB1uA+69dA4qmVqCysx+A?=
 =?us-ascii?Q?O9/n7KA+REVpTIgO9qi46DO7rLsdvcvxAcNingWDqBqiJkeYp8hki4dTnCcn?=
 =?us-ascii?Q?DOHy1r8rnuyIu9SmVg8eMHo9zAUB4xpavPnJDjaCVzZjU3Y5HXZVxtx4W56j?=
 =?us-ascii?Q?6tH2sZeZ7GpRcgMJcrKiLf/WNuZS5Dzcit5ucGazfVYzhsQrp0O2CUdGdY9s?=
 =?us-ascii?Q?aknZ7LKK1pDoMJ578BYn5FlUGqNXeyn0KGG3DlhLOJlZ7vkEBmgEeHVeTnhQ?=
 =?us-ascii?Q?psLz2I9s80zAlj5y3m5+P377eZ9i1k+bhHS5LfQa69m1p4dLj2GH3XF8aW+W?=
 =?us-ascii?Q?SpcvNlRJKzV62xAEN8+Jsok2iu71e2LVWwjdI4LcSGeciLZTO55+8cJjydcR?=
 =?us-ascii?Q?ORtfb5zQpybFla4fqD+29xNJuYnUjAcpg7x2R3Tp1DOo9Nigi/LdCy2VmtiD?=
 =?us-ascii?Q?wZH/57N5dA=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc577e88-7ceb-4d6a-1656-08df647f528f
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:10:12.1903
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KcaIPdLLO5F1m4cs0H9rCAzKGcUb1v1aG1FvBpovjHgmpKnGbGYCdKp3vYeOUe/8w5FDHGGLm+Nj0iN2CznPZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR03MB6538

From: Tze Yee Ng <tze.yee.ng@altera.com>

Add DDR50 UHS-I to the SoCDK SD interface alongside the existing SDR104.
DDR50 has no CMD19 tuning and the SD bus provides no data strobe, so
select the fabricated phony DQS read path (cdns,ddr-no-lpbk-dqs) and
centre the read eye with cdns,ddr-read-dqs-delay = <96>.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v2:
- Set the DDR50 read-path tuning (cdns,ddr-no-lpbk-dqs and
  cdns,ddr-read-dqs-delay = <96>) on the node directly instead of
  relying on the dropped shared Agilex5 sdmmc defaults, using the
  merged binding's property names.

 arch/arm64/boot/dts/altera/socfpga_agilex5_socdk.dts | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk.dts b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk.dts
index 5f3eb96d038e..97cd8f89dfa8 100644
--- a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk.dts
+++ b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk.dts
@@ -63,7 +63,10 @@
 	disable-wp;
 	max-frequency = <200000000>;
 	no-mmc;
+	sd-uhs-ddr50;
 	sd-uhs-sdr104;
+	cdns,ddr-no-lpbk-dqs;
+	cdns,ddr-read-dqs-delay = <96>;
 	vmmc-supply = <&vmmc_reg>;
 	vqmmc-supply = <&vqmmc_io_reg>;
 
-- 
2.19.0

