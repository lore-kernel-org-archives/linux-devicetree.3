Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798003322;
	b=Zz9FVZoyyuZpou/VLOTXxZQMH0Q5F0IVifj1tdXb/nr0Ca9o6H8Q5Yt5FuZ49F4gTETI
	 SRDC1CmeZOdBejDmj9YEC0S3+7YS/5V7jfaP9i8sJ0yTbPZtQ94TKKTp/kh+sf/agHv81
	 lTu4/pRZOjf3KZJpuyZXmn4rMuBKbX/iDmTEWBNxK7XmQEelGrnw16a1Q+Km41hDbdwHI
	 9X6RMnO3h3lN7vmcsLCGVPohawt65i+cbOkiHimgFDDsHrUJrGQGbwmTTVXtXiGsdYYa0
	 uaCtA+G/vHyWO7g2BvmjYBOQfFEt8V6sR0AeUCftSk3VEkRnue15nqnugV9La8y0PSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003322;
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
	bh=B7aWdvQDxEkg8vE04GURbGowxepaDW8CXD2vK82c7ps=;
	b=X4NqqT/iwNOA79ypklAArebT7JLT4lXbLA2krjU5UKxEQgfg7sA6/Tr9ak+QdUEhjU3I
	 btOJRC8uKWO6zIZRQ4RqGAZ750i1uXVRldJSc2mFfeqk01esPCe4RcH7HI0LxgFF+UgVv
	 e8CJxj7Bn6BYSpqNtGepi/qsvYPpKLNrBt0whZQ3AGJVipN7T+OUT22QDIVKcC0U3XaIS
	 vebkX7DYKRIEiHVU2XoV/zC1JNXFVimB/aiuyyNgrMXA+ocRS2ajS5lpAeCCVnS+YSSju
	 TUVIUHhUyocHy0s3LEUiMKLh5aR7fTBfXEoEjxpCI85+5qR87WYwow4OpNIxyXDr1ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b="T63uJY+/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.66
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010066.outbound.protection.outlook.com [52.101.61.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CF0606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03CF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=T63uJY+/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K701pzmEZuuou+r6DnJOpjNYSMDnm+aelfE/YrrGknLJm9Yii5CvorDhUD8labzn6kZbctObh7hsjne/i9BMKKHKfKNJoxiqZKNZ9ZSq4Y3pI+TgavOkCFnsWkXwP90MwyJF7csy6GuQq2Yb3fA/6UbGLo+h5TdhG6iN056Bsva7RSHbyXTWoHKBql+bzPndXBRKnrRArZsfIDI2hGhFN04V1PxAqCflxBs6l5Wc6Gl+YwVBcPzDMEJ7vhVYcfSu6w6+z2casfBbQVi6Wox3ygpUmOsKJxYWp4uhTgy1rItt3q242hJiLJITcz0vk8aY5fTRBkUrdjF6vsuwYooqKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B7aWdvQDxEkg8vE04GURbGowxepaDW8CXD2vK82c7ps=;
 b=xJrVadIxa6jwI83S3++hNvu3Asd8mt0AlLi4P3PDIVOn2Lm4QeZRBN8lTBNIeA98BpixBl1ES1BXPpLRezE2g4aLy1G847e5CkCENBFYGQ0Ep5aVVwE52R3PoXmUoFHaDJr0NlZv5Wq+Ic55/kfBGoDhJ1dF4okMHqFzoj4fhRIU/XhANDoPoac6QUZ831n/9O72IZPMSiFuoZg1a1EtySXBRfBxhGPZ5mr7Vwv3BlpXhKfYtE2p0rpfD2lha3Xm+6QarIM6zyK5T93osWumvxrAnPFUF9h3cDIlPpgU30RtcbCjok3+NR3viQmLLHUVAR7LSG3CPacP4I8wY8ddmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B7aWdvQDxEkg8vE04GURbGowxepaDW8CXD2vK82c7ps=;
 b=T63uJY+/bhGdbwpKTpyojd+vqZ4YPyzqltk5TtW1eIncAsoAq7YUZsIIfUGSr9xIOmomCBVXFRtfk77O8wW40xauCRA5NSjUnPqX+vaW5vc6ozg53xp/chV/7w9xSW+BYTgMUFCP0oT13tje8LiMi6i8HHAqWQE5nBmkXiuyJmMmiRAbCTn+j8DlqNuYTPRTLix4uokhlZhlWIPh2CL43MKG15ctLCClpl/3nxDdiDZQYHoC+R6aetotNCDlH9uB9GkE5vIe2XOI7sapWjqMC3w9ZOjv5FX3AFyO0yOR8pT94T5zfA0Jmb3hjB3QI6o3Sn+wJnQoQqA78D+gtgE2xg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by SJ0PR03MB6237.namprd03.prod.outlook.com (2603:10b6:a03:305::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 05:22:00 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0731.009; Wed, 23 Dec 2026
 05:21:59 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH RESEND v2 2/5] arm64: dts: socfpga: agilex5: enable eMMC 1.8V DDR on SoCDK eMMC
Date: Wed, 23 Dec 2026 13:21:47 +0800
Message-Id: <20261223052150.441213-3-tze.yee.ng@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: cbca233c-bb1f-4a1c-275a-08df60b4ab62
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|10067099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|56012099006|11063799006|55112099003|260925021311599003|260925022911599003|18002099003|260925021911599003|22082099003;
X-Microsoft-Antispam-Message-Info:
	UqRU6LTcyO28DkjpFuv6XnD1fru2Ldti2i+JJoty+ALQeBuH7Cvz6zWz1sfMp4cfxrYXr2OlBOJeK4uT70UNzoMqTr/DiHT5QW9xLqe088JtWC4YefWihfNTEeFHbvBfwN4Rwc6PWF1mH6JOXMiCzlaskq5wzwubThdHBD+A7rfTJHcZOEZMZ7xVvqSQDupgugq6O1zn19bB197PYox9eFutOSFrwLUBdOzV0D1kx/YWOAsLLcNJYheQIVZw/Ocgs0kCwIpAFY4M5D7Gj4tuSPaqcO2tRoM5vDfr9T+VdhjksDFHeXHMYXVyXK8bV80Td/fTRQ/sOfF9vcLT+VI/CeeWPdJK+3V9qGDg603J19iBqkDIq/ratNfPngNG2B/hXLMqQn8UwlEkwJa3qHy+/kz4qAEhr12dIN4g/Z5IZHF9j+YNTGzL99AeguJSvZYSa6RW472a5+GJoqcrKZE/fCApjBAAUaEeF0qczA3VKf861jIk521w2ioy4CJ+SljGBNU9dgdekinJxMH7NjLUL9NSnECDRC9ilsnvUDSbQ3ir+Sb5FjXysCVkKdIs6ohlSfRPqbbYay5746uYh1XM7cNg1ALycgFFzdKm5pJONhjqRO3AihBIqspqPS33n47mBnV2HkgSmTrkfPGrwBX58HsHTYEDwc6chN7599Tt81c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10067099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(56012099006)(11063799006)(55112099003)(260925021311599003)(260925022911599003)(18002099003)(260925021911599003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4tZoFLQWsNhbHusCTS8Ep82Nr1RjWlliuUnGbtwfzz8u4v+GaecUl8GdPdYP?=
 =?us-ascii?Q?TIe5MZGpYXWF3kEd5gqrpXLGw77imYi+XsppnclLBzgNgeiBAwQqjZzdBSNd?=
 =?us-ascii?Q?R2+xw6UWCl2l4qmTpFHvujxGGZOMzZ2wgnVNVVOQuVfp7PmKLf0wz0BgRwll?=
 =?us-ascii?Q?OVhkBYxC2XWB8bqhA02rvKIvNPyH0zJ+Pg5OkfzjU1FKw6Mu0N2BK3Nw9OzP?=
 =?us-ascii?Q?uqrY25QZqLhuR4vdyMhTUQnQCnc5vMlkY25MQCtsjhv/7HL+1nNkftSGkSFK?=
 =?us-ascii?Q?RD/EsOgg6MU0K1bKnfryV76TUcthIcnJ65dcSsMEXczGdKv+Pw2jlCBo9nH0?=
 =?us-ascii?Q?FE9/MzLahMJ+kLA/w8pHLFGgg4zRUNbn4sgwhnS8k2M1mPqINtIPX8ndn1GV?=
 =?us-ascii?Q?ok4YuzCGFofm0y495GYYJuesDGpaaIOEtSzhjRm5Ly4n0pDk9jX4EFIieY86?=
 =?us-ascii?Q?QcBzaNV1Jxi/kUnFWmMfbYWgDt2CxzAFHA6TKLyQ4d2FLrNVZePkEZiBVinG?=
 =?us-ascii?Q?4UZCRMk2irjNCGlpyWHo13zFeNad81w7xqsi+qoYJLJkhdAnhruMOGQxArvD?=
 =?us-ascii?Q?niR+YLUnRL0DPFdGdF76ihI7ZrfewAXz/LhuSEkCvjPMnM/v+mzrqIoyxhG2?=
 =?us-ascii?Q?8QCWx4HuoEBW897GQydvJSw8G0Zqc2gTEvuIr2LJx8jZB+CovJAqhw6qeM0u?=
 =?us-ascii?Q?/+nfLY7/jqwgnXHo9gCFpwHTSGG5EEyCo5aIgIh/W67Lcuvghdx/v+gyC2ME?=
 =?us-ascii?Q?3XFjwZQYhAMsWpFGFKNSwqo8pMHgu7k8VbocUUDBNWsUYz8tCsyRLBkqU3WT?=
 =?us-ascii?Q?Cnb0YGwRynebfympYeYTvw59Zc7zBpcbgofJwIVk1mwE3dO886qtNFY45m6Z?=
 =?us-ascii?Q?Z3SkaQ0ZqLy73cpe8xCiQ7I3qQitwrsop+6tqmh0rEbxlm2LyomTpphUk2gb?=
 =?us-ascii?Q?I3SH9VydqO4aoWXUAV+c5IneRiB4dbCq6fOlg+XfNWN8ad9lZlLoe+mx9obN?=
 =?us-ascii?Q?iSH/WtjctZhKrFRaNVm3cH8at0PTpBG80ACkXJjOqpCdZkrC6VjrNt871VbC?=
 =?us-ascii?Q?bqYh9h4kF1ls8UGHn1TdZum6rCcp6daR4E8tggpxcFOgtFnI1As78sbeE4tE?=
 =?us-ascii?Q?IICl1+/3rz1iwFhQ+hTNRnPU4gPUac5CN1zHy5sUljh9hu36o6NCzMQ/QlKC?=
 =?us-ascii?Q?GIucdSdT1mHn6m8PFbmwdTsh2EXJNritIFHgaLyvdsQBjykpUssGCL2T/xUY?=
 =?us-ascii?Q?+W4vArogA/xARssgMsnZ/YLm0n2Tf/IOrSiG8AWmA+iSyVbFSrKtESrkNqBE?=
 =?us-ascii?Q?m4Z1th2TXnvHPo2l5xyI4ghi+PJUl6166cmRBBgiJq4FipqaG7jzHLlj3Y4F?=
 =?us-ascii?Q?wmvzoFWYprwIKMq6Vpt5+xSME4bDunsCPrCpvEhr17avns5ON2wn0sfu1cgK?=
 =?us-ascii?Q?j9MAKxIXouq8EjGOf665Xi9b8bjeQvw/bKcDV/6hQLhz9Ugr5aN3nasv3Mbg?=
 =?us-ascii?Q?iCLDLNmDgQ7WwSETGq+tp2Sk2wyGaad4Vfexg1mm1zHwUSH7wN1fK9+3URN3?=
 =?us-ascii?Q?vAUAEwp3aMhMfT9x+sTIOQpKMQLjJW7fcXjRaXczJsqhfjEaIJOrMX6DokZh?=
 =?us-ascii?Q?huAnnQbWVuOmbDThOTH+3CfHgt71HORYfDiw0/tJKlzXvgbfgHlNAfGzy/2k?=
 =?us-ascii?Q?y8MktA9eUeTTjKrU8llQDvAkMYXLMZFw9SQMmxYiRbVgCDq8ysniuuBACcSD?=
 =?us-ascii?Q?wG1fO4bjaA=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cbca233c-bb1f-4a1c-275a-08df60b4ab62
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 05:21:59.8715
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +wL69q6nn3XJisYsYiKFaVW3GoDo+0/qhBhXFWcM/bKaWiYPnLXnfn43d3pARFr6M5h39cJRW8MjO7/QmUvwyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6237

From: Tze Yee Ng <tze.yee.ng@altera.com>

Add the high-speed DDR (52 MHz) 1.8V eMMC mode (mmc-ddr-1_8v) to the
eMMC variant alongside the existing HS200/HS400 modes. The eMMC device
drives a real data strobe, so keep the recommended loopback DQS read
path and set the read-DQS delay with cdns,ddr-read-dqs-delay = <96>.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v2:
- Set cdns,ddr-read-dqs-delay = <96> on the node instead of relying on
  the dropped shared Agilex5 sdmmc defaults; the eMMC keeps the
  recommended loopback DQS, so cdns,ddr-no-lpbk-dqs is not set.

 arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts
index beb4f444c471..5652400601c0 100644
--- a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts
+++ b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts
@@ -63,6 +63,8 @@ &sdmmc {
 	max-frequency = <200000000>;
 	mmc-hs200-1_8v;
 	mmc-hs400-1_8v;
+	mmc-ddr-1_8v;
+	cdns,ddr-read-dqs-delay = <96>;
 	no-sd;
 	no-sdio;
 	non-removable;
-- 
2.47.3

