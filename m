Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796706196;
	b=4snOxqx2pEquxG3R+EwwZqGIG/LXel1YT/VvrFuil7vw+mXJtlfhYZblZZEWUObT1k2Q
	 +8C0duagxYj/eguS0FU8ekD8G+aypeDHpkhh0toqMA1Zm6UML6kws6g/B3ofFjccAM2a9
	 OSq212qCybMINjtEnfqi+OpupqcN5SGEGQxJXoNoHVMNWTzKPAhAbbLHE/cMu4aHAZwaa
	 f/DNSePRQs0tjelXBNC37fd8Sdjw+zyh4kQZyrI4FkScwy9jamTvzPlHSEw2Pi17c5raM
	 kmUk/D6A/0Ruw7AisFEyUcDfeOFkn/OzKhXDcWdMvLDKAZEdc4Nfv81jZdqyOyQyu3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706196;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/GHWVx4kp+xa4jz9Kkl7BYQjDQX+Rx07FxSOL3TDBEU=;
	b=YXX65iIrx+OYf/gpvsOTOqMadtAF2pX7JFp9403oUAq+Sky3QfxJJqoLJ1/3hsFQP4lp
	 +WhOQDYzhRf59+Y3r4ydjzvaolRPCu1u8LAayBai+HMt+OI20IaVPUHZpOFp4v7MdBeg0
	 +O58lHCDfzVyHBF+rjEsIxUzd8He5K34Mc6lb5yXAppEqL1EwVBXSdhPjgjlTndZScfcG
	 yCc4hQiDF8YS66CCL14UT005AYtbGDwEGkx3Tm1ThQGxkmpzpUi5ew/fcnr1Lf1jVmsfJ
	 ZXJwNLhMCbcN4D5fpN0Z0nh5gR0u14IsKIHPbDYBvo3ubAtBgd1l/HPIrY8ImJ2GWig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=HP8kgMrn;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=XvvySR9k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04553606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 05:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04553606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=HP8kgMrn;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=XvvySR9k
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B81jArW1105765;
	Mon, 7 Dec 2026 23:02:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=/GHWVx4kp+xa4jz9Kkl7BYQjDQX+Rx07FxSOL3TDB
	EU=; b=HP8kgMrnA2BJm7mYlIWQCVnhWyUhxjdZhdK7dw6nu6u1U01Kct0HcyclN
	OPEwenUvv7PBAeY/wFv19h/RdUXpuSRATFo3gFBL8rpVj8TydQ2I/uMB52oaP+kJ
	tTez2jE5xweYqrH/irutcLb6FRLSG1ybf5VfHEtBH364XAbfztep78BgEqbepXRn
	XCQBlbDv9Ka2HiO1hlLo6WXV7Fc0m1nUeiG4vFs9QQTv0Rkj9rNdHRzwSOopOy+K
	rhFXLCmwjZy0KJLEv7rfQOf7MUipciHT7yFiPjzk6LUxNWWflK8Y5g+nVjuPI3f7
	6Y9FtWe0NjdYhyxB4giiRvYNK8tiQ==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013014.outbound.protection.outlook.com [40.93.201.14])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4je8gp8qn4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 23:02:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MDj0wxfWjbpCNBPm6BOZPrEegi5BmLgxvf10BdXRGrVgRypDwVhyYluBS6iDa1uNQ2rbGg0KhT67Hr8OgtnW4bLMaqYcIefZu3kW6l/aZyYfzZqu47pEgV0mRUY/Y7lh8e3kgatqkZQhH+JScXg/5QMKPPiMXbl7aYKp0RbwrjlZn6J0yF87Yw8ihyqFVUL/nf+8FJIPk4KcMfhMWHfW906JiQ2mBh8euaSxPvu1/dQiOmacLBiBZoocmeL8qINAsSCXtip1JxUL5DB/YJX6WMnWC5o6/zeX9jxBNEWtBtvxUwY/FPCjP5UfKHWugW7co05cAfDLfzjaXfHESNKEHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/GHWVx4kp+xa4jz9Kkl7BYQjDQX+Rx07FxSOL3TDBEU=;
 b=b4EMyG4FXjUm6FvnEJRuvnKf8PNm8G4YD1k9PD/Qn5MoeV/hZkpAaXGu81/KQx2wpGo0Fs/QBsgAVl2TrjxpZ5la12WMdFdC12MFKVdRQQ6tNOflK+4TstLdFGLikJSD/5Lhpq48RBTyQQr9aNdKJKhtEP7OlFAptRy54X59RV7/6NQbNZaJTbwkjO3eR5+MqRXMgEYouGfAecn/tos5c7ANjxU1ZsEM0M//ZK00W92soKmt+Eh8fXZ2Bdb/TK2515UhwGwiLzgi020t8PGtjTDGlIMFd4W+rrRKaUYYKLdVWDWvAFY4To4kzqt0CxII7NuCIL7C5QXFOpeLG6+V3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/GHWVx4kp+xa4jz9Kkl7BYQjDQX+Rx07FxSOL3TDBEU=;
 b=XvvySR9kqE8jGhpgc/6SKgZsDXECiy4kkCDb/H2a/xt/HX/rXuc9gogQ1Y4/Tcl8XUgH7ASwLiC81tJM30rbRzyJv/x7i7e7AXTV8wCMAarjsn3B7Ssr1yBBan/R85DcYpKrAa6EKdvoF3FjTKoVCDAcb1atFZYb14KZM5Njpd8=
Received: from PH0P220CA0003.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:d3::12)
 by PH7PR10MB6507.namprd10.prod.outlook.com (2603:10b6:510:202::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 05:02:50 +0000
Received: from PH5PEPF0000002E.namprd04.prod.outlook.com
 (2603:10b6:510:d3:cafe::31) by PH0P220CA0003.outlook.office365.com
 (2603:10b6:510:d3::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 05:02:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH5PEPF0000002E.mail.protection.outlook.com (10.167.243.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 05:02:50 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:02:25 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:02:24 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 23:02:24 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B852Lxg3693147;
	Mon, 7 Dec 2026 23:02:22 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: <nm@ti.com>, <kristo@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, Siddharth Vadapalli <s-vadapalli@ti.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
        <srk@ti.com>
In-Reply-To: <20261118051719.691715-1-s-vadapalli@ti.com>
References: <20261118051719.691715-1-s-vadapalli@ti.com>
Subject: Re: [PATCH] arm64: dts: ti: k3-am654-base-board: Add boot phase
 tag to gpio 38
Message-ID: <179670613972.717138.16410346644246630229.b4-ty@b4>
Date: Tue, 8 Dec 2026 10:32:19 +0530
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
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002E:EE_|PH7PR10MB6507:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a144f07-459e-4913-3d1c-08df54e88251
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|10067099003|56012099006|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|18002099003|22082099003|13003099007;
X-Microsoft-Antispam-Message-Info:
	DjIMjScONDKCr5omuThakPntHjnN1bw/yA/sPnpEkalGvN+lvz8upU3mzL3Se2wW9tXhg2gAX/fFGO9tIRadk3zU5Upro6ceyq1RfWuFhSlAbIOcPTjZ1eWRcsy4p53QOii4UJdCDR4ksGbMDDmpHPLBGu4OqipEgFw/8w7n0s4opRSIvm31/SMF5MzR465cMyrSqvz+OpRGusI1Gb3WAgPThDPDk5gAl8C9NtZONLRc9g7lK9C95QjbPLfiFzEW2hTElQ67X+SoIt/124Br9tZghOBIJvraCV68XwcFfZuWbceR2A8vr/6/Rq7DafkLc9EpGI6iAMPNMWDm3Ip9XhbIR/Ko4GkiQhlQ+c5WG2OHT4ldFEdfmrdOvbZQT1vZSZ402luqqEqFaCRKKAljWTOLJ7ThYzIM/ZYNIAN7BDBw/hKuPABmpx0+wfnJ6T5PcA8CEeTIN3yEmI++nTswL2zIHiEb95z+/4X2Tvz7s/KnCR5lj06nc89hSiQnULSIiG6V7iyDDha68J2LMruuZQ/bazb+i/e9vwclxiYhUgvDZ5c155AK3P4abvPhKGaD1WJkiUaRogeaDZbdTrP1EUYevWGr+wFDnbSrh7tY1dzcqEJPdcPLkcYJTML2btlHN1mC3tQcourJn/6uMKbEGANbE3Zf9r2wYk/A8NYO8UU=
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	o+wf3mUkaZQIS9PjvBMJEO0VTx3ARi3ghUWXTLO9SJtNi5K2o9OK/NsAKsyCtxkfuhz8oL/nzt9OthsGTHIpPjVWAlXW7Zrg92YhrWCJQ7pXKKa6Bntw3zQeBuwSQQ/w4P53kVOc/yd6KGb4woSKTziWddAU1CYblaAP4dKs4bqwmOkYb0sMZnRBqUUT/jEEEIne0+ihsYzso43Wc0Xb32oWM79nLHxEP6W0LTyQpUDa0vdkzyQVmDV/yk1AaNVZaJg/xbT1GLahudTYsSrzNyIWA9nlE9eNnOVWpiqgFWSLlFNNJGBwz80lcccCWmQojtz6sSC/Uzf1EgeJewv/MfaryarEbRCQQcxA7+SWV6h+edNMGgvLToHEtIg+zQKAELK9SDxbt4UD/OKOVXOLqY3ClFZTKzwgET/GJfDHPeyWS+gUpoG8XW9M2sJiokLQ
X-Exchange-RoutingPolicyChecked:
	QfBn6RznAUNKrIdm1ytTVMAoGBY4Zo1dD3DB4RTyKuSpvZR+ZU5Kvvqa0vfa9oKLj7jrSVyeYgK6qgXZIGfg5cyMD8pwTU4yHc1fFUwxIwgq739ZVC6bh2DEjSIXyUJt7eL5klBfKFYujJQLsf1y+56QZoQmCik7tiohJeTp48U3+e/XYo6UnuVQibhJju8FfDGBABoIAEh+jx2qG7PudqmLQTAsKfBjHScOL6KyBO/urez8VrGCWvMEYm/rmkN4qVnpK/8m84Hxg1g06Ld54RnJ5jFKX0/zwXZVoPCdQCGoefrhfTtF1xlcI8d/DkcqdUjcjJCSAamGZxoZcBHq1g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:02:50.4384
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a144f07-459e-4913-3d1c-08df54e88251
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH5PEPF0000002E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6507
X-Proofpoint-ORIG-GUID: r6HKRkWH5RhfWVNuiXpUSvcXsX9dLkLU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfXzRqJ0KoW5ggV
 h3AqdptNvKXw/B87S4nMXD5K7svkUI8MK8lAE3iXHeyyDERPgFG8Ec2mAs+XhNsr8yE1eMJhJwf
 MJBBjMxwIjU+pPa4hpyDiYqVyl8jQRjwqAFxBbPq8TErnDs03Ey5HtsMPbFWhpjdQSUv6MIjsTh
 XskDhdBSMxZQxYwgaqMYcG9LQMWu8+TdoOaJXkU3uz5DIBQt9MFCD5O+MHpmMUDPlMTU0D/9G2i
 11u6MIB0+B4ejdHJsfKP1ZcZfqb+NakRIqpd8jqTJJAopCmrJE2Nj/vqJTu5Ce9e7fq0B4LQNNm
 2rXD1hzdlyDN6jyQQeMiFaYsYk3Hv3Ja2Jc3YuSJminyPHXp2XoOEDlPhkl5VNtHVknCz6aiytO
 kfQgFF/qGQ32Y4Gxu7SH5+qTOZRWBIQpIk2bisXh/vBoMJGyE68aYLkFBFjKEtB/1mTo5GBalAM
 zHEz0qRic3UZTuO1vpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfX2oIPJq7GpLAx
 U0CSfo7k6bIsT4jVviE/3eOPRZO6Oer9PJt0RJI6NTCOvPthQB9tsxFnqXxglpnZoK+sdc1dMNB
 aNHGtfq4yuN8IkC5AVNbDTEz9eHsVg8=
X-Proofpoint-GUID: r6HKRkWH5RhfWVNuiXpUSvcXsX9dLkLU
X-Authority-Analysis: v=2.4 cv=HMNWhYtv c=1 sm=1 tr=0 ts=6b178f7d cx=c_pps
 a=U8Tqu/vdlUTsaY0Seu/jpg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=o1kACPpZKAZCWsj7fAYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080019

Hi Siddharth Vadapalli,

On Wed, 18 Nov 2026 10:47:13 +0530, Siddharth Vadapalli wrote:
> arm64: dts: ti: k3-am654-base-board: Add boot phase tag to gpio 38

I have applied the following to branch ti-k3-dts-next on [1].
Thank you!

[1/1] arm64: dts: ti: k3-am654-base-board: Add boot phase tag to gpio 38
      commit: 6e20f9dc7fb5a69b5f473c361550316a6e89f145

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


