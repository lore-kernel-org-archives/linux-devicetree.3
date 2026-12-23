Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798003319;
	b=M5noAt24n9DJhLJMHdHPrM3IPPdnGkcRxGBFcjq/LEdArFgSE4j7C7ZWglvNrDibeWVj
	 zcngN2KDZd+BQBUMnJr3Lp3yzhuSY9qksVI83mLVRzBzIWr8/6yplCbniUg8UBrNaZCFu
	 MX2orll377PhLG8cTSD2IrgoLWdtGyxLcyUf9ja975rUhng0K4SqwPoZPs1FnD9gX9YQW
	 p8AzN+D+G8K4kKGbNz66ZDf2R934qa9UUgZ3byg44Z1SOQFvZHR6JAfSO+Rehy8N+equB
	 AypHihO29czx5sRv47CPKJHBCUr+/M438hg9L4sBJdVa3S/lXsYkIQPF5WGgSomYqhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003319;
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
	bh=2RGDjc/mpsANon9aoOlfo49thFQT4vfgCrNg5d5ufJw=;
	b=dki0+aVQfK2Uv+INjFNFDJbQSlDCrBF4yUb8tGGu1sebWiZHqI5gjwps7b7H2uNUlIcm
	 +Y9xNyPweo8sQ0huDt2X6311tEClm+6hq1jMvKZ0dSvW3qJa1JHGkCytm4nKQOhG0TkBm
	 n7MNCXFtEr6vzwhSWKqqxzZsAF0BFpPqPxkqZvIPCyncgrAkUghvuT6z+NP6x/7h3JM0h
	 BYdC4ozdGG1jkm4dQTSc/t1zEAN8wmMwppIobvRotNO/MkH9jTnYC/0rE/f8HmLqhEQp0
	 n9felxAc/jW3wGEuwinkfUlZNjY3RWDaBcK6uOT/Lb1JtQ1WP3eB2FI1UsFH/v3SzvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=Asts+sQ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.10
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010010.outbound.protection.outlook.com [52.101.46.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B622606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B622606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=Asts+sQ7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qs3h4AacvCcMWhQe6Ff1rO1qIgXZnQbm/nrZ3dTfLp83yQS5yDgm0qa1uNitBnGZGr+wgxuakviNV1LjvteeF7Q9f6vGyrNIg5SZ/DLymdjpfJOzxcplyBgle8OzbtFjy03siQg9aLZacUldpnoe+gWA9TK438fQgSDpaVWZERmSkslMlKtCUwZghZLQuL652vAa0AXWUfmTsTHx+6qSzQ44tiZFSEBquvFDNWneo4Sso4hYclBIwoii/xo6lsc3u5Wc1eXIfEp1Y1LIB4jyAKzrPOQ7z0Zcb7hG33yb1n5g4oXJwCEptbA4rw5Af4DHUoCIzmYpgRthRGkD7sxd+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2RGDjc/mpsANon9aoOlfo49thFQT4vfgCrNg5d5ufJw=;
 b=BhvcvQKSkPH6K/0Mkd1xvB3pmh4s+ZKJ4fajxJbI8MLyFS5e7nBFv911coig6WClur1HuZsIJxSI98Wwe5npHv4rMJRnyRCHVUDY7bRcxpaLW62sQBladua2Lsn0mxxKk0zbwV4WxwpfjkZTqXNdl+RvlI1pOCtv/i+YcO5ZkpPavDEcStiPwn1rpmlRD0rXitS+S4UfpBIHPvaauHv/ERmqbwHm4WpLp5YI5cxC4LWAz2Sopil7VeDCWiHBP+ZgKCF7iBU/w1GXrpPLltmi8Lpw6aQ7+wv2pNqi73w/zw3cEO72/rxBiFc/6bTUazSN6NtHVluyfv/V8yPWwP0+2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2RGDjc/mpsANon9aoOlfo49thFQT4vfgCrNg5d5ufJw=;
 b=Asts+sQ7SFxnkFiLBgy864po8R0hpUyNFuPt1ahWqXUpVPsarGYNQtpS2Bxx6FfGwvIjVrqR+FtvkEohabznyCPW6wp48nDgcszTUbpCto6ZYUJ4V4zqkZxqiqo+ndcuhPIEaCe+gCDiRtcwosoO+T6ap6CkMeObEOjSq+UNQYw/i7sV4och94qTTF+tasnaYppdJYoWlPHmIyoTxg8KRfzwwbZB7u5zhg7Aa69nHY7rg4okCjOTn5kzEomQKm+t2vZA2eylQN7uKT3vO7kUNqgUR2dKgLzZcf2il+NJJvNP7SHZFdM9fKi/4Tw8YEkyWbOIZunL8DxJzLl8GTgMZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by SJ0PR03MB6237.namprd03.prod.outlook.com (2603:10b6:a03:305::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 05:21:57 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0731.009; Wed, 23 Dec 2026
 05:21:57 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH RESEND v2 1/5] arm64: dts: socfpga: agilex5: enable SD UHS DDR50 on SoCDK
Date: Wed, 23 Dec 2026 13:21:46 +0800
Message-Id: <20261223052150.441213-2-tze.yee.ng@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: c5bf91c7-ed02-401d-8c95-08df60b4a9e9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|10067099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|56012099006|11063799006|55112099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	j9BgnzUKnsOtL8uWbmCGo6GT8CFe/+XOKJoIAKRvIDE9m2N3bIRhlxp1kB/l8ch4F+qhEvvYVRUSN8eQRRUOK1tYKy9ea+iCmynjAv4XJzb0ZfyJAuRdhXJkoQ221SGVLpeN5YDaPwqJgQbSV8bMxtaKvI6jL6H1U/D1HZMLYRkrWlbjnnVN0RTrB/PzfjGF4QdcZbdnXwoPXkS0aZi6Kiam03lhfCP/H9tgqT47brFTVUrnZ8DAo7k8rBbqdFiPe3masA4LLR733faHU649vFdz4Tyt3mH4MpKzp+lOzJItEfRw+W1m9zxH09sjURWZv3GhdG6IMsqcFMTlq74AHWUCmBg8jegy5i8wy2G9fGs6tD08egOIIneBYoFa0sqmeC/A3nqWlcM4UKEiZ/pmdZzeGMyBnGxZjnve64pHWb3X3b+jKAq//AOYBGrkB19AgU8ODus3TSiGJV+CEtmD7gqhF9Z1LTwQ7MJ+jNbt1D5QHDXy16DUFsxhKVNp5Npx1h4eUauU15q4DHaPQxYjYzf0o/hm5uGXq0JzFlrys7N/X2krEZZLp8VdF0JZhDgqSIpiimWzE9UusW9gKvfdcvLbh2DJiC5OCdC4GTp0zVURxeSMaqHuw4/HRThZr6ss3O7meNT2ggxcOcKXTF+0J7BL57SyuY6WLvZZrKRV5P4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10067099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(56012099006)(11063799006)(55112099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?apfEWAb7aW+CQeFTg6T10f8sOMrnw/SYNNKB5egA5927W9P6wgIPLmBrCFf4?=
 =?us-ascii?Q?zT7qCy8QNIudaF/ZC1gYLvVUWF8OWlP8F4ntMsWXVZhPEmpJpBBjo2rNqpsk?=
 =?us-ascii?Q?hePQ9OrWsYddxRki4iQYzLAdV9fV7Ywin1v9zR+9RikYWt5Mi7R2BJZkzajY?=
 =?us-ascii?Q?T/wp4WBhmS4Lp0ec7lWOI/f91i2NonDfwlS7c+fmCoUZiqQYnnrnMmbAHAJl?=
 =?us-ascii?Q?Dk7bekr7NBgxDVVOP6kSXwUcy/fUi7zIDvJQC3D6aciY0aJJyvEzzM7TGPtB?=
 =?us-ascii?Q?6mDGfFzW8V9YPGJLzU4Od8Fi85H+IiTJxFeppmrVPoU4LV6IqOGA/cG5w16U?=
 =?us-ascii?Q?/EnbwNUstN0OXfPk9tFxiqgvzGpm0P0Nnbd9OZteC1F6bbG1tYacBj4b62tw?=
 =?us-ascii?Q?zoXqQnR5Gi3vXBiZRSFet+CdhNfL3c8LmXfYhziLuXS5xo9eMzH4aDbsp7nc?=
 =?us-ascii?Q?K4U1rHcEWzsHpUGRAvo/mFzCJRFMfXJwmTHnIlURm7pZgwzfWi6NlMJVZoBF?=
 =?us-ascii?Q?nKekNCZNDRbv+EtAyCAlLr15x01y5lKU75BA06CsMA0tCS/RDKwDsA8SgpK/?=
 =?us-ascii?Q?O7EY8hmeJrOBcBr8aExMLSQqQWNgzpyE9JFWLW9K6DJA76Yis8jvSnZaH7QI?=
 =?us-ascii?Q?vf4NmjfGrp/QuOYt6r1rQtF3/VBun8CwbuQ6fQKVQDhL18v07IvExeQ/o48P?=
 =?us-ascii?Q?18o/d4XIJD7T8ESmDkbX6O7zirCs+S35O8B+hvzCyAsCjvUNymake52N1uhU?=
 =?us-ascii?Q?b1zUy1LL9Y4d10UsXZmA/S16MTwo6aVkPnpXy5OYTnE86CdyMCRoLYxgmLX9?=
 =?us-ascii?Q?HfQBfalBCix8iO8Adn4om54CEd19Nhvt++MggOvQSi3SI3wGLIlCvt05TKT+?=
 =?us-ascii?Q?BvZ3UqulBQMas5R+Ojit88aYr3h3pGzmM2IrAQDp/Ktpslyj8yg9TtZhVoyX?=
 =?us-ascii?Q?+zKBKeEnDTnEg9TSUyNSzucY4PQLfsc4J6uywW5XqEdNLmsBHGOwXzeW/1uu?=
 =?us-ascii?Q?guN8jmVoI+cOpVEeqzuDCTZLmFk6K1vvPI9UZy8WW/JhISAvrIojvT4s7Ohi?=
 =?us-ascii?Q?VY2XQlJwr898c3sDU1xPZD2qoxb1fH5K5VwgGVqMZEr+hjL59AbT+ZXmPjdp?=
 =?us-ascii?Q?UlcwjHbyrQ9UL4CK74fDON8AmDvHD+xLWxRFycVB90MB4KFAKwboaRHrpmKr?=
 =?us-ascii?Q?yVx6EMgDIgFJ9vgKHz7f5LrSqA1J7HdAuCN7nvgz7Yx+yKCvtR+Zw59tPBu8?=
 =?us-ascii?Q?AucNO0N1Nu04rkQMfQhPZwb2rwxv0J4ai6KnbuEfKfS82/VufAPbVfFI4kUB?=
 =?us-ascii?Q?FVPvbqUbq6YgNGOsPcPtjFjGZgqh6FsZKIRlQg5aZ+/Q7Nhm4aSCFsmRs2dt?=
 =?us-ascii?Q?L3WoK9msfHfylnJXojMuuY9U7ya6eyJGZVrIEBlcCbfCDtps7rCizwZ+YzjE?=
 =?us-ascii?Q?Gv4bba0wFWB+oT2oS6flHhwrKlvssX5/p/pkWi1Ms1CRwdQVV4Zid+I8T9fA?=
 =?us-ascii?Q?Aoi9Xlnr26faUcAhGavAKR7fGRmfykAY6tkSu+Jv6BjbCzGhHcxuUMUWBsdF?=
 =?us-ascii?Q?1T5NNcgpIIvh2K6aR6S1Ej9SiWMC7oL/IKqe2xWZitRxegVYR2MSp6RXP2Vn?=
 =?us-ascii?Q?YhUbptA2MIQiHGcpFnWv/BIf5Vx1M9Xcwd/D9QccqxVjftbNltdyIentJzHL?=
 =?us-ascii?Q?cWZiIj1SLeGO1mbGk0HZKZCyLXHL0+KredQanLb6G8hXQ71JxCvnGXSKoFoM?=
 =?us-ascii?Q?jbaCnZjEnw=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5bf91c7-ed02-401d-8c95-08df60b4a9e9
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 05:21:57.4440
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JEkfSOBk7aaoP3HOZ2giw/iPlMzHMHQjGeuD0viFUpCh1O+zJpFU+kgZsrNiXw1nPuTzmjgd74nDQnXXbnROtg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6237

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
@@ -63,7 +63,10 @@ &sdmmc {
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
2.47.3

