Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796208064;
	b=U1Q4DtWr4uEpLwo5rv1YIRE7sYBFrHMEDN3qEf7A86hvU5q4Y4Qr0/cQuvC10BhA5gH+
	 TMy1JojpG+dpnHYx+6EprPBl6+bXGLmQg7sfsuYAM+og96kxp6H4oxiP7HPTPv4nFsLrb
	 DYITHyAKzYi+GtsRCOkfWCjlXyU3W49JlaGC5HbLutm/cUnjs4TylTEv5MlUHzwCnwiRx
	 mmaCkoMUg9JRAsa/k9wSpdi3VmnCciWvVOea3y8N9vyVOr1yMbSKp0NOKTIszYQCyoh+A
	 n7BzJREB5w0gWRtYWNBZrcXcW1eoTY+ufsa44FLZWpNNz5Cecz4/TGBiuAz8VRv11Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208064;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ImFWWDy6DeSnl7ZBduGG94ZbsazwFF73+VNmNgy/IPA=;
	b=kGrBbf+m0ixJ36lNwvXM+gDNag6ZNxXHyV5nFxM1v8zZTRZDGBr6PjJJ7ajdTyals0TE
	 AwlYey5dSoHa5ncOop8RE2e3tFt31cPk5RrMvVCkRXeqfHQxD2zspyuC1eekdlLBjYCV4
	 pdmzMr0Oq+yRobQnP54w63RPw06nRmMsPnrdKh9z5QH2O2swMMly1BsRfp3OcEDlCP1t8
	 MRanke1WKhit17c2/Ihd6jJg++pcbpSJghWTvK8ATaM7afLuZ6OM7FotXG9cEAzD+L5LL
	 bFWMcTcHgP5ydS0P/Ae8C84xrYQL4H3kbimJEcg+G2TqU/oUGwDCoxAMjjECV4oE5cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cherry.de;
	spf=pass smtp.mailfrom=cherry.de;
	dkim=pass header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=LXmW3Zam;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.13
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011013.outbound.protection.outlook.com [40.107.130.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B41A606A333
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B41A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cherry.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cherry.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=LXmW3Zam
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=un7XXiHKG/ZNyLsMk0mOtPuD7d6mH06TVk+/d/aTuscK4i3zkmA73Ph+uJIMpbDM2aHd+99X3CCDxzSWwy3NKzZdcPefED/hBLbL9wH0ZB4/PTlLRhR4bU2b6eimZrKvtmAmtGe7jqY3ykDH3rXUn8DfubdaWIbk24zjHZnmYvwM+3cwM+3HKoY/u93zX5HwHv+OISwTYjvFBNcajSxoBFgTrd3I2NmjrmkeBSYvttaaP+maIBEMZEl+9hY2Pc5xvLudPRV9FCWbOYfMPjc74Ut61wB0LKUpjlPUG2Y28y6XgLCXpNlyL5/X/TJekGqFqtAJ7vPVEW/HH0xZBP1oxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ImFWWDy6DeSnl7ZBduGG94ZbsazwFF73+VNmNgy/IPA=;
 b=cRowBa2+9kRBlcfky5Q8/9BMk8FLfXMWgu8nTce/9tlSAkR6NpPgjhZyYF/2XGgAfhxKJxfH64DV/vNTH76WMZRFcXUhMaqIQXpWopFwTTlBP5MSF3bjKQXJ3mrtgv1ZplrxSjO3LzkOyxrKj5i4ov5F+yXOjzS8faEzdMpIqdrhUwlXTfmP+f1RmRwoPMHQ1t4OSrVm65cilpERMs1IAbk+F4rK44ZDPXrNkxdNwSQI21GJcpmgVJuxYWtTvOWBN4BT0nmgCOAQ7FGmJgmFyJbvI/CC4vDqNW0QuyRwZxxmyKW1MyYKoSKdqFBguWCNP9dC3IxyvbWtTIzVs7lPKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cherry.de; dmarc=pass action=none header.from=cherry.de;
 dkim=pass header.d=cherry.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ImFWWDy6DeSnl7ZBduGG94ZbsazwFF73+VNmNgy/IPA=;
 b=LXmW3Zam87ROkdke4bNcy/h2oiOWNfEmFKOuNYu72SbHD5kVMQcR9DYinMCkBOqiQTjdb6JTgZCsvbC+4Zhbo5VLt68ZWjZXW5PvZJsG16l9bUaQB6iNmeGb2MfBnpLW190cQr1UC5rJHeU5QHqWrYIr7ZXvRBk811JZbV3TCX4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by PR3PR04MB7484.eurprd04.prod.outlook.com (2603:10a6:102:8d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:40:57 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:40:57 +0000
Message-ID: <bb709032-e4b8-4bfe-ac08-899439d550b6@cherry.de>
Date: Wed, 2 Dec 2026 11:40:55 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: rockchip: Add CD GPIO to Orange Pi 5/5B/5Pro
To: Dang Huynh <dang.huynh@mainlining.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
References: <20261121-orange-pi-5-sdcard-v1-1-e431e7c46ba0@mainlining.org>
 <c6930807-24de-49c2-adcb-5dbbc3da0c45@cherry.de> <awpxYCW9N_tqAhiX@melt-pi5>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <awpxYCW9N_tqAhiX@melt-pi5>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI4PEPF000001CA.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::857) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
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
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|PR3PR04MB7484:EE_
X-MS-Office365-Filtering-Correlation-Id: 245628d4-7043-488b-0545-08df5060bf51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10070799003|10067099003|56012099006|11063799006|261009223027099003|261026121527099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	ZBwlZZmcSffDh7fi8y+MkPalr42z/3HKF577bxM57Uhm8VuipQLOfflYBa3XUPDU7z8HgSI7+yWcWyfH8xkDhTai8z7SFHhVWcckePCbJt8kRbQPFNci0aZHmAQdhjd9xLcxRvmS0yUv3loOD209dRyOjKejVFhB2YM/X4A3rwa4BP7cz/CvdvKFeB0q0l/IjYe7IFu+5jFevG9yca7IFMsVZBZaUnJhC2Q5IDADX9vC9xYlt8AFIkg7/XJrsz1FgMkuHZr9f9xOSc18Gdrj1/o4mKJudZteFpLy3igolVDFUovE6BO/1ZEJ1IE5ztwDpCFJf5VdPFJALBwYHLr9nbLrdO8UMs948EIjjkwTys3Jd55hXcALcTKLOQtZHvHBxMSEcMDU83qzIlyeYJ1zC4ZCZdIdOaUIMigyaQptWV/7bvuWcKC97yfs0xpmcsY0IrxAFXqJDow+N88zldk0cX4TzeJ+lWT0YeR2Gl/N6FgTl3/bcmGeFvPUg0KB+RZdQDM4HsRTwcwX05XkLKEHzgZHaXdK2lxEYzdNUyyYzZFVaQlg3ywdzKG6Q0OpPQ6NA9oJh9wPuE8+yreYRZOmpkS1VGxv4xHE0sBbl35D1pt4HACea8MzFdAJQ7IR9VCtijppz196fYSJoqtljgQU/PXpxb7aZLbvDyId+G4Vbdc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA3PR04MB11153.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10070799003)(10067099003)(56012099006)(11063799006)(261009223027099003)(261026121527099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SUlzYmZMeGlvMDMyMnpNSU9aWmJ4THFZVDZNcDN3V21TOVhMOC9KT3JIWXpC?=
 =?utf-8?B?dnhaQzRSaTAvb2xFbElMZWxkVWd4ci9WUlNjdDVRdHZGWGo3VERLdElnU2RF?=
 =?utf-8?B?MlBHUHRNZjVqZUtmNFVHRUNFRFRYK3Z2WDcxVXJpajZuRVRIOUpHbFBkVlVI?=
 =?utf-8?B?cSt6YmM4TG4zR1kySEZpbUlseXE5VlJadjd6MFE0UnZGakNjendIWGlqYjBv?=
 =?utf-8?B?T0hxWG5iM3Rod3RPais5NCt6R1lmSUQzYmt0M25KSURIWm5Ka0RpNG1VZTQx?=
 =?utf-8?B?OFJ5cHFIbkFreU91N1U2RmJ4RDg0WFNBakxOUVRDalRnd3kyLzlMOG8xZTlm?=
 =?utf-8?B?U2V4R2lRNHNYOXF1NzN2OXNtL2VNdmF3QzVyc29YYWRmSiszZVdZczZPVzBU?=
 =?utf-8?B?MkhnbERhRUxaN2lUUG83RlJGK0dZSHlaNmk1bkdubWJsNDRBTmZpUCtkcHBm?=
 =?utf-8?B?Z2EzQVlqWHVsTFMxSkV0b3J6S2EzMGR4dVpDS29xNENOWkhldzNPcVExeTFV?=
 =?utf-8?B?NngyVUJQR0dJa2hqekZzN2gyeXgzZXlIUVAzNDZZRysyaWxnN0hmSDZtYUlk?=
 =?utf-8?B?RXJUT3BMNkMyMm9QVkdya3E4YWxZckRqS2JPUUd4OEEvam9nZDVCdDFrQjBI?=
 =?utf-8?B?aGo1QW5YdHNYMGR0V041eGhUWXIxTDFtdXA3RkxjcmN4c29OTk9GU0ZSOWFi?=
 =?utf-8?B?YTJrSlp5TXE2akFTZ1hlVXJzNENJbE9uTmZ1UlZUQTZ5ZzZ4eGVJK0FiS0Rv?=
 =?utf-8?B?M2FxUVJEaWxJVy96NG1tSXFGRGhUQ1hQejE3QWlja0ErM0I1aFhweHhhWWtq?=
 =?utf-8?B?VDFGdzlnM1MvOHdLU2lySE9WN0o1VmdwZGRLcEp6TExQQ0JGTEZRd3dNVVBo?=
 =?utf-8?B?dkRXRTRZajNveE1oY3l2UWV3MndqTDJINEVGanUwTGtzdXhhMGtSVmlQUGFs?=
 =?utf-8?B?KzJVMXRpRjE4Y09NZGo2Q0YzY3dlSDVxUDRUZjI4RExzaFU5RzN2Rzc4bUVx?=
 =?utf-8?B?cjZmckhpZlRiMVphdXdKN2NPNDI0RVE1N2c0RVNQWkpRMDI4NjJ6Ynl1TVlQ?=
 =?utf-8?B?Y2NtTmNOUWhML005aFRzYlNxdjBnd3NYV2NXNEVIeWNaVlJOcXFyNTlmQ1Qy?=
 =?utf-8?B?NXFzNnk3aXJVTHo5SkJRdnpXWlEyT1VOWEM3VHpnM2tDU1lJUEF0UFUvUHd6?=
 =?utf-8?B?VW4xTG9IcjhWdEI2dWhFTmhHdG1SSzJXT3Y4NWV6Y0s0NS9URDRaY0ZIOHBV?=
 =?utf-8?B?MEhMZVJYUFQwQXV0SWR6cmhFTW12RE51cXhXWHNUWHVmcldzNHJaOHE5cjZy?=
 =?utf-8?B?K2tpMkE3TkFEQm9FdVRPVFBhNTJkZU5Pb21aS2t4UlBzK1Vqelg5anBpRyt4?=
 =?utf-8?B?L0VKc0prMnBhUDdzNzZrTnhuamg1MWxYdFlNNUdGRHRrZ1pFQk5FQmI3a0h4?=
 =?utf-8?B?dGVMeHhKRVVyVUUrcEw0NzdueWFUOWJidUtSQk45K09tdGtIQXBFWENaMFJI?=
 =?utf-8?B?SkNpUWlRRUNrS2taSS9MODBBVlY3VkNXa01PVUxYWlhBMjhlam93NWVBYnNX?=
 =?utf-8?B?emZSeWZXSmF1eGtZakQwQzVCNVFRa2IrZU5qdHhqa2svUGhmb0puUnlCVXhV?=
 =?utf-8?B?RTFJdDNnUG5YWXFLNHA4OUtFUmg0YTVHdWltdTZ5ZU85MnEzOXVFTUdNMUxy?=
 =?utf-8?B?bGJhWVFBTG1XUCtxNEZYZGo5V0xtSXFJZzRvRFhxYjVXYmxYUDhMN0ZXbjZO?=
 =?utf-8?B?MHFseE9MWmozNDRPdjBNbUJmTmRlOTZSVEhJbThXRTZHS2V5aWFCM2hrV3Vl?=
 =?utf-8?B?eTlMS1AwRkRHczlEUFdyeXVydllRUUQvWit1NXBtMWgrWjR5Vmd3NXpzOHh0?=
 =?utf-8?B?R0RHbjBGNU02WExNSGhTSHFKS3lQRENJZ1pUbU5ObUIzOTdWU0ZzWlF4TnVl?=
 =?utf-8?B?dEdQQ3o3TUJuZGlVSkhKcXN0NjhINXNvUFNlaVhVazhpOTJqYmYrVUZ3Qkdm?=
 =?utf-8?B?UWg3RWh2TUh3OXhEK00rVGNlTUVaTTZPdEgyQnVrckRHWUI4L2xHVmg0WThX?=
 =?utf-8?B?K0loT09EZjlIMlVRY1JINUVhNHZyZDFZZTdFM214bEpwK055R3loY0JzWFBH?=
 =?utf-8?B?aEd5ZzBlalQ3Y3lFZDF3Z3FBZHp0cjRWenBLaXNOMGRRazd3RWJ6YjhsWjZS?=
 =?utf-8?B?OVgwMUE3VGdpL0dVdEJXM2JWeTRxSnVjQWlZZVoxNW9UMCtjMGZKUWp5NFNH?=
 =?utf-8?B?NVFNUGVXdzlWMjBQUExJWFNBMUQxeGd5MzBpTXN0Q0RDdC9tbFcrRUxBZ2Qz?=
 =?utf-8?B?UXpZb0EwZ3NQdER1QjlDcHBlU3NSMGdjYXJvQ0dBTFNpMS9nUmFLaXJCUEFh?=
 =?utf-8?Q?bqv1211lg5lndN16pyEQbtgiPzQhUloUILUNuIrJXBtch?=
X-MS-Exchange-AntiSpam-MessageData-1: g5rLEz+NwdpCMQ+HTVSjXKTk1wi9vVkiRuw=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 245628d4-7043-488b-0545-08df5060bf51
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:40:56.9728
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8GTghZzcaoItLkn3VNc6wCEvLdugybjl/W5oP+9pwBxjfUf2y8em0gfCnogJblvwu/5lCp+WEo2Ti3Ih33HaI/FwkFCOUSGE2gMh5I8y1YM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7484

Hi Dang,

On 11/28/26 7:18 AM, Dang Huynh wrote:
> Hi Quentin,
> 
> On Thu, Nov 26, 2026 at 10:56:12AM +0100, Quentin Schulz wrote:
>> Hi Dang,
>>
>> On 11/21/26 8:03 AM, Dang Huynh wrote:
>>> CD GPIO is currently not defined in Orange Pi 5, this breaks
>>> SD card hotplugging.
>>
>> That's not the issue. The issue is that the card detect signal is muxed in
>> the SDMMC_DET function (c.f. sdmmc_det in rk3588-base.dtsi) and that relies
>> on the SDMMC controller being powered on to detect such an event. This
>> cannot work when the controller is in runtime suspend, so we have a chicken
>> and the egg problem. The card detect should resume the controller, but it
>> can only work when the controller is running. Hence why we now go for the
>> gpio function (via cd-gpios) instead. See
>> c7a9549ce46e ("arm64: dts: rockchip: Switch microSD card detect to gpio on
>> Radxa ROCK 5 ITX/5C") for an example.
> Interesting, I didn't know that the controller could do that. You learn
> something new every day I guess.
> 
>>> diff --git a/arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5.dtsi b/arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5.dtsi
>>> index 2db6ee95e504..8fbb0ba19b74 100644
>>> --- a/arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5.dtsi
>>> +++ b/arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5.dtsi
>>> @@ -282,6 +282,7 @@ &sdhci {
>>>    &sdmmc {
>>>    	bus-width = <4>;
>>>    	cap-sd-highspeed;
>>> +	cd-gpios = <&gpio0 RK_PA4 GPIO_ACTIVE_LOW>;
>>
>> issue: missing pinmuxing
>>
>> You need to configure the pinmux and pinconf for this pin (via pinctrl-0 and
>> we require repeating pinctrl-names wherever pinctrl-0 is modified).
> pinmux/pinconf is already defined in rk3588-base-pinctrl.dtsi for this
> exact GPIO. I guess this is in case when controller's card detect works?
> 

The default pinconf is incorrect as it muxes the pin in function 1 
instead of RK_FUNC_GPIO (function 0). What you need is something along 
the lines of:

&sdmmc {
     pinctrl-0 = <&sdmmc_clk &sdmmc_cmd &sdmmc_det_gpio &sdmmc_bus4>;
     pinctrl-names = "default";
     cd-gpios = <&gpio0 RK_PA4 GPIO_ACTIVE_LOW>;
};

&pinctrl {
     sdmmc {
         sdmmc_det_gpio: sdmmc-det-gpio-pin {
             rockchip,pins = <0 RK_PA4 RK_FUNC_GPIO &pcfg_pull_up>;
         };
     };
};

Cheers,
Quentin
