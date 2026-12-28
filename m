Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798420221;
	b=ZnewFF0kvLSE7ud4z6eA/8htreZMtUwcP+iVehguVIIYeK+GUkDufpWaFJ/tlSqBmBWD
	 g1r8I6Ox0S524iglIzVf1gOSnXRpNj2j/R7u9kl7dV0ntYEfnHoe8gugoT5zPzZsUIB2K
	 9bS1wEk3POQwRY6MUxTABXesrkv+BdB06qepZvBRvG3MfbAybuC1dDcc3PuSWlMXjbhBc
	 c/43NUiYJm/PIlvNcROvR5jyDOsL2JaMkTxj5QnV51n9N4ybSNik9yBNbgS2uMZA+SGcK
	 /XOOCZ+F/vmExY0QnbrEi46zMOms3CzxnuHMB4RV5U3/NtAiPIFMe0AaUdSdjmKziVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420221;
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
	bh=05KM2+Nd8/C1KxkNBFSiRzPinxb6cGuGBN8xN48wizo=;
	b=lnftOBVldrYWx15vwAetyHFj6gRtsN9T3uQLB3h+t2Un7Lck1Gis8/ub2G4ERQFN1E5C
	 jqE2iV4/tE9lvsvG3wOCc3YmVqZU4IEBpbzAbxL/IdeT+ZIAuzVZDRbxiiQ8zP/yqgZ77
	 so3n6ICnYBa050194NjZVu+ZWWeF2z8aeJelqAkR3OCAit3/SqGqbYTmXxuSdhcbHILA3
	 Aw9JBvPfDIwf5yLFtq3ZWXe9+BDoP7nexWd1vj3NsIjmtLbKghsBEasRXDRV4xkwQTTe2
	 P1E39dRKsdlUav58mKnjqK8HhfBFUZiEditXF92rIbSiuim4gCrl/rta6CHpjNUijmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=w4ZoNBSc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.71
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012071.outbound.protection.outlook.com [52.101.48.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1533B606A32A
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1533B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=w4ZoNBSc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bWNx5j4xUAFLA2ydTftdyKCe2iiHp4SIdBAKH7cuIt+97x4H5i42vcvP+HHb4Vvo8sMvrDG9mXLX+rudjWDlG5PuMTNpVz7atiVn3qulj7Q6QeJZFUCyHfGSpSxsupijgGKwG3la08Iyv7ZGCpI5tG2PaNXnmTIrUn0TgQBSceZeP+suTXSDKiRiv/27Fpwn81H2u5LrM4g8c0sx59Za/oDqYB+iB31tf9Zel4MFTiEUYXXecSh+pqbkHFh0aVyPC+DfYckR/Z1yIxSaDfLsmZuC4HRAQGvNd7Fd9KGAttPWn6TbE4EQqYtjNfBCL4BO8GL0xEO+X8+irY/TEVgmTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=05KM2+Nd8/C1KxkNBFSiRzPinxb6cGuGBN8xN48wizo=;
 b=MRYQNVNSexVIVSPsYxG6GL23nI0Ujti7zGlD3nESzfT+NkrHvrDLPAAWuK4FjgTCDoXD1r1cun14JVrB5k49TqMvojlKNxf3adGDfOJT1dNaPD62bp87/5PLKe/n9XujTOenya8WE5z85F04xiypwVTfIN4NZo3fsDMBRWa8YtpE1pWtreuJaHZjb6EnzGl/liCtVXQ2wcyqTaYe70Jcg55bdvjO/tbUwbSnDcRsi0gX7i4TD8Iru3nXW8yaUxgj0w2aa1bFL37/n6ZKjsRI5ZK2DKEaqwJGBYP+Nqk5QABz4DWoPnA5MVBpbBdZ4VEYbGdEjSu1qf160mKFJrpRzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=05KM2+Nd8/C1KxkNBFSiRzPinxb6cGuGBN8xN48wizo=;
 b=w4ZoNBScM/STvP7zOZ7i7YjwXeHmyjoAF/wOtdJ+11s8bxdU/APdDD2ZiCF6EaZXh7EW4Bzest1vzg/n49pgeZVmAkVNsqSg6coLSMfxTLYadC0GeCiwCKnGugE3LS1dDSk5/73YXUwisxtmkNfTbZiwikStZfsLVQYKuz1G6m4h8OAjW3bDh0XXNf3LN/vR8hg7jjH+6h9uQYHzneUMh4dTRHg4MQrQPlrbT8D1NW+qPmeYFv+A+r6RMNT04h2Nx6LC+LKeZvbSMOgAWlgqEEvMsJh14w/aG5rnnp4NsEnN3vKdTSvjz8a45jl5jZGm9XJG5rgO3Gpudb9AiRRzNQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by CO1PR03MB5667.namprd03.prod.outlook.com (2603:10b6:303:95::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 01:10:19 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 01:10:19 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH v3 4/5] arm64: dts: socfpga: agilex5: enable SD card on SoCDK 013B
Date: Mon, 28 Dec 2026 09:10:04 +0800
Message-Id: <5654cb2a053085bdc0af3c1200d0d99f97ed640f.1798419244.git.tze.yee.ng@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 64aab7ba-9e31-4436-a6b2-08df647f56b7
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|261223233116899003|366016|23010399003|22082099003|55112099003|18002099003|10067099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	rwAptMcwl3iEmmEHzjRsAhXDBqo7EdY7K2fAvlGa9Kvz98y+nwgZGriT2XDuOV4weW4Z2b9r2GBRcjYC8P3uEC6RjAMBF9VyRukb+dsHWkkPIawWxItu3iHeU0Uu07Op5fZaT+56AAzAH2TazImrSLQltquOMSBRJypqfQDnoKwVCOi5SCVXPDlqDGYnVdKhqfnA8T/8gfHBcmwZV33VongYzV+MvICzn9jOES2BzXsNgQ3WadrHJaxhjyhBDnoSOT7PSVk5Rw/pvSB2OOMAU6T2do6jJxnYTOpvStILtI/TYVXwXYaSAb+QZ9UVd4QXTOQTgQEm9kf1zyeoY9dkAPl/kFcoIO1yarVm5/+1hgqA8PQ+nNH2CSVEdKtsBlSeeA6NRSownepPfXbl+i1/QhsmxEtfEA0QkIAoN3FRhvJzww9zhkUZqACWYAQT4feEde4cOoaD1BWngER/rwCdERkgz0uoBEQtfjAqXev6tbBC2Zj3jhDO2pqrddccKgqvOJBIpeKpnJhY1dVZLohdfzk8anHIvNC9+161RVht0L+hMszcPE/MN7uV5P5ZiJENoXgXGbplAYVRzYAPY4mIWm56MOUFxnXWXlCM2EoSkKdYZWU38pcPttqKp+rcRqv5NDrmkVe/P0CpWCGBUZ7cZsPX0i3WwwpL/Z5OnPfUJqs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(261223233116899003)(366016)(23010399003)(22082099003)(55112099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xL8g0Yk/pbmpqAE3e9vhTKUeZQKurimka3i4rENiHXh9RbaQ4t/xDh5r5z/q?=
 =?us-ascii?Q?8Q04/CaneG3HBb5KlM2Ev+97t/sQHgnUJ6f8v8FQXIc/OfQyaiZ7bVYsojz4?=
 =?us-ascii?Q?/7lvVfDrlCcuVJo/ifLXA/N9n57l3s+YgEKe+bEUes0RtosUZMGqYmaXmzj/?=
 =?us-ascii?Q?Q5B+EHC9hJMjdh4xknNhxoC/qakeRLQQqkQPDldiqWXc8JjhtBUFJlEHs5Ef?=
 =?us-ascii?Q?4k+XSP2sc1/yWDGt6uGxBAJw810khJdYp/6k6cXgAKE0MIstl6FKDI2rwyfs?=
 =?us-ascii?Q?uTuuDENgDYmFgqu1BO9ae2Hf+Fehcfi+Pw8ZRPDP8/pKE2EOOJGaBlgy2fnb?=
 =?us-ascii?Q?1EhGqZ51rxLkwguhsXKHghh7l3p5kDX3Z3QWUSEC99+NQYsKTNdZ3SY3YNwn?=
 =?us-ascii?Q?fLYWVRWAt7mrQqhKHwj+hmiGLJvGYdQKmXwS3yxHPGegLjZKykKH4R8mNTEO?=
 =?us-ascii?Q?posLbJPdeURN0JVclL80F72jU2yLYBo3ZmGUcyKBWzMygwVwzuaSDAKAwTIT?=
 =?us-ascii?Q?3StBECLobBzBYomWsrSMzGR2gRasRnQyyLgi48zd1g5cvUOkaOUDGm+f/hsk?=
 =?us-ascii?Q?wOmGHIodWLs5+b+GUW0DTC3GSJn0XuyV9qOAXEz3kDHnonOTh9YLPSs2N9Ro?=
 =?us-ascii?Q?M7MYaEa9K28QSgPALqulz6h+3qdtp4713WP+cLZl2jpICIsye7pq5fEZLNxQ?=
 =?us-ascii?Q?9i84I/NlEnqmYOSsilobsuAOoDEJAtYTOry3qQKGos/0jEXlioeJqmlUAvbJ?=
 =?us-ascii?Q?HyD7NQ6JepTiSx1/7kVlLMbuZH/cTd5kTZ37dR2/sxDcbxhkoAEM4jtmDSnr?=
 =?us-ascii?Q?ui9Gcja0L/otzzcCO645UWzEH7MonBWXrRIvigDb2UUchNjSaW4SdBtji3Bz?=
 =?us-ascii?Q?k2AQJkc9TmxcUKuju5egUGGdEy52RBaLvdax2iIT9MEKgYhC7nXEWNZu9Fny?=
 =?us-ascii?Q?Vir5ugfMLPXbikidgq7pL2O+eAzjQJUuifpK9lZuWWcE0/ySBbIG6tx+uQry?=
 =?us-ascii?Q?5AQvPxrIl21ujTYEZQlPKdVsnSd1q8Qtr5OFfJIRGCoUcwdKX1XSHUnArwmi?=
 =?us-ascii?Q?H/9N2tQdGctqqkslghj5if4HBkl693Ex+N2UP2zLzVj4Iufi/xrN8vcu/Px0?=
 =?us-ascii?Q?6fHe9KTS+XNzzy1bVX6pO0svqpM5Gw7Xq8w12BI+eZrJvXw9m4Ryh/8jzfXa?=
 =?us-ascii?Q?SBfn9tOfakrVpfdY3FnBTOWJJ1pI+whmE8T8Ry+m3BLtJIgmY4UeLnnzeQTo?=
 =?us-ascii?Q?2J72/uXh6BqRBLoIsoFnBPDl8HOw3VRlylxk8r0jFxETATo9lOl/U6di37u3?=
 =?us-ascii?Q?yHyq+QtyEd6CHK/hbFiuRjniw2Y+JAJyMARpKIW5dkfSb3pBVsWncuGURWjP?=
 =?us-ascii?Q?hvA/lNRS4yAzuGI6V4YYbXNedrTi/5jo74on/jVWA50nVEBXfkLhDZz99tzb?=
 =?us-ascii?Q?H+Lu7B0QRWArGhYePnzbPoiybDfZ4mWTAp1Hz9lAX2E5L5RQnLe0/hCXqqfL?=
 =?us-ascii?Q?sWh7mmD66e7GdVI8x+vasebDLlttGHKOJ4IO71C6C2Ph7nZLGi8Y7TG55RjK?=
 =?us-ascii?Q?f2tyVEw84RzGCCv0OdpV4bfiOjw0GJRIXs0k1Pf6os49Vj4tDGDGACt51/Zp?=
 =?us-ascii?Q?lZrfGfl8x/iVgjhF42OaO8tTG0zjmwToiMId/HNpiBDBEcm8nq00cHX8+orR?=
 =?us-ascii?Q?vKWZjq4LMDp3mkz1RTmNxhM5d1d+usNCqd/nFAPPUDOcYjYSNQEThLdaN/An?=
 =?us-ascii?Q?T0zBci5NVQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 64aab7ba-9e31-4436-a6b2-08df647f56b7
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:10:19.1199
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +MujxKmNRnHtS93ggKvzZ2mC3oAkT6pEKVGVeD7VEuUdq/JZ74mH1Nmb9sAu3xNW/R6bl7IoG5G7ekYjVhKQFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR03MB5667

From: Tze Yee Ng <tze.yee.ng@altera.com>

Enable the micro-SD slot on the Agilex5 SoCDK 013B board:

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

 .../dts/altera/socfpga_agilex5_socdk_013b.dts | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_013b.dts b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_013b.dts
index 1e946d5765e0..708df084e8d5 100644
--- a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_013b.dts
+++ b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_013b.dts
@@ -39,6 +39,25 @@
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
@@ -115,6 +134,22 @@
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

