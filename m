Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798003328;
	b=t2w45Jl0Qu1hlyiJ/pQs3erjMMsdN9ZntslbaCednUGcQwe8hies2mMVSnMoVDDd0tP9
	 0SRl036mrO37io/iuxvUX7WBHsjUe31JpKharqpg8qoVc6OBwVLgOf9IZBmKgj+4hVPHb
	 uroV8iFSeLs/jnwiSc2urc8xelme3krJefJiJwJF+PE41C3VFmmUM3CFHsC8PNqGurriN
	 dsUZheBq7r6wByV69oFtSlWa4zNcMpKCSdOdbrZc0ougc8droM8SwnFmXMDqCIQ0JtlUk
	 zTp0VKlF35x7jZJdynKtifPlg+12HseQPwwRyzXbJIIYcJChWs7cn+hKDdFP93lpi2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003328;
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
	bh=c/QaklaPX0GL2Ny6fy2FPF4Thy+kYo0rHHn4iqTRoOo=;
	b=HTEfnPKRpkXlxAj/PQr1gSanNaTQ0FitUno1IcuUSHZCLUH1d5G2+ZD5a5G16SMEy2WV
	 LRggX8qwQhMyC1mRiqqlvhlZAAmNtH1rQpnhIN0I5KHksoYcJ+kfAKgkYbOvFbynDo5iX
	 FoXLw3aya5rSuiIHKZ59zbn4Fv33ivyR6M1o+6it/Pkh08X5SYewG2/jl67MlguKWBS69
	 chedJvMqwcB0jdHth3nuD56NM9riNOApPg/xO+fRXPzrt92ren6Oc45Rsz8q5XAsjpi/i
	 xoMRkSgSobmNhNwwL3P1VOkUymhNIs2sbAAjtpIKhr11P72BdkJG+rL8ftnzHRjdb6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b="tMHP64/f";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.68
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010068.outbound.protection.outlook.com [52.101.46.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5E8606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E5E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=tMHP64/f
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EkWWKanfv2Tqe8htLfcUf946T8naQoPP+hby2pi+2eiHUT/TZp+81WHSL5WJoiGtjRLM3PDOt0znixWicDXgI938ijzx14qOODoyYNHNjjwrZsQZ45adIKkXI7bX02atybQaYEmnzisGu50GGCxlpjrMqrrvSTxEtN6JDRgy604Vl/Kg/CMS+G/dYoIaoujAqmFZ7aX5aiKdx+PCow3vLdDmuXR8b2ULrWKHFzzLkEp4Dq37owHi2kl803wtCXAiV06jWl4xrolwdna1iO7ZQj0sVL3W78SrrPena6Be/nssqK1DZ01sZcgvgcLkVBre6BxXWnQRZbYSJSy9ABheuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c/QaklaPX0GL2Ny6fy2FPF4Thy+kYo0rHHn4iqTRoOo=;
 b=XtXYNzeJ/idc88W21x3x+kyPvtSgf2gaGT95DzWdx3eIh+NbQIj47DbH0mq6Q8P+Cq3hXqiOS+s2rlO7AWCTpfXjJpwvgoldp3YtenckMoaUuYtWE4u04WMfEGs7u9l6wtMq7WwzTqQunDnabjdUkGwNaczUA56TEBD73MWtKsHk81HEzPn1TwdNG9WNsp+JtIvYffLGpZE4BogRdCflJz2qgCrDmh8Soxh+1Sy2AxiHK1KGbLkxtYMhyKtL1xzXqPhdprJmluftbPD6oUKy7HbJT+7721sF+WRJPYTJ9y95ez37d6of+lp5X8SlcUCjjWSUnnlyDvI1Wp2bq9647Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c/QaklaPX0GL2Ny6fy2FPF4Thy+kYo0rHHn4iqTRoOo=;
 b=tMHP64/fBZHLAPPf8ia4PvpO90oyp+4nnMFhSBYg7mti9Si5rzJxDNkokF2y64EV347k0edhi/Sv+eoXjKp3DI2mqIgiyyLlMadIX3HrqRKm3hENStUfRQvNDdhop3+/4qcPLJz9Qv3zJXhRjMxPFD3VQCeYHySv9WjGjW1gIOcHIOo8oTJV8E7QmgY8JfFGdihs7qnWRCe1qcKfWp2nMQIDBnxH8TDnzrZwVhdIXZQEbuH0/4vhxtnZp5zU2bU96Wbty3aQswnmqdYay8Q5Swmw+KIJ+uBXclv9u3QwTSfw1AsEMmnJD5yFg7ZeYy7lvr+osVhb3oHb8QhVA3/uIg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by SJ0PR03MB6237.namprd03.prod.outlook.com (2603:10b6:a03:305::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 05:22:06 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0731.009; Wed, 23 Dec 2026
 05:22:06 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH RESEND v2 5/5] arm64: dts: socfpga: agilex3: enable SD card on SoCDK
Date: Wed, 23 Dec 2026 13:21:50 +0800
Message-Id: <20261223052150.441213-6-tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <20261223052150.441213-1-tze.yee.ng@altera.com>
References: <20261223052150.441213-1-tze.yee.ng@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: a5af5112-84b0-4dea-a7d7-08df60b4af7b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|10067099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|56012099006|11063799006|55112099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	CqyZJlp1DkUfP72EZHQLESKf9jvRnOXL+PmgcOJNgwcg/YhtLjS2+NrL8L/e3P7VN4c4g5wtGo1yVmo9QqyBzdhDaXwXjutPHp6vqRNfDRrx32G5RDylfVTBDg8xxP6qwYIopSQ3ng+ioIo79KUm7EU2mPy1n5yIEil5GIb88Z758dsQg2Mi3JuGIgGBV+jGH/BrRO7wSvWcV2mXpXfVag28L8jBJGOe36FGFj+3Bw+1xQDYx8P2Jagj8H/HQ00LyeSTkpy68qQnohHAedV9tqIsVtqIG/55iQqwcZsXlc+E6rTQWg1Z1LXly8Q59tUKinYBQqIVLwBgsVLjuNu/0E3KPxPMss3vsZ1WJXOdnBp+LgU+FmRXnwXWJj3CCuYeWzspxxa6lcfJUGcfM4KM5EkoHJIQW6VqwiQcYJlZfuzwjxTiqVit9yqNK6A4KKN/V7idDdw3aedu3/ilWGVEytRWqiWtE1vp1lzJTa6avSIzH+AoSWiMlc7QzKX1AR/U7q32rxemc2hpr2tgj3JoXW4Dsq/YSKu759nhMFPDJt+xxE+AfWXd+pqnftOsEfCLwRFObz4BJ4M0SlIWlNrnPSsfE3K8Nu2YmtqWj8Gaj4tlgXtbcf2gfGdCgO3+6kT1gucbWYQc62RI4b52irOAP/0iJ6iXw6Ij6or9d3LqM4o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10067099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(56012099006)(11063799006)(55112099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2RKaMlE+mzpVnowxrm9FRl7d8fcQqM0RVFa/E+MGvi3aIXHVi7H7kjy4oUK2?=
 =?us-ascii?Q?aBtxEumw6WCXLKNYLamrxYLipB4ZKTIXrJGICJQubXJiQWp0IiHpHY5VqmG8?=
 =?us-ascii?Q?nilIA/2YFtnOWJPhaZuT1yxrj8BKot6v6DtDLWO5blddkqchVNGGxC+KjBIn?=
 =?us-ascii?Q?+JRvPoA4a7haZK1ZTv+S1WQJQUEVROznORwQsVN0i/waEKRRTbBHOAbwQmy5?=
 =?us-ascii?Q?J6VumH+eb5+dQFuocZUHaLmDynVQ+XxTxntWrRk3y6SL3f72rRMjWo+VzB4E?=
 =?us-ascii?Q?1H+y8GmGohPhqxuwFnkpVUP8oHVRvRQAECif8jlk49kJP6pSj9wFqUA2xJv1?=
 =?us-ascii?Q?EG3Ce9zECCQh73E9YHjqCMrlSD3bM4iZZRy90hbRfuCpp/4jwY4PoImLW9gL?=
 =?us-ascii?Q?kbNntfPxHSjXdevoMrSpnUhiQawir9dDPZikZA85mfXMMD/Mr55c2+57nNxN?=
 =?us-ascii?Q?CfaB6rh9BhH5iEHG7gvdCXzTf13Y6NN5swhDELEALy93aW0LwWGa4K4mlbBX?=
 =?us-ascii?Q?mjuKyQ2G2XYRsqnNlu/cX+wiJQApaU8rREvUxyaDWdAkxkJa60IvpaaJjFF2?=
 =?us-ascii?Q?rUoHvL7+tXsQalLOc8YFpgCjbcejvzHf3WCE72Xt+PkplI1ZAd/2mQgZmr/+?=
 =?us-ascii?Q?DbWFIc4TtHuHgn0BRKKOZrlfXXp0Qtx2+nDH7g8gnqXcLbi4EkaJ9in7jI/t?=
 =?us-ascii?Q?ycq9irwDxAs1fc7N9gc59pwAR1nA01QoPcQzsQVvcA+HwIsIk9qVrOEGGEmO?=
 =?us-ascii?Q?EL0m+ATNrOC1sqeEE3Dil3mtxULP89kwFk37Wgmh2IHPkTc/YdHsxZuhJ2tN?=
 =?us-ascii?Q?xsCqjw1BJXaQHbGEluuCDW4j/PQbsWJFpGCE0iqmUKKg8KEtyka1MalLIZDN?=
 =?us-ascii?Q?uN7R7yapmebicFylPL1zmYeWWCVUSVRvmgRVYyqaHwxaPudztxKUceBWl+EN?=
 =?us-ascii?Q?v/Oitoa3xMk1KhKEQp9HXZbFS2F174zd9BCsT9UJ0dacsem56i0vsk3EU0SN?=
 =?us-ascii?Q?JAZkvRZ9PB7qWHFU4j5bJVesjcl6iNzP6cNXTLnfa2jMCpSJrZ/Y1ZQ5ZusR?=
 =?us-ascii?Q?Rig00fJCuVWYcMTa7epW6XWyUlvCyEg61cBGfxRcYflvzhLO/S17K+pDa1n9?=
 =?us-ascii?Q?/cbyxC22V1g/UUGN/Hw4t/em7d9bbJ3CwMR8vVVxDSf9TfMuDFb2mifyXoP4?=
 =?us-ascii?Q?oCUrtZc1CW7NcgUdne9LklyCQ5arJ0cC11QbK1ybxH8SvTVzDw3mnWgzKfaF?=
 =?us-ascii?Q?moioeoWTth1F0H2leKZpcJmCEagQgNQ9sIek7wg2pyCql8hIzjKvKvwkPksG?=
 =?us-ascii?Q?dBGAA2R7dQr4S1s8z8sDk0P7aQgeafbLSXy8Plo8M+4kClybis3nYTOx9cRi?=
 =?us-ascii?Q?+RS1qrm/q88Aue30cn6KyQsRG4uqMAZbuwdTHFLU6XgZk2iiYeFiM/nTgfZF?=
 =?us-ascii?Q?bK/p1TJoz2qbtYxlmRUbj489Dcgvp3pVtxSp4Roa5qUxL7yyMvNoaCippuQw?=
 =?us-ascii?Q?xUPXWehOcfwXnj/BzbvUNrgC7HAhDaRvPW4vVrpEGwpfL4MzvYMUVb2vj4s+?=
 =?us-ascii?Q?LMcCJjj5+k7FRXtv00U9QV5dA8K/GemQulYSzJqnwRkHSR2gj2ES7dFQnwCs?=
 =?us-ascii?Q?X0Re1TgGJrEFKcWonjTb3wRhFPsJ5gkreVjDrVkDNSRHPkN0SAfxC3uDL4/6?=
 =?us-ascii?Q?mhOmroFeFgOJUQZxMHdhKLYwzUFAt5L9z+495+i5oRZJwm/UFvn9hHO84jaA?=
 =?us-ascii?Q?v0FwRFxxlg=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5af5112-84b0-4dea-a7d7-08df60b4af7b
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 05:22:06.7387
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T38zvY1dOF4sHGhfQIpyLMjdm3/bGFfwsSjTNyy7SS9xX+B/wtQVOPX854v3W1HBl7NLPvWzEk/z1LLF5rLOHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6237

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
@@ -45,6 +45,25 @@ memory@80000000 {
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
@@ -121,6 +140,22 @@ root: partition@c00000 {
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
2.47.3

