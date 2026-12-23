Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012778;
	b=QXQePcl9rUVYYg4PR8Ie+9GFMlZM86sChgXpeSJUWdGeYGo9LF8cjWfAexZd4myh6E3x
	 aMI3b2crF+UCYRyW7QCWo8tuW48r6RZEqVpfqF2E3IxBcQzk7Wn8llRo69S8k1B7zF047
	 EuXSRh87CbulmV47eOUqsbcY4Grbe4wp0elAMkedUa8NvnrrcEGFf0bQwp5OWRU8PezAe
	 cy8rfer6uXm/zeqbOsnSQdupGWwGt9JlsghSsS2tprQjgK8hvFnDjgrvoHWF+nNtMSYiM
	 2+5jvMS4Ywagh624D3QbuGRgVf6dwNPETnLtnGxjLbgAU8/VWxDP9y+wUCzFMSDNRQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012778;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	bh=s6VP9aqU4AHbXpkKxsEN+9EkatAgMWyG8FSTHvuf0YQ=;
	b=mqZviN7h9r9i3pJSMHGw7ebMgr9n8Gger7Y9lqLm0gTugpSNzPU4IjhgCmBP3T1isD5u
	 ZPWh4tnzs1diqW1S5HSGHf/KsAeeP6u8zmVsrq/H8wqvb6Ez87JvZwLhsdfX6RNhVBGLd
	 Osrtghgpjy/pYUixumDmCPLEYAt3nSfzO9kT0EiFIqYFIl3r2Y6v+Ti0VJh05K2t72wPG
	 tEJQ9teBXh8Z8Beaa20LyL+kv9a9KcQVBU+f0c/E0phSDIY/8pQSNz9VnThaL5x2yt/zn
	 p4JaCvDkg44iFYlKPQoQ+opr3MNMVP6OUH5c9FO3ssGi+2f5fGRt6+vwOC98uQoRl1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=ukCjZmO2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.50
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010050.outbound.protection.outlook.com [52.101.201.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEE9606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEE9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=ukCjZmO2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qklZjUkztG+jh9nuBML9rBmz6SS36UA2DBuSw6RgEK3or4kRnBwKsCj+2Ddf4cDmKSRi2T8AF7Dmoo2oOt6DsQ9S8/enMD8lCteJkXXbOXgzGpTHrp2AAE0BQkOBV/OBDLL2IHP+CD7lWZkY77wABAZV85A2hGRB6bQTMDuOXkZINmv/rGK7OcA2oHsxp4/R4AaPWfN8iGSX+R660UsbIX/Y170DKBdmvS0TXUOB96RZ24NLFnP3i7yp7VOrn93UyIfrmiZQdfHOqaE0PIBAC+g7dvrn7qXoma8xtTVAsd1QeP7Fxbqor41jJDraTyO1y+Jv0Dm70KJTneTQPuQG7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s6VP9aqU4AHbXpkKxsEN+9EkatAgMWyG8FSTHvuf0YQ=;
 b=NUArywAfGBpB/hWxMNfSTudbib1smjJ1IC6iCptnDYyDRJr0Dx5UryJJ3L2mcA6G6eCW7AyUQE2or3/seLvEV4pcO/Yd8xsQM1AeQf5NR0H7CIM9/A5WdQDrzBE/bVCWLKFtYheaU5qvp9sqJ0mres0WU1KN7GEwKC4ttNtrSmeavtr6THYozuRnmfoa5uJoMnPhGD0iinnPLXV2roP9pP1pNOv0TOyzFTukNd5eYARolo+Tr6CyYeAESgPbdfX4QyI0kvPf8TMUKgH/j8vdEESIZYJ/FdTO2WCSVqwj4VxnB29RDxiNPe0hx3PuI6OhV6IeVaZWmoVYmNcNc5i2wA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s6VP9aqU4AHbXpkKxsEN+9EkatAgMWyG8FSTHvuf0YQ=;
 b=ukCjZmO2KSBq12PuycYMA0cL946WtV6Q3BDi+RFpkwJwLXhqDFk05iuGlwR/UlxXTehqinFRHA9PrrAIxbfm2hlNxSg7HiBIE8KxIdmyKwBnl62q2mUZJGmj0G5xaUAHx6uPxQ4evFG4A3/wJ3xgiSYPGyqFejv/7aFQXi2cEbHaEpQICTjGMWU94Hq4KtejOEnBWBCw2TmR6JnRcC8MXf5WyC/ju7lpn/QUzs1peazP3P9J3TBpv9hCr/co97/7vpcTXVFL3Jd53JZRYXLsVIU41zK306tLrhYX0tv8sIrntjdZX7iaFqk0siyFpPBhGOByAgyd1W3Ks2ahsptA5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by SJ0PR03MB998614.namprd03.prod.outlook.com (2603:10b6:a03:405::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 07:59:34 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0731.009; Wed, 23 Dec 2026
 07:59:34 +0000
Message-ID: <5fad1553-626e-481a-a89f-b85d95f6c6ef@altera.com>
Date: Wed, 23 Dec 2026 15:59:27 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 3/5] arm64: dts: socfpga: agilex5: enable SD
 card on SoCDK modular
To: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Dinh Nguyen <dinguyen@kernel.org>
References: <20261223052150.441213-1-tze.yee.ng@altera.com>
 <20261223052150.441213-4-tze.yee.ng@altera.com>
 <sashiko-outbox-285573@kernel.org>
Content-Language: en-US
From: "NG, TZE YEE" <tze.yee.ng@altera.com>
In-Reply-To: <sashiko-outbox-285573@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SG2PR04CA0205.apcprd04.prod.outlook.com
 (2603:1096:4:187::6) To SJ0PR03MB5950.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|SJ0PR03MB998614:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c21ee36-5927-4a94-9a06-08df60caaeed
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|56012099006|4143699003|11063799006|55112099003|22082099003|18002099003|261026140227099003|261022105027099003|261009223027099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	aYg+7HLPmaXgbM9nQLLCActHwkIta8QQmj+F3+Z3QDRE78cLbIU7C/zq4GZRQXrAXs/jIX5TG0xjqm61rHa+gJpAWSLpnXrSiW/nIYCmyeXPS/NZ36f2/C109m38aaRZGvXb6CAmUmfKM+NRYucT9el03Qcz2Sh9y8YQ87b7Rfu9ra1JMUqmbRIQeJq1C016FPhmoBoIBySE3AvqB/BJOyVp3qtXPGesP+0RXYt/Vrd9/HBpnkhLIuwKbe+XkqLxdDmVO7IAqUW8FbLZ3f9+Ig+X84wbfoPJavqUr+KGQVaFvCQo+tCjbRLZzFieCOoKWQDncO4CTCt74bVgqB/RLD4T1SndNZAm1Mz0/C/TGyKnJGLvZODFOGDWGkcfb8ndH2x7WmKP7LjEQMGOvBlOQNuhSrEPzyBZVOVZr/VUMF3f2xhrj26yoTq5HsQvF2yCC/K+eC/jBZpuXvkm2UhFVYOUo+e4xEQPIx0S6kCPmB/MOGOql2SQX/EUkWghNV45IUHapHzfmJGPWrpUmgKKE/pt8rPSKsZrpCSC5c6mPOcDsM6tMqp+4pZPuTbJCYKFzIYuQIhJnYSNATSuebBOgvSSuoY82V/fQvXW/FbEBQ3jEOrSX9alDVsQshbIUhc9ivP+egktu0B4eDkVCQGK/MfCgzi7Nh8XHDvKULDMvFI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(4143699003)(11063799006)(55112099003)(22082099003)(18002099003)(261026140227099003)(261022105027099003)(261009223027099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L2ZxU1VxQ1BaN1VBWGtSUXFXaFNtTkVVS1dBMUU3dmRlekpxNWxzcDR3aEhB?=
 =?utf-8?B?S2xEcVJwbkYrak0wOGxDWHBad3NCajV3T3U4Ukc2VjduZkIyVmdLUkgzQU82?=
 =?utf-8?B?YnNPTlBnb3NmbmlXQXdFcy84VTc4MGNIRVRSNlg2M3NGNFNLUGxUOFQ2KzdV?=
 =?utf-8?B?aEllbUZKSC8wS2R4VUE2ZEwvZDd5dHA4ZEs3UHpUUGlsOXdxL2pLak9MU1hr?=
 =?utf-8?B?RnVFWHpaSHRpVUtlTFlJaEZEZmw1bTNhUVpSdjRua1AwN0tjOU45UWJoaFU4?=
 =?utf-8?B?bTE0MGszRzdONVhWSnVyd2o3OWdabVN0UENIQ1BxeTlUVkFKRzBmOHNIeE04?=
 =?utf-8?B?VmQzdi9aWlhCZTljck8ydmVGWDY3NGVpL3FIdkNRcFZJa3hpUEEvMVVXYitm?=
 =?utf-8?B?ZmoxdXhjaTNUSkE0Qk94UTZ5eTkxa0szVnVBZnprSXdpcVNMY1pJZVlVeHNQ?=
 =?utf-8?B?eUU2aE55MGprT1hNMkEwbDhoRzJhRE9DUWd4MGdlMXFXbFNvTDhUVnJoN1FG?=
 =?utf-8?B?VTNJRmxaaHFsdGpTV0pZYW9OcVkyd0RWNlpvQ01UVDZEMkRheWpZblZJNVNM?=
 =?utf-8?B?SkY4WUFuTTdjV3BZaURpTkJQN1IraFF2aGF1amlyUkJYOWprVTNaelZTbEtl?=
 =?utf-8?B?Q1lxei9SZWROVlphVndyWTZ5VDI0aVVKTWxlUmhGdmFLNytvTThiT1owNWZS?=
 =?utf-8?B?eGJUK0xkR1dqa1ZIZVk3V0JDTndwNlE0UDRpbXpNTVl1UVVBYk5jQ3RVSHkr?=
 =?utf-8?B?TFJGb21uQ0VaRm52TEF5dC9rcmdoS3dmNWZlM3NwcEE1MjJjREtjdEtyMUtT?=
 =?utf-8?B?VmVrbFFNOENWa0lTeXltSFFrN0hpdWdUL0l4YTdhR0svVFFGMHNCbWJTRE1B?=
 =?utf-8?B?QVRtY004TGZpTmVYRzRnWFE2ejF6UkNKbktXc0hjckMwNm5yanFFNTBUaExa?=
 =?utf-8?B?ZGdDTlVHV3BqTGhqRTVyWHMvbktZY1UyQlNQQXE4clNSaEw3djhhMlA0R0wz?=
 =?utf-8?B?SjhQeUdidkpyYkRGcUdoWGRCUldodTV6bEhybTc4Y0hHSmNaVEpveXNQbHZ2?=
 =?utf-8?B?bjRCU3Q5Z0ZGSUt4enNIM3dVVW9WcTVsd3hHTWFJK3ppay9GWFkyd2hDZjFs?=
 =?utf-8?B?VFU2VlJPelJsd3VlbjlDcUhrT1BYZ1NWTCtHSXNZNUQ3YjlhSHNnMytGaFMv?=
 =?utf-8?B?eGxRM015S1RuaGx5Y3Nwd0xsbFFYa0xlc1kyZVNvakdZckwrckFmeVlpTjVR?=
 =?utf-8?B?bFQ5dFF3ckJ3ZEJKNzRyMVYvQy92RHJKdDlaWDU5dUJsUExPK3M2QjRPQ05s?=
 =?utf-8?B?Z2ozU2tzbzZyallLeXR2QXJ3VGd5Q3Yrc20yM1JxWTBUeWg3NDNCUXc5ZzlS?=
 =?utf-8?B?UVNhMTU5Sys5a3hIejV3a3lvVVg2NUl2WklzbnZjTG9DM0d2RC8yM3NCeDZq?=
 =?utf-8?B?dEd0K1BuVXVyM1JuWVRNZGVKczV5TGtvcUdyUmFtYWVUcytpOUJXVHQzZVZ1?=
 =?utf-8?B?c2NLUGJUU1FUOTMyMVZ0VHdvaXBKdmVhZDYyOWZiOVEyTDFCbUtmbXlZc3hh?=
 =?utf-8?B?RGkxOStpVjc2aStwQUhVcHMxM0ErQUdOSk5vMStZWW9RTWxzZis0QlA5M1g2?=
 =?utf-8?B?YnJ5RGhCTlU0L3VDTlpsOFdQSnpSazZBYjRiQ1VqS0xRRkRWZVpRMmZBTlNy?=
 =?utf-8?B?eUpBelZ0dU9vb1RZZ3BsSGdwZUUxVENsRTY0MlpuaUNMSndlNGN4Y1MwNDMw?=
 =?utf-8?B?ZDBVV2U3c2grRElPemJsQ2hxaWFheDk4TDNmSmpVcWdNTkJabFJwV3BCN0Jt?=
 =?utf-8?B?ZmkyclJoMVJtcUhPMlhadEFRYktEZllVV3JGcFlCSVprazNLWXJad3NPOEQ4?=
 =?utf-8?B?dmxGMGVGcHBpbEs3VDVGYkpDUEJreVFnMTJleCtlYTNFUFkwNTBaNzNNaVov?=
 =?utf-8?B?TWN3Z2hNSHR5Qk1aZERRVllPQjl0OUMrZExLRDJBNHlQa0JCS3dUZGRlQXB3?=
 =?utf-8?B?MEc1WU9HL1ljMFZpY3hES3BxZmtvb09aY01uZ29hekVUVU5ySmxJVFdreFNo?=
 =?utf-8?B?RCttc0R4a245SVJjUi9VcU1qd3F1OEdINy9qUjk5alQ3UXBPbTk4WGpSUkVU?=
 =?utf-8?B?WVdKcXozbzJINno4Rks0S2lHTnNEQ0FKNStBS1ZCNnhWTkVKaS9hUmtvZHh4?=
 =?utf-8?B?M283Z3B4cCt2b1hxR1hpOC90Wk9Fd3hua3BES2t1cXkzY0ZOTGJSQjJRdTMr?=
 =?utf-8?B?dVNWdnlpNC9DVk5MTG1NS3NQMDFqZ0pvcFdnZTRmT216NU5HT2E4VTRORFlx?=
 =?utf-8?B?Y0h3MjkzSmp6Q3Y3Vll4ZDFnYjUyYVNDTm9adS9FdHBrdVN2T0JDUT09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c21ee36-5927-4a94-9a06-08df60caaeed
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:59:34.6806
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W0+B7HCtCepQ7KcU/yf75IdgcUKaSTOhonPJPXCN03NLJB5k77rqixXCCEl9JZ7G1jeWsh0LEWh4D3FDPCZnpQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB998614



On 23/12/2026 1:29 pm, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should vqmmc_io_reg specify gpios-states = <0>?
> 
> When gpios-states is omitted, of_get_gpio_regulator_config() defaults the
> GPIO to GPIOD_OUT_HIGH.  Because state 0x1 selects 1.8V here, probing
> vqmmc_io_reg switches the SD bus I/O rail to 1.8V while card power is at
> 3.3V.
> 
> This causes an unintended 3.3V -> 1.8V -> 3.3V signaling voltage glitch
> before sdmmc probes, or leaves the I/O rail at 1.8V if sdmmc is deferred
> or fails to probe.  The sibling socfpga_agilex5_socdk.dts sets
> gpios-states = <0> with the same state mapping to start at 3.3V.

Agreed, valid catch.

With gpios-states absent, gpio-regulator defaults the GPIO high, which 
my states map to 1.8 V, so the SD I/O rail came up at 1.8 V against the 
3.3 V card power, which is the glitch you describe.

In v3, I will add gpios-states = <0> so it starts at 3.3 V, matching the 
013B/Agilex3 boards and the base SoCDK.

Thanks,
Tze Yee
