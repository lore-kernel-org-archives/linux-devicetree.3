Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711600;
	b=vZ8TThiq+e6fGLcC4pXjBJIPTP71a1TlQLA/6QPyW8cfXJlMa44zCiUPhKUvXcT3o+8t
	 TRX2RUmequhn4bEbJVog0p8b2VWti9buNvD5xHE0zHuYXsCe7db3uUGdpzQpkswnMW6nh
	 Awu2LC0A2asV86cbpRbtTs6Z+1XP3BpuMi+cpa+/vjMR91Xmn+vyWx3uuHFTVNMbS0TCr
	 Vy84D4DKm5DmL/06Ewb64r+4FiPHr+9Uz3glaz0bfKplNIpmC4uOgVDBdhaX9Eh9cg2ie
	 jvH7JSxCZqZ52VwsWiKmMLrtmSa6MvdGFZW5Qgwku146+g3hzNA8BD1Hp+FBN/B/org==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711600;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	bh=FmU/8u89/JcJrusHr2klC/7pPr788o5aumdTpkDcSDc=;
	b=2BLSVKz+pG62Y6HU/u0vR/+h308qrXALNDpQHfdKcFMjkgOxsSj0Svkdm50Sfu9CM4X2
	 +Hpjv1SyjaSquvUFMc/6RUThUJAHjwkKiIVMyBKKop4KU6CcR0SWOkYCJwwtcLgD0Eo7F
	 vIKoRaUKfPpABRbw17aWEuUF3iup/enH1pL87c0to0u+LbnunsBCGsiYFm4WSP4iWBOHl
	 R72JEzJ0iaXDKL1zTirBh1g95KwV5YRT6TP/U27WLlJtDIOKPGFL2Vp3Y1V4ayOu9G+Wb
	 DLrCTKw/Qk/pYKk/wpoJZQqkhtE0jng7n/s8WP1o65OgF4Vs8VZVe/oUoKcNdolSBqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kz9d2rL5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.7
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012007.outbound.protection.outlook.com [40.93.195.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFC3606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 06:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEFC3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kz9d2rL5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oOCjgTkn6DgNoeKnjaGcjyKWIii6DwrSabWa7IZ4TVqFrD7IQDOjcG1IZx12LLQPgjJcX16OM2pcjl8m8PMD+PxXok3S39Ba+RuiXovJLSFX2j/hrth5lHCB04KM9iyxadRncy13q80IZsX/4beTZWvbUMizGZnNYmjwV+iT0CeOKQi36cQtxrY/ix9q/FfYLyjLC2EGeSFFlLNLhUqCSbRs1q1GhxzKXV9YBVMykRLrtJoc037DQLzBoOBbQyYWTgDieJBZpQHmuMrPtNDOKgzI665fwo5vYQi1ZNf4GtfQBMey2zIPkwMYd2LBoXnVZ/unZesPU2bWwxc8nR6SfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FmU/8u89/JcJrusHr2klC/7pPr788o5aumdTpkDcSDc=;
 b=Jx5ZitxJWbXo45VnKNxLMvaef1FkL6Z+TW3Yjvfl08zaoxw2IOSqs4xw2KVQdnlbu/c4cao1MfOOVyUAXphjQ27nOCG3kvPyuhVRSjFBteXXYmVYU2RcKzQsG8bpqOY3pr9AnhvnHM80xaVLYanL+jqC7heLSyPE//G+3gSEUV50QtRl1L9UimNZnGy4gwUoVp9jd1z4ZUQBZH6fUe50jOaRRbgl+42KvbBhI8S/+a+hpWuPz155TKXGeV5dWj5yFStx852h8+0PLTFwFfLbsETczbaMeB5VNPV20W6etsEQW3Q1e9YhUA5Je3BZwMQAu0SgjJFj3n65uIpdInejeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FmU/8u89/JcJrusHr2klC/7pPr788o5aumdTpkDcSDc=;
 b=kz9d2rL5uyDiM9YodHMqEVHx1TeSop1Z3kN2f7JpTZnI825smYw1RCVGdJ97gxMivWSfWaxfRD4GaTw4rlR+IlQZNVFopbrT4JrVZn1Ryap3EjEUAzz3RW2/vnc4ThLucrHhGgxpTdLP9at3jTCcopW2P7+Sq4M/6jY6skXFWQE=
Received: from BN0PR03CA0030.namprd03.prod.outlook.com (2603:10b6:408:e6::35)
 by LV5PR12MB9777.namprd12.prod.outlook.com (2603:10b6:408:2b7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 06:33:16 +0000
Received: from BN2PEPF0000A805.namprd02.prod.outlook.com
 (2603:10b6:408:e6:cafe::7a) by BN0PR03CA0030.outlook.office365.com
 (2603:10b6:408:e6::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 06:33:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF0000A805.mail.protection.outlook.com (10.167.245.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 06:33:16 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 00:33:14 -0600
Received: from xhdharshj40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 00:33:12 -0600
From: Harsh Jain <h.jain@amd.com>
To: <michal.simek@amd.com>, <srini@kernel.org>, <robh@kernel.org>,
	<krzk+dt@kernel.org>, <conor+dt@kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
CC: <git@amd.com>, <sarat.chand.savitala@amd.com>, Harsh Jain <h.jain@amd.com>
Subject: [PATCH 1/1] MAINTAINERS: Update ZynqMP NVMEM driver maintainer
Date: Tue, 8 Dec 2026 12:02:59 +0530
Message-ID: <20261208063259.739711-1-h.jain@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A805:EE_|LV5PR12MB9777:EE_
X-MS-Office365-Filtering-Correlation-Id: ff9f4e10-298b-4365-63d9-08df54f524a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261028144727099003|261022105027099003|261026121527099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	tahqM61Qfsh+9SvObYJXiaMbX6mugAtTIPljt5mwtMl7it9sJpJR0MFAJIIgeSx9auK0Nxf3AQz5TzL8+9c/C7mJFRZbUTQwrF866kRBGiOoDgMDeos/TPk2eLuLMTFTmc9PTXPdsmoxu1q99Keb4xCWqVfknu3ZNQZ7fZkQAG09PBqsUclJBF6DZgJb8aPyvfHmUDt/ry2+dJdfSXmkpXfr/XY946/mwm8EeTzoh4RqTSUas7JxuRDqI2GCQB4yVhfsdOK4uocTSV+SvU9+bbmolro90R8UMlMIxNoX4+mTXKrX8GrIrrWjOguiHfZgetZWJBMs2Du3dQu8764UPUrD1ikQc9rEnD4W8JdNUJhydhgcvFKlvBi0Dwtgf2dWgy6J0fQOhQmpOjDoRgeAteQ4IQBMm9a06T9K1IAqWYsXg7yjFJ50afHITEgigXjKeNoGH0TdqfqvNqol6S3oCQ8ZRKOn2q1OorjKWVCP5Jt+cHo8pGa3mruArCZhDM7zuRaXKmQiYQqHFBLpMXIR7YCgFomshE1u5l4wTKJmPMvTZN/AB1UI0Cz2EI+78wBBIA+cOTIzQF1x5Cw6hwICR2RLX6fv9a9hiqT2dX3uU6Enk4voIeiTIXcOWYLlWOTrooJjQblOfsM03BxmnEiQhWJJvzpm4KXDBh9g8X0WsP/tbEjNrL+zcXazXu4zyE2SFK9c2/BLVqL0jSrVY5xRGQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zov7o7gS1WFg90hI3gJg5bYq6EHlyAQSHWpgQrUITSjmRnPvXwwEapE1RDJkk6516yH0mJVbrou+fQZHfS/U/eLsktJTg/oweVUvoJ3fHqbtjfopC8n7dZ/AaWlF4RqEgN3wNJwAAxAWRvCDJKp+K7Mak91r7BaybYiS9pZufXKA/gvMJeOQDQH+PYbp7etAgErFtr3JUubJq9Py0KvKXEDKinBaJSg9nk8HI/PDW4byEaFCrvSsqA8i2hMMJhOMjparyZ39WNtsAQABfsk7wjqej8N9E/WsVkFaMGnszvhcRVE8yRi2MUT4MFl/zchuVynW5HT+DQRDfNQQw3fp0ZFA0y7f0BMtfqUN8vHoZI267ty0/7rhKkWGOnm1hAOb9blbJUgkXmbfP2sv1G8PjEMWqVZE+zLnSRQImkVo0xoBfHNf5QRIsv3sHImNnDxI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 06:33:16.8261
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ff9f4e10-298b-4365-63d9-08df54f524a8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A805.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV5PR12MB9777

Replace Praveen Teja Kundanala with Harsh Jain as he is no longer with
AMD and not active. Sync the matching maintainer entry in the
xlnx,zynqmp-nvmem device tree binding as well.

Signed-off-by: Harsh Jain <h.jain@amd.com>
---
 Documentation/devicetree/bindings/nvmem/xlnx,zynqmp-nvmem.yaml | 2 +-
 MAINTAINERS                                                    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/nvmem/xlnx,zynqmp-nvmem.yaml b/Documentation/devicetree/bindings/nvmem/xlnx,zynqmp-nvmem.yaml
index 1cbe44ab23b1d..7158068a44011 100644
--- a/Documentation/devicetree/bindings/nvmem/xlnx,zynqmp-nvmem.yaml
+++ b/Documentation/devicetree/bindings/nvmem/xlnx,zynqmp-nvmem.yaml
@@ -12,7 +12,7 @@ description: |
 
 maintainers:
   - Kalyani Akula <kalyani.akula@amd.com>
-  - Praveen Teja Kundanala <praveen.teja.kundanala@amd.com>
+  - Harsh Jain <h.jain@amd.com>
 
 allOf:
   - $ref: nvmem.yaml#
diff --git a/MAINTAINERS b/MAINTAINERS
index 6f5a643e88f45..f43c3959d52c4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30869,7 +30869,7 @@ S:	Maintained
 F:	drivers/crypto/xilinx/zynqmp-sha.c
 
 XILINX ZYNQMP NVMEM DRIVER
-M:	Praveen Teja Kundanala <praveen.teja.kundanala@amd.com>
+M:	Harsh Jain <h.jain@amd.com>
 M:	Kalyani Akula <kalyani.akula@amd.com>
 R:	Michal Simek <michal.simek@amd.com>
 S:	Maintained
-- 
2.34.1

