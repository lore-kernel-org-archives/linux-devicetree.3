Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796706178;
	b=pDyrDYD5KRyTe7bPQwgMdl3ZPlPFsJ6MNsxpJzk99Ng4fcR7yj7KJTluYDlHzkUmgx6L
	 KvqUlPM5xIzkcLJZdDQPr23uu7Ri0aEXTfh7AexNUUqfjYPYTlkM0eSIaRm0LheyoDo6V
	 GZ69SS+NuYXj2mCspFRFRIRr5+TaEWhpRaStxn204We+grZB3rhHlOqTk6SyVIrFb/tfa
	 x/YySamtfW4RuMTy4LsKEmG2ksmYnhTSdN0U7k9TNUIfE0Al94t2YOu8YQu6ZdZY7+jOL
	 1PrvrfHBS58V8SmM6zDlKI6xCmuNVCweiOmmnNELJs/4zKJok0x1HxR482fnE00eBew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:In-Reply-To:
	 References:Subject:Message-ID:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9lQTjp6CZr5A6UEwj2ZuSMWwYu1q0DmwNRu1rH14s4o=;
	b=khOkgONKrurclrzyMRVvnE6oJ5FL/KWow1dZuUzMo1cxLD4qtZ+iPh1riIRXIaH9+eaO
	 77K9J0wA/yOVUdyUmgdToLe0oQ7trVXdGHtr8v1v0oXGplAePyxBauSCGevfsPMtl1jmt
	 TQO+5OfU/zE2ewSkx4IVLmOBI9aSwNs8UPiaUir7e0XLtgcqgZsiiyIyf1QA3QxgF2Ko/
	 K3zNRFzA4yZYyyOJ42Fqbyra3okShwTkp86qs8MCKsqHZdfmDvozCh3kL4ERH6OIAtIqm
	 ldIQNna1ADOo8xM8JFj8/FZSz1hd+jpMaegI8qIXH1Ip+2syqfAgLpyH9mW5zE3e3DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=K38HqRk8;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=cUTgxNO1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C246E606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 05:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C246E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=K38HqRk8;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=cUTgxNO1
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B81Wevu1524050;
	Mon, 7 Dec 2026 23:02:46 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=9lQTjp6CZr5A6UEwj2ZuSMWwYu1q0DmwNRu1rH14s
	4o=; b=K38HqRk8R4gnReQto4v37BlPoRxP52nnChFGC/WGf7fjI4fj5x6E7gJ/s
	ukEe9mPSE5EcAtl1gmU7vnA6TgyOTrg3lWUJQgEacAtKpuz6STy4qJG/JUKz1fbA
	yV5adxQCabfE1HscKyS3sTpoyHRf6OeDpXb6VVp5NC2mN8MNPrpUJT99ccAgl5Cx
	8xJE1Boq+SK9kOxb70dFkp6rEI7Q8tG6wueWRMVpu3erRDxWPFP8wP75GcR2qK1n
	JC4U+FlALqV+C40zyOzzxDmp9E/EbGLMX68EXu0aiqdw/hmpQmgPTCRQymKkdxLL
	pEnbDcJI+/vcpzdWWeqCEZ4A9qReg==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012044.outbound.protection.outlook.com [52.101.43.44])
	by m0380145.ppops.net (PPS) with ESMTPS id 4je8aw8sxb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 23:02:45 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=et3340sxAFut7hfUJQnt3ob2KOj3htysRpga2neky8t9gRBg+xhEFS/ozqjtklFMDwkz53n6GrZUBG4ezwIADzKaND+mBqJrZgKoaquCSZyT/HDcFq9gvR6m0GRTLrv13zqZE74LpmNP4FzWr2hsH3SzU0FL8oJiInsZvM7/uh/OsQbOR8/ZNiVXIaBBoCdgmYgcT22v/Mt6K/NI94G2LNsQNveeW0a4oIfO6AnU3TQCPxWmt74nTzYkmyTIHVO4ZaiGO8S+dlXiEHn9lDg1O+YDcKn4uo91HtRuEUeEDLqFl3w4sCKOS9gsnCDkY5LoSxoXFVy8nmsYJeWytyb03g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9lQTjp6CZr5A6UEwj2ZuSMWwYu1q0DmwNRu1rH14s4o=;
 b=n70Ld38xOYGAemAqDQ/mbWCzK8VyrWsLm7Ulu129Cz1DqcmfWjtjyi6juDNa9bnZEUMoCwrRDgDKMN6zRsMe+Kyx7Y/GsIjxb7ipPFdQK2j89yc9uDNvepulHE05q7Agkhc33V9uR+6mUvXyNg8PdRvtDy6xSnrkb9EDb1ri+YDZAn2g3Mi1rgXNsOgscxY/2P2xpD2MlvGiNS5CJfVayy2A/cfAkXi1yKb8iWmfS8oPqY5SQQQGPakDTgKNbg/8oymj3R9YAdxbH2bo71USii7NSHSGSxbsKwjuyiLVaRid8P87T7toztpP9BQPcg7NJZll8QOZe4pzLLJNlKpYjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9lQTjp6CZr5A6UEwj2ZuSMWwYu1q0DmwNRu1rH14s4o=;
 b=cUTgxNO1UzVCC6N2FSDQN8q9VzovM0p7RRG/3VOZPYVi4AIOJXJEB6S8EOK4cEQ0rwzC20/2u/v11K7aU7RYgbEBD8JEcozHq8kDoQy8T38ZJbPsZE+3ld/cDaLsCeGsC3NefykTbjtZSSqK4WOcr6sSebj9Lk86ND5tHWBtSbs=
Received: from MW4PR03CA0030.namprd03.prod.outlook.com (2603:10b6:303:8f::35)
 by PH5PR10MB997758.namprd10.prod.outlook.com (2603:10b6:510:39e::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 05:02:44 +0000
Received: from MWH0EPF000D894D.namprd05.prod.outlook.com
 (2603:10b6:303:8f:cafe::38) by MW4PR03CA0030.outlook.office365.com
 (2603:10b6:303:8f::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 05:02:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 MWH0EPF000D894D.mail.protection.outlook.com (10.167.249.213) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 05:02:42 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:01:59 -0600
Received: from DFLE215.ent.ti.com (10.64.6.73) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:01:59 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 23:01:59 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B851uCT417707;
	Mon, 7 Dec 2026 23:01:57 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: <nm@ti.com>, <kristo@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, Garrett Giordano <ggiordano@phytec.com>
CC: <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <upstream@lists.phytec.de>
In-Reply-To: <20261116214106.185918-1-ggiordano@phytec.com>
References: <20261116214106.185918-1-ggiordano@phytec.com>
Subject: Re: [PATCH] arm64: dts: ti: k3-am642-phyboard-electra: Add
 gpio-poweroff
Message-ID: <179670611479.717138.4528016497756002917.b4-ty@b4>
Date: Tue, 8 Dec 2026 10:31:54 +0530
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16-dev
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D894D:EE_|PH5PR10MB997758:EE_
X-MS-Office365-Filtering-Correlation-Id: c0d419df-94da-4736-9411-08df54e87da9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|261009223027099003|13003099007|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|56012099006|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0JRkmezzYBnBS9CSC4vVjPSIfS7FPIDe28qVy2bDJKqDpKJob9mxhq+Hj2SFMgTCIZ8IHhKgDtEp4JZAX6i1Q/J3fYjjec7DxWs6FD6qc4dQIi6uOmmwylgToQs9WQe9tmnP/Xowys1l6STKkD6VabJfXsVz5CysWNQLYE3SXUHrbcuPzER6ugzAazHSa2+KTFaarZnbyrcdRLUDZFWL/GbJF4wIvBecsXoXthYSzVLdn154JkJAd/I1f/svo9d+USNpGxYWPjsF+eFAeJOVow0FZGbvJc9fuF/n+QbJ76z9ZUMc8MDIeh0T9BK4EW5kjFwRvZJDIkz47Ppy4z8D2DWPu6U2+Kj8AI8Vod0D/qhnwgkbfnlwDsRewXelBtfi+X4PD9kwoqPTHYXaAtVRnuybFx4VdwbL3sO51qxu+8tgg21k4O4Way6n7RP7rPrebJWRx7mRL8gK0/iw+VD2ivSdjc4710knvI/NDudKHiu7Y3MUXjdONZennqD4wgifLsX2qA8zXswmzLGEaNh7VRpAMyhs5KdFsNKht21Pel2Ar9+ATct6TLoRMCM9zZlgbkN6XkTo9tfkIoQc7yvjOMsnzddlhihnR4pdTUxbF2pVcZVv33aSk0ttq+4s3TlhVbOqCZoNoUKcKoJtVEUJ57SdbjvWx+xousWcLBmu7P4=
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(261009223027099003)(13003099007)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ijmqcODVD5IdAaS9DrgmsGVJWC6h7HLMibtq32/FZf1541sWt0viYG4pwLICf9ZNkQeaWWBuaI/7pNg142IlKCPw3c3/xoWcEUTOutVfGuAs0k2SUBWLTV7LVHPR1DzPkHrHl7RKupn6F/+UvT2YEf+1lvspKf+3vxd4DEtbzbOgkLjgM6sHw+YOQ7IrEPnYWT7Xe3rqHYujn7gDOoc7/LMlqIfCvGEWsPrIuS7W2RLiFbztehU8HrwAQpBCHpvCC0eC2r859x69BsfKUGMVMODaGjoSwCkdNUuovFPfGlKDHaprNnc+gPGQPbo3no5DdqBDx7q7m7YJCbD2s7eQ+sS4uK8jB7TDZXpiK3guTeaRnqwUsF6jAu6pfWgx5QWj17wxt7RrcyFHp2MP187QvZyEFX0WuJHeeFpSqxsYwfmjBRBiHNsaTMfNwFxh/QFM
X-Exchange-RoutingPolicyChecked:
	orbcdqKLei8iVDSFQNphLlBUjQMnEipbV55hXZfqGLHUJ3Hym7c9JNn3SLQUHxZzbgs48F9smutG9BbOZODk9ozIqoSFU3hmQqfSJfEhTa+Wwcz+2FvlN4yyycyy1BT0CJS7tLlonYxV9qbz3mnSCisyVJtqZwSP910AZ/Dswl7i2hYlWSPHdV/q1kn58r7w7opGw6pRSdcsqTbdesqZtj4TPyIQx9NBnfKAd4AEj/8fFelodhfZ8G0p4WHbs4gntssUB3jfugZOMhI/hxvV5yWhX40hh3H9XuwfR96vb+F7BYgELxboVLmpmgWyG4eR5IwCVFmB5plBcxTuUgGTxg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:02:42.6031
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c0d419df-94da-4736-9411-08df54e87da9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D894D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH5PR10MB997758
X-Proofpoint-GUID: iWUQj4Ue9wMmS6V-nj27RFOEs9KKAM3G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfX96gRYT9OvjYI
 sa1pSpUqtcPVWfgdFGiAGx6SBSugJRsK1e4PR7UOUah9Xm1wF+0aoemUHwhSdwOrR8XjArXjBJr
 0F0UT8LfBdC47C5VJB9VrYmgUi42BHDkqOLfRFU6NWC8rY/rO0d5+ZL1ltwKkBeM3LtO+1391aG
 frdwBJfFjJqxpz4Bq1R7uuTnRdIR9eVt3H1YibHMhEm1UJ14Tgc3+a8WCpoMajFP27q5jPCZkXm
 5y/Dgkoh4/dbpY4Aw3JV7Hk25gkN8aB1B0o5PUjeeO6PGojhvOyVUMxkYvquvcObKKje9n5gHH1
 IgWclPJ3MfcVy4prB6hNzEtYkWL2qeGUda6Lb/n9aofCzPLOPOasFlrTFG2ot8OFEZg4wac6RWN
 pAxg5afSTEGEs7icuIKq9XpFb0AsGT0aCa4LtNYw8ZX3trZGoCsGapG3w00RoSFl1phoEJmErw2
 vcPm5FByexnCMt1iRdQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfX7gOIpqvIEIkx
 bqTWik3RXEJWQslNZZZLo4hVyxd7NQAApUXEzdmNC4Kwshma5LiyUQfvQDbGQeDMU1T6XNvzE4X
 DOHxSET6e6tsY2iW9GwpVTvkegK14xw=
X-Authority-Analysis: v=2.4 cv=NIBAaE6g c=1 sm=1 tr=0 ts=6b178f75 cx=c_pps
 a=JJOFz727VvkGy7wKLfv01w==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=VwQbUJbxAAAA:8 a=o1kACPpZKAZCWsj7fAYA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: iWUQj4Ue9wMmS6V-nj27RFOEs9KKAM3G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080019

Hi Garrett Giordano,

On Mon, 16 Nov 2026 13:41:06 -0800, Garrett Giordano wrote:
> arm64: dts: ti: k3-am642-phyboard-electra: Add gpio-poweroff

I have applied the following to branch ti-k3-dts-next on [1].
Thank you!

[1/1] arm64: dts: ti: k3-am642-phyboard-electra: Add gpio-poweroff
      commit: a254d32974676c86b5101840597bb423528cb546

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent up the chain during
the next merge window (or sooner if it is a relevant bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh


