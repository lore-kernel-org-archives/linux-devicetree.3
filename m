Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796915097;
	b=Qc0jU8pLANfoX4zSmg5pS6ezSDsFAPVU5B+Q957ay1AEuBlXqb2iZIsdGr3Tt5o7OySd
	 8RDfzwSEFOmMzbTZFMv/mcuCO2QMJGPp5W/YNVxc6HgLDUKmYKQ4HKyXZ8D8dmrWvMccj
	 BjvKBA5PXE0eDqr0c0PdN+yLlJeQ0lqAb85h+niQlUF+3oevPLDJQrGvS3ZxMaq8ZPyDU
	 w7OFXR8ln13KzeARHgkHoLP7ljE0e1uQexFd3lsDUoxyriwMtrfyBdtCvbw7ahPLFpSNm
	 HaM15LeW2axMdpS/Tnq8BgFMgsVWahPD3M+GpB/T7ASqti/3sPbOW/nN9lDs+C1BKnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pfGVXcC5RVQp8n8x8SfdLjsw8Cj/VNvelus7mhIGPfw=;
	b=ssXK3/w95uLC9lsgfuV4XUM16GpB6g8NBLOTdGuKoVeCWPU4ChPAb+vUqc8CYyggnpiF
	 rk8511REI9yVDBlf88/Vp9XkUADi2mmTMJEXLDdVqQzUBdrv0WKzrya3X777TBsjRUptN
	 ZzeFzhdFHCTFIr7uzu6aj5iJd7hFxIlx853sPIk9V0OzYQ+1i07bQic8MRDRlWqfq2FPu
	 RvYKZ4rwuWuyimeMm8kR6458dMEOu0KMrPSB3z1MeH6UhJoKtuHxNJiby6TsNfaAQy/E+
	 Cxt+V9I8qJ+K+OZoMsCfH8MtG4+/Gpweagpn675UHDlWmBJ7UOYbwjDNA2lXBxK3w/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kAx3QPP1;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=e5BkyLSK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D142C606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D142C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kAx3QPP1;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=e5BkyLSK
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BAB28vm3524220;
	Thu, 10 Dec 2026 09:04:40 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=pfGVXcC5RVQp8
	n8x8SfdLjsw8Cj/VNvelus7mhIGPfw=; b=kAx3QPP1IDklfxbSndczpSzSWqNao
	fTd/ollkwBX2ap0Yul+d0d42EqvZL+CNyP7JXEjY35QsOBNta4a61YuPlwMsSnMc
	PnrEG+trEf7pc0Rbmd0uAIunssu3l/xuZtmHUEI+8HiURYf21tE2FYy9uD/s8Z1H
	zfs3pK+s2ZBK3Z4Trwyc18F+HaZ3FYgLpbpU1ReaRVAAgMbaAzh9VmdB5Aolj5n8
	arU0omzywPFdrsrZ3mzvVG5IEY4YLeJ/esqNE0sAsDCTqo9Wnp6NJhEs2ILc4+JM
	hzpoJoEYnfJJVmApeaqvSQLfcX7AO7NRuKSlBqr0MY2J/lGGr8kT5Yxaw==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012041.outbound.protection.outlook.com [52.101.43.41])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jfdt8dn7w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 09:04:40 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NpJxpD5HF74pvf8mzNA42UVfu1ep9Y+c7ymRZAe3nmCQNkuG1iIV16WxqbR4axJ1zo9frzE7xLHXq1tEi3WfUvwWdB47LeJfLqPYbxweyPbiDrO72F5D/Aa4fLMWBcyf58f5t76onLiHqkvUBpXxm5+Sy06b4LxC7YKexEHJpKwNfXF4A9jhdm3aHyVy8mpMigTsCP9Pj8wm8yIKoVVhLQdHxP7jpVFoGODms1FalRP5pz9RWaeND2ZDc5zI4glT+Xe2/FOb13gYKXMsJIaMKPkSDYIlQi2BZhVbhXSLoCyw9xHKATtj+2of4e4sHwQ9Q9n/rsjtP4P4r4QRR56jCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pfGVXcC5RVQp8n8x8SfdLjsw8Cj/VNvelus7mhIGPfw=;
 b=D+ud9h/62HMQWkmUNkATBhl/H90wZHxbvoF8cZ+cfPxMxwWaPhNNqiDtnN8A13221zeaQuTxMztbc/7zNM70fLPQaxKlcwGxmp8b44Meas++VeEeygXtCpPwcp3b6VGYrZWMZFME1b30Q/A0ILjDi87HyFimw8Rq0w0Jna7zWxj2jGgFA7gbc8aYFpKjQGRPmvwl405zH9YBH2OFaPBgv9Uw+GzY1nqklcP9J6MclMQ2oOGZi6G4iONfQ+CeoN5W06L2UX6xnyN62D9zokdIgPcMG3F5NdA+v0MnlGN3RHttfDbjZ7U3v5h05O3rKjd0x6GyzRN6hdkSYsr326Pm5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pfGVXcC5RVQp8n8x8SfdLjsw8Cj/VNvelus7mhIGPfw=;
 b=e5BkyLSK4fW2loULCNk0gjW2XofOdN7eWP3w7NDV2XZfbByGbxIll3eP5zGFcW5+FVNuhY9Vn7oQ3TSNYbSBmjwZhzHrYDcPslpgUL6OBy+EyDqKH3iItVrJdLmw7roDW72iibB2twVSB9HFoxd3ZAg9a2KNg3HzBkcTLEVP1HA=
Received: from BN0PR04CA0074.namprd04.prod.outlook.com (2603:10b6:408:ea::19)
 by CO1PR10MB4561.namprd10.prod.outlook.com (2603:10b6:303:9d::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 15:04:38 +0000
Received: from BN7PEPF000000A1.namprd04.prod.outlook.com
 (2603:10b6:408:ea:cafe::8f) by BN0PR04CA0074.outlook.office365.com
 (2603:10b6:408:ea::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 15:04:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN7PEPF000000A1.mail.protection.outlook.com (10.167.248.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:04:37 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 09:03:51 -0600
Received: from DLEE201.ent.ti.com (157.170.170.76) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 09:03:50 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 10 Dec 2026 09:03:50 -0600
Received: from uda0132425.dhcp.ti.com (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BAF3l1n1350115;
	Thu, 10 Dec 2026 09:03:48 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
        "Tero
 Kristo" <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
        "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
CC: <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>
Subject: [PATCH] arm64: dts: ti: k3-j722s-evm: Add heartbeat LED
Date: Thu, 10 Dec 2026 20:33:41 +0530
Message-ID: <20261210150341.1719510-1-vigneshr@ti.com>
X-Mailer: git-send-email 2.49.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A1:EE_|CO1PR10MB4561:EE_
X-MS-Office365-Filtering-Correlation-Id: ea11249e-814a-45ce-b35a-08df56cee8e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	dFVSUX+ZtHJsjxxQJDU23M3uH+wz0A5IciHXmM+q8LnFVZ56VbGLOyArq5yYxYYqTqXyIH0rqMDr/achIRCMmT+iPV9YqIBTG2tT1a2074Uy/3v9REKtIyJEbrgpmy79OrrGaO6c/S9nivFaGaL98ktT4qgPtJJgeExtNSmePEoIUkP4LQv6HvxTHYaC8oXN4wxWAFFGHLjd4CbB9v5YGq58/ttFLKUGCNUdTG/Zfuu4jCdI/cy2SFDcSGlMX2TqYQUwEVIpfR4eE9+n2HiHOKxggY4Ak3BpcYjjQLFa1L1DDjzuhznXvCYCvDrnvYVo2xTcbpzPMReRx2vUHeWVM5Cq0uMUk53v6sH79qvUacHQEqLuvRw6wBLvB3rCMOnwaNKu43zU3COxhdiSdYYfaq4f/YgzGvHt0UC378IWt+30k6c8nvfMMaExiTbuhyG9U/1qqpvG7lHAyX4hL0K8PrzgguHl9nvWQsbWYTUb5V2499ZuSht9sKtLJ3YUXJ/MUU66l0sjUzz+t7DV/Ss+4ov/nYzDqeMvYcOk0i714DZxh4qlxafWl3xqm3zpXThbdwutuWhpeT2N9tYAX72xN2wIUTzqn1FsY9M4T4VyA+v0SkoLedgNz3SeCG0V12SZ3LDSZE0LiJAs2ZJT+0oBqIVo6+0y24CQi4pKGliRpvR0xcNgI7NP7utrXrb9sY9+OlUmbiYwdApqSb7iAt15og==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	h4/b1V5XMPieyu95IXbWSwLnibM83SCSQ/abUGe1S/qGQkWum1fIHWnlxUi66+DVidhIbqn7D7vtPrKQnEiL2MdGibZ1iSFvhNdtnnkWkWxuRGjNW9aqqemqzSEBANWi+5qdaKb38zJ0fsPtWN9tlVNXBsso+ePIeF1hM2CNUV/bPzMXQHMoKmvm2tUdpB3rzZhE5CWJ7Hb0qc4qnKAJW6sS/HN7SqM3FMpuGSLR73kB9Kzbe3y/JE+RB/7r9gSA78zCXVgYhAQgcXhH7vqRUxKtY4n9/CasStrAvUr2v6PtPX290R3UDsYkBy8ntM2CjmxceC5pnUHXm9U2C8PnCxtjGKnq4yJQYdIFk9jaHZqC5S4iaZ07WzgJV77/AdXCKgawJRDk8bLhLyyNspiavGl9l8cNANuhCJ3sxZjqqnV65u5aGSpKMmEJ38NTzeKk
X-Exchange-RoutingPolicyChecked:
	JTYJOiZoxeSXbjAOGxmn6d4yLcVGo2nlCyd0JJ996SS9Yq8KgEdRocRCxSzrly4y9ISDrVkzEruyEdxrnAs5HoY1C3vTVrK+lROfzUYuRCbyX9mRIJy/+p4rLt+XWN68ic0qkhIVOMphkFgZR8na+lY7zpF5GgurbgF0IyLzq6Hjg2TR71ElSfahIr/Aksl2jkoCywa4u5xUmAPshcPELpDpYMqHmMaWO5vz2CNeaKyy2QT3Lqvw0mvj7ajFwEUfQKeZt1Mo09bh+fIW9q8d15Yxp2k4X5F5xu2GMsjVIkejrhAzeK/C2piZpRaRTd3k8GeRtT0axNayFR5zhaR8YQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:04:37.9204
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ea11249e-814a-45ce-b35a-08df56cee8e4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000A1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4561
X-Proofpoint-ORIG-GUID: WteIMUi7u75w_R01dmv5NZRgM1lj-2OF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfXzEVFBeIlTbk/
 yIZi5IpFwFGScKsYTaEG2GCSIuBvxPmpZXnXdcyBARCWUAqaAhD1rW7Foxg07N/b2GOyymJ3otz
 8tKkxhZKf2ZVlA7/BlIO16kc0daYumg=
X-Authority-Analysis: v=2.4 cv=WOrqzXsR c=1 sm=1 tr=0 ts=6b1abf88 cx=c_pps
 a=zZ5onIKbzmoLkk/LR1Usmw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=SvR6QWzM80KHvuiWZpMA:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX79s1J2dpp74B
 TcUSNFAx2yL/m7Gic/xr8b7VhgaOPqNsgWKcKpf1vrhEWLk2xM3pxNleucXP8M1T105WU+DVrSP
 zO/LqBI326iO4B+/lF/paikSYzzpaPJAOtNkZYakWsB16wA0MUpiLbL3w29LS11sJW5CKuw4SrP
 hL0emcumwLsYcTcR749x/0AKhN/TE9oJGGID80u6sBqnm6gbe8ItGk+gt/tjiq6fmy6UhlznOvz
 3wDsxhpfNGTFFqusMX/rP4IhOPCNijbYGzSLSzKfuIsUWRR/ZDu2Xq8emdJQWdC1emPqJ+K/1gQ
 LRmj6H4oH44ryomnz8cLtfn1VMD0Ch7e+7e4K9JiAH9lyKTIZnqRw76kpa8P/wbNuW34PspyTuh
 FACrx5cla38cP0Aw8hleG+a4rVXxsdvTnWoOUSmDzojI4j3WZg324COkuu92gVFg+/JLYQYTc8a
 tfIWBLCcHd28dL+gtuQ==
X-Proofpoint-GUID: WteIMUi7u75w_R01dmv5NZRgM1lj-2OF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

Use LD6 (Red) as heartbeat LED to show sign of life. This is connected to
GPIO1_49.

Signed-off-by: Vignesh Raghavendra <vigneshr@ti.com>
---
 arch/arm64/boot/dts/ti/k3-j722s-evm.dts | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-evm.dts b/arch/arm64/boot/dts/ti/k3-j722s-evm.dts
index 80a915925c1c..a5c2a63f5a61 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-evm.dts
+++ b/arch/arm64/boot/dts/ti/k3-j722s-evm.dts
@@ -8,6 +8,7 @@
 
 /dts-v1/;
 
+#include <dt-bindings/leds/common.h>
 #include <dt-bindings/net/ti-dp83867.h>
 #include <dt-bindings/phy/phy.h>
 #include "k3-j722s.dtsi"
@@ -233,6 +234,19 @@ csi23_mux: mux-controller-1 {
 		mux-gpios = <&exp1 7 GPIO_ACTIVE_HIGH>;
 		idle-state = <0>;
 	};
+
+	leds {
+		compatible = "gpio-leds";
+		pinctrl-0 = <&led_pins_default>;
+		pinctrl-names = "default";
+
+		led-0 {
+			gpios = <&main_gpio1 49 GPIO_ACTIVE_HIGH>;
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_HEARTBEAT;
+			linux,default-trigger = "heartbeat";
+		};
+	};
 };
 
 &cpsw_mac_syscon {
@@ -302,6 +316,12 @@ J722S_IOPAD(0x0240, PIN_INPUT, 0) /* (B24) MMC1_SDCD */
 		bootph-all;
 	};
 
+	led_pins_default: led-default-pins {
+		pinctrl-single,pins = <
+			J722S_IOPAD(0x0244, PIN_OUTPUT, 7) /* (A24) MMC1_SDWP.GPIO1_49 */
+		>;
+	};
+
 	mdio_pins_default: mdio-default-pins {
 		pinctrl-single,pins = <
 			J722S_IOPAD(0x0160, PIN_OUTPUT, 0) /* (AC24) MDIO0_MDC */
-- 
2.49.0

