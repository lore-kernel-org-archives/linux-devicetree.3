Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146995;
	b=ZTsbdW322N9sxo4uOqGiwwkJQlndWbgOSTWlMRr664Hgu/4hMCQoHzLIMvhdvjL7M6nF
	 esP90RYRjQX7WedLyiMT8SiVMoBLzKVaZy+o99I8h/XtdYrPiLV4hwPwV1xS9LPhlSxjl
	 IWYfuFuy4E3dZ3DvAaGhHi4D9tTqRmGN+N7Y2Wr4rYoD94G+3bz7WTUdViAS2SsXxLfxF
	 coY6VIJQnAaxZ1g+Uh5pPeQcofs94h/y08Skdi+WSaSr3rOZKVDKjVC03TmicXVRBVRfF
	 UGsHI1sFM5W9tBOMUcYIizgYcPPzGRJ53SxI4JSPd2/OUx0fIjGafs/E+3j7ctaTeSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=64twKiQJukr5a7xsoZWMCIh9cjtP3ayYG1FL3YZkqPs=;
	b=n55xUHwwLqCEw7xHwQ0hEV1vluYU+KCgGj+9Gz+tRbP5k/PNEWlo2wKeDndjNgjLZZtu
	 FEtCGzGiM7SDiFwb0AO8PJVq0Ox5+Qfv/iuvwBzoxDfQQIquJIMZT3YgOoEmtPiIKhceR
	 XUiCuvS6xFkS4jHLGiZ0YFScchfdkq09keawE4nO3xng1urD03P9lNdxpOoExqjwOpfwh
	 nyWZhiAcrehG2jVf6ZASEME2zL3/PWg0MUbMLDM0o1PMXCvYAExDhcLRbpfi/ZdbLvYb8
	 T2P5MPXGzFb0SCj2S7pQd1vyaOw194lC3mIPAYcHv6/zT0F5HNK5Pg2wb0lf1iUcPJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=hPDkrej4;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=IwVLCMjH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0707D60A2614
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 17:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0707D60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=hPDkrej4;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=IwVLCMjH
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1HaDm11219536;
	Tue, 1 Dec 2026 11:42:46 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=64twKiQJukr5a7xsoZWMCIh9cjtP3ayYG1FL3YZkq
	Ps=; b=hPDkrej4Iibzr63n+r20+aSoSJBbdGSuGgnjXMDIqNrDC9wbbMSYhs67m
	2aGtTcxEkIOoPj/puiCD1fe6wsCwjhnm3T2ZaKRfpqIqEggZR71h8XymMqCIIHZm
	kXLLfSmYPx73Muqc/zhhZ2bLorI+e43WU36OkMtlX5b3vjLc8LiMOXCHdN9yhQuX
	xSm1QZ8ts1bNYRGnLO8Cmkr9lu2RCtzGx5CvgErko+7Q8ANMT0emP5MIR2RWT2V4
	xLExoKWqlrLH+WLbxHhLT5tQD+/3qEiIy+7mIWDLOZOJ99X+3rQGjRf6T6IPtHfR
	Yrv/yODvfwgaQUAV2Qr30TILfQyDg==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011028.outbound.protection.outlook.com [52.101.52.28])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4ja2sjr115-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:42:45 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V3qEUvg83ZCbm9rvqVPW2K+BX6kA9AZqtPbjE7Mh/bZQBbiYyaBNA/1EqUoBelU5JAveSJOZP5y2JfdZ05pzPreQZOtSlbelktP2p7iWciDLgT/oXChDUqyMPi48BIlK5rMlVlfkkyIvK+FQCF5ZQKnKipAdI2K8PBZZZr8vYR9xS90z/97CAXBB9XQnwzQui+hSg3NSvaT8Z1ClOv8Pa7dYsqwIccRXVs7GasSmhYMXjLmSn0id+YxrujlVWoyMQyUi2BbOI3IJuJe34AH2xqTRopoQY7B2XuXheSRvV/QwobhV+PtWC3YFKqZzRIM8gUw5oEi+DfoGFvdBhLKfYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=64twKiQJukr5a7xsoZWMCIh9cjtP3ayYG1FL3YZkqPs=;
 b=EXgRJ5MkSF/DsBXg6suKhCIE7AxOGv8VxwLDVIV1elMhWetU5NuG5zwSImusIeQmJDGzdWU8hs0wylNSSa2FrmpKwXlz2wG9k7+H3YuQaHigcKbKFl9PvebREKMFWwdOuX38C5TTIodcUFG4+zpiq16Ze1gu+gezCQR70XjHmILmEEcP/bBYzg6c0s3d/fbTfwQcX/sgvO1YEc5Hrg0PDnc0nTRqGhAmf0YkCf6NncSKHQIj64E8CzEPNlqy8Z8wXJaDIErBQI0ZeZrAzL7LWI+QGsmFYBb348+ayfzTzfg4Y65jI+SNHrJsu7/P26D6P03gWMbCR82AlRitYr9AmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=64twKiQJukr5a7xsoZWMCIh9cjtP3ayYG1FL3YZkqPs=;
 b=IwVLCMjHMe/HAyUa1lKejRRmtb9mUERd2EtQGMrSVKFsyo/LaWXjVHFfJY3nAiiSMpppYdqujFlWQySwtyzY6HoCj36nGoxLJfTG+zHDrjx5LWYhvzYA8ygyXQTUd9Nivux/4zcmrLfpf/HqsciOVDgNOmF4xgimDtJlnxEvyb8=
Received: from SJ0PR03CA0292.namprd03.prod.outlook.com (2603:10b6:a03:39e::27)
 by CH4PR10MB753600.namprd10.prod.outlook.com (2603:10b6:610:516::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:42:42 +0000
Received: from SJ1PEPF00002310.namprd03.prod.outlook.com
 (2603:10b6:a03:39e:cafe::3e) by SJ0PR03CA0292.outlook.office365.com
 (2603:10b6:a03:39e::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 17:42:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 SJ1PEPF00002310.mail.protection.outlook.com (10.167.242.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 17:42:42 +0000
Received: from DLEE200.ent.ti.com (157.170.170.75) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:42:11 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:42:11 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 11:42:11 -0600
Received: from uda0132425.dhcp.ti.com (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1Hg7Hs3880475;
	Tue, 1 Dec 2026 11:42:08 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: Nishanth Menon <nm@ti.com>, MD Danish Anwar <danishanwar@ti.com>
CC: Vignesh Raghavendra <vigneshr@ti.com>, Tero Kristo <kristo@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Siddharth Vadapalli <s-vadapalli@ti.com>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH] arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for Type-C
Date: Tue, 1 Dec 2026 23:11:57 +0530
Message-ID: <179614688853.865185.1841179364275265183.b4-ty@b4>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261120122303.38795-1-danishanwar@ti.com>
References: <20261120122303.38795-1-danishanwar@ti.com>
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
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002310:EE_|CH4PR10MB753600:EE_
X-MS-Office365-Filtering-Correlation-Id: 173080e6-2390-417f-18a0-08df4fd28035
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|18002099003|261009223027099003|3023799007|13003099007|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	vpFDPh+vJ2G+pKrtSyj2jhygtasNcHWMF6+KR5emm0Htyqudhr2MHJHiuCGwMxeSJ6Izr8IosrMtvScKMIIxCCYUQqCfvDwT9PkvHsMF6npIKwGj/KpaMNsmlPVDcn6YLKwYOp2IfbuY2dzApQtcIrQSRu8Qhuj61CVFfeNMdpp4+pOVQzTHmRbWIXj8moyIlk0X1M3CLtQALVLurtgKWXic1m7wwubyHkHEO4KLwADDJmza0xrsFtQdwXK1f9PsdLxUWuudwTIwj7IPFOlhYwmJ19wTwfk8yaujFYepsTyoNTyMU9rNCLDyHBOHT7VRRSlklZHR/mk6Vz79sqAog3R6OC4RMVIZBe54uXaufuB4OC7m7+SG+tLPoMCCBD0kEjXfsn1dFBq8CgKeomzZJqssGlmybQy2DqA28d8k0EgNZUauopobDh6imyYlnhmKboVxrG5dWpQhEC263K6zZhJWNovT75Q5KGIdaVDElpyzU2F4qdLVK/Ea4a20ddERO7jvv8Ija869WCwJC+9jo1goPZaqZ1N8ZAjwpSbS/yp7vM5oyipK3HjPgMyYSsk31DgbH9FHBF+LJDgf1uNeAfSWcQBkW20cGuNA63INL4xz+jroo6g/8Cw0ZdLt9CD0uUOe8evrKVqyHoO/09MkUg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(18002099003)(261009223027099003)(3023799007)(13003099007)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JMq8qsqMduWjk6ttyLzKCtWHXw1XXbR47vUFMmxLjY1pS2xalGPBH/AW/Y14TxPeaygOwv9z5MhrVrJCEcuznmqI6d2HQqw36ceqayqnvZwZJMK16pnxRIGpFKRICRf+4aKAarHRDTVGO3CwLL0D/+T3joWPm8ktvT3pBkQaPbAgqNdXvbf2o2jAdNeg1QmBnlvxFIoiPR6kPtmlXEqdd6CafH3bflUkVQTb8dxOq4ONrrdRTm9u2iuobuLMWddC6cWdIZ3oZJe5HFd+AfkHs7Q0/1zrSyXksMP1bGfCBQwNU8DoYacsRtNOFJ9aj/NlOr9bC4pyVQITFGWUINPsupwvxH6W4rrTRPQbrTWywiw5GRahWUDS4ZFHWEK8H6WmhXMQMHIUFsg6J6SiKbUPmyj4yce6fjejwEriQqYzHCfrCDTQuCRHbAoNHEBc2ZKx
X-Exchange-RoutingPolicyChecked:
	Dzvxc4p2CFbwJe6PMHSZfl4OLHmgY73ucoYDg0XUl0MYJbEg9exRsrIp9riGldnbpzAOsHMq6OCMpo9l4myoRvtHhhUT3ZBO0cX16SvfImEk1lekixsdPxmyOBIeGHeHjW7YK2Ugl2bQrz0DqKuMo8yVkX144ASEWpnu4I+WbeHuejtMNvThPlEgfmOrDv3P/oHINh4xaB8gm3Q/3Qo5TjsCSS3kK1xa7wCXqdPqQGSVMB4zgUJZdfGtKfJmjkd2y7ShKlM2NN9SF7H5tOwOumdOW5O41RI4TFZvM8hKYpysKFNvGZ2ZnxasHcxF60bhrOpuygBAtfi0rUvV+J1csA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:42:42.1217
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 173080e6-2390-417f-18a0-08df4fd28035
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002310.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR10MB753600
X-Proofpoint-GUID: _vCEijAL_9gG9DHgnvJeg501guozNwco
X-Authority-Analysis: v=2.4 cv=XsFvqlF9 c=1 sm=1 tr=0 ts=6b0f0715 cx=c_pps
 a=GsI8iPYaTsLAaW3Q0Q+aKg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=VwQbUJbxAAAA:8
 a=kcZeh2nD4gnaek_qNwoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfXwOY8WkcA9cpr
 k+CMNHR+ero6jMmyWWPjn/6hZiXTjhzAGa7LDkJ4Osd1Q+gDjV7repIbNpYVLeBA+SugiNRgHPU
 0cUnioJL8XeqTkf22T0Zxf6lrpBXl5qFc4HWwnDdYYmCrnNlnlbnEAXMzVD4dlfXSlULWbJlNdR
 qLGJN/xbIwGsphh3z6FNmUwNUX8S39FfK/doYKJ0Ci5nAsy5KgMn7shdXe+qtS6w+8aBU/3D8dz
 mci1m+LCcHWABlF8MySwDXxB+mG1HEIYEpqLmbOoEdepGb5VOEm8JthRTClm+SFIDDw9+otHXMX
 x+EbKpTLlGrgNglQCWrKkcTUC9xQnWz+WfjVqKMwtgNurZ7hzanpYgT0V3yVTHKRBNOorua+M4q
 j/Oq2o1Joq+wYlTMNtufl8QfmAlBDXF7N/t3WQynVu0SCOC60BnKgDCSR4Yq7d4cFpQ3WJwKQp4
 //GKjapLZInd2Kh5EWA==
X-Proofpoint-ORIG-GUID: _vCEijAL_9gG9DHgnvJeg501guozNwco
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX8aL+SoZbhbip
 NS8SGTpWHtzJLHKim2dflDQOk7wL1OE2TQ8WGW2QG5U10HBG/VaqO2Wq/BxMPJ2djXVF565YF1O
 t+xdiZrEyNQPFoZgH3P8t9Cp1O5vVWo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 impostorscore=0 phishscore=0 spamscore=0
 clxscore=1015 priorityscore=1501 adultscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010070

Hi MD Danish Anwar,

On Fri, 20 Nov 2026 17:53:03 +0530, MD Danish Anwar wrote:
> According to the "USB Type-C Mux" section of the J722S EVM Schematic
> within the Evaluation Module Design Files package [0], the Type-C
> connector is connected to USB0 when USB2.0_MUX_SEL, Pin P05 of GPIO
> Expander 1 (I2C0/0x23), is low.
> 
> Commit 65ba2a6e77e9 ("arm64: dts: ti: k3-j722s-evm: Fix USB gpio-hog
> level for Type-C") changed the p05-hog from output-high to output-low
> while keeping GPIO_ACTIVE_LOW. As the polarity flag is applied before the
> level, output-low with GPIO_ACTIVE_LOW drives the pin physically high.
> USB0 then does not work on the Type-C port: with the gadget bound, the UDC
> stays "not attached" and the host sees no device.
> 
> [...]

I have applied the following to branch ti-k3-dts-fixes on [1].
Thank you!

[1/1] arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for Type-C
      (no commit info)

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh

