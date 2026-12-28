Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798420219;
	b=NImybOv5lrjqz7ZCPdUJAPEsljlVrWVFfYyXvBPZOWgb3fde5/vMU8uR1d9gxAJoEhK/
	 ygdYex7WE8OeIIpfk//d30XzdZ9xOTa8tr4XiF/lKWkStgcBoq7BP8XcTHpdrnyU5kjo1
	 NaWVyA1wt+REJrtxwJyPwVebbAZ6l9X8nYMvQs5hvQdo+zQmjCQ79FwzFf0G3YgpA2sTb
	 n2qkAtL4hdudQHlZh2nH1qHevctMxzXJ0OGKNZqkXOX039hRsMQW+wGrn+mZ7aXXqZM8G
	 mm2wE7uBewT0x1hu/kMy5KxCgiD4LyeO90P1xiHyh1tg+q1lRI9ZKDjcHSio4CCIXPw==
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
	bh=K4GpniA3jF6Y0BvV4E/cpzZ/uVUOqx+T9DIooz500xM=;
	b=H5oIcB9mClFf9UGegMQAeMCKvg/nn88jd+8BQhpVstbpYYkJ2sGk6+fKpVQS1y1Obiqc
	 8J6grgz3kKJgYZE0NdqrQm1OWSmnPdVD5DZrHL/cEFwL0zCYPuput3JlSBL+JIbLEP6L9
	 qc+CmAEDNGQ2KFyrtM2E8D2YFyK1Q2P17JYLLoT8O+v6p1RQIz1WW2BvPOJEcE/aWKOyy
	 1ZrvLKYxjCDvNHNdD0z+kYT4KFeRBf1A3+us8OyCtP6kAI/hCIq3O74/ZQK5WbEuy9GF4
	 s5pWfcCnNrJuHXB5DB9VSagGLKLxH/2kDmFn7+Zr5j0D641Xaej0BsKyQPR/yFBjBgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=NZUofoxH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.71
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012071.outbound.protection.outlook.com [52.101.48.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A89606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=NZUofoxH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kj++me4ou9YsI453KczTwJlQetqSDdyhgay0jhtuHKq/cHimXBpQvTqXETmN2lRjiZvFbB+NBRrmwzUGROS3fuZC35Ezl9KUty9ylKxf4O0d+qRjqMg2PjEmQFAD7/RI6Xtfuvlnslp88GfZU9c1uydSuvsrBVN8s7UV987CjIdQsfp0em8QczO4JaN41gcSkWEQf4kw1+ZxZylcqxCc/b8uSBjrLq46vcj1UvQ4tzKnOVsXsMbybV/N571Gh2VzTV9D7FtJnj8iTBuyLicJEtauUAIrl6jH2nA8CQID9XtzO/DC1Y6/7BKlJ4TRvR1MoGHwqd9Nw00tMw/YjiSvLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K4GpniA3jF6Y0BvV4E/cpzZ/uVUOqx+T9DIooz500xM=;
 b=Ck/J5cKarxYKRSJhcDHweqiBc+MK6hBZasOzWgVnUMb1zg1gLqau9ZBPBYwXjTYJT1xm87oufGoH0GZHFjtl9IBrZAVl9HL0dtNXIuH5t9aN6xqJZlSSpVwYUhvaxF8xblv0sBERfdpEwOx8JFjnPVv2a466vMCdNPmcXkgyv0ZVvgLB2LLHnXCLKrl/snEEVWR/59NFAqsdtJTzqsNaqTzf8qD0ztScXQfbo3/IyrwvzC6LHl+XX448P1ApP+mFQt5ZAZCoBaLJ8kudBjPoJjtExfDSWYbYqxQ8KN7QZQ3BJvDFcs7ik/4+eq2yiG4z8ks6bO1ea+B1SHFZAACL1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K4GpniA3jF6Y0BvV4E/cpzZ/uVUOqx+T9DIooz500xM=;
 b=NZUofoxHg2W4zKrNNdzm3w0WE/ArLWfRZIZ2/kiWu9c4McwMvmnmfeUGQmAr0ksY5R3KBOQkn0GrLMt36psF2YupISBbSZjY7MuOu0QYPN3yLZnigKcJbxjIo0wJbVG+9dt5K7aJWtQr3avqjfULY4d+BOvMjE/T6FEpvas3Bn3bKAy+5K7EVP05HwDNsg1BL9A/xJvLiAAB6N3DZtDeIRlyTUJAse9YokG1RH++CILWoK3ud8DUMRHIXfCCx4PoootAHA3m047kNwFWCsMKT6BQyEpawmj0qUhKw1dABpab8W4E/1IVdEm2U/CY81gtFxhexbi7rIAtkXAR/oazHg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by CO1PR03MB5667.namprd03.prod.outlook.com (2603:10b6:303:95::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 01:10:15 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 01:10:14 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH v3 2/5] arm64: dts: socfpga: agilex5: enable eMMC 1.8V DDR on SoCDK eMMC
Date: Mon, 28 Dec 2026 09:10:02 +0800
Message-Id: <659217ab69f605396542815d7cb9ed11be29f295.1798419244.git.tze.yee.ng@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 8496efb6-b785-42f3-69b6-08df647f53f9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|261223233116899003|366016|23010399003|22082099003|55112099003|18002099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	Fyx1rJkc6DVVeXEg2IH2ZCofh8/T4nQxTwOhzTE/OOgUcLIXHy19hqlGN7SFfKyENfC4USKbAGk5UkenHjbiVvKEiQ/0wcaOLy7p6s9ahQ0NaoLvVkrxLbjmq65jghJ5QhGnIlz8el6e2RY9y4omS2KtSJewRNH8Rb+WmWkwu6fYss2T4K6B+yypa1QzgwWhzZzYLwNnWBPLGA4IJMCE2OTIVJUTbSRkhPtZrmzlsLdY3ocDUnxMUs/r3mHzzbjYhrRkZqqve3iZnwgnxgMvbq+UJN3NV7Zhi97TZW4xgVAN9nbOKcfpTJopA+8g133IIHykRl8tuNTYSATnO+Pw3t0cBlUwicUTl37LKFI9aByhxk43EnVOTTFkYUS5AtAx+joMWaXbFLCm7Wb9YCw1qXd2ucYkd5dSBmDtCL0EmtjGKPg9OVXgWJ6XQJcf+ItHfJza6wntq49BNZWYMOz5DV18hl1/bX8yc6XNYwtg2GshhiZUVk5MTaZW89c2NYVHXVuAt2V2KbVePdL8h9dBurtzRp4OJXd3gxbHT1Wrpyz7tkw7+MSQbA1Qdl9MkVaNp43ydvmv6hR+e2ZRWafx71KkYcIxfhHxL+t4lHSEh3ju6AQi9C5bhq/l/1TllEUc8v2GiheQNnEiirZuddz9mtvnFYU3/HbADjzQdBFdlpU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(261223233116899003)(366016)(23010399003)(22082099003)(55112099003)(18002099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ODLn1Yq4r/C163UvaUtodqCy9Ob6TdEcbzD3u3r7dnoBBGtrgxu2IRIJHWSr?=
 =?us-ascii?Q?iALzxLKw2T9aX7xFxKMBHns/M8ObiS7rHnrqXnQETiEEiZXRA1j+DUYZkalC?=
 =?us-ascii?Q?EbhrKPc/iaY51kZVZOfofo7inRy9gZhoeUHKN+JL6hm2IeWnzScOIRUh5P21?=
 =?us-ascii?Q?SrqZ9cizrmYUWNbZ1AV09y4Ycw5ZWbkAKBPoz9Ue2lanJUGk9gXR4p1TQ4oN?=
 =?us-ascii?Q?DEvIsLBio2kvrk2/t5FYC/EMbtuJ1DkL6Q8la6D1BYnaaT6Hpo9UJoEdQ722?=
 =?us-ascii?Q?c5hyvWSwIlc2lAc9FIO7DMl0AIhNXbu1Ril2e5J6BCImDiZWLkiJ5B4TSkW8?=
 =?us-ascii?Q?XKJCkh5pgcDIOkq85WRkZR6FT6d4+KQf2cAZQUrEkgtP43bQzx2vYr5+k1BV?=
 =?us-ascii?Q?9VgB8lk06yyVWWOuB7RHhkfjBvlyNMC6HyoKCiq8MQg5LVfeuh9qXLH4D+Mg?=
 =?us-ascii?Q?ygwUnQaNsw2Bcrc7zuBXMvK9fcIXbaD7z6RGIoI3Ji+Ko7gj84GwBhnBwqaY?=
 =?us-ascii?Q?vLDrhC7f3T6CdpEShjNfy5bgKs4zcSwPAOniR17aXhZKaQRqf7rXkvJqBOku?=
 =?us-ascii?Q?JUZcKKFdhnoXDM7hJa26FBLX1U4VxX0/6x4REkDprFk884S+kQDG4gmbe4D5?=
 =?us-ascii?Q?cPE2h4hsSO+4a5rEwdgTxGz1hmX4aB59Nt6SzN8PEup/8QFdR1FKCGMUO3IY?=
 =?us-ascii?Q?302co6UYynbQyonYUQ7WTkT8mscZT5qsHY/kLd5GyW7zrI6kj/xEVzLl/gJE?=
 =?us-ascii?Q?YVYuIjyxvFJWOAd+ZgoDI1+9m94JuHkspkDKQRnKmAGeSeaiRm52VNYTfDxG?=
 =?us-ascii?Q?/K1izmuY2MUa3WBR71T4eol4mVPQOH/Qk4zpiPHtk7A8p/fBP5Vxk6uQyUEf?=
 =?us-ascii?Q?qtr+YWyCmqg48eoHxnDf9ipmZ/XaRFne4SlV4HDR1yKQ88el6B0mqb7zp+GD?=
 =?us-ascii?Q?PZmyLy2ASLvN5YPhxcAugj3ruFkS6WKXZmUkH2A76BqpGCU7qgIxTVo2uYFH?=
 =?us-ascii?Q?p2yo8Wto1M38Ro9lyRZ+rtXJBJrYpNAWgc7BBygTbj4CU+pcaUcxbcRij3LM?=
 =?us-ascii?Q?poQIPek05SDaN2IQ46eYB13jUyDcnBbrJ5K4vF+SFv8xGLEnVVAjf4YXiVQH?=
 =?us-ascii?Q?Jh6jCIgMUOuGNU/zBkj8zWCZemdjMH7XI7eFf4hZ0V41yMS0ai2STpGRi/Sw?=
 =?us-ascii?Q?tdq3f3if4cahgggwgd0hRZ0X33vLW8WsoaRqpsg3x6SLJ/n18tVfoixtmseI?=
 =?us-ascii?Q?HLxuX/qmGFi0ohWiJQ4vduH18EtQHHxGfJsPEIIhHPvcaOFlMFpuxqGCGzq2?=
 =?us-ascii?Q?uSlmm5BITEjW/663vsytVS2Tx97ElYhb/IT4YpzzE5bbXKfDCDDh/FJL6/bh?=
 =?us-ascii?Q?75dZO5CNpZuhQMJv068VA/PSQyqEJOlj+Qzm7zB4SQ3IqtBVI0trd/PYumVL?=
 =?us-ascii?Q?rtZSYYKZntLfAAiJg3RP6IDxZV7/SkWGXVBmBfiVZEFDXWNBWp4jLIOg9FpZ?=
 =?us-ascii?Q?CEAoe7f/uZUSEhzbb4+m78ZjUMsVCHwyE94dSDWj0HeaLQMlII9W1b58ckpS?=
 =?us-ascii?Q?AdNOzZSKOuEe9Ik5fCF8St3TPInIoGSPWhrFhUebr2ABOrcDEqRZhnHEzTti?=
 =?us-ascii?Q?AOETRLMMiuHvnvA13xOmlY782RNiDFNk3TJJZQhFD/BYVsAZCnZH8s6BDn2B?=
 =?us-ascii?Q?ZJt2TMlfiFR1zwJmBGX3ukqDnj/1tWcqD7FEipeDsMtO1tGBDgwpEYPUHmfz?=
 =?us-ascii?Q?KAOud+KXTQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8496efb6-b785-42f3-69b6-08df647f53f9
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:10:14.5326
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aA/87cWMLOW3tDoxSVCF58oMM5zQFx62dfhihalSzLprM3L70ImmbRkeIhVM5Hlhy2NMhRulMVZhD9K6cT3djA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR03MB5667

From: Tze Yee Ng <tze.yee.ng@altera.com>

Add the high-speed DDR (52 MHz) 1.8V eMMC mode (mmc-ddr-1_8v) to the
eMMC variant alongside the existing HS200/HS400 modes. DDR52 has no data
strobe, so the controller uses its recommended loopback DQS read path by
default; keep that path (do not set cdns,ddr-no-lpbk-dqs) and tune the
capture point with cdns,ddr-read-dqs-delay = <96>.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v3:
- Reworded the commit message: DDR52 has no data strobe (that is
  HS400/HS400ES-only), so keep the controller's default loopback DQS
  read path rather than implying a real strobe. No DTS change.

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
@@ -63,6 +63,8 @@
 	max-frequency = <200000000>;
 	mmc-hs200-1_8v;
 	mmc-hs400-1_8v;
+	mmc-ddr-1_8v;
+	cdns,ddr-read-dqs-delay = <96>;
 	no-sd;
 	no-sdio;
 	non-removable;
-- 
2.19.0

