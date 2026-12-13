Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797182746;
	b=IdE0YWl5+faZngPYX4s/GnJrc6c9q9SESJFtFjIX6EbKD4jaSansbB3ovwu0zeKZ4E7y
	 qSxkXC5ONRU5RODIRJq0btIB5DdN2DJzc6hEPktiSHjU4qQYdSK/MOqUiHSdZsmS2OGbe
	 CMFDHw114Q/953VA4dm4xYivC4cTTmHf4XRb4LUzWsfpclVqb5PJV6DvLQ9KK4348Ob6Q
	 BuH6b7TNERPS+bQpRTSMPH1RKBqoVEl8a1NxXTL2tIWmUn8Zp8uMozBO9sHaZkGj0xZ0K
	 qr2kFDZ8bsTmm0zqvESkYf6grSgBbByB9O2Bq9D2LjjavFOwQ+dOWKTI2K9lAv3YN2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182746;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=FKoTqQUWOz/QbvrLyxHZpeF2LFvul2NACFpMNeiMOLI=;
	b=MFBek47cyxLcwMtFslhkeqikQpQ7qPGTuy7foIK/9KwWeVZnwqlRqa2oacmLv4MO4Uxo
	 wOKBFtgz/UaRLZIodlPZhJ0AU3jtWuIo5XtfLCjOUwrZ7eV68lpJBj9MtJl3RdM28OPC2
	 ZWPMYJwQChBgDAbKaf7/wS65AGRH49h3SOtZC8IZ3RZQbEVu4Zgt+Bhe+NKfVPzgsNKFt
	 Dbvb9xSXdFj24EmqFRto0bIGy1d5efNu9yv9H4/TrmOB9uhApe1G+8DKPI0S4cpv76sCp
	 sdiZS2BVEXuGLxH0cv0LN4H0AC9a788BdGEPJSGpJujoLMVS3RyYVjfRCHXijtoIhvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sY8IG7oA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.35
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010035.outbound.protection.outlook.com [52.101.46.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EED606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 17:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3EED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sY8IG7oA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CjQ1LQ0lT5OJBuHKNruVRX3AhggqUNlgBYFT8OBeJlEFOSuxbe7y4UdgdnHJsiJIr/AjSViw/ZA19XQvaxAzGvhBj7nDZN/QUx7IIlUGUUPmOl10sreS5e3T+Lh10lcHciW53xKSGYbqrnPZt7EaxIlSWcRygvMBmDfvdyAEza5dq7ES7Ix6SdRxsJd1YN0iE6Y8M06v/RFYQmSdrANtAdd73WM+eLRDhP3yDsnVJr8QHlN4Qeq5cPJWH+oY8eXkxvhZFV4sV7lznbcEQT2XSnGOvQxU8vLFcJ+JpxZY40GUpbbFpSgAnH5xknseIBSm28S6xPlgTZVHdgz8DUl5bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FKoTqQUWOz/QbvrLyxHZpeF2LFvul2NACFpMNeiMOLI=;
 b=RDUhtdvejRHs18d+amkMbncPpkMap4xTnlOokH+prsWnd9Rqjhqcz56JoAEUl4VERBMX0h9hXUWV/+/wJs21rqZMyuOilgCxJRQKNC8eoUPYalRUaxmymUxlF1aWP4ta4Tet4bcTWKKcufgCOnxE17cZ1qzSiokrbooEhrQsTrXTfCPkqjUpXOcwjdHxu3KoT8DiP6511ohw/r462Bjrhazy6b0Sp1G6NNaCpKDAWBFGc9HNqV/KUFvdI87SyToNGOoC6C9WiBxeqbGgRpdLnznInzPTLfRU+b2fAZawCJDOk4kMABPeX/auPHUQlg5ivx+LQgkDVmeiOrv22y5Pag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FKoTqQUWOz/QbvrLyxHZpeF2LFvul2NACFpMNeiMOLI=;
 b=sY8IG7oAgakP3M2RNodkerRMdKT1WbVRbO3CEM12uqVYUJO5FnbGiNiUkwdssKCV8ZOlIEcwbaJsweV9WEarsznHkBk5Xd4DKHUxLXJFfy2vv1diUKK9hivJMG+PWbqC8b6g5KhfD5r07hdMqSljWL5E2/cSOI8zRAY74nyBYLkYB+CDjqRKDC1xsqcZtUmu44XmwnF5VQy68+lzzrL2kn+xkxUHBmI6qpLNNZwAnmS9lBhXKDpWZ67+cZsll90gZHHLdpIDo34RLRreEGf6crIBCTn93dMdYK1qtalqFBiF6ybqxEfy/JVJ8D/tummNE60LROcNV8C110zPXQtGPg==
Received: from MW4P223CA0004.NAMP223.PROD.OUTLOOK.COM (2603:10b6:303:80::9) by
 PH8PR12MB7253.namprd12.prod.outlook.com (2603:10b6:510:226::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 17:25:41 +0000
Received: from MW2PEPF00014673.namprd04.prod.outlook.com
 (2603:10b6:303:80:cafe::7b) by MW4P223CA0004.outlook.office365.com
 (2603:10b6:303:80::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 17:25:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 MW2PEPF00014673.mail.protection.outlook.com (10.167.249.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 17:25:40 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 09:25:25 -0800
Received: from nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 09:25:24 -0800
From: Jacky Huang <jackyhuang@nvidia.com>
To: <sashiko-bot@kernel.org>
CC: <devicetree@vger.kernel.org>, <robh@kernel.org>, <conor+dt@kernel.org>,
	<jackyhuang@nvidia.com>
Subject: Re: [PATCH v5 2/2] ARM: dts: aspeed: Add NVIDIA VR-NVL BMC
Date: Mon, 14 Dec 2026 02:24:49 +0900
Message-ID: <20261213172449.461750-1-jackyhuang@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-266936@kernel.org>
References: <sashiko-outbox-266936@kernel.org>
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
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW2PEPF00014673:EE_|PH8PR12MB7253:EE_
X-MS-Office365-Filtering-Correlation-Id: dc88403d-780c-44a0-29b1-08df593e1c7d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|6133799003|3023799007|22082099003|18002099003|56012099006|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8HyuXhW20Ft/us1cG4sQviUBmTIDpGEI/CJSAIpAuONDTZFi3oT+MNs0gaEzeFxyBeY1O2mU9oWWWJJiuTzwf3h247VpoCsHp/2tibM6b6vS00ldZopCPxvLex9YrK9LgDkBUSuKlKoKEVtKzcbXbt3bApI5txtk6+VnbXMRklrA1m8ISfk/2yoipneDkuGoXklMhAAu8HZgZq8BR8riqB3M5IDOja2EpO+2mtZkye0nUP/sOOT2svXiZpyeR/Xtqhgxy9vKKVVlC+Fl4059dvHZhV6NbmVZF/a+eEZzWs6d6/sJPQI2XGTd6PjGQrNXsNUAO9lR8Wm3RXi7rvqS4kn0hm5kPKISy6AneANEMynKJvWxzxrai6ebtsHXPbYQZjnVJ2CnYLjDfk/VhHP/14yxama94qP534kKYS1NsUnHSH252DyBKTmknR7fPwPznaCStPnHW6v3hjNk3Zmo2yeaxn+ya5PGzhHJXWef1yisH5J2V9uXJYaZkTrmQ40DIdcrUOpoEarRLI3pMqNyGDn0VmXZPi3vJXutwQShgLEDguZF4M7SrVuKBsXjOUDWqrV7xS7s2svff4d2WM6ofNpyJs+7DK2ZuBuxVjqQIAAUuoPhJVRmuJhITTbvNLK5p/+40mtpidKhXclYrSjITlmYMPNkS+YdXPolZqj/AdXAbsVx0kT1gNr3NZzsTSEvdANoh3ilaXWzr7hYeCFFGw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(56012099006)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XJ3nC+8QVXml9AX6vZawDNbNRvMI4lL6sgK92V5GKWYf8im0zIrOIOGU50HOm4EUGDnWbJOHh/XqHuq/Kf1viO4YmfS9P2fmHYMH/s6ZsFNGPnH9Zlj5zVsaqZbDkGTyt6r0E4kgTFavomAv/NC27sxHgQuGxXUctk77YHKxCSJspwkN3ozDg/1WJgthFb95+ukLcM3w48EGBncezE3GB4hvthlKRZH2caHUFCjM/Kl8IHAGFdaIgdSxFR2CqDCYt6p4AFdjTKvTdEL7q+xNOt7ZsFKbum/kWOMF42J4xqiW1Be2ZhGR3DBZE3SZoRStgFFhyineC5BbtQYmyzFpAjSXJnw4WeZh7Kfx7CzdgaWYZ8KHYt0dJMUNTLOu9VuDhPfXe7WxkRn2JbG9Do5PiY/cOMDbR41/HSQOo75naUvac358KnnpPgiTIgrfVvI2
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 17:25:40.9720
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc88403d-780c-44a0-29b1-08df593e1c7d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW2PEPF00014673.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7253

> - [Low] dt-bindings: missing schemas for usb955,cf11, usbif955,cf11,
>   and usb424,2422

The NVIDIA microcontrollers (0955:cf11) expose a CP2112-compatible
USB HID interface. Userspace rebinds the HID device from hid-generic
to hid-cp2112 for GPIO and I2C access.

Thanks,
Jacky
