Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798003318;
	b=FpeQ75tvRQIwipW4Gdi+4lCl3YBPIs1d376ovf1OQz56EGXxN3+DNMukE/JoUtytG3ux
	 ZhI9FwAhyOQFCS4W4o/wH5GzQNwGHS+WWdTDC559sTvAHItoWnA4OeP/P4wOtXCcWCBMt
	 CVHz/woeJy8fvGNhVSkDkJDVy4Sza2S9fc1UflXsYwD1+bgwxkSRG2EXHgm/sJGyZrJgV
	 bBwErWkOMDldu1iIP4+Saxk/nwMsemoLtL5OjzShgLBBX02yAOTR9YJeNLrTPi8lhYcBT
	 nykt2M48rWb+KS+0rISe0npvHI2F0IFnYljS3LNIIBrXVFCcIO1S/xpLzMzyd2TW1aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003318;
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
	bh=jKW0DDp7PcqSVfoZSWG2Mdl4jCXfim13dro18pQ1dNI=;
	b=yU8gn3xxHYCiyHXO377hH6h3KVW8MZg7tFc+RzCL0xrhOAkkdww8deiEicAK9nUjq80y
	 m+VvpjvAah387QjVjC9bpyAj8M1pLPdAsuz1tWYGLubImCqyinzI8HLXNgFDzg/G0OJld
	 iAUisAZ6WAcskkGVZlcFaV2fMY54PqlNozrBXv8LiU2mo/BUjJwUEPSvlXdb8w2DSSYeL
	 EuhpUZ+eDqgQk6c4x6pp3KIt/51S+rpXq2Pwulzul0QEYk+T2nx+VrKwjqXEYyb4eKYek
	 +JDZXbRwwt5bq4qgcxE/leZ92pDtXG8hQXf49oir/d+n5ijpW4DswQYyohaRWTKXohg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b="HDDRqc/T";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.44
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010044.outbound.protection.outlook.com [52.101.46.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027CD606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=HDDRqc/T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d48pLVhR48MBi07Weu9zCFtNo9Ov6pe67BfMs4gZ9Y0jXuEmPFNqhJiuDxz4JEt2aK10q98dD1U2bLKFJRhuGSmYd70FgGtibXUR1fLs2IVpuO1xBZeNGE6yjITdCbG0uwpxiQhpcdFlZXvuA5tVsJeTGRoFms+lkRq2vzPRVS5mCPwcggg8aOMdqQouQ771T6ScIiNbB2RFtq9rFywUN+ohZ0oIsbFEugdt1vTIfYblYKwNdNQvPw4WIwyhSwfZqhQYRtW3i3hoD9MhbLILQ2lymrSU/mbkB5Te9Ne4KcMs9opHSVrDhwo7tkVlXWSzXjXGGakCJiUZM8hR/PLleQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jKW0DDp7PcqSVfoZSWG2Mdl4jCXfim13dro18pQ1dNI=;
 b=LBednf8J2gtCOkd1hhQPYRfyn0o16ta3wd9mCynbbwxaqutoMOYNOFd1Iu9H7sLNtHeBppva+RDY+EQgV4bhfCweDwjqz9gt2Z9ZV+yuFLqxNYq/aXREzxRJC5Fk1R5q0kNX9SC4PHAXyd3/SV42OaT4jcnvL4P4kRYjOHtcBHXfTKLQM4vPPzlTqVXkG1vRpWrlBKi4H2JcTuAU7Hn+CF/Px1xtC3C6TgWOuTUfOP34kOQc6dTrtt/Q2aGqg1jXU5XuLU7yKTbtW4u+EYh4cKK+y7HrWdSY6AunHaDqyUkhkN19uy7wvuybf8lPXj5H4BbOQ0X6R3NBW9RwntCY0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jKW0DDp7PcqSVfoZSWG2Mdl4jCXfim13dro18pQ1dNI=;
 b=HDDRqc/T2udS0v/dZTVjYE5kOE5KeIfr0KAaS0DHqF341orLUt9SGYpG4yeBid/pqe6d+kspcydhTNfYfWt/FY7l/6ykYXrjTXcDtvfMQlMydh/9eGF5Un/QZyI1SIw+G/7IsU4UCRsqfQvt/hNCH2mn2+HY6SF7qsAtRSYcozx6HpdkQeA9wkdHOeZBIy+KPVQxt9K/TB0xAKt/5Dgzk6/TSB0AfBIQlsTP2JUlROn2kyOE4As2NhmpH0Kr1tdP5rE2vVea3TI5pjsEhAKCZziyJ5Onz073sR3HdKl0W53WZQqsqjSn2LM2fjC1kcUMTmwpwxZNLbq/CkmJFLSOtg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by SJ0PR03MB6237.namprd03.prod.outlook.com (2603:10b6:a03:305::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 05:21:55 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0731.009; Wed, 23 Dec 2026
 05:21:55 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH RESEND v2 0/5] arm64: dts: socfpga: enable SD UHS and eMMC DDR modes on Agilex5/Agilex3 SoCDK
Date: Wed, 23 Dec 2026 13:21:45 +0800
Message-Id: <20261223052150.441213-1-tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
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
X-MS-Office365-Filtering-Correlation-Id: fcddb525-2bac-448d-284b-08df60b4a87e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|10067099003|261028144727099003|261022075727099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261026140227099003|261102123227099003|4133799003|261026121527099003|56012099006|11063799006|55112099003|260925021311599003|260925022911599003|18002099003|260925021911599003;
X-Microsoft-Antispam-Message-Info:
	6XuNx3SBxz/paK+dNWM/MYecMogxMGheJpBaahddYh1qVWgiaShhFJx5Qz3rougCL5Wsk99f0dAjfO/N4OP8qpU8DXmeRf+lyD0O/tRiO+hh6zJeMqIUA35huR56CPZDnwNH9CwTgaaTfm2zdInJA7IyQbxI3qxpAQ09J9hLhvm+ZwE8yMbbzp/s7uz3YnQdglllBhWqZ1+QI5NF85FA3xYABJsQ4ycvWbJDr4h/vPGcN1Z38JGRRLH9D3ljUf6+Gg3N9FZnHHWmEl+H4+9EwB2zxqOsNJMBG5XhsK9vfDIwi2sUdzOuFKXl1mZNuDTHJZhWiojiyH81RXzy1/4TgqNLJZBfKtgn0eU91MNBKAb5MP3tyuPb0nRaYOU4mCkZrHegzEU9hndfly3XZpLlLGzlK8PbpglRCp84Jf10TevaUtiRbqy3WFLrVTet1937VVWsQfAtZKLGpj7HpWVqaGNkaJ+F3ASD0diCKU6QkBtyXTplJdl5NkKDuUWjgMYoVOJDUKGYN3lnU3wg/XOoM8FdoYyVkwwJMVfHrkw1Ay/4a0Bxu7fTNosNIkT+wRlC6TjkYaYHwc/HSm/ZGPAa5j1JfM2rIeZxuiFDbOQa1nchC9owDQdTsjsTVsWy8eyo
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10067099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102123227099003)(4133799003)(261026121527099003)(56012099006)(11063799006)(55112099003)(260925021311599003)(260925022911599003)(18002099003)(260925021911599003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?J1r1UqEca6PkWFktnlh78KsLhRmUNQASO24V9XYZZkGH+0vS0pRTLLJuVF4j?=
 =?us-ascii?Q?+K35Z+7BS13KdAoQ9Z/oeoiHFVz3N2mDlm57V/h1Npfh1Of4o6TAoywOqm9x?=
 =?us-ascii?Q?35nrilsuSJawz0BchL9dKOyD6XQbzNpIKomHRBs5oL+dPaoPXVJTlR/s8pSd?=
 =?us-ascii?Q?Qkc6NpU5OYbKRkfRbpYJ+AHHP8YJfKRrhK8zyMKGEduDSsnLqoXgaJ6fOLw8?=
 =?us-ascii?Q?rkDd/2yyBphNkcdWEsjaEphtyN05jNx0SiZFlbHp13cIsOOXiI2QpI3t5Xrl?=
 =?us-ascii?Q?MC7umPRK/wAk+mYjpCWwf/sCFroN+ic4M0hjbo2qXTzsM49oiu8Ahx2WtRao?=
 =?us-ascii?Q?5nG8l+FJRInxkIgFxl7ZwktJFijHB4fIzobOfikJInWVYGOL2X80C99cw1qZ?=
 =?us-ascii?Q?15PkEG9lGhSgF46qFJYKPFEYOPfV9F8pkAUE149WfO208MovuPbNtDDUH/Oj?=
 =?us-ascii?Q?BzF7hQBk014Ugw4H7di+g0vdD18wE/qCV+dGRN4cL2AtS+7oFlz1pKJasGhY?=
 =?us-ascii?Q?WB8QngysUKZiCRumDrNNI41qURaYLhM4kWx4DZe5Dzn5Xe4pAmFxyh2nxapM?=
 =?us-ascii?Q?1SoQrsUssVlWD9Xss5rbTsfEgPYAqlETGgj9S5nrQmrd+liDZ0C8k6mgoLrN?=
 =?us-ascii?Q?JTThQY6tQdGxqcC8kfTL09ht7wtuKm8CphuAI5yoigon0WTpfwHKn5RTTtlP?=
 =?us-ascii?Q?dsxXtU7C+zcbdi/wCQ+eVhIdIlpQP2MJYJ8NZ7yn2k8NYHcpLVkpG7AdjNKW?=
 =?us-ascii?Q?ydGhjTZuKCOf5rB5rwy7JqY5Vw9wlpyTLSqYRlLnJO16XtHrb0pGeaA6XGPQ?=
 =?us-ascii?Q?38sOImJv251KZMQOCT65QR1BilI03hDbLm6FYYjcb8Z9abuqvR/Y2ey6QEU1?=
 =?us-ascii?Q?rfIv5Ld//olQJiyiY5VVeEYKrbdrHycPI4LyDnsG0X+DmCnhOi6BoByKTKvP?=
 =?us-ascii?Q?p3vehkLtapodZohRHemuibh0UPejbyw2j7JZ//OpQBsH8cSLYRe1CpzshwtR?=
 =?us-ascii?Q?g4dNIVjeXuzuRLv9peuJEU0rZA+3sUD8BXwNfZoGbvPyygSgujSks5cmG4Hp?=
 =?us-ascii?Q?EAbV9O8p2rp8tcc8CgQo3f+EfKTKMVfQtZbv4j6WcS2QAKkM1X57g0AnCEXa?=
 =?us-ascii?Q?viOdv4ZQM6YucS05+b7Lnv0Rh0AhkPPcswK0yuLttpLTn11VgiCtiHChgeiz?=
 =?us-ascii?Q?V9F4ZpsqsB/DCMKsHhXxy7m0SNfGfDQirdtEfkBLFKXhiX2JnkL5Eq+8f2Jt?=
 =?us-ascii?Q?OwfMmMwakqoHokaSPAqqxNvCH4q8AX6TcM4XmFzCnjyKAj7HMiLoXhx5Ywbg?=
 =?us-ascii?Q?Ng+n6G10//4XxrlTJlxsLR326ADEiDBm3zcko2e58CMCRVX1kaTJ66exjLKR?=
 =?us-ascii?Q?1+hHs/yhnmsz+IiivaKQS6O2jAccoMkc68yni7kPXQt/FKjpocKnv22RB7VE?=
 =?us-ascii?Q?ggkPKpuYN8NwUNXCux8gU3kAbdwu/qNjveKwu4r1XC78+1Z3VB4YxObszNJ6?=
 =?us-ascii?Q?GnrErgWYUoYC1djza4+CIuj/uoKbycq71a0fFqMargOPZcT09iBW9BQB7v+V?=
 =?us-ascii?Q?wiQLTixoJTcEC7nkkj1oBC+3rIUKhQdBW9fJPZr03ZKZqkPI+mbU5SZ3MrkG?=
 =?us-ascii?Q?Tu8Y519ZxznnFnCSYqz3dp2gsUZTMvh2Vm7+ZToioCs0F+vOJhINSaS7ls+r?=
 =?us-ascii?Q?uAqOTFTRP76iogCIY3JOjlWjqOCCmeJo2XHHaf941Kf8KEWKjcdzpD+yRMSE?=
 =?us-ascii?Q?bGHDTt+Xhw=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fcddb525-2bac-448d-284b-08df60b4a87e
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 05:21:55.1065
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lov9fCuLvISE6mWgC8q8tvVbFN0iT195Crui2Z5An1c0df78Jip8a+LhFyXctZS5rpqpWC7dErSJBJBtZuQBGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6237

From: Tze Yee Ng <tze.yee.ng@altera.com>

This is a resend of v2 rebased onto current linux-next; the previous
posting no longer applied after the arm64 SoCFPGA device trees moved
from arch/arm64/boot/dts/intel/ to arch/arm64/boot/dts/altera/. The
patch content is unchanged from v2.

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

v1: https://lore.kernel.org/all/cover.1790151203.git.tze.yee.ng@altera.com/
---
Tze Yee Ng (5):
  arm64: dts: socfpga: agilex5: enable SD UHS DDR50 on SoCDK
  arm64: dts: socfpga: agilex5: enable eMMC 1.8V DDR on SoCDK eMMC
  arm64: dts: socfpga: agilex5: enable SD card on SoCDK modular
  arm64: dts: socfpga: agilex5: enable SD card on SoCDK 013B
  arm64: dts: socfpga: agilex3: enable SD card on SoCDK

 .../boot/dts/altera/socfpga_agilex3_socdk.dts | 35 +++++++++++++++
 .../boot/dts/altera/socfpga_agilex5_socdk.dts |  3 ++
 .../dts/altera/socfpga_agilex5_socdk_013b.dts | 35 +++++++++++++++
 .../dts/altera/socfpga_agilex5_socdk_emmc.dts |  2 +
 .../altera/socfpga_agilex5_socdk_modular.dts  | 45 +++++++++++++++++++
 5 files changed, 120 insertions(+)

-- 
2.47.3
