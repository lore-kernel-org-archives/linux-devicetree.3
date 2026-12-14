Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229112;
	b=haGOO/a2cnW9K7Qalj1/AY54G1m8mQhhVDHB3Z7+FokE8HbYbUwW3lenX2vog7/OdixM
	 5Tc8akjEWVF+Y2+KVkNQUlMj8V2E8KrfZct987g0UuY9ODIlmUroNrzYcd/EMaHH4DFcw
	 uK+YDMm1fduZI0QrWE7ckgXZtqESXiUn8Bqu66z9P/ysskgK3k18hMCYtSBoobgh/kCe9
	 fKojwkK4ysl28zTTDGVC0tINXqcBkiIgl74SV4Ev/MxHecG5X21QjkJxMlzxTRUIvQbIq
	 W93EXQxXPIFKiA6V1mE8eLxti4w49QUDTOec5zin+YAYtXroT6KwxW66ZQHYHNRO0DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229112;
	h=DMARC-Filter:DKIM-Signature:X-MS-Exchange-Authentication-Results:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=F6VETofIafYAv7wMUpFzivB4rpSwJlFa6N78IXBNpHQ=;
	b=3tj7KRhVO699l+6avKqjkYCwtToKX3ZO73epuH3+cAmfox1hZ47YfEmf0Bjo7A7D+wY7
	 PzUmdFc8uZao65zuvQRrDiHjeGjLushe9p4uYispylmTv/be2z3A5jQ7E26VLgoFcDGSt
	 c05VUUBWapQJk/rNCrwvVK+Y1skI1rSK3AHrT2M+x2OvNdv2qfhclyiN7XEQyCOmk0Rsv
	 G1YlfZSRGNcdg1Hzy2JlE65hFV6MDIpGoQSswqW1LHojMFr44NtaYwYYRFoY3rxI+2gmK
	 aFvso2pi+OSNhxUBFBGmCVlVJb6K04gMIEVsx+v5iSJ6wIIrck1jq2a/KmxABkV5q3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CK6yNCAG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.2
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010002.outbound.protection.outlook.com [52.101.46.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E04606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CK6yNCAG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BtO2kUrJojgCTSqh9uPXS+uWXURvX6l7d2MI90RL7QSrijAo9Q1sTxj+3780T63a2Jhzf0UK9tpA7RoRnuMUthntrQrLf1tbOayMWD2HgclccsabKNTJLNaowzoloDMly6Yi5Fj5X/9YL3pbqAP3nHCiSZPBhmmaFQ+Yiiabg7nBEg2mDNdvqP7L/anZwrtZRrkhUh9GSOj3RkY5x0ynfeq6VG9V20NwOS1IllkmcaP8QoeeUfNnh+Jp6V1fG3onzZDe2lUWW/dw7xg3wqy53U0up8g9S7wfa+XqPEd64ZnuXNTbB+sRNsj+dtz20722N77jQWMWKvSFtZtpNf7gkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F6VETofIafYAv7wMUpFzivB4rpSwJlFa6N78IXBNpHQ=;
 b=dfO7GdmhTYkFoGzR3UXknYKfxn+Xl8YeCIKKFGETgKc6PrZFKA97rjnZYeU1KU4lcGRWW9WMAPwK6MdNQJDjDKhchXWEsP3KxcdXgTQw9gA11wK+bTEC5OwTm8XaYA6Bqz85AwSUQ6PmHu5ZZS5WJ8XuGus+Hx8jSarQSL9RZZKL1ZpkTeyAW5qfAihtZzXrW/W55nNiUzanKyv27jaclQxmaSRHhHNuWQLJw5voyuDm5RYuOqqzsTO+yXOKnXw4ZhwjR/avbrNtV7xAnrTQ5nAvOlHZ98I27NezGCciLD/ZRp6g2c8lAEXL5gLolfC8UbZuVL3JqKsDJ1j2v4YeJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none
 action=none header.from=nvidia.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F6VETofIafYAv7wMUpFzivB4rpSwJlFa6N78IXBNpHQ=;
 b=CK6yNCAGM9kVcQJZVbSy0qhVjRkFaF1IP2D0Y+r2RH+t+KvetcYlHrawEIeWhIDKvl1rn50SsVkHQ8cz2jL8a6FZ6CdZUwMIQaixKd8x/rSRhWUgUb8qHvZrSbsc37Xe2LZ1WH+139umuVHYtkqbDZ2jpjcMcbUkV56yuLnMj8QyeSSC7hD0qHgqt/aaIQFTYV4cEUJX4HTkQnoRbV5mBYcN1SIPf8PgB3e0v1FMEicQQk5od6uMGsZi7rGITDuJl6n5QnmC9CtO1Q9w0uWnpwgQ+xHuACmZTsu5wcy1EU1+w8C0QoE+7KsvAAqMlXYjBuJhNg/WlfdNemNQl/EDJQ==
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; dkim=none (message
 not signed) header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR07CA0018.namprd07.prod.outlook.com (2603:10b6:a03:505::22)
 by CH2PR12MB4167.namprd12.prod.outlook.com (2603:10b6:610:7a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 06:18:28 +0000
Received: from PH7PEPF0000000F.namprd21.prod.outlook.com
 (2603:10b6:a03:505:cafe::46) by SJ2PR07CA0018.outlook.office365.com
 (2603:10b6:a03:505::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 06:18:28 +0000
Received: from mail.nvidia.com (216.228.117.160) by
 PH7PEPF0000000F.mail.protection.outlook.com (10.167.243.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Mon, 14 Dec 2026 06:18:27 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 22:18:07 -0800
Received: from nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 22:18:06 -0800
From: Jacky Huang <jackyhuang@nvidia.com>
To: <sashiko-bot@kernel.org>
CC: <devicetree@vger.kernel.org>, <robh@kernel.org>, <conor+dt@kernel.org>,
	<jackyhuang@nvidia.com>
Subject: Re: [PATCH v6 2/2] ARM: dts: aspeed: Add NVIDIA VR-NVL BMC
Date: Mon, 14 Dec 2026 15:17:36 +0900
Message-ID: <20261214061736.510894-1-jackyhuang@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-267138@kernel.org>
References: <sashiko-outbox-267138@kernel.org>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000F:EE_|CH2PR12MB4167:EE_
X-MS-Office365-Filtering-Correlation-Id: 8401e928-b588-4e65-d3ff-08df59aa1158
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|82310400026|1800799024|23010399003|11063799006|56012099006|22082099003|18002099003|3023799007|10067099003;
X-Microsoft-Antispam-Message-Info:
	L81ksGk8GkdIB8nih9BgwwqMYoCzhqmkaPcE9xPuPG+GdRD1VhFr2g6veUTt4J4A9ohe3+kJYh+/62ce9FBTrpBqn7xNsVJvcJgdR8TiVBeeWwSc6xz0QsriUWIqYPfx+GS3FJeR2MaOLnrD1tE9YpmIbtUoJiJRQZiiBOV4U9B52U/hp+E677cGCsXwH4yILNKfqAmBWgyE/6qMWMUqRR37WcuaoPoR4oBUy7ja0FfehjsUwABFUc1F4Op77vO1sHTfv4aTWMbNxVbPSxeqTLCWHPUUrR6n+HCEdmLBGg+z3TlrizCApPaarReT+KAogWVa9uxhx2KKp2XrnbmJjiu60Z9y8EOIrhO6PxlHyfGrebU1P79bxfjulEQOOKVaV16Na6/Qxk/3xq8RLdxlbtmhetwo5YGGukBXXrBi55s3hhCnM7VVqOrw8ODrScFDucORoIuQVm1sG9QwVAzY2Arg0fY+aklFX2bLg+nEnsvHV2odaDYKcc6AD3Xax/xhb/w+nOilVyMNyZ/BbpXKBLgcIkRvKJZQaONwvJayWUKxo8vrwDqI6feY5grhyCig5MS7wtMcyAsloS4EGx92drmQ481N4Yzo//GtPOMuYn3ds9/77vTkIcfSvq+lpl3n/9vPn3oQ2897xtBE+YtX9Lg+1Qliku55JeNJ3jxFS+M=
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:;CAT:NONE;SFS:(13230040)(36860700016)(376014)(82310400026)(1800799024)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(3023799007)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gDfEFxL0fsYxve89+Wi7RT+tezDeABNtzrqT5PuTsHLsvP19Do7+mlGj/nJUk8uYFtNsiVcKl1ogVVr/5acvSH7NC8+t5bI1D9M/97tX2QulqIhc7jyBuJV9qzPoqC//B+YPCtvPZUT7wbXfo4achYUGwC5sMUpdOM4CG60p/unzqXO8HUIq7fz73dJ0/efu3FJlbgxohHimX5Lz4T0SoOyrLjzrnM3y7nczuLryP9ZQLylcEWBR2My8FpcRwrEXI0XTKNoyBIWypjoyoG/CV/PTF4+AGlo2Kb72PN/10/+I0V2PlICiUmY1SMtg8uzdNhJG6nabzMkS1ZdkPjptYoVzud1xc2vrk4af2GhRNua19uQHnX+Fvm3aRF0vBarsptxS1ZrXzfAgeMRQL0wEmDf6LT23N0EfyQ4y9ngK+NSlSJCcReLevcRtTD4kWnqF
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:18:27.8640
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8401e928-b588-4e65-d3ff-08df59aa1158
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4167

> - [Low] dt-bindings: missing schemas for usb955,cf11, usbif955,cf11, and
>   usb424,2422

The USB device and interface compatible strings follow the format
specified in usb-device.yaml.

Thanks,
Jacky
