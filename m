Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.89
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797821842;
	b=Lz2iTK/vS35H1kfmdjxTv9G1ypSgdPeUOcln4RtBw34F8XfwAE5rgLjHEUSY2Fmplm7Q
	 3EoPOEmcDY7LGbaheoCibI7Q3Fi31Ox4rKWmCxlNln5xQE/X+Y9On9S0odsmw9CAK6x57
	 aucrxKI3hSCdx5r7K4ZpGEZAEXOJ+EHxN0+O5OnnE4aJ+EgOd+mr+yPqS9To2mzVaLtFg
	 9jDLMwILl/Mj2jU6byNY3lAoiIu0sfv7fd9g7/W7hWR4JGifwO23anq4OEk+6lJlhBZCh
	 PIZM1osMb0JGxFpqK0uSa2Mx31jJqo67YOi8t7Yp+WME+/XQMhXofXGk4cWkzLvQ9XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821842;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=ByzGAsJi4rfgpgOcFQ84KfWMC5kS+Pf1i7ixtA5+Mug=;
	b=qpMDDm2pBR8rVRKw0CIve2ZEg3srJl7SOKQ+da61Bb7WD4GB3QPKmkyL+uUl9hIeDrsT
	 h6NDzFEd293lT4Kwd3CLACwQgo4H9XxJU81dalFX8/Jb5V+xvU9i9vJPvJm4NZ13t0jth
	 kZp3lIIlHgitTIXpIHcnEHNfYYgMUrdCCsLCRPwpyxLiBL/YOKCEQFAjSvEdp9zsuXsGm
	 paKRhIQEqTWI8zftmYcvwT7PHqrd++g+HY+31pR6OwstswiQmuYmVOgebiW9+eGRkBRIY
	 lN4uCEIUR1Oki8KxjOSZ9hm57NudSIkN55K+605DfmsJJ92mfRhjebni+rLL/fPgzrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=GQudzzKN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.89
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022089.outbound.protection.outlook.com [52.101.126.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D38C606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D38C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=GQudzzKN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HbPnOpa6eon4DzfEDjfH6KPZuzyQO+HobOsMXcrBXknG9xFmVYkgll1h0wFR/Hd8MWmG0MrVpCCShSZzQKJpbaWFjGiXAk0D2b1MVLajet2U4geZbCD1oHLslg01pC8xaXW79VVto8dEwyizCGs85LMTIuHzvHvwhhoKZJKbvnRhCYlk8znlp2Cqs4rc0j7MYFH7SHCniguQBv9udYnJ9Zim6s0QpU9gOTANg31/NEu8FL6Pj/ZfvyIcvKRWdzEjWkIJt8gvV5C3e/ZGkpb501ILRFikd25DnZflryVRx7G2B4V0w9zqYKodEsJ8uz2OVIK0GC2P3hQQ/Ygwyeg+BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ByzGAsJi4rfgpgOcFQ84KfWMC5kS+Pf1i7ixtA5+Mug=;
 b=TayrHMmKVTcuUoAxDnnzaxaVY2ppT2eOzaDoDzNUmgsJKPE3vRHjKEkRjzz+plUpW6VCEnCc1huUvM3ncPChzDShymnBKDR5Ux+w30qDHglMLRwBxdhi9arZeUZMrsqCJNwWKGdarLanebSwO2C9GwSfh5wbS8cB5KR9x39GYMS0+YsosWcR21MI6nSXckH/IOfe5pPK40+MNPnJ9eM4Nquvcf3x1AN2jNrYVTKP4hM5iedFtEk7Xk8S92p8TwRE47ASgVch8Fa1rRwMl+16Pck0i2Hd5pC+brJGNbET38couInriYlX7DNRKaYA3ICJX7hnYIMv6bOSxfcaLdWycw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ByzGAsJi4rfgpgOcFQ84KfWMC5kS+Pf1i7ixtA5+Mug=;
 b=GQudzzKNLlSeQmm9+tnvauCx8TzptjwmbpwRoUtzK1Ul41H/9iVQNU40igQC+CaUxXyCCmBisSbVIi48iJQbpr94Y6C6JmGdeAKCTcyDmzi+A2cwZiPWVsdsmhw5hQrwzyniXmylfXkGTWRqfWArHMt19xUdCIjZFWejsxIQ9EL6EnkFA/WA7Mqzr9mrVpYCgaISitUK/DfBYevm5HAoiJo8OuLZwISlAaKMN7U6qB6VbBqA2lKXyLx4iHiTXrHnNvnYPt4oMXWnTooboXlbhuto9N22mp7P6M6i//MdRv9NkC7m6ORfT9cumIN7cib6NHnw00CA8UDa8/sTUtnxaw==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by KUXPR03MB9787.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 02:57:18 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 02:57:18 +0000
Message-ID: <f4c04656-b133-4290-9927-b0b72b2b4026@amlogic.com>
Date: Mon, 21 Dec 2026 10:57:15 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] soc: amlogic: clk-measure: make the T7 measurer
 work
To: Lucas Tanure <tanure@linux.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261219093827.1038690-1-tanure@linux.com>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <20261219093827.1038690-1-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR01CA0052.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::11) To KL1PR03MB5778.apcprd03.prod.outlook.com
 (2603:1096:820:6d::13)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|KUXPR03MB9787:EE_
X-MS-PublicTrafficType: Email
client-request-id: ee5194f0-2aff-446f-9dea-d1ce3654b6c5
request-id: 43adacf1-9945-4673-a8b2-08df5f0e1fd5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|18002099003|22082099003|10067099003|261009223027099003|261009221227099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	BYFB53WiiyFnGUfZ03kTbxYa0vcofoMdb+Loyyq0W6+cE2m0m1vuEKL933rX4TJBf45Lx6caF1/aZsdLqiW2NDYGOv5o6KjY3ZMVEApc0Wwu8tOGD5emG2eX5+dlE58Era/i7SdFtHSQrxz/3Mpsf9/QXokqjrjPwCzpiBoZZ1NiuznIW3ysrrZk/Mhsdpo8Oo6y1eghfaAV93EN4nG49R5PQOQOoRrhrHJd/9SoJmFaIT+AOWbZ+u2cAJkrTLX/L1KNd510WB2kRa3uPyCsgkA4iaCvjOF7Wy0WCnP50l+ZdJ7XzLhA3ucqfMMZmqtpfbOu1T7TuTdiTE/GyhistqXxpGdz/9PgpndfyOHKqrcVijKzHU/UFfrP1rftYC4ZwVgn24+kKqD9aQPEOGAWNLzWcTuHYU33UfXAAA6YTZyI4X2oE05hH1S99z3Fs8A2YuC73wMnIvs76Otr86a/4WyiO5eWqr/pEOFqaYd+vGyXhUtdWAhxYerqhk3KNZh4ORzBxISqyTIpPDDhs85j2m5LbWG35Jnwynq+2KWu1hofl6EHD/NeNBMu/tbYkjVCmxnU/0chg8WMfp0TioClQYov6uKVOPmc0AInI5NdUBNLC3u+LMDVxaguMdd23yGa
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261009223027099003)(261009221227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YTJPTHVKSkpVYWF3c2tISWc2WTF2NGgzV2RuREpNVFVLZFA1VnozYlZUUlFI?=
 =?utf-8?B?dVNGTTQ0TG14bUpSekx2QTlYK1pFb2xmbllaR3lXczJuZ3NjNlBjbHhLYXA3?=
 =?utf-8?B?WFpVdXpjenc0SGRTelA1OTNSVC9YalN2YzRjcTFsL3JqWklMMUw1VW5jOVRB?=
 =?utf-8?B?cFpyaTFKb0l2QUxNbllWb0ZIWCsySjdFMjB0UXZMZVdkNFZ6NFJ3THEwMGRI?=
 =?utf-8?B?NUZoT3hMSzVUZHhkNHk0d043TzdTS1o3UDJGL05mNlhOSGxITThYajBNWlJw?=
 =?utf-8?B?cmhuSWZycjNUbWliR01QRDdvRElLWmZQc1pNVkFkeDVJbjhMTlVyZE92bGwv?=
 =?utf-8?B?UTlxMUovdDF3L2NTYXRtV2ZmWG91MmsyYXhSeFBnT3Q4ejVyV2c0U2tVbHdD?=
 =?utf-8?B?dm9waTBDSWhINDYzMVJXWGtZcWZsdkxMckUvc3dBTlk5eFpqa29aSllSK3RN?=
 =?utf-8?B?NGJVYWNOVERmVXdFd2dGM2RwVUE0bGpUZ0dZUEdPY0dIY3J1UDZONDJqV1g0?=
 =?utf-8?B?WkhUNWlCNDIrR1JvSDJwTTdCRlVLQitVTDJDTmtSQ3lYRFBveGRiSGtWc0Fn?=
 =?utf-8?B?a1JVQUNmSzdlNEZRbHpBYllDMGtNVDF2eVZaR2FiQjAyaVp3U2RzNXE0TDdF?=
 =?utf-8?B?ZFVKMUhRbmFNTUlscE1oeDZPeDRpRXdVMXllZkgySDBaMmJkVzBqR1BhUGs0?=
 =?utf-8?B?cVVHVkRwUHFLWlFMdDgrdUxyNmRKNVZKR1U3NUYvaERDcnFlU2lHeW5YLzhn?=
 =?utf-8?B?enloemtsakJXZ295cjFPd0tYeE5uRlJOMTU2emY4bVNUcmFvOXhPYmppNlVv?=
 =?utf-8?B?cFFHNFBFRUVYbHdBMFNxQ3U0R1RsQmlUWXl0S1MvTzY4aW13dzYzVGxBUHFy?=
 =?utf-8?B?Y2xyYU4wUUo4SndBd1JIMkkzRkxmc3pFcnlaT0lyaGpGa09FNmVtQW1kdXU1?=
 =?utf-8?B?ZHBTMnBodlprbFBxaC9qdkJDWUgyZlVNODhHZ29EZmtTZmdWc0JmVDljOTNv?=
 =?utf-8?B?bDAvUnVsK3F5WEY1YjAvM1czK2ZMdFU2YmJlSjlXQXBFQzM0Wkt4QTdYMXp1?=
 =?utf-8?B?MkM0NXZQempwQ0F1UTBveDhla0hLWU1GaEhrWGxYR0tBRUlWbkY4T3RsZlJV?=
 =?utf-8?B?YzM0b1ZHNE1kcnBWRHVuSmc3Skd6Wnl4TWROb1hxUGxKTTVuODdwK2xxZmdB?=
 =?utf-8?B?UDd2UmYyQnhnT1QrM0dwL0NQUUsrKzlLYnRyVHJRWm5pdkNmcHJNWkk3V2ly?=
 =?utf-8?B?QlhqR3pXL1RtZWo0RGMwSjIwRkJpWmFscElLdWVQd2I5MThGVWlEQmR0RU5Y?=
 =?utf-8?B?K0YzQitqSytlM0d5L0lXeWQvMGpoWmZkMFZxNmRwVUdIR1VRSk1keGJnc1pn?=
 =?utf-8?B?WlI1QVpaeWNkRzErS0ZhTEg1L3VMZk5kdHpERC9XaFVYS3gvc2l6aE5mOTk3?=
 =?utf-8?B?eG5IVjBtZnRnbWdhQUtVdzdMdjU2RzQvYVZITlg3MUU2SnllQnV2anlhZzBE?=
 =?utf-8?B?a3BKc0dhbjlrUzNPVkZNbk1VREpSOGc1Tk05RVRHeitRaFluR20vN1dEeTg4?=
 =?utf-8?B?Vkl3UWFxaTMreWthRlpXSlJJRzFvbDB4clZKNkN2eHJFbTkrMzMvVDMyRngx?=
 =?utf-8?B?RGFqWlgyc1ltWkl2RlpSalE5R09iemd4ZE9pTFJXVE9SRkhSQUN6ZnJLRDVa?=
 =?utf-8?B?UkNTVVoxUnl2VVhHZW5Bb1YrZDVRMzFNT0Q0SVF1QWJMVWF0Q2FWakN2T2p3?=
 =?utf-8?B?ZUFOV0tzeWp3RStoeFRKam1HVS9CdjFtTmExc2RWOE5CQlVKRUVSSnFBS2Jm?=
 =?utf-8?B?cjU0bWxRMm5JRENYM1VsNHZVTzF5R3Zwc0tMaDZqVVNUS2NDTXFPdmd2SURN?=
 =?utf-8?B?ZWxOYzFFa0FrR0NQSEVSZG1lNEZUd2JoS0V6ZWIvdFdaUGxyWUR0cVdoSzh1?=
 =?utf-8?B?RnR3Y2RhdHluK3Z3dW5vY0pscHhYVThCRk1kWEtGRE1MbzNnUWJmajNrZGdF?=
 =?utf-8?B?eEErSE96NnpaV2RPdUI4Nyt5dEJuMTNYNnk0SFp0TVdGSGdVV09DUEtOMEYz?=
 =?utf-8?B?ZVFqa3FTQ0N6Q3B2OVdwZTB6dTJVczFxZUI4TzZtUWx1TXd5b3EvM3o5ZDJu?=
 =?utf-8?B?Q2lhM1NYMkVTYUJTdzhWd0tYb1VONmwwWmRKWnl3QVBhTExCZm9zYkQ3cGRj?=
 =?utf-8?B?WS8rcENMaW1mYWZ4WUx3WERZYUlQWWMzUFBQaklwVk83QWprNHYxbUdaQml4?=
 =?utf-8?B?ZnFaM2swVk9iTThDN3lVb1BOcW1JbmNUSXN2ZEY3blUxTjBNdDhMR2JFWjdP?=
 =?utf-8?B?UjBEWUt1ZGN2NmtNQVlnMUxnYWJhV1FRNXhXRmxoV1hxaUlYZXdxUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43adacf1-9945-4673-a8b2-08df5f0e1fd5
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 02:57:17.9277
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x6JuJ0Wbk6xIfhwaMdSVD1CNk5Pw7O7KxJe+enmGy4yY5DAGl1Jj/zmq7sqX7Ay6ZiDxp9v2xuSkIlXD2OnczQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR03MB9787

Hi Lucas,

Thanks for your contribution.

On 12/19/2026 5:38 PM, Lucas Tanure wrote:
> [ EXTERNAL EMAIL ]
> 
> On the T7, every clock in /sys/kernel/debug/meson-clk-msr reads 0 Hz.
> The clock measurer registers sit behind a bus clock gate (bit 30 of
> SYS_CLK_EN0_REG0). No driver claims that gate, so it is switched off
> at the end of boot as an unused clock.
> 
> This series lets the binding give the measurer its bus clock, enables
> the clock in the driver when the device tree gives one, and adds it to
> the T7 node. C3, S7 and A9 have the same gate without a flag that keeps

The same gate exists for A1 and later SoCs (and most of the other 
Amlogic peripheral modules (or processing units) have APB bus clock gate 
similar to here).

> it on, so they likely have the same problem. I cannot test them, so
> their device trees are not changed here.
> 
> Tested on the Khadas VIM4: the measurer reads the system clock at
> 166.66 MHz and the Mali clock at 799.94 MHz.
> 
> Changes in v2:
> - Binding: require the clock on the T7 (Conor), and allow it on the
>    other compatibles instead of forbidding it there. C3, S7 and A9 have
>    the same gate (sashiko).

Thanks, I'll add them in the future.

> - Patch 1 subject and message updated to match.
> - Patches 2 and 3: add Neil's Reviewed-by.
> - Link to v1: https://lore.kernel.org/all/20261216161258.1715473-1-tanure@linux.com/
> 
> Lucas Tanure (3):
>    dt-bindings: soc: amlogic: clk-measure: add the bus clock
>    soc: amlogic: clk-measure: enable the bus clock
>    arm64: dts: amlogic: t7: add the clock measurer bus clock
> 
>   .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml  | 14 ++++++++++++++
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi        |  1 +
>   drivers/soc/amlogic/meson-clk-measure.c            |  7 +++++++
>   3 files changed, 22 insertions(+)

For the patchset, feel free to add:

Reviewed-by: Chuan Liu <chuan.liu@amlogic.com>

> 
> 
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> --
> 2.56.1
> 
> 
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

-- 
Best regards,
Chuan

