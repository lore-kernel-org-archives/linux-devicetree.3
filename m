Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798007083;
	b=ItXesdVJrVy4NwS3Of9dnKyMzn4BwBXlbHqrPaAvdaUSta+XYl7oFKFNq7W7UZzVdZbW
	 HHcFNq2sdf16QypPecdpSlL6niharFFcK1zhQCO1hSHnLxWVjyjKanqkPh/CGYw4BxvYk
	 TGVEAH7MLWErPvzkILjNIR9uxUuMnrRzJAyoQ+cLLKAca1QSmtIXuPR3N+t3x1asbi/SA
	 KYImiH76ZCbgs+Aw3n5dLkOqpgKqNJ5soKJvJmBIIagrDDEFzJJkRhEHgl1IOk0rVESwF
	 j349t2eFZDtzDIp8fOyVcIi5t3TP7kV9zWxgD+HNNJ0DGpFlLZwO8HVjYlfV/4Sop9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007083;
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
	bh=CuIJm9/mRZK+HDd/AtnAOcfPIRivr9bm7oKr/vVc/6M=;
	b=pVbT10HoYhPRIyHz79KrascfWGDusyJxJgpbGwsAsaRumNKW7bGwZzXRCEdn7k9KeamV
	 hxNcBnDtFHNaSK5/5l1V+FwV5+Aui2rDNI12TYdjLCuYwfvHlAenuBHES3VaQchWJFZyz
	 LXxTBtHWUsGl8XfQ0Q52ArG1+V1u7qkIVtppugPkDt5FAa2uUdANV6NotwvBCcnHQFSmB
	 NLPioBJv56vaY+jGI7xons3cdCnSNONR/oZQc1g9ckm56NFasH+CY3np5AZOASI7l8fmF
	 e90MA5lbcv0sdS72E+FHYVod9h6fvovi5qXV2BKVBHxa1K7R/CiubYcYRSK5zQUpscw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=LTBk738q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.60
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010060.outbound.protection.outlook.com [52.101.46.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D00606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 06:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D00606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=LTBk738q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l5qqJDycog2YaKhAxrqcCuGN01j6bX21gr7mbNqMv2Bj9z+l0Obs0LkplcD3y5u9nRaidseqTzSOS5WOOjunjIzKAs0Z8ZFxF4R6qU4sRMGlpZB4n8ZxWU5eBxidTT5FAhRKFw9vjsoDIDeOh2fOPWUujifHEEclbaZ8YDzg5z96CwyBSrlFoTGtpUsrq4Hf3qR9USLrYlBsmHNxWB7Ibpys8sRomA8nqMD8mPk7rlb1GQEgQybTWCLmj8xrr6gPpyP0dXBGWymiAZ+q4W4uxl/8MlkoUhDEJFM5pPNFe7FGycPFUgVoMtS3ID5Lezctj5tNfrq5D3zBF+dtj3oKwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CuIJm9/mRZK+HDd/AtnAOcfPIRivr9bm7oKr/vVc/6M=;
 b=VABs0BMSRk1NpoJqRZCsSflFtyAq773xUJHoq+bKiCWnGs89xLCvnol0PlCbKmqLhMFLrd742D75h2R5HwHL6mfd5OqDgAInlwD+3X1ZR02bpOwAwE+skoLFJnGzCj4I0e8CI6Wo0HhrANZcAr+VhGceeKu6b2ECQRFSM3ncoqfvRzSMK5lYQqY6qricTCWE0y54D/lkhXGUvGVgJV7u0nX18VePAYtnDiawwgysQgGykxSnhBtv5jCUZFzoB/vxMJbf6IMoCTQTF+cBcnrLGmLvCkkzW74rQjYGyuWd+Gq8fw/gfrAcwszrHBXhXEo95IFUw618lTyyeY46pWVk5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CuIJm9/mRZK+HDd/AtnAOcfPIRivr9bm7oKr/vVc/6M=;
 b=LTBk738qhqg385v3JENKCKm4VlBv/Z3fAPxrwf1hgicFccf0Xtb4zzxuEfLNnl7snNdQqKkX2Pa83uRFkrLZ4QrN2CTXzrUxko+nrGapDI5RzS80ux56zBItCpgn6S42kWfW/t3ohUNg6rHZic05ddzNFd73c7jVHGK8eivod5Qbxc/9iwgZsm9PBucTIpo3YRDPaBA8hSmoRi4a9yyLr//F0IWJYC/ul0YDE5G4/o4vj4rmmGe2D5ZEJEgmOpe4WgsBplpsPwJXkaXS5WFiux+iphUg4D4RrtxbF2R3JJwR2SP6GAwmUFnyBbrrAY+K6mNioxcjhibxnuMnt2SNAQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by PH0PR03MB989364.namprd03.prod.outlook.com (2603:10b6:510:11b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 06:24:40 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0731.009; Wed, 23 Dec 2026
 06:24:39 +0000
Message-ID: <a5d74da9-6b74-4c95-9b38-bddd39eac3cd@altera.com>
Date: Wed, 23 Dec 2026 14:24:33 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 2/5] arm64: dts: socfpga: agilex5: enable eMMC
 1.8V DDR on SoCDK eMMC
To: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 Dinh Nguyen <dinguyen@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>
References: <20261223052150.441213-1-tze.yee.ng@altera.com>
 <20261223052150.441213-3-tze.yee.ng@altera.com>
 <sashiko-outbox-285577@kernel.org>
Content-Language: en-US
From: "NG, TZE YEE" <tze.yee.ng@altera.com>
In-Reply-To: <sashiko-outbox-285577@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR02CA0021.apcprd02.prod.outlook.com
 (2603:1096:4:195::10) To SJ0PR03MB5950.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|PH0PR03MB989364:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d063c37-2082-4d18-6193-08df60bd6c74
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|10067099003|261028144727099003|261009223027099003|261022105027099003|261021121427099003|261022075727099003|261021123027099003|261026140227099003|261102123227099003|4143699003|5023799004|11063799006|56012099006|260925021911599003|260925021311599003|55112099003|260925022911599003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	WtEfEzJS3F/30G/Qf6vsKi/8OHejn2h297NSR3dcGhnVxOfwx1cgsgTQrMNAX6bxWj9PXyO8ZKHV6zOHqB2DiWWJpB/lZ5Lz9I88AirpyDU9r8v9umgw2G9aJSt18gD0q2t9GO/YTo1YUmDLtUFYv4Efdeap6XW6itklvlu6qgyJroNnbL4WLwkJweDAx3qvLzEcFIcXoW314CW+x0/VYr8L8V/MK6rsk3oraVW64J3CcONKTUv+nB39Ul2OYJKdhv+OyYyltWSs5whfLbsrkVUiVh6kudhRdcES/jKQ2Lx6hs1xXSKcgJSnDOze5Ll/wNBLK3U0YppWyHLUP3uLFrNkptis11b5qNoW2KLmtqQu+HrYEp2EwhJ8Ramhsb5cRPyApZfh+BAJdQO4Fgg05p7yJsI7Xw870Y/ND+esbE3nU1w2S0QnBXxPscZLQGixJgTb9YresF7rcqVpz/rBsWpEFKKWYRtVC6FKCu2ikK3R0DUsO398hYGz9A+kLuJioa8NmE+3mat5Nbm4GhN0yEDTsY5ZfztKHoCDQomEz1Hu7wBgNPQEgxmmaBzTDj596j+RUy4bH2AfIkIkL5rzpHY76MEuEsRwpv1fO0HDOp05d8pYOywtj4A6ugjR3t+oBSt2UXNQ+w74No8Zod/+QoXFN3A+VYJOh5oA03+2j0c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10067099003)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026140227099003)(261102123227099003)(4143699003)(5023799004)(11063799006)(56012099006)(260925021911599003)(260925021311599003)(55112099003)(260925022911599003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Ny9hdTBGWThVNFB2a1Erei90SlJFN2lhd2tSR3BsQ2p0MmV0ME5MdTlzejd0?=
 =?utf-8?B?MXluMllSYTBvb2c3SzN0U0NEMnliaEdMUnMzTnBuRlowNXA4MGtCeDJUd0dq?=
 =?utf-8?B?Tk5MTVlEb3NZcXM1MGhHL0ttUlBZclV3TXlVWHo3bWM5alVsbVhiNVpRRzBk?=
 =?utf-8?B?dlh0MkdOVlB0Z2MrZEtURjVQZ3Jjbm5OU09OM0loUzhuY29tbEY3N3RFd2tW?=
 =?utf-8?B?dGg0TFB5Z2JWaTNKQTVyYXNKSldwSldyMGMrWk9jQkpvZGVXNVVGMVRNai9P?=
 =?utf-8?B?NWp2bUtuVGFXRVVFeDBJZjY1MGpMRERFcGtXWFRnWkJUODdXcy9ONjhNN1hs?=
 =?utf-8?B?eWdTZ2ZVTml6R3JIYmJNbHlZWllsZ3ZIbFovOEhDSUw2VG1lbjFDUDFPVWQ5?=
 =?utf-8?B?R3JOWkIxM0x4RmtIQXJ5VDY1dUo0MVZ2RG5IUDlqK1ZWUnhVYVJqYVY2QjBH?=
 =?utf-8?B?aW02a2lhL0FzeXVwaExGMlMwVW5PODg3OG5lbkZwU0JycHZ3SjI4Qy9oclNv?=
 =?utf-8?B?S3NuVzRQeUllaUZIcmtXcE85c3luZUo3SktsMGVDaWNoWURncDYrTDN2d3hE?=
 =?utf-8?B?WkZJTzNGUEs5d0tCTGkxMFROTVVVSlQ3QituY1ZTZDNLWEVXZFVjTUkzRCt3?=
 =?utf-8?B?ZWFHS1BMTU9QZCsxbEpOdWQ0NDdLY3FsNjlFeFVlYkh6LzRtWE5EcjlMOU9M?=
 =?utf-8?B?Q3B3WDR6ZEl2S1Q5eHh1RTd6OFgzcm8vSFQyeW9vclY5cjFJbjlzOW9tdlRv?=
 =?utf-8?B?Szk2eUxGa2R0M3pHZ2I5QnhyZzRrdG9vRlR3b1JySGVKbG5PZ2tEV2RLZGFj?=
 =?utf-8?B?YmwvVHBobEJPM1RBNGFoclZPbkoxZ2xvVkVaOEVnWE03ditvemI5cUY5SUs4?=
 =?utf-8?B?QjJiZ09kK0xVc3Z5SWROUkorM3RyanJqNy9rYUxhWW1QV2JJRldQY1JlbVFU?=
 =?utf-8?B?VWRLQjJWYXl2ZEE5L1EzRHFPSTFtR0Z0MTNyRkxDSkR1S2o3UnFzYXhqa3Yw?=
 =?utf-8?B?aVpXRTZ2NVVpcnNmZmkyZU4vb3ZCSVp6U1V5aXc4M0xhYzZjTkg5OGxRcU9T?=
 =?utf-8?B?MGNoZmpZbG92Wk9FRXBqdDIwdWt2aTlOQlRPd2NIUXpuejdTcmoyMlhOVG1o?=
 =?utf-8?B?eGp1MUJGNW5nV01qNjg0NlFtQmJuZ2JxejJrRXFjM2k2MkpNemRFL1VKbnl3?=
 =?utf-8?B?YXdwT0NZY2lDbmw3UFFObTBDY1R0OTR3djEvazlRSmVPNDY2SkdRNW1JTi9j?=
 =?utf-8?B?SEkzbTNOMG5pamplYWg1aUV3akxUKzRKWWQzMWpraVQ4NlVyTm5USjczbzRx?=
 =?utf-8?B?clEvNDZtMXgwRW5oZkdGUXpoNTRJZXBiODdsazVkTFNDeVdHM05UbWNOd1hm?=
 =?utf-8?B?N0tJMGw2aExLOGhFRXFVMU5oYXNWSVB1a1dqbzlHaWYxQlgrZ1NvbW1LZ1lP?=
 =?utf-8?B?UU9QVzRzam9VdlNIeUhubmtPTlVQZ01NdDE2bGVBK3B0SVJHZThMeVlkVkJk?=
 =?utf-8?B?VEUxM1dsWEFxY2dsVXVOZHkvYXZmS2dIaGYxdy9yWDRmWnBIdGo4MUNPdm1T?=
 =?utf-8?B?bGFVYkxVU3BOQ29TU3N3bDRVZkVZS3NNUWE4VmV1akRsN05EbUxKcWU1a2Zq?=
 =?utf-8?B?VUs4SzFaeUZNbmpEQXRGZzg3NVRGcEkvZ3NpUk9lZlJZSGNVR1lnaGlRdWE3?=
 =?utf-8?B?cjNXL1E2aWpHNEZWQUh3QWRvUEYwYkR3UGtUQzRqSTR0M0dlL1Z3RitwVXhU?=
 =?utf-8?B?RTEyMHlVQTNhdXJFM1NSVmFkcmc4L0l3M3BEQTluOXhZZWVrNGgrcTVoMWRK?=
 =?utf-8?B?c3lkQko2bDBnZDFZcFB4c2szOTNxdHAvUHo2RnBtZ2F4NEZPK3JESWZBM3ZZ?=
 =?utf-8?B?N0hJNTBuYktmbEw2OUpLRWNyL2dYZmpWUWdVekwyMzh3ZGhqVEx0SExkdmtV?=
 =?utf-8?B?b3hQcUZGK0NhaGIvQTh1TzlwNndMcXdkOGN3S3RzcGlkSk1ZS0tyR25uQWRV?=
 =?utf-8?B?V1RIeVFpb1JoVng1RS81bW9pTi9GYml6ZUFIUnl4WlJSb0RJdjZ0cHBDd1JR?=
 =?utf-8?B?RXdhYkRqMlN2Ri9sS2k1UnhQS1c5Y0xzczl2MFhNWXJFYkJsbkVnZ3RUMzZH?=
 =?utf-8?B?UzdDbjJwbWpRRVpmN1FUYmY0OW5nUHk1UGtML0JvUGpuWDVYMTJIdDJuRlJh?=
 =?utf-8?B?d0JtSGFJc0tXS3hvQVJaOGlpelZMK2xYSlBwUDVXMXJIdFo4Z28yVElKTXR1?=
 =?utf-8?B?YWlYQzVYTlZLUk1FeHZuUm5ZUEI3bjRKQnBUeE8zenFOVFhGU0Q0Y1YydjVM?=
 =?utf-8?B?bHh1WEF4eWR4aFo3emxQL2NSR2VUdllnT0RHRXF1MTFTTGQwbUJudz09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d063c37-2082-4d18-6193-08df60bd6c74
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:24:39.7810
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vRqBgvS4R+Ahupe8hX4Eh/ap/hkh7+NrDt+973+vPhkhEXWAJf/Fx3cOIRwo8RMlvexQ4TaVNc7tstdmLRsKTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB989364



On 23/12/2026 1:30 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: altera: false strobe rationale omits
>    cdns,ddr-no-lpbk-dqs
> --
> 
> commit d1819fc11c8d263e66ea61e469b522592a191a2c
> Author: Tze Yee Ng <tze.yee.ng@altera.com>
> 
> arm64: dts: socfpga: agilex5: enable eMMC 1.8V DDR on SoCDK eMMC
> 
> This commit enables 1.8V eMMC DDR52 mode (mmc-ddr-1_8v) on the Agilex5
> SoCDK eMMC board and sets cdns,ddr-read-dqs-delay to 96.
> 
>> diff --git a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts
>> index beb4f444c471f..5652400601c07 100644
>> --- a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts
>> +++ b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts
>> @@ -63,6 +63,8 @@ &sdmmc {
>>   	max-frequency = <200000000>;
>>   	mmc-hs200-1_8v;
>>   	mmc-hs400-1_8v;
>> +	mmc-ddr-1_8v;
>> +	cdns,ddr-read-dqs-delay = <96>;
>>   	no-sd;
>>   	no-sdio;
>>   	non-removable;
> 
> [Severity: Medium]
> Should this node also set cdns,ddr-no-lpbk-dqs, and is the commit message
> rationale about the eMMC data strobe accurate?
> 
> The eMMC Data Strobe pin is only driven in HS400/HS400ES, not in DDR52.
> In sdhci_cdns6_phy_calc_dat_in(), strobe_dat is true only for
> MMC_TIMING_MMC_HS400, while MMC_TIMING_MMC_DDR52 sets cp_use_phony_dqs =
> true just like MMC_TIMING_UHS_DDR50.
> 
> Omitting cdns,ddr-no-lpbk-dqs keeps cp_use_lpbk_dqs = true (internal
> loopback DQS), where PHONY_DQS_TIMING has no effect per commit
> 7f9c99cc1306 ("mmc: sdhci-cadence6: tune SD6HC DDR50/DDR52 read path").
> Sibling boards (e.g. socfpga_agilex5_socdk.dts) also set cdns,ddr-no-lpbk-dqs.
> 
> Because mmc-hs200-1_8v and mmc-hs400-1_8v are also set, HS400-capable eMMC
> devices pick HS200/HS400 first, which can hide DDR52 issues on boot.  If
> eMMC runs in or falls back to DDR52 and the controller needs the fabricated
> phony DQS path, reads can fail or return corrupted data.
> 

Thanks. Two separate points here.

1. Agreed that the commit message need to be fixed. The "eMMC drives a 
real data strobe" rationale is wrong for DDR52. The data strobe is 
HS400/HS400ES-only; in DDR52 the PHY sets strobe_dat = false and 
cp_use_phony_dqs = true, exactly like UHS DDR50. I will reword the 
commit message to drop the data-strobe claim and instead state that 
DDR52 has no data strobe, so the node keeps the controller's recommended 
loopback DQS default (cdns,ddr-no-lpbk-dqs not set) and only tunes the 
capture point with cdns,ddr-read-dqs-delay = <96>. I will fix it in v3.

2. cdns,ddr-no-lpbk-dqs is intentionally not set. Loopback DQS is the 
controller default and it works for the soldered eMMC, so no opt-out is 
needed. Unlike the socketed SD slots, which require the fabricated phony 
DQS. I validated DDR52 directly rather than relying on the default boot:

   - Forced DDR52 by temporarily removing mmc-hs200-1_8v and mmc
     hs400-1_8v; /sys/kernel/debug/mmc0/ios then reported DDR52 at 52 MHz
     and reads passed with loopback DQS.
   - With all modes enabled (as in the patch) the device negotiates HS400
     by default, so DDR52 is the validated fallback.

cdns,ddr-read-dqs-delay still applies under loopback (READ_DQS_DELAY is 
programmed unconditionally), so the <96> value is effective; only 
PHONY_DQS_TIMING is inert under loopback, as you noted.

Thanks,
Tze Yee
