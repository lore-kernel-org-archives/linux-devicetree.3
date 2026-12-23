Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798003326;
	b=ozNbkVZdJ0cIJknb6r95NhrkQOmpp8dCHpV2QSsht+3z0bfn1nvf+DpLOSLA9h8Og9f7
	 DnxOVlpOB39uCVL8lU+kHAC8+fC9FSQ6RGSOFvPIespQBxzUtwx16/yFqJAeKCmQjB1EK
	 i5ZUqnIro/wdE83R1zr4dMvZw8xA1orCzG4JmIeCH4QfhacQ0fp+92DrpF5mu5oQTd0yJ
	 ltewB809pDqMQE+OShAy5AIrRQiCGCKaq+iWiSLy+HAd8Sbp1bKGvg8q0oShmvFGo26O2
	 yilfmVl3CCLysBDJuW88tsaqB2R692Y8ziCGyBsram6Obopy/u01HSwH11jlqJGzfEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003326;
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
	bh=6jpoTGHN7nVU5cZgzisIsN93U/ayduJ4x8j0faqriMM=;
	b=a0i8deDIzJ29Q13/ujAYMtGv7BGiuhNNo6sHCSZGev8j8xVHoPIbmgLjbX8OWzOpMmOX
	 AGlfijx5J0drSF244lwW7KfYlTdx63GQaqzToGP9hswxAP7DAPNN91lSQeJCWAFsy54Dj
	 4ltFVBC3EUT76Twj3dNKUtcjyH3fGIHoWVFuN6E0z2UFjBXWXyzpPgKrWoNQrDM45NhvX
	 qQhn0WWu5d0zEiCkiuj7SRaLaqAbCf6j5my9ysyMvkKudLQyQA+72kF1RWEz7k7H4s41/
	 XfksdEVDcPx4EAw+R6C5rt2wbNTnOEcKLoc+5EEsEq+W5QG1Qwq9dCAkn9nccUQn4ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b="kq7uPb/H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.43
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010043.outbound.protection.outlook.com [52.101.61.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F709606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F709606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=kq7uPb/H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GdSjj6Xj4lysfZD+PAN/hpCmaJmGpv/UDpeC27M6+3bwWyb4NQcEk/mz9FSYzW1CJbdDa3a/hwbKSW3SBWXnG09FHDybcpqFEJiIybdmae013inJnYiPu+ZFJTIXJEbdiLPazpc3J6NIreKu9YQHXW/3742e4ELZahZLoAvNUKNlEFeyfF4M39Agy79W50gad8T5p953iF1qc9ATjRz2e1x9chaquAksZXObhx/wFAmaaNZKjRb8qXj0sWFSi7DHj3OTeAZ7hVvzcNhzyQ7NAMP/MNaC7L2Qix3oQGh/TTuGmxKgf6u6FkyvmaU7UeDdmHO7/WWQBI4mYFOeq1O5lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6jpoTGHN7nVU5cZgzisIsN93U/ayduJ4x8j0faqriMM=;
 b=bTux5T+5NFWQquXgkMe1EjAlCC0v9Ir8NHz3Lr53mi2npQCKOYjm6bijdT16ksmHsQKT6dRQGblIS8mK7DH7HmN607Nhj5etnkwFI3Si9dU1Gnm8+rwL62pww8x7jUeqC4pQ6pbp6Q9Ra2goLREdYO19lLwvGQGFIXOEsNHV5AI6A1MJwahclHPOKxOZR9W0rg4RN1/a098qQBXIjgGprf7rnSMNNK3+mhvvMh4+/RyiFO3lPHs2fUP3I4RwcWVHLsDmwBaeZj8XiTzJL5U25hGUptj93eF5qH1WddsM42JGyQ/tM2cOoWwNWUlchXr0mHqKECvsyBmRLHU1MGgXsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6jpoTGHN7nVU5cZgzisIsN93U/ayduJ4x8j0faqriMM=;
 b=kq7uPb/HL1YKQ8Iff8f3SiBCrviQFTreg12nYQYORyDoHjd2LkFRTvNy+J514N0q4uOZGWreQD5UXm9oYKe8KHGHedIP6ilxFvr74zF1iNNfsMK++1YCRSS7MaMIS1votrvWRd7zpiv5QVvnuu3tSgxoQkmL7hOGoWWqBCY8rpKXYi7fzEYSeQyDQxKpHHunDFTG4BPYhEEJIhM7vM7nBkdBqi7pTURCMzfBALal08hg1wrsTmieP4T9rY0jYWSmQBunHeeYgiuujwdggIX9Sn3Buh3mKCX9VTc5/AYWdKU6F/QCKhb3TS//UATzWuQgCC6z+nIjGYyzH7DgIdDtvw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by SJ0PR03MB6237.namprd03.prod.outlook.com (2603:10b6:a03:305::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 05:22:04 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0731.009; Wed, 23 Dec 2026
 05:22:04 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH RESEND v2 4/5] arm64: dts: socfpga: agilex5: enable SD card on SoCDK 013B
Date: Wed, 23 Dec 2026 13:21:49 +0800
Message-Id: <20261223052150.441213-5-tze.yee.ng@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 7af45fd2-612b-4d84-eebd-08df60b4ae1d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|10067099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|56012099006|11063799006|55112099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	IUq5HgPmvWe+DkfRyYijzNoAnAJmIRRxtFPJ0LJcsBlRgyXgkywCkrTEQUAQJwMEwWDks7XEpFdO/+W0apw1gUUQGXXA//pBMi22LRsxr+u1LD5HvEwmZfkxOuxkvUw9Jb23k2E81nZ1ArHTEUMz9u1gCXS7Lx0ieUHfQ66d63wtDBmA7AC7J65+S6TSK1kbwDYDtHOLM5pjF733ypS7VRmRLg5sJry0H86Ubjdq/kz809uKDHevapYyLQEQ/aw1cOqTE2PihISjf6aZjvW0qPFe7vyN1NfUO2LbMe0dhZRn3pc5EGr3TTKHJo1l7bGlDEGmf5/cvANoujQHO8zcn/PykLN207j0LbC2myS34nhZgutOr34T8C/PdBt6s1ZTKl66mzJetLwMYL4sxkckiwGJesowk/d5jLHzP6fEInJP02I+mEIv2NQ4hRZ1vcpkmMuoRWH/pqxndU5u4KjBGAi4l94uPi3DKEm28zD97+FGqHliV7tvn++2T8GDwWINFQqJcxQhyBMbY4shGPi1Q6V2MbuLonaHRqk3ByS8iMAg5IYGSMJ8dOJKz0sK3hmIQosusAqqUOKylgL7Pa8VSMmLI5/dCN9m8x/QZOvfznZoOytuKCrmnJV7TJtlGnezG3d4M08blvVQ7p9zSM8fEiHrB/wO9ddFS06GrK8GqJs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10067099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(56012099006)(11063799006)(55112099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cDrVVc4gmZqwLk4hFYs2mJx6PgEdxrzCWGZjV0I8rtGRp2B3RTDID/KDk0KP?=
 =?us-ascii?Q?idYXmd4F0BRyT+YwkAOs/A55mrEGDxFkRcAjdz/TyBRPoTvxkMjrxPD1xRVe?=
 =?us-ascii?Q?CsGg0f8D3ZpLr3y4Hcy6HUhqRQiBR442RZKAdoJJQeIJG4KEE5M5TvQT4L0W?=
 =?us-ascii?Q?5Ym+xeWFza65bN9WD67YTT942AD/GltngnMLgsUxXTQYigtJi3kvRu/RFw4z?=
 =?us-ascii?Q?cAVNh3S/h3wVPDB2BYzt2D3wEfoahq3bJaZq0Q6mOFLOwvBMvS5lcwKtJr6Q?=
 =?us-ascii?Q?J6Lmc6elu4Y3sJvBatk7alNoObcUlXBuaUjzemKAZCBongiyCVRGJm+4mBaC?=
 =?us-ascii?Q?W9iK8VKjkVVgge7us5DSe+GKO1+n9uGG3wsTWHVAcPrUcV7uXR79gMDnLmT8?=
 =?us-ascii?Q?LUJm/8FbEtG7ZzukbNMnQWf8CcX31Gs+YOq/fy3OQgKq14dMU2329wkpOSHL?=
 =?us-ascii?Q?acEJ0FERS/wcIe6ABLvv/UknIdvfVd1AuGJIINdWjwZ2It8T6faHvX5nHsdD?=
 =?us-ascii?Q?Q9BuH2tGCGI0FZw+pSAiy5BT4wNPkgtul3Au5e/FaDFgPY9BjOzJsWmCrLzK?=
 =?us-ascii?Q?aRfpbINKGtnKn2V5X+Idn6P57B+XHoGwSLTr8ad2GmcfZH3Sr04stTeLtl7f?=
 =?us-ascii?Q?FTOSk+f3327DhKU7HbRbQqZ6Ry3oaZKqQAVPI/VeKBk+uhyA5/SORmxfWl4o?=
 =?us-ascii?Q?WX/dTY9NxXy0QqMCOkmET/ruh/KDXzRyhPbfpaL2damPYG1UCDWSqYljDeGO?=
 =?us-ascii?Q?SoEjz1ZfYNggd2vazxyLOowwdyGTVjai7WExDx8BaPmra7RTXORywoKUQgdF?=
 =?us-ascii?Q?tHnflwq65u3xQiwgqxRjqU5E7vZEzAqMXUKdhKLHimLyKyTbIZGpFH2H6JV0?=
 =?us-ascii?Q?dVoGx2Jk2Cpi0gZPS989RGF7mNSTa4ncQJeoK1EsHh/C96uP4Na1qidAPCaP?=
 =?us-ascii?Q?idpbPnbbzk18XLS2V/ez9GNzngaKbA/2EB1NAOxYf+kOchM0cMUKHtlbq6TS?=
 =?us-ascii?Q?6tXJvXV7WZp2C9+eDtKFNva/fRL9uZ1l7Wwsusm1t88R8URekn60FXBnfkLE?=
 =?us-ascii?Q?GYkBbgUZaacsTRsJ3Mb6yhQYNhgR92Un2VaAKOqp5lrHedQgeTd1s2A8e8Pz?=
 =?us-ascii?Q?8QUYNUhwA3zEColO2ZWSWA0kcd0FfSl+gdVWn56SQNE3a3vcku//q/EhVHZN?=
 =?us-ascii?Q?k+qPepZJzQ7L0CqTTOIh0s7dnrkjOoP35gLYTTYZ7LaVZEe76S/zgRC/qhp7?=
 =?us-ascii?Q?eWbEfpmGHg1UqbOI9tkcxCU/dD1rVdTV+B9pHCSEOf24UUi0E4Svj5tAqUj0?=
 =?us-ascii?Q?bzjZGWc6aQ/Kxw1KXBPEntYaRb4/BM4GQ6u8JmxaEfRDDC18R4W4fWZ1JXPs?=
 =?us-ascii?Q?RGv64KvRv8O6yVhCZt8PgxHR+iFvN4kYChRTI/Q95yIFF33fmikUJ52h1ult?=
 =?us-ascii?Q?iFjy9KmSTnYPp0UByaZwTYcQ74vXd6DLx/UoopUC2a5RBa7YiUaGM2zmQuXL?=
 =?us-ascii?Q?6PKProRawwxO+Hqs5UjlOCmrIz3UpDUWuoO3KpI2TQSdMvUOHKw5jGOmgc86?=
 =?us-ascii?Q?yEfYKX2mTAG8TwV1/xCNeHC4UIpKNoYvUqOjIkADlfX0Yi81EVrWH3r4iHMF?=
 =?us-ascii?Q?ccEr9IcUOMh+/e+ErY8Sbja9tlW4/x0ebdrrVa8GYoxnn2cpS98q4PIQ3PFF?=
 =?us-ascii?Q?x+dKJ/fePHXgWkdemY9QWRH6bEpaGdz0DPnvs0rMBRcrFnfg2XaYLrxVQd22?=
 =?us-ascii?Q?6ixIZj4vrg=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7af45fd2-612b-4d84-eebd-08df60b4ae1d
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 05:22:04.4165
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KAhNjgMZGhEPO3x9h3xrF8LefIKt6LzH62uPusWsB/GYemlJV/k/cv95p4aHKiGedVsnoD4ic0zA4nRJPhR+7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6237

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
@@ -39,6 +39,25 @@ memory@80000000 {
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
@@ -115,6 +134,22 @@ root: partition@c00000 {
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

