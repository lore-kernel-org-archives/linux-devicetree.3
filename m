Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068525;
	b=rdE5y2A/FBJNkWFID0oq/HXk9JbAA9T/Acuaka/e2SdfiY6AzfuT+HUMd0/dQ3KuNJCT
	 aUo3+kk7x7+Pr2OVEnxyhWRfpmQESBA7mwobrni75x0NBbqqxTmwg/YAXEMfRh7eGqcol
	 uP9u/6SO57Rrrmapa6OsAnM6VqF8HnnzGsMMgf2rN0B8ysRcR0cS7wez4eQ97ugTtlqJS
	 T8VK8E+5gBdfn8soBvKUn+fWK4rBGa7bna1kElm2k5vy0ZiwCEqWUAJ4PbEi1nLvX2SU9
	 rqXR6t0fGbmQq8my12iM8UwdZ8NUYof8SPVAHH71tcGh38DXllhmKyylKbNcpcK2TPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068525;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=9C23hnmiWd2D+ind6LU7u7u5QPqtAEjy+tsPe9CKcm4=;
	b=SvtaWHAj8w5S/oFVm+dg64v1W0nbTapIzbu23fHCp5tvsyEFsYPuG9spISNIS8eCyLvS
	 0BPhoRN7H2qRpmkWFLlAPG0O/RuzuvTCwekAuvZoldsFXxkq4o3vRNxal1/K/9NJusy8R
	 S2kDOkDNo7xQN2ODA+o2x3trj+b/l6oLMyPzygwobSNfpuUq7+tflDhIXqEJcyZaNcQow
	 dDWnAWOsi3br9zx6vrXntZQNoCDyROLsoVgH/XlnTZbOm5iorHqCL9suyJ/b3dCS9J9f6
	 weGvuKDNnVLFN5f8IJ1jKYH/VOLpjQY5V6ydNpwcmOiPiOOm3o8l2s2xbxnMSqDVp4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RezqECYq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.35
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013035.outbound.protection.outlook.com [52.101.83.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21A5606A68C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 19:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F21A5606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RezqECYq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ohBlBZloT9+VsZYeEcao2/dP2PPu61oWVqwh6KNp/SWZLhet+BEY7bqxsjemi9dV80sJMOsqCZSTmEwMExKp3JM+16vYstFauRxatTL8kKTMyv18vj7MjPzq7p9XV/GhKdwVmDyie4+s3XZBw2u2QTC66SNyvbSq0IhREljyLjz8wlhvLNvb2HhMMjecMvwNeAvsyaZQQoWlCaTjF+T31H0ZwD7r94IVS7UvgnvfDrnyhSB9I4UdAUvE9tRIvfFdBtjQ7O9FdePYXdjOE/vzRBeen2aoQVPC81W+jDFmwRorUFrzCn6GFCZhfR1r4LYBrS/HkicOedBzQIWwdH4LhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9C23hnmiWd2D+ind6LU7u7u5QPqtAEjy+tsPe9CKcm4=;
 b=azMRkCqCMgzrhLm2C2BJrztdCfZLAJnbKOfqD6V3lI/KfrOJ6QzECPsZpO4djpFOgXzBQEwgQhOX17OzdiPJ40DETRaL+xRW78tEdnxI/caKLZ3P98n+QUkHIRbkKRG9lpHH4pJHhF89KVLp/bVa8mFj0vpEhst3yVQ5YrgzKuf7A9/8zsf6s79eQbfTqU3CvUQ1CKAXxSOLq0bO4N+31AnOaQoEGMUiT+j/lA/l0l5lAE9k9pv9UnSswiPJD7qzKJsV8M66so4hVSSeKCuHCUkgLGV+heegA9anOintIVkMZcbaar/tJSPfltnRx0RG6FPxUTA1a4m+adbDIaupbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9C23hnmiWd2D+ind6LU7u7u5QPqtAEjy+tsPe9CKcm4=;
 b=RezqECYqzYqR4W9wV9Nb3fUJacamJ73fOjuiVHAfPqMF+Zes9h5ZK7ARnE2Ofisij++r0RLwfzGlNVtE9ydA0+jpZvQIljPI+lLbW28OuNyAAt3mAbygLtzYC4txUDetcLUlf1/vu0YGC00q71RhOvjeW6RaIjbY54dUkihJ5wZX5AScwey3Nphp49sqXE/okLNy6Wge/tfwR+5eiIiwdPsznLAGzg5yvNZiQSILh5FJjokQc0cSvnUwCwE1jwXIqiqh58uV+2pThCqKi2ye1lgbGBmvn9B5dQMhG0v2X1Y1qESvxUuvHl+HsEY7Wi+eigVOa5/OaoI3Q+N3NfA6ZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10510.eurprd04.prod.outlook.com (2603:10a6:800:233::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 19:55:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 19:55:21 +0000
From: Frank.Li@oss.nxp.com
To: Daniel Baluta <daniel.baluta@nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fugang Duan <fugang.duan@nxp.com>
Subject: Re: [PATCH] arm64: dts: imx8qm-mek: configure ENET0 pad compensation for fec1
Date: Mon, 30 Nov 2026 14:55:13 -0500
Message-ID: <179606851019.2100748.255349101884494213.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261127135237.2153934-1-daniel.baluta@nxp.com>
References: <20261127135237.2153934-1-daniel.baluta@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH7P221CA0071.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:328::24) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10510:EE_
X-MS-Office365-Filtering-Correlation-Id: 761b5837-e609-427f-36cb-08df4f1bddec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|56012099006|10067099003|261009223027099003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	VLVh8Woo0vcOzbbkcSNHgmFcwY7sEUGcnjzyCW0Sp81voCagnjc2hDQ4m18odfIo5yrpRlC70asKwovoQI2kaTeOBLTATzZyG4g4eu4a9NVUfU8iVxPgr2b929Y8iucQElJyZDUKF87gxoAC9HiHVqcdcmwer2qBXAAmHfyJZcDBGPbX0R5CtkDy7RqTnfux/CE6b5gNcJXKplGTjVRhBJcdVh8Z1Xh59hzaL/g/szPGs1Ms98t7EckyvP2/2tT+haDLCjDTIlMpnEUnY7uOJEtY7m334YuAe+Ou27oODeancscwWMhHSkwW1DC5VtFt5VPYrF5GyXOHn80XQvmpL4ugC5Im11uMAl96xVkmn3NnFHr0nTwmlPo7lIzCA8E5dQhS4Jqi6k4NvvRYEnZ25EF06APUGrnxJehhnxx0yvsQhPsHyWow2ZTQsT5uN1nBFPflm7ygZAlPKEXq5avu24nV/cAK8aBN+eSVc99yE9Xbe9z3w+OkLiZflm060WEQPAuoIJ7l3TKrMtv46nP6kwi+8r84+K8Nqcxp+fE7KoCNDZdojgmb/aBdydNoFSvoi593fMCZeDigMWWHxXWN1LcI2nNfUtGVWvlb1ejYqmVyHErp0JWrOUJQlDEhYIDF8K2Xi41Qppi7lhzkxX1NZ4tHZ924bW/PxukEgNYxxY4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(56012099006)(10067099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VjBENmVRWTV4eG1CcHdkdkxOaFgza0ZyNVBkaTdiRDRBbkpQQnJtZ09wUTg2?=
 =?utf-8?B?TnN5S20vN01MZjFzZGY0VURITTg1R0w2Z3pxTTBHNUkzdlNzV1dpaXhUamhz?=
 =?utf-8?B?SC9oZDdhNk9DY0VSWWEzbmVwdEJoSGprQ2oxdXp4dzNGbHBQTnBBSnhIc1Rn?=
 =?utf-8?B?TmQ3MktaTm14MXN6ZEprN0d2dVFJczFwWkZQckFkazJtUkQrclY3ZHd5RW8z?=
 =?utf-8?B?V2ZjNGFid0R1NVVLb0w3UnNlZ2NqV2NXK0RLMjM1amdIZytxUGNpVUNRbVZa?=
 =?utf-8?B?aWg1OXU5NlllMzhIaDJJTWZtTzVlOTcrSjdpYU1WaVdlN0dFTVlialNqeGZw?=
 =?utf-8?B?dVFzdUxiUTlEZVNIRVRZbDZ2WTZZejlpcjlBWUtFRTlhWVk2Q0N5RlErVUpK?=
 =?utf-8?B?TnVJblQzaWNmLzFsZm5VUE51TWVBVzI1MEEwZ1BxUlBqbUpYdGNFdGN3K3Y0?=
 =?utf-8?B?VVorUHF3S1hKWXJkbTFIdFF6U01zNWJReW1mSVQrbStodnNGejlTbEVJUEJi?=
 =?utf-8?B?bUUwRlkydnYwLzl6WlBKL215ME11N2FCeDVxNG0zWTFoQTNSai9UUzM0K1gv?=
 =?utf-8?B?TFdLejVGNGZucWtOeGdCNFJHSDl4NS9ZWUVuWTZ4REtXNCs4VGtHRERJdDl5?=
 =?utf-8?B?eDNtUk9PdzF4Y2NoT2EvdXhDWkNoVS93L3d1dzdqUnI5QXkxZHE3UW15YUNu?=
 =?utf-8?B?azE5SkdsNzhVSXRVZUZ4MGxFbWFQVHV6SnVjV0l6eStySmJkNVViN1Z1bmJv?=
 =?utf-8?B?ak1VVEhGR1dTTDc5SXpXK3BqNzVhd2NCV0JWZFQyV0dDZnZad2ZleURGZ2Qx?=
 =?utf-8?B?cUkwVVdjTWZJcDNaZFdVOVBmeFRVcUJoQWVmNUdsbjFnd3dvWFJJSG9yVXIz?=
 =?utf-8?B?Q1FMUk84a0doTTlmSnQ1cVRaSHB3dFdWRU9taWQzWkoyQ0pqNXJMeDBNWVBR?=
 =?utf-8?B?UjFySTJ4VURJd1ZMUmhneEtEaDBsb204Z2ZYM1IvY1JYelEyblJVYjE0L290?=
 =?utf-8?B?RlJLdkRZajZkcmZvb2V6ZDg0K3RjTWg3L1Q0bHdzMDJNekhrZWY5TmlUc1dp?=
 =?utf-8?B?OUlTcDdLWmlUbzcrVmlOT3RhV0QzQ1N5RDBzOXJTM1c5cWZxM0o0OVl4RkNY?=
 =?utf-8?B?YTFVQVIvaHU2NWIxNzFrWHBuY2ZnblNmL0QrOVpFWWpRUUt4VmtncFRwdmVp?=
 =?utf-8?B?WXVCYTBaSjJ2dTF2ZHJsQXc4L0ZhZ1BzU0FLcThnZ2txa2NZMjFtUGwraUlX?=
 =?utf-8?B?YWFtMXdyTXJrNE0wS1NSSTF5Rm1wejhrbUM2Q29sSzk3aWRwMXBsUWhTbWlw?=
 =?utf-8?B?TzFQajN6eGdZVS9oNU5hL1EzVFlyOXI4elNlZjdNellSSGU5Vlo0K2YxRWo5?=
 =?utf-8?B?dzZDQ0R5N1hwS0d3Rzd0TFpNWmxCbXo4NVprbzBySEtzZ1RKZ3llZXpNbk4x?=
 =?utf-8?B?dWN0dThXMnp0a01uU2U0MEpRRjdKWGJERldLZE5aUXNsR1NvcEdEK3lmKyt1?=
 =?utf-8?B?NjRBY1ZNYUxRNUgwbnFVYlRSLzBEdGNHYytvQ2RFRkVjb1NLbVpaaWFOdHJG?=
 =?utf-8?B?YXRST2EwQjlkMTdtamw5WUlGWVhnaHFLK0czQzJhd3FOS3NkbzczRDh3ODNh?=
 =?utf-8?B?VHNoVFVFS0pibWFmZlBXWlhGWkFaUWkwUjc5R1I1N1doUnlKYXI4OHFsRkor?=
 =?utf-8?B?eUZLbkR6SXV0YnN0TXpKS09TNm5PVkVkTlU1MVY3bFN6clkwSHBsaTJza2tW?=
 =?utf-8?B?Wk04OEZ3djg3dmV5VHF4OXVYemlCek10UVVQV25uWERxQ1FDVVZiZythZkUv?=
 =?utf-8?B?ck9zcXE2b1lITmRWaEJsNTQ3MTZ5bHRna0d0VllIY3RGOVExUS91NU96QXdK?=
 =?utf-8?B?L2d1VG56QzVHUEgwdExYL2RvUlVUYVJidXY5R3hQbldsVG5IMmV1WVhiYnNj?=
 =?utf-8?B?Q0h2SDZ5Rzh1dWRjbEU1Qk9LVzh3UDZBMUplYktrdWhWL01YYVJVbzlKaWk0?=
 =?utf-8?B?SVB2M2IxNGRBVS9CWGZPYzBtV1luZHlNNG04Zkh5ZVZ4L0ZiUkVzMFlQMXBJ?=
 =?utf-8?B?RzBvbTZVcE1mTUd5VFYvckFQVUYxWHJWZ21sTm9OWk5lbC83VXRQZGJFeTZJ?=
 =?utf-8?B?Y2c3WDI3WVdFR3ZMOUdJYTNRUWZMMzk2Vno3NXprb1laZmRtZG5jNFNpVWlD?=
 =?utf-8?B?T3Z6L1p5VGw5QkxDcHZRMTlXRXk1WUdQbDFsY0tGOWNsUWlSYmswQWd4RkhZ?=
 =?utf-8?B?MVR2UFBwZjBaNjg3aW9nbVJWVWFlSCsxY1IwWVFzd09pWkI1UzZWZzBZUDZs?=
 =?utf-8?B?dXpzVGtteEs1R2xTRkxmdGxkMm5LUm9HYkRKaStYeUNkQlVtQy9Nd2J4cnpP?=
 =?utf-8?Q?fheUaUl34xjfP1svYoFcIORqzYYhF5pOCdilu?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 761b5837-e609-427f-36cb-08df4f1bddec
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:55:21.6534
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6alqyYqHau+gyF7KvnEUYwTpeDuFXmsqx+ajH90dF6R+Qi24cewMe1d1tCtsaDBLmhA9ndDwTqC4meP+iZuYyWq56RmXvlcpILPFGBRFDPmMedbvFmN7oMkwC1FXMYkI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10510

From: Frank Li <Frank.Li@nxp.com>


On Fri, 27 Nov 2026 15:52:36 +0200, Daniel Baluta wrote:
> The i.MX8QM ENET0 pads used by fec1 support 1.8V or 3.3V operation,
> and their compensation control pad (COMP_CTL_GPIO_1V8_3V3_ENET_ENETB)
> must match the I/O supply. For 1.8V or 3.3V the datasheet requires
> PSW_OVR = 0 and COMP = 0b000.
> 
> The fec1 pinctrl group never configures this pad, so its state depends
> on the boot firmware. fec2 already sets the equivalent ENETA pad to
> 0x000014a0, which programs COMP = 0b000 with no override bits set.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: imx8qm-mek: configure ENET0 pad compensation for fec1
      commit: 23584f71d97a5af1377b3fdced7dd1bd82909f07

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>
