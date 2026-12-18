Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581779;
	b=KxmKWCtg8hJzJLQ7ZVcqSkEOblMZjeLFUkpHa5c+2cDsLP6YiKRp8c8xsivDPjlwNEj7
	 FM2UHps8jQTejfar84Ku5GqcDgxE4eFuArJ6mUahHQRnDIWklCZRBmB3kJY+DxAnVynC0
	 WGVOoQ/n9TRLKL51LF8ltvykBTuZf+iMLwjj+jt7su9KFsz2oPuIfuHMc93AZwzJljCFC
	 c58BLejnrOs1TtkKSGnYiNe86sTLzdtQW7h46p7YYx+nCioxfrE8sij8jXh1pSCH5Q+59
	 Hl/UGzjaVNRoa5QhmMMZzvje3wuJITqg7r9OyQ0iqe8cdwCgkQKPZk5Mg5TTYQ7OBVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581779;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cg5WxRmeKjsfpPHouVL02djaS4Tg+bQ/PRmiRnPO9U0=;
	b=5oqw+d1xRYhQN8ZcrpMMfXR+8QohlAiOa4ygh0NF6ebJzt4yIqDN/kUSXQnnfT1NS43o
	 PHR8p1+81zTEXWSHa7ILh8ACKahW0pinT0/LGXBhy0i51M1cBcy4dKJvHjdZ1zfiakVZ0
	 7qoxaZFue3YC10dmmJAsjtL1qwJOcDahdkMBxlIauvwyXUBM32bhCVceKN6azkH+REcJj
	 8a6CUqsk4D8VVtGmvxyp82yyAPAm2MKmK5K5U5gRrcSVvTBZjm6mh9kEd31Gs1Egv8/vv
	 DKk39NPWlmLKenuctXie+fxhVjQ5Nb7JOr/CC3H7rhsiVihF90Im7xPYyM8Tf720D9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZpAJ8jef;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.48
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013048.outbound.protection.outlook.com [40.107.159.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC48606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC48606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZpAJ8jef
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UzqcN/Sjbwfo2VPWIoiQD8aq4OXuh41qhOUHaM5fF/8UBcdQMT8J4VbMuW48SYv26bUbs6dVmWGkZGQjX8dmdYpRVfZuN3RyeHvx6QlsItOtTDUvP82sAf1oFzl4sFaYpADZAOeo8w+lTIKJ1xVKQjujLXrDQ1d5R55s1+mRHJlBfGpfGRqqE2nVfG0e1hdMcvWn/02l6/jct8EketD4lqVZAHlWZL5c/Myic84/iOBJxeLwZ1JlLTWLM7uE33jGqUjyjWcmoMqlNrQxRWEZbpEjFsHZTkOtfDC54LPgvlG/e36IyPBD+56uW1I6BI8a6/vURfWFP2bF7Vsa2o3HpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cg5WxRmeKjsfpPHouVL02djaS4Tg+bQ/PRmiRnPO9U0=;
 b=v50/TLa9F+03ih0hFpgp/HcJ7bI16LZ18NFTy1EQKLZGkkqf06dvKkFKV4WLTRqlYteQ/RhUbaYtpyVYoNiFve4dLWiGzQKqzK8XlgRBfQQJ08bo1bO6/Q/Achkst3GPR2BA72G7h18YrtZ12AEqswqq/tANZuFfMDaBDXi+s9EOEE9MXkq3QXgJ8NJIdvkPePZ3m2HXK6tOsO6m6PNhSeHJsO6KwcxM4mt3i2u+F0y1ffIt3l69wXCzwG4W5M0ykJyVCQ476xpCk6YIFRp08TAo5EH9d7qQUJQ60iX92/PG/kvbIWHarqU9lab5Z2lym46oqqcNtNaN3uxhgFdlNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cg5WxRmeKjsfpPHouVL02djaS4Tg+bQ/PRmiRnPO9U0=;
 b=ZpAJ8jefIW1/MHfrF8Eu6u/XqN1RxSAqUh2T1jT59xiBT2SiAmlupG0jvI+WvAdd4DYf2FGuf9Bdxfx1mQz0aVFLSrWkscBSuRb5bVObl8sNBmUrdllolBU78W+p+ZbWlDh44n2kUz/CT9pGvoAovIyv7Lr79OSA7kUQdnHJ4f7HrhgyY78Y4vfFesSanqywFrKG8oxCj4u3DoBZgsNqA/6dx5Gtg2M6tf2nR1srXp33K6ewXyyJjvJA6lC6x9WmegIZ2RkZF5HrZZnDkk9NcDGpzNGAepyqtWpSJxzrkGPqSZtZC65Xckm+hmP8bOSFRqCFUerG6xWjbL5Hcr8nkg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com (2603:10a6:150:2c6::8)
 by AMDPR04MB733680.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 08:16:16 +0000
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4]) by GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:16:16 +0000
Message-ID: <f18a0e4d-a0b8-4faf-9a40-77f24851d1d4@oss.nxp.com>
Date: Fri, 18 Dec 2026 10:20:00 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: imx95-19x19-evk-sof: Move the CM7 node under
 soc
To: Fabio Estevam <festevam@gmail.com>, Frank.Li@nxp.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org
References: <20261218004444.222895-1-festevam@gmail.com>
Content-Language: en-US
From: Daniel Baluta <daniel.baluta@oss.nxp.com>
In-Reply-To: <20261218004444.222895-1-festevam@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM9P250CA0013.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:21c::18) To GVXPR04MB12316.eurprd04.prod.outlook.com
 (2603:10a6:150:2c6::8)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GVXPR04MB12316:EE_|AMDPR04MB733680:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3f8ae48f-1782-4731-915d-313e79e553c1
request-id: e607c327-896b-403a-2e46-08df5cdf2fb0
X-MS-Office365-Filtering-Correlation-Id: e607c327-896b-403a-2e46-08df5cdf2fb0
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|19092799006|18002099003|22082099003|10067099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	niEFwPO34Z+PS7xXmh/K/vnx6UfFwm+RcfOsZidPFgwD0H1rGioAi/S2K2wiOJz8uHCmOpLnpEPDBLqyf9TVgVv04ha0BAlc7lHBycRaTeKk1718nESCu668SeGu6jmpjo2JXHyB6hXqLhkiakTzijTui/dc50tqLg18J+jc33b9tJHQIEeT0DTTYih6u2rkSW+JtKWFsB32tQaCfA9yk8dqlrRzGmS9SXCqM5WYCV/AFpFoPl34eeU5Tx4tnLwnwbfCNzZcRCfnNW9vScs359V+rFehGsCTPF2v6NI8m6QB8ew6itRq5WIe/ZO3fRWNaHs6TB0DXRejUV2UG/WOm8lge4g/dN3JYI90b1uKqKG+K/DB31CsdbJD3Es4oNjKCiCkyKYNKDQum0mizVOyhz4yzgskR6/m0pZfT1/e0UmLta/vOUL9X/vkt3G/qP5HBvPUi7zK5lq2pezd43WXDWPIcN1tZl7GoV7q2QQSOpvYY+jsu2g3lsrhVbTAJ6c2/7cAtZovWS61NFBmnqfxneQ8lNXfheCYOVH1g3+5PLFRPr7y1/eurAOfhKsQtkw+he9DcyCA/znwb+uzaXPNE+7Sa2xhEEcA3k7rphRiWbHMZqGWx7MOB7BqqnaO0uFJ0/25QSljREoYbMhCrlOwAQ1pXeQD9ohF1m3NrOKtrnU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R2JLK3VrU29nTDNaOTJBVjMwTGNtTEkveE1MdkQ5WmpHMEV0UTRzU0RSRVVZ?=
 =?utf-8?B?eGJGK2lPd0ZRV1NEZzNEZTRtZjR6d1pyNjFKN28xMHBKd1RyNy9HRThmUE1V?=
 =?utf-8?B?dEE0cUowUUl6VWthWW1HSzlSUnh3bVBxU2M2cWZ3SUs0VVVuY3lYWjZiaWdI?=
 =?utf-8?B?bmgxN1A3azUybUxTNlR1eVk5NjQ4QldtQ2wvZ0NOY2szVmJjSHQ1eHlYZHhS?=
 =?utf-8?B?OGx6QzZURllYVWNuQThCS0svY1JkWFJRK2ZRQnlVdTlYS0MyWEd1RFdmMEpE?=
 =?utf-8?B?TlVsdUlxYkRmNzNvUjUzL09wdWNBY0N5OU05R0hQQ205QVVnbkYvK2RsdGJy?=
 =?utf-8?B?WEpCdlJ4czF1Q2FBZGxSTHIvbUNRQWlSWGhJWWl5YmtlVDY4UjZmaXhWcWtC?=
 =?utf-8?B?ZkppVHVWaEJkVGxPckdCc1JGTjFwZCsrbmV1QStjNHdlZmlDWU94dlExZTFU?=
 =?utf-8?B?K0ZaV2J2ZkwvYzlLWUhHMElTbGxNb2ZDSm8xQWRta2hkaVg3SS91M1RWN0Q4?=
 =?utf-8?B?VjRFS0d4TktEbWtTbU5WWU5XbUFDUkVsUk1nM2x5ZXVrK2h6SUd2ejU5Q2pW?=
 =?utf-8?B?WnRCcnB0MU83N3lzdk1VdzlaRnRNVHhQRjllTUFNWkE1eFhqWUlmWkY2U2ZY?=
 =?utf-8?B?NUJVdXNDc05sWnhJWHFkRi81TlAvZlZrTkQxRmxNRDA3Q2RncFpGZE5hU2p4?=
 =?utf-8?B?UjFFSk9XY3VrL3dUY2RNV1RBRVV3QkVOaUE5b1RoMzBLWWpYeVFiRStrWEtp?=
 =?utf-8?B?ZGxFTXhPTk9RaDF5WlN1VE1hTnVDNFd1dEdiU05UWGZoWU02Q2JOTzVja0FI?=
 =?utf-8?B?WlI5djBvUlpITldWcjRFQVFyNEJiaFRaaUpyYUxGUVdkWEVyZndKY0hIRUhB?=
 =?utf-8?B?TFpYQTR1dzRncEppeDNGaVBEQ1dmNDNxSktXNHdUK2pwbUNOQ2NWYlVaalhC?=
 =?utf-8?B?ekVqRSs5enBSSUFsakQwMjhZdElSTHcrd0xuSFBVQ05yOENlb2YyM2dkUjZ2?=
 =?utf-8?B?ZkwvYW1SdzNLUEk2U0lCK0d4ajZqa2NRMVNQRDJUNzRuek9KaE5QSW52alVM?=
 =?utf-8?B?YzFwOVhadmc3MVhnN2R4V1d1dm5HYlU1ZWRWV0dJRnJWeUVPQ09VVzU5cGhW?=
 =?utf-8?B?NHIzWDhOWkxKSzBIUko5ZlFZU2FLVHFMRlIrd0RjS1lOUHFUOGFhbDhhRDE1?=
 =?utf-8?B?bWZZSFdyVDlOYWN1ZHNTR3hVSEc5bnZmZWFjclhVYklTVGh1eWd1Sm81bjlq?=
 =?utf-8?B?YnFIc045RWc0TUpObjNRTzY3RmROVEt2aExYS2hjY2o1ZWpiTFNlbnUzNGRr?=
 =?utf-8?B?NVMxTi9EUUxIRElZYjRkQ1lubklrOXlkUDRzbDFKSmVwVUZGV1VXZUJhdHRw?=
 =?utf-8?B?YWpieGpzRmV2blorbDdTTHNGNnl3MlJSMEtSQk9rMXZwVllPdm5sbEM4a3cv?=
 =?utf-8?B?RGF5WTVkb3k2Rjd4Q2xadDZqWVdxYVR2TjRYQWZ4NXoxd1d5L2laalVnRVhZ?=
 =?utf-8?B?REN2T0Q0cVh5K1RBSHk1TXBsL3d3aHNGRjdvbVBVYUhhZk9lRzRGRnYwbkR4?=
 =?utf-8?B?S3pDdllZRVovS042Z2V1V24yZmpQK2ZWRWIyUGlTTnVabFpvZER6ODBKVU5L?=
 =?utf-8?B?cnhsdHdwVU5jWG9YeXIrL1Era0Z1MHVkNGtjUDkwZGFqaVI1ZDYyWEdIZGNS?=
 =?utf-8?B?cjJrUlg1Z1ZiZCtvZWhydUE0bTRteCtLMHFnVGlYcFhySFlrUWdSNStUWUg4?=
 =?utf-8?B?Nzk5Q25WN0tnYzVzVUtiTlFkczUxTTBxT2dIdmZ2U1BLUmt0SGQ4SGJOelVu?=
 =?utf-8?B?N2UvZ2lDaFZpbkRvWXhrb25hOXJIMzROYVNOOVNGRitLZDV0NWI4MThBZWU0?=
 =?utf-8?B?N0l5M1ZpYUZ4bjN3eHJWSGNmOStwdktndHRLZmRKSFJ5bTJwaFBOSDlSeFRn?=
 =?utf-8?B?bHhudHZUMFk5S2p6dkptL2xoYThLYjlpK0FmcG96ZmQybVhZVnhPV1JkaUZO?=
 =?utf-8?B?MGFPOWNOdm5qVlNsck5HRFRwVVZCZ0VzS1JEWHhNSml0aE5ZYkF1RXFLRndt?=
 =?utf-8?B?S1VLQ0g4ODUyeXdjSjRFTDZJbEd2RDBydUgyTmpRMUdXRDR6MFdtbWJ6TmR4?=
 =?utf-8?B?UlAvdmpZcnM2K1VBbENTKy9MZkE2MXg3SVl2YmRlY3hUZ1hMNEFidE1rM2hh?=
 =?utf-8?B?dHpIZlRNcTJhaXVRK2tEczh0Tnp5YmdTaGd0Nzg5bm4vZDdIc283Z0EwTC96?=
 =?utf-8?B?K3RvVmZyUkxQWlEzU2hoRFdUREsyd09MczlxUEk5ZXBRa1lMT1VVQ3dhQ1da?=
 =?utf-8?B?ZmFHb09aNTFuRXRFcUdvSTZVY1FCOXl1Ni82VE4rd3huWmM2VFErZz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e607c327-896b-403a-2e46-08df5cdf2fb0
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB12316.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:16:16.0174
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GrgBJoyK8ZjZCXOOL0ljQFe/oBpG1CDhovB88ZJD4axyH8J/nawcTJW+Sa03l9Vc385EmsOy9eXS4MN3Of03Bw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR04MB733680

On 12/18/26 02:44, Fabio Estevam wrote:
> The SOF CM7 node and system RAM use the same unit address at the root
> of the tree, causing a unique_unit_address_if_enabled warning when
> building the SOF DTB with W=1:
> 
> Warning (unique_unit_address_if_enabled): /memory@80000000: duplicate
> unit-address (also used in node /cm7-cpu@80000000)
> 
> Move the CM7 node under the SoC bus. Its identity mapping preserves
> the SRAM address used by the SOF driver.
> 
> Signed-off-by: Fabio Estevam <festevam@gmail.com>


Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>


