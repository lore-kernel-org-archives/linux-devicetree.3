Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798420223;
	b=jG95g3M6MELdtVBz3HtZ3ZtoHH28P3F/vRM8a2wxSixarNhhQTRWT+26GmUIbkm6XwDx
	 krGwJPsDXUsDJLhH20Yyz+aKOZMx/2hVuaqc5s/Fe7T1d07PmfbmOiuxajAi6AFhY/aKX
	 8k9Fv1wO+To+Int0Yy2Wa70IdgPynUk5I4mVAfR4ceOJH060XwW+SO1DsPDBXO7C76cjC
	 S0bxcSoe3gfuGNq4jzzpUBHiqD6dO/OzdAW/OF32/ueCPld5uV67V++4ignW6dAZtIXNh
	 LMf+23YcqVTE4cqCIp98prfTKMxmwmsuhGMSMhWJccx5ilvEiaWnvDyZX1D4zwEqA/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420223;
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
	bh=FcI0imfJ+FWyYSeLYd8jM/wRbTwM9uRduI9A5Gk2IlE=;
	b=dCrHIXYl1+//S7zhlz6nEhHuxm4pLnPl+VHzXL6kCCoJ61VNd15zQXRKIgM8V1tCltb9
	 r2Qt+PcWGSkrshfTL+6b0q9JZT+DibVtlsMXgVZzOLnhSSSz4oI8ekyTGhntz+X4wQJmR
	 BU1YBElbFq1Y6qzHhV5H7odA+PqbRNeF5yyLPZ8SvU8uQj6QKoErUUmrJRECBDIFsZAxQ
	 Rx6VU0RYqlu8PwOJfFBDBcTNU/to9Z1bcr7Uryu0Iob6zq8t5YEIsqhqU3i2S1Tc1kKVg
	 QH27Fw4WdxWi9KkKq4bWjJiIZpS1pQfYgN+gCSbYB06CSQSTsPKDcG8B+9uhHhVkEeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=L4tmRjUg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.26
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011026.outbound.protection.outlook.com [40.107.208.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CDB606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65CDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=L4tmRjUg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hTLo1bVSLvVrzfW1/jVKLiLtzZJ+p/NvkeMKTSgDjpE89vUajncnG+1kEYQOInHE8q4g0b81FN/IMh7v07zzhwPgBPlXVKln/gqMamj8YSRg7NkfSBeWgQVJ3kydnMQwBmbTYszhUDjWXQaToGnL5TsRLNqm8YScpB+KQfCZtM+MsnXJ9FutV/AIL2R5IzurAUTondALMibdXlQ4vXzROTVNH4MVrTeXYfFtRtCEOI6av3eyeQoPxiSJXxHFvAlrytHJT7ySjfrBD0r5Ay3awTpmwT5W9wSIlijp8/alnBqmH3DHFAFEbevxaEVdqwKLwe7Q2P3lsE/zblzUeYDzjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FcI0imfJ+FWyYSeLYd8jM/wRbTwM9uRduI9A5Gk2IlE=;
 b=WlHnMkv+hrNA0okbNCODb0T7mtM2TZgIAEk8/fxUinjpVKB84BZq8CYuPxEvwTGLAPOQVD0AfrSBxPFh+eZaZDQjy6/vnZT3tgan/lA7xIkwe/1iW2jR2IRJ2Y0xLl1b6nZ/9H+H94MkSkR8opO6IuDmqbLgZ0RiDVY5iANUPuzddklDntpI2bI70aT1BzNCYRbaOg9JZfrU+XEHfeY7K8QX3UoomdX18jEeMhwBcXyHMnYoN5Nl6iymLpd9Gh+OPIVEsijKDvyIdNCju4dGdQIUzw2hsSEyOVWoMiq7MndU9EzVx4/++rOpXsBJo8NSfZUrLOUksmFCJUJEKCIx5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FcI0imfJ+FWyYSeLYd8jM/wRbTwM9uRduI9A5Gk2IlE=;
 b=L4tmRjUg7KLL4hE01ZlswcKYyuA6krnNFqgOYCCXg/6EVwOrqhzSc7tCmOBmS1Pd18dAL6/vYTTHigKEF2qWrJwcG5xHLRqB47rPmute5oXaAKpez2tesJYODuzFqDtVFsbZH1ztpKKoz/8kVHonG0v3eQYvyjIkk7aEIEmlOQtHjbwOBNHao8TR9QRmfacpMz6Amw0Lj4/F8jRAl2XQGgZD0hsj2oei1gbHMcuOShVmOnjyKg+YInb1ZgeeQ0pjVIMw0z+g9pNWhFoDVKSbJ/ZQWrlw8/q1woeO1V8J5aL4qgTqjLHWI4Hlhf0HeflnLbdUKH92aiwpziFTzRhTwQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by CO1PR03MB5667.namprd03.prod.outlook.com (2603:10b6:303:95::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 01:10:21 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 01:10:21 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH v3 5/5] arm64: dts: socfpga: agilex3: enable SD card on SoCDK
Date: Mon, 28 Dec 2026 09:10:05 +0800
Message-Id: <26d2687eb1b246b12175dfd62d41503e006a87c5.1798419244.git.tze.yee.ng@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 78821eaa-75de-4fdf-e1e3-08df647f580f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|261223233116899003|366016|23010399003|22082099003|55112099003|18002099003|10067099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	AdfT7LEfas9FKUVcicJDYHcMNoDzlyCS0lWRnC5HFdd5yIN/CUY1APsbnLv9toQpXIlFIUS7OgslQx6DlNpk3qN2XhGwM5eVeHqsJhUbCWGLzyKTagVTQnk4K/8FeX1/MVbKYAXneT4qHqq8TY8/v/i+lZ7mUXbqlP0Mxt35paKitkiIB48vG8ILHBsVl8Rnp1yitCWXlaiweCpvTrdHbCMfo+ANsaPex8FnbQOWfZ2ggC+GD6Jt/HkW37g//V3erGzpc9GBHOKZV5pubqTiUZhFgzB7XvHYRfnizFUOa4TJU+AHmbdxhSHndNdb5WgykCpZoQdCeHEHaqrVktEyYvVb1xpVgCOzcXMxXlAIdpT8odF6lZAS9sVtTwLXC/9av3HJMoODIE9gn6AcsckBuL6Gf9lrFhu+Z+04jj3Bq6bOEoGLmzt+M7JbuYnMSaYcIj1zcHyD0d2PuFAuY+RT4J3TxiIdD4fSQa7b8Gyw4lwcf38OZMB5jNa02XvlLgGe+m0pTR3iE5fbkiR4bdTlXWKK9UTnLUMgBNS11KgmuhRrsVs+cJaahpfKKoe1n5lgQ7phDhm99PkSokPeB3n76qBcpQdSjJpHXz0ONaVLSlYPnjNSfKpIGRc0HuU5FVokADeD8vApyv/LBdGvLaxX7Wz9PfUtve22oPvSPPXGeho=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(261223233116899003)(366016)(23010399003)(22082099003)(55112099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gd6yIsG5eeEt2OEgIgELzSyH7aCUHW+3fX4HrXA3PXqJ4PMAH4kYkbnsUkct?=
 =?us-ascii?Q?lVU6NXgeh2HSlqu6kIOnJ5YdwNPx3bQS7elyYj+GqmNUhaX9xbVw2Y7kUE7Y?=
 =?us-ascii?Q?9f24m6xSi9yykmnQHlm9J+qy79L/gJGJrUHn9z/74wTBslqa94oIX+Sw4ZGb?=
 =?us-ascii?Q?Brz0qVa9g67ERxiPnEm2EiKKyM9kBqmNzWG3J28VExTFgdfbYlBVzvml/oHS?=
 =?us-ascii?Q?K0I+98iUfXwjJqAYalyGI6QhmRbA2Hc+THZcvOMILqD7N0BUBzdnN3rY5iW2?=
 =?us-ascii?Q?+OL0zV8XHxPp5nWPoPjnk1QfmpzA+0qs2hbCi1dYQbX/Kpefkgtv91y6Q6J7?=
 =?us-ascii?Q?sVSaadFaaUQ8CSScGdnCYjQaqVXQYIUov0HLgYHAOR5vBc1FPQMSYuaGHWer?=
 =?us-ascii?Q?RuzBgWehrwS5CYGFFYlIKMNnWzZhrCqi5vOd/+4owNyyA+PaiRzp3PjpXD/b?=
 =?us-ascii?Q?K97jHNYDzSvBcJq5z1xipRa6xRkm+wFpI+NG49p6TtdLIHp5bW1roVjYxueW?=
 =?us-ascii?Q?x92hQbk0CCwP+HR/kTyAq68ivEeJKZA3bRZLUXs1WcNsAGqI+FZH0Mj6B3SI?=
 =?us-ascii?Q?QemG5jCamat4oSBkvxwOfNmgBDDra9/gCAZYgJdOpfTs5TpIyo7Id6s05+eJ?=
 =?us-ascii?Q?s0BwZ9EC7TeO8jfBkoWB/p7xyDBSJplkV8vRcxoH0ArCqytyVHaX3Qgcia/j?=
 =?us-ascii?Q?0zMKW+mGzysfQNCTTQ4U42xp0WWYD8yu7ctA7PM+5hfDwc8sD3PgZ25KEWO8?=
 =?us-ascii?Q?M8HIVOZp1A7RAE8YGZ2K3W2sZBRMcPouei+FwfW+eXcexwkUmI3V7fK9/fnG?=
 =?us-ascii?Q?FjcCmDMj4W8k6zWe2hFC1AscltCw3+g6lCE7mKaYUNYqHEjhzaZs1VU/5Y+b?=
 =?us-ascii?Q?jKEphYgjiLM3gw0v3kBsBf/UQ/W/u1js7gGAwBqqaUEGvHCxFQtPb0tEMzwW?=
 =?us-ascii?Q?dzqhCSZLsA0PVq0rqonuv9vVkMsR9BRym4MHm1E3R/+SCib9bqCiZw0iIg2W?=
 =?us-ascii?Q?qb7/pFeBWIUWcQfNHD4mnX7HgxOq7JoQ1/NC38pqRhC4KZ8dVmjXLs5YUUh1?=
 =?us-ascii?Q?oHNiDecXP5D8IOe9LkXniLboZZRlmi2N9if3QHzonxhz1nvZczh7sh0jaObK?=
 =?us-ascii?Q?jzVCB5kox0jG5QQKZkQOvloQ36Ak8OhPQeUZv2G8N7x8Ni8HEcT8+bVWf7TJ?=
 =?us-ascii?Q?hB4+7KdQWCDv7hSzsARxyfx7AZ2bn9/NqdSSgI2QkpDpwS0UDbL9bcAGql/0?=
 =?us-ascii?Q?vMRay2hFyKOFJhEgprLoLFSECTn76H2wRYN03s2R9tS1OxP9G7TWgjq5M2Nu?=
 =?us-ascii?Q?k2hrnj3hNmChvthVRKnNVnC9cQmDGXe3vGH5vsNNZrDtIwBBJYfUMiyFL+/G?=
 =?us-ascii?Q?qxhRonqhi+XMQizx7WnSZU5BESqxOsLJuONFyROeX/Ehu1kAmGyZQRcBMo2m?=
 =?us-ascii?Q?88T6nC2Fjx44pqy7yEZnwuPNwmAzTxlE1++9j9zTJdP2qfXvv/3gK70Suj3T?=
 =?us-ascii?Q?KMHUf2996CNpjXvTVJgCCAbGJV2MLQXZSWKT9+EPpEYhqNMLMguHeo+EX6aB?=
 =?us-ascii?Q?Mhm7WikdoSeLMi6cV4M4FVucPxmy/58GLVjX5jpZyl4V7A1JVsTr30ef4sNz?=
 =?us-ascii?Q?WztDv//vUJdPiuBGp8/rF3D4wFrgVsHTMB0bOBLGZAsMbfqbIUn/qT1JYOuF?=
 =?us-ascii?Q?C2GqBED85SvAwIaXJNO9ZhMQowyS45ARKTQE4zC6goSskEifH6YNWYIVp98r?=
 =?us-ascii?Q?KdGxFvbqdg=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78821eaa-75de-4fdf-e1e3-08df647f580f
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:10:21.3723
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WWZ5zVM9js7rqIEqPmqcWISX7tb6yRVZMEdj+2AaqQMUl4hj0A7LuyK5d7s50bDpBXibuQip7FEbrhMvOM2Hrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR03MB5667

From: Tze Yee Ng <tze.yee.ng@altera.com>

Enable the micro-SD slot on the Agilex3 SoCDK board:

  - Add the fixed 3.3V card supply and the GPIO-controlled 1.8V/3.3V
    VQMMC I/O regulator.
  - Enable the sdmmc node in 4-bit mode with SDR104 and DDR50 UHS-I.
    DDR50 has no CMD19 tuning and the SD bus provides no data strobe, so
    select the fabricated phony DQS read path (cdns,ddr-no-lpbk-dqs) and
    centre the read eye with cdns,ddr-read-dqs-delay = <96>. Wire up the
    vmmc/vqmmc supplies.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v2:
- Set the DDR50 read-path tuning (cdns,ddr-no-lpbk-dqs and
  cdns,ddr-read-dqs-delay = <96>) on the node directly instead of
  relying on the dropped shared Agilex5 sdmmc defaults, using the
  merged binding's property names.
- Dropped the commit-message note about inheriting the dtsi tuning
  defaults.

 .../boot/dts/altera/socfpga_agilex3_socdk.dts | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/altera/socfpga_agilex3_socdk.dts b/arch/arm64/boot/dts/altera/socfpga_agilex3_socdk.dts
index b40f28519334..7b7215c5bb40 100644
--- a/arch/arm64/boot/dts/altera/socfpga_agilex3_socdk.dts
+++ b/arch/arm64/boot/dts/altera/socfpga_agilex3_socdk.dts
@@ -45,6 +45,25 @@
 		/* We expect the bootloader to fill in the reg */
 		reg = <0x0 0x80000000 0x0 0x0>;
 	};
+
+	vqmmc_io_reg: regulator-1p8v {
+		compatible = "regulator-gpio";
+		gpios = <&portb 3 GPIO_ACTIVE_HIGH>;
+		gpios-states = <0>;
+		regulator-max-microvolt = <3300000>;
+		regulator-min-microvolt = <1800000>;
+		regulator-name = "vqmmc-io";
+		states = <1800000 0x1>,
+			 <3300000 0x0>;
+	};
+
+	vmmc_reg: regulator-fixed-3p3v {
+		compatible = "regulator-fixed";
+		regulator-always-on;
+		regulator-max-microvolt = <3300000>;
+		regulator-min-microvolt = <3300000>;
+		regulator-name = "vcc-sd";
+	};
 };
 
 &gmac2 {
@@ -121,6 +140,22 @@
 	};
 };
 
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	max-frequency = <200000000>;
+	no-mmc;
+	sd-uhs-ddr50;
+	sd-uhs-sdr104;
+	cdns,ddr-no-lpbk-dqs;
+	cdns,ddr-read-dqs-delay = <96>;
+	vmmc-supply = <&vmmc_reg>;
+	vqmmc-supply = <&vqmmc_io_reg>;
+
+	status = "okay";
+};
+
 &smmu {
 	status = "okay";
 };
-- 
2.19.0

