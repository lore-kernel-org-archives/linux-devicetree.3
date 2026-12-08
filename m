Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796745194;
	b=Gh0arrROfH6F2+5Ip9vmDCYwuMfBSOkbIz071LF04d8C198t/alUejfK2nhFXPZcGv1w
	 3e8BhFtJDv+yhC4k+Omj2BhAqQjNbNwEZns86XFfHGyS85F+XAQAhAynWzW1ae7cqb+2u
	 tMYVYMT0z5xeIsGMvmxKBA/WDJOcCT4Ml6vEjNh+QJkFY0WJFxQEV/rgaNNUlbl+HBW7X
	 w/t5vPF+XldJaFBvT43rMHH60wlwfGMxLd/H8XypKu3nOxlkdZw5JcBVEqgYGkmhigP+h
	 gQ0L849OVz8TNeWZySPcs+VRcHXktXuNuHABZutfjx2IKyc41OdPo0Hhg1TQ4SdPYYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745194;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=6Or+F7U41QDrh0vdeB3uaclpAjTSLQY4XcAU9tiGKR4=;
	b=4rzZB/ezgTMEJ80HqsHKEUA3ocZ2PYy/NNNJjE2LZXKH8KvjRd8uploxlcyIQI7QxlXn
	 JcedjUpEOIZNYlGU+mKzkJmb/1nUDJfRfEEUFUfY3Jh3KWStse3nh8rD5ZMe0vsu8gWAQ
	 MMvYIEXwECOKtJ3Wjb9ReCsz+dwERTi9hDaHHFdFLz4u7pdCVCE94d13ak5pfay0L1uMM
	 rSH2XZZd3kfjWwlPqXPiy//LQxjcqLpJNYqkrqJ6F52W3Hn51zcSAADJo3/vKV3FcNVnM
	 3ZRnQUfnmDO+T/JyEFtlzQ0JpyX+t48BSbVpqdvJshEzo54Oesp8pKr33qqMfG2LJww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Q6ubGEaH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.51
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazolkn19012051.outbound.protection.outlook.com [52.103.43.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2201606A31D;
	Tue,  8 Dec 2026 15:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2201606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Q6ubGEaH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LakyD9haVRVCgv2ljAGSheLfLsEv+aOAvRvZ5iDalKYCg02mSeCcz+pJpOkXKiISinLoSDQrIjjg2AUSqcQDaZPBCb8f4bidxX38gjbU5NMSrIOv1HIBp/+lMzAtcVmmAtSDerl57YEnhCtzTnFF3Hid28ElRPIy2+LLFkdba4ZiMiE+MF69sSX9w7HIJ7ZMSGR6digyBwJD2ZE1rVqJqaP0YdgoS7kWwEqJ1UUXLqwir7atSWG81HmKcUWG13QRWetFBekflGiXKnQ+HEmx1/3Y/W00Kx9zvMnyNqJOg2eZJN481YIIGL7kAhVlqYGCoO+r4cwUHRqV5xuBdEW9Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6Or+F7U41QDrh0vdeB3uaclpAjTSLQY4XcAU9tiGKR4=;
 b=l9i8bNxUOesBG3oq+5Byhyw8rPLgEkKbCH2dCNkSBZkm8CrdY8vZ/K3hOmzmY0g3BjYy863qSrSkTRt9Ovvhvz2+sSHLBPO8GJttvamBbNCuO3aw8ktef4p9kW7JFQ0wG7J/sK3QHkq1j5F8nwB6ujAf1ws8In6ohIvz2J+PUWJaTuluXESnSY2jp/fXCpR0C1FCimk7g0cDrn4VIsXxM3vkLo9FLaG94CdkMo6rgFJTsosJxlOfYNbLYQXQKUbFTvNXNz7dkjG9isS7Gym9eHrrRXfXBi1mMBoxx4HCW2urbI7tjpz82+zlx07Lbc0glpEICjDk5l8UwPEghUfY5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Or+F7U41QDrh0vdeB3uaclpAjTSLQY4XcAU9tiGKR4=;
 b=Q6ubGEaHZTNF8NkkFC6/vxAexk7M3PU/WSrwNWjNT9qzdPBoH51AMR6jbQ1mm7mUjUPoasdffngqGY54djHO94bkSgCn2cObjN7C4oOjoZSlXDaPB4i417Nq+JeZ+x7+Q5xg0ZOMzhMzdP1nhQmGO6aaW48BDBcKbpzaS53osjhO6QxThKvLoRgvAzsnAJc1UR66P5J5JsLOh1ZTTQ1Cu8b5bBDfC1DuXjlvGvGG4t7YZG2xc4RwBty/0u83MrI/7K4IRLEbK6Enr3jaZ0aDfGeCuawRtGWOolRogW1wsO8muWArMscj3KOL26Gkv9TimqpuJa6GuFQTyg4gDTNFKw==
Received: from SEYPR01MB5882.apcprd01.prod.exchangelabs.com
 (2603:1096:101:1e1::9) by SEZPR01MB4680.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Tue, 8 Dec 2026 15:53:08 +0000
Received: from SEYPR01MB5882.apcprd01.prod.exchangelabs.com
 ([fe80::36dc:66d8:26a6:5612]) by SEYPR01MB5882.apcprd01.prod.exchangelabs.com
 ([fe80::36dc:66d8:26a6:5612%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:53:08 +0000
Message-ID:
 <SEYPR01MB5882E8A14B0827843C816549C9562@SEYPR01MB5882.apcprd01.prod.exchangelabs.com>
Date: Tue, 8 Dec 2026 23:53:00 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] soc: qcom: smp2p: kick WCSS after restart when
 requested
To: Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>
Cc: konradybcio@kernel.org, abelvesa@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, agross@kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261126105722.188103-1-robimarko@gmail.com>
 <20261126105722.188103-2-robimarko@gmail.com> <axc2glhEoYMZeJUf@zenbook>
 <CAOX2RU4ee35sYnh2Xts67w-8RDxu+dRpbqvyWp8O1tFCKSYSBg@mail.gmail.com>
From: Ziyang Huang <hzyitc@outlook.com>
In-Reply-To: <CAOX2RU4ee35sYnh2Xts67w-8RDxu+dRpbqvyWp8O1tFCKSYSBg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TYWPR01CA0033.jpnprd01.prod.outlook.com
 (2603:1096:400:aa::20) To SEYPR01MB5882.apcprd01.prod.exchangelabs.com
 (2603:1096:101:1e1::9)
X-Microsoft-Original-Message-ID:
 <757ac1c9-5b81-48b4-8383-ed3319805b5f@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SEYPR01MB5882:EE_|SEZPR01MB4680:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0b7c761e-774c-404d-9055-6fde898e11d1
request-id: aff489d1-e6a1-4b8b-1aef-08df55435a44
X-MS-Office365-Filtering-Correlation-Id: aff489d1-e6a1-4b8b-1aef-08df55435a44
X-MS-Exchange-SLBlob-MailProps:
	dx7TrgQSB6cUe9t9Fs5HiQGsDL5YS4Qs2bMTiPcslEdOH8a+ddVRqfuK64gGYvtTQkDLcI9TGUxuRL2z6UIy0/UGIyuk7aldrIvLAFWG4rHoxh6WYzUT3i3tE46h2gVFAGaMsJz6PZF9ZcLKXN542KVl+JLzhsG0DBzQNsLqQGH28Ytcxc+Mb/K9we34jVKkpC5r0OSq/qbiuiyGS/JCzsTq2vwLgMcvavIVRvn7z84FKPY6x23IU05NU7D6Y9nrvvlx0Lau6nqZTvpLn34StZ3itH0Whpeq9snyX2BnWmHfi2dDQ+gRxJRstK+lkTM43sLNUxbwRAQYfYaqURSyi2xiDrdfEGuAAj6qA5enWR/IoE/qBMkBAXVPmVpejNUaLNVNcen0r13uC/JIafTjYRpL+aiY9v2ol0qkBIAtSVR7+Y46USUe+JHt7Thuh1whiJPdMGu3ikKF71M+Tv90nbOv6WYvgwJAioZ6rMaTyN3cHrZbGD2cz3ufrsmH7KlHuXIqxFh0N4FIPHev/e4WB8OGzXfSxubanFSkNoFJdTQ5XF+pRA6cFERI13PKOdqbaoTpn7C413hHZLKm3eMyEGqw9JdrxCxm68A6J/vlQuVaYrvL9MfcsB0I90/Za5nNeif+H9UMJH6A1RCOI6GAzEdCSIUDczPr4U9NpXOcpDBbacgNN9y+tJgwAmNrUHLAzV/6k8NkR9rycbzt/58z9RYkV//8xQTFslBmAE4tciNUseUAKHdvdtcpCQz4STBO85VsQUE+k5c=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|6090799003|5072599009|15080799012|23021999003|24021099003|25010399006|4140399003|8060799015|19110799012|440099028|26104999009|3412199025|40105399003|52005399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?d1FQeUFWeUxGSjJRTTdvdjJoMU9keXRFL0lOUTllMGpDWW15bERZZnUxZWdp?=
 =?utf-8?B?cS9VM1J5RnJTV2FEdGxueFBLZkxuVlFtU0RIM2hvUHFpK2dUalRORkxRb3NI?=
 =?utf-8?B?RVJJU2pkM1JLNXFMNVRzUVdCNjNKaVkvYjRldmNFOHRQT0JXQmxBZFMvWVpM?=
 =?utf-8?B?R0hldCs0VGRXMGI0MmpnUFdOMHJ6bFB6ZEY0REFWaUM2NUZ4Mmt6OTVtRnly?=
 =?utf-8?B?N2k0QnZkcExoZTVRUktIN3pTd2ptN29SUFZoalNkOHZpdXpSdk9UcGRYRVBZ?=
 =?utf-8?B?VitWd3Juc3gxcnJUWVM1QmRXcWlJN0NYQjRCeVhCSHJmM0h5V3QwN2JiYmhE?=
 =?utf-8?B?RHQyUWpFMUk4VUZ5L2tqTDFHdU5DWUlTTFlySkdyTWhsOXR3SjRGMk56WC8r?=
 =?utf-8?B?RXROYnlrelA1TWxZcGhwYUhwUkpMT0pScWZGSy9MZ1JlQVBYOTRqSzMzL2pp?=
 =?utf-8?B?VXNQWllUQkxzYVdJRDhTWjRLT1hEem02VnlneFMxdVRPUDNMaWh6ZjNDcjZ4?=
 =?utf-8?B?MWd5V29qZzFMaFZGNGxTZ0NoVWdKU2dZc1hwdVd1VHIyNC9RQ01SUFp2aUl1?=
 =?utf-8?B?emhWd3NLK011dVZxWWx0N2ZlamIweHdBelZvbTNGTFVWQzdnY0xMRE1MNC9a?=
 =?utf-8?B?b3RwY3dkYS81ekMvMU05ZFM1Nm4rY3BySk1yOUE3alEwa2FyUU40U1JmL3ht?=
 =?utf-8?B?Z2lJSWV6cy9ZN0UrS3ZTWmozRTlwTlRLSzBOTi91b3RUNWIwTCtvSjVQN1Ri?=
 =?utf-8?B?VTNTMzRyTVFhbWsyRHp1U3NTRG1YTkRZbjZOY2JwZFNRUXhzbFdlRG9xTzFG?=
 =?utf-8?B?bXdOclF4RDZKMHRIK0RrdVFUZzIxaTBpOW1OOTBwMExXQm9YRjRkc3RndFNa?=
 =?utf-8?B?S1dYczJoVGN4aGhnK0pSTEUwM3ZNY2YxM1g0eDVuL1FzV1FKcnpHQU1TVDdU?=
 =?utf-8?B?b1FsL0dNSkw1eVZCdUVqZUR5Um1EM1NWOHRvbUNMbFVFN0doRGdXVlRMK0Y1?=
 =?utf-8?B?VVJIL1Brd01pcWNuVmhraU9DZU9Pb0JYK1FmVmV3SWozTjZaSzlJSkZkTTZB?=
 =?utf-8?B?YUhLSzFXcWMyMDZ2ZWR4K0l2eUZjTDlES1NNRHBYdWhpT01Cb2hUQkdnTTM0?=
 =?utf-8?B?K2ZFUW1PVFdTcDk4NGxLMDVlQlBXazJRSFdWdVREcnU4MWlpcGdabHdFS3p5?=
 =?utf-8?B?bTlZLzdTblU0ZFZhUjVYcHl1Z3VyZU05NmQ5WVAwbVlHa2FmM21KamlDdGgx?=
 =?utf-8?B?bGt2WFpxZWIveFBFcitFSmZKb0UvWU0rcHVvbEVqdzRjdzhiQzRBN3k3SFlH?=
 =?utf-8?Q?7S9kroDO3zZV6fkZnaP0dAWTKMXBE3iOmW?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RjB6NWV4UTc1QVV0Um5jM3VwblgvWjhaaitZZjlvb2tqQUpKK3VUa0NncVBP?=
 =?utf-8?B?Z1RjaEVZY2ZFbENpaW9hdjR3c3IxZytGOUxPM3ZyVUY2d0JCd3FwdDlIcGVL?=
 =?utf-8?B?ZWxpY0dOcjNScGtvWXZZaEtBTWRGQk1BSk85Tkk0OGJYd2U4VFB3OTVBTW10?=
 =?utf-8?B?K0VLZTF3QmNITTJ4dVJZVE9BRGlHeWt4blhxS3grUWc2TmloczRQNHlDNmlX?=
 =?utf-8?B?ZHNRUFYrNXE1SkRHVmQ3c1pQQko0cDIzM1N2Rng5d3g3VG5XcjlKR2lTL3Uz?=
 =?utf-8?B?RVBBblZTY2d3RXlHakpnK0NnZmpxdjJlSXBXRGY1L1RURVE3Si80MDhqTXBa?=
 =?utf-8?B?WmdVTFFSaDhBMllyYlkzaXRUM3ZkVTFweEdJL2Z2aXI0K0ZEQXpZdFA1MGdY?=
 =?utf-8?B?M2tjcFVYTmsvbk5abC85MnlFczRPV1d1cVNDY3hPckRsTzFWZ2Y5REE4clk0?=
 =?utf-8?B?ZWJlcjVSamI4R2w3SlZpcVhEc21FQmh4NVNwMkhzRGcveFRoOW5QSmMwQUR6?=
 =?utf-8?B?T0ovTUQ0eSszTGNzVTJabnlJTzlsMjN3RnJCWTdONjBCM1JxWDFaMSt2bE5P?=
 =?utf-8?B?eW1taWFJR3ltNytUT0RIdGxvaUorTFU1VTMvUG5OOGNhYVFPNDk1eGRiNjF2?=
 =?utf-8?B?eWVUZnhvek4wL3R4Ui9CZzNWSW9kS0N2UFUwcWNjZXhnMGczOGdTVXdTLzZv?=
 =?utf-8?B?ZXhodEY1emdkazBycTN4SkwxTDlOa0F4TlJ0R3p2cmUvOFNEVmdaQmYwNUxK?=
 =?utf-8?B?VTRmbUJWY3VhaDNUL1ZzUXNEczByTXBVWDI1NERqclR2dzR6L3BCdHNLNSs3?=
 =?utf-8?B?alZNMHNBYXZNeUtwYy9hSXljQWhORTQ5Z0NoaHJvVHJicGNoR3hlV1VTcmJz?=
 =?utf-8?B?dG0xSXVHMlVjR1dyaWRpUTBUeERRSSt2MjUxZEU3VGFuVlBXSGp4dXFWdEhT?=
 =?utf-8?B?Mzg2ZlVYQ3hCeXpGRVplQmJwVzhhcVRXNUJVQmYwcnFDVkxrOUFuVjdCMi9l?=
 =?utf-8?B?STVEWTZ5ZTVWMHlHQVBHcWwxWGc2SFh0d1lyaVpKU3pzbVRyQ1MvZWgwUEpT?=
 =?utf-8?B?T2pCbXkvVjlLUWlhR3VrTXZjcmFFNFMrb0tneHpTUTBBYno3eHBmZTRsZ3d5?=
 =?utf-8?B?ZlNvL2d6NmZCeGFEOTZwaGN5bTlVbFF1ODRYSEtidzU0WnhYNzM0WE0xRUJs?=
 =?utf-8?B?ZllndDUvcFBvYlBoTGo4SmhnOTVpNmlIRjhyaUhER2FNSXJIdjlrak1hUkpU?=
 =?utf-8?B?dkExWkUyc2g2UjIxNWh5NE05WFRLcGhMNmZRQzBoSStnUXJHczlIZS9Id01S?=
 =?utf-8?B?RTl0emlkaGMyL1R3S2liZ0kwVDZXeDYxTW1VNXNKYVk2OUpiY1ExeWNsRDc5?=
 =?utf-8?B?ZVJDbUYrTkl6bGNzRmJaUXllZHN4Tzl2V2wxcU9RdUJqTTFvNkd0bDBNSkpE?=
 =?utf-8?B?a0lLZ2FMMXNpelVXK0pKYWhlTnBHSGg5SmpQRDZMRFhsRjRGTjVjWGYvZ0FG?=
 =?utf-8?B?MFlkL0RUMGhCRnVzNmhpOTdyYldSU3JjV3Fsby92RjBaRnNyTHFxbzFQSVU1?=
 =?utf-8?B?QXRzMEIra3k2OTRrLzN0aXptOEFwanFVUDgyWWtKYkw5TDNFbWhUaDJYM05x?=
 =?utf-8?B?SUFmTEFpaTUvUXRuRDdNUEZmeXFGeDB1MDUxWnFTYXRDcUljTU8rVGoza1dJ?=
 =?utf-8?B?blVvcXpoQjVuY3c2eTBXWm41S1VQT29GaVIvNEh4RnY0dnU5K2tEQlFmZXpT?=
 =?utf-8?B?U0tXSGhxMG5wcVAwVDBaYnJtV3RwTXc2M0VDTDRQdjVxY2tCZzdDaHN2Y1d5?=
 =?utf-8?B?eXVLMy9Vc2FoVkY3NjlncnR6NkJTaUptdVhxRWlVaENYTzNjOTM3L01xbWtr?=
 =?utf-8?Q?s0CNI+5dMHhF+?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aff489d1-e6a1-4b8b-1aef-08df55435a44
X-MS-Exchange-CrossTenant-AuthSource: SEYPR01MB5882.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:53:08.5290
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR01MB4680

在 2026/12/8 21:20, Robert Marko 写道:
>...
>> I did merge another patch a few days back improving the restart flow,
>> please take a look to see if this is still needed.
> 
> Sadly, after testing, it does not help.
> 
> The first WCSS start succeeds. During the second start, the host
> receives an SMP2P interrupt and sees slave-kernel change from 0x2 to
> 0x0.
> SSR ACK is enabled, but the inbound flags and cached ACK both remain zero.
> SMP2P therefore sends no restart ACK kick, and WCSS times out waiting for ready.

Other Q6 process act as the master of the restart process while the AP 
act as the slave to ACK the restart flag.

But for AX-WiFi SoC, the WCSS Q6 act as the slave while the AP act as 
master. You can set out->flags|=SMP2P_FLAGS_RESTART_DONE_BIT and kick 
the Q6, then it will response in->flags==SMP2P_FLAGS_RESTART_ACK_BIT.
Yes, the Q6 do the same thing as SSR ACK in this driver. lol.

>>
>>> +
>>>                /* No changes of this entry? */
>>>                if (!status)
>>>                        continue;
>>> @@ -681,6 +687,8 @@ static int qcom_smp2p_probe(struct platform_device *pdev)
>>>                return -ENOMEM;
>>>
>>>        smp2p->dev = &pdev->dev;
>>> +     smp2p->wcss_restart_kick =
>>> +             of_property_read_bool(pdev->dev.of_node, "qcom,wcss-restart-kick");
>>
>> I'd like to understand if this really is a IPQ-specific thing, or it
>> just manifest itself on IPQ. I'd prefer to avoid the added
>> condition/complexity if we can...
> 
> So far this has been reproduced on IPQ8074 and IPQ6018, I dont know if
> others have the same behaviour.
> 
> I tested a narrower trigger on IPQ8074 that sends one kick when the
> WCSS slave-kernel ready bit falls.
> During the second start, slave-kernel changed from 0x2 to 0x0.
> The host sent one kick, and the ready bit rose again about 14 ms later.
> The second start completed and ath11k registered both WLAN interfaces.
> 
> I would also like to fix this in a generic way without more quirks.

This kick is probably used to indicate the master-slave is ready, so Q6 
can create slave-master since it's slave.

> Regards,
> Robert
> 
>>
>> Regards,
>> Bjorn
>>
>>>        INIT_LIST_HEAD(&smp2p->inbound);
>>>        INIT_LIST_HEAD(&smp2p->outbound);
>>>
>>> --
>>> 2.56.1
>>>

