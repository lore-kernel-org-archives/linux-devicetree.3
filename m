Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930223;
	b=3Pv7ENpjC46+OTy12yMce1fuXHBqzmvZS8wAnA9kxHpXfSf40Ec8s3S1blzfbBVEGlz/
	 bgjUIqxcqnQ9NeRl5IEZ6g1dl6J6OIFOLNubWrdNY6+PU+XVImRw9+eUFAOoJbcfFPgHN
	 eniOknGgx7oJoZdE++zjKtkchygvaJzrYCK8ko7Rlm+znZrMYshq8zDBKTh7klV9weZ6G
	 gaF+zO4VvlA2ur39PPRHHyy0gbJ9+CqkCdqVegg0h7qixurOQWxIz+XgUl/lJWokqen6K
	 xq4ch6gH5N783Xd6gFXLP4Mo55ogYyOM1nwLsPlbvvlqkm8/0GjKbjjRJs+PHvQgtug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J+KKc5mCPdIhG7BJmdRYsIFnPKQrwGg3WyzTFPXwHRs=;
	b=Jmqp84YCi3Vki7loQ6D7aZUw/wp0hDCchHJPG98BOLkJ+t9uh/wqVP76DPsdckDr7RR1
	 SvsKkwip9UvfwlqMjj5sX3KPkyhQdcyKoTurtVpczrusFeZX92AXhgtgPKVw8T762JToA
	 +4uehvtdXioG5dLA4Y4FHnIMGwrxkvvj8+GyUmHMGzILek5zE1+ppvMzkvkqn+hX5ss5I
	 X2Yr/Hf8mzZsIc7myJSwsQEoGEkgkhOQIc9byrH/TraoiBLsOmC0bhtZJJuLXBDZ9IbSC
	 HPdvFgSSryBXZm+KTOb3bZjjmcdUgEG+ZMj8uwmRyFdlrWGNmJ9VrjGNeSbU8unKUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QOfvtwUy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJgeQS6S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE027606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 09:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE027606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QOfvtwUy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJgeQS6S
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VAaR572169
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 09:03:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J+KKc5mCPdIhG7BJmdRYsIFnPKQrwGg3WyzTFPXwHRs=; b=QOfvtwUyOrP9RQyq
	77jVTymPj1A6FgTckqkv7+P/W0SNA9MqYDeJwa7XhSuHKQwCsr+i7A5SITNtJPDJ
	tb/Irp8vqAlzRg+hhHlvPxijRa2+hnfnpcqEVWblXuGTuC1maMCofljyC6tQH86V
	xe3AgzaYDHfWnH187GkOuxPqwVq/XeCBO1E5Mufd+rdN9RlMMNPfr4oskE/1UYEo
	fkDPLtcoln5xWTHLa+CgAFSK2cajLR3vEEBpJeId0HuSKBJ8KHVy3OgbLRrScJY2
	loxyOqT4CQmgVbEDn+eNaahyCIvsfyJwEE5yliljSt+4VqJv0rxa7mTnWv7lS4qL
	3fyq1g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0uaj0u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 09:03:41 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bba05c1250so803143a91.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 01:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797930221; x=1798535021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+KKc5mCPdIhG7BJmdRYsIFnPKQrwGg3WyzTFPXwHRs=;
        b=RJgeQS6S/vJxzuqKvcaCFrQ80r+a7XI4+HjIVsqemXUD++0r+j7bSTR92eumBM6utL
         4VGGDhzhFBdby6kg2pr/lwqs0y2DtVK+XlIua3lY58kRaDygzX84rx3zQyYLfLrihDL1
         sOzA3tJy7t75pwfEO6NYQKPInGIggwX+sZazPqs3D6n91WPR7sR6HDGI/Zu3D9TyqFMV
         H/i9eNRHzN0nP/blwxf4VThbHIAHZ7r/JGJHDMGwgcBhabobhXt2Qojjw8n9ReWBRx+2
         Sfkcsjn1+W+HVgE5829uHxbuOM8wekDGq8xL60xITp66qnpzUIiJmTRUMeYr9vsKBZTz
         /law==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930221; x=1798535021;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+KKc5mCPdIhG7BJmdRYsIFnPKQrwGg3WyzTFPXwHRs=;
        b=SUVsJmKsRBxycYStODrWFAqR8Fu/ouyYKG3y/1Ca8j6rHsA0P4GGALaz1QeAd3wMnL
         LUZvCgXQ/56HiwBW1y+GG9SPg+A2ggJ65gPBRcbh+cvscTtAVGv70c1u4oZ5CfVp4z/j
         XNlghv7atA9ZQKaknw4MeMgDbZjcxcGdsIbqt2/XZmdX0o/Div4yCZsYCICpYN5FfeSS
         pfO7WzeYxr6bKDNBHx3XKrOiJVyZwiFmceqWhvSM2W+BqX0cgAdNVp63OQrJQoHgtOXe
         Efct/YI8ywBrcnxM41vKwKngnyzJ1VgnLWDmUP+P/nu02n6cbtlNCRpCe2BioTvBKyyF
         urxg==
X-Forwarded-Encrypted: i=1; AL+hErG90r2Q1XjPY8jXn2Ka1zsjY1g+YpslZqFX7Wfh+GYA63pj6Sb7uc6k85t8UMorBUAxET0TF0Batx/4@vger.kernel.org
X-Gm-Message-State: AB4q+uEuNkDoc/EW6JAf1jc9wperScUQWVDuZpCIJd4Ss+mhSWCkUB1Q
	sVJyMkbnVHeZ/kJCFIrThAnRHoLMlhOkwjNderPpOqkUU4YcVJLn+T0fGGdlTDyVRhQbN+sJVEW
	wgCYuR2mXZDiUf0m4G4dHA1XyG7dhRsldpFDoIItlS9Cr06E/IPJh2OIuYmBAApJZ
X-Gm-Gg: AZFdTZdg18IGASUmVGyLF3IpXoitXWy79Iyf6m2W17hZCTYK3gbcWll2ueGhZ9GdYQI
	TboRhuVp4heQAWn/hDXdSQkUEkjBf9wKqKSsjvLlUbVBsDqijixCYOPB69Zmr/3Quo6iVTMzRgY
	UiGxNx3NZrzHuPx5qEPYrsHO8s0tvurc/QgmZJ3tC61tbeSUG5CLBWQHmLJfjXhyUgC9PGRtU2g
	LaSBlp5l17RV2xio+MzsYLbjjsvvGYQObg9V62Dsc5XZT9OF/Lm4V5xgacS3d3poFZbdpLRsF9D
	zvAn5NcV/Ph+ngB4vknDrMKA81OXg2OM2sltU3jRPvcUR6D9XexIohhgekA1xrlPKN6u7YRstUD
	tDBsUS+RvI3n82vUv2GZj+ic2w3yZUmTeOgvcAzYrr2y7p4DXpmpNGZHMdseMqo0njsrp5/BA68
	bnRCb10JmJ0AVcdc1hfqridH8H5vYCvyreXgdQ8bulGqw=
X-Received: by 2002:a17:90b:224c:b0:3bb:97b9:981e with SMTP id 98e67ed59e1d1-3bbbbad0c41mr1298125a91.61.1797930221093;
        Tue, 22 Dec 2026 01:03:41 -0800 (PST)
X-Received: by 2002:a17:90b:224c:b0:3bb:97b9:981e with SMTP id 98e67ed59e1d1-3bbbbad0c41mr1298094a91.61.1797930220591;
        Tue, 22 Dec 2026 01:03:40 -0800 (PST)
Received: from [10.239.97.76] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm16665626a91.0.2026.12.22.01.03.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:03:40 -0800 (PST)
Message-ID: <0a09a2f8-0891-41d4-ac0d-f615d210af0c@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 17:03:34 +0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
To: Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
 <12b050fe-5b7b-4910-9ccd-1dcfd99ccb5f@oss.qualcomm.com>
 <179789012905.70409.2633453802336073439@oss.qualcomm.com>
Content-Language: en-US
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
In-Reply-To: <179789012905.70409.2633453802336073439@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: zGZ3aGRgFZEU2Uvkwjsl4pZyikEkR-Ca
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a3ced cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=H_gWmGzT3WZ4HUBGE-gA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX3M9XJdRrMl1N
 7AjYVjj4VnyOBzPZwuRlBuNn43D6FIknyG6dWTBDcvBbLiYFv1kMN3fxRMsrkVsO4NHKQ9GtQ4w
 4NOoaLUzxlAJ+RdxuKfhSP+Zotidn1k=
X-Proofpoint-GUID: zGZ3aGRgFZEU2Uvkwjsl4pZyikEkR-Ca
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX0Wxaku5G9QWI
 +qEzgj+HQkGHzv6qIQHw74dOVQiUE41V1RmijZ7NJDYFyhPNGIwIZ6w/cwQ6HvsAb4JQAWGAmCW
 /ho/Pfr5hNttJ1JIBI10HfSvR/QLeAjzWaan+kewCCvs3w8PmIOrJsoRg9Q3t0mhIAiCH4LRmT1
 8bsjRtbd5XBctB7PEoqPvV6Xqnl/wsN6ZX/r17LfshhKjU3xQyLNpWoQlBshFY+1peWaLBZygN1
 zr3iSn7YMyUj5SbnDdq90UWzvhprRVBFxOLLDaXR7bO1eRPhGTR9YRiNAQoFN/5fvxcy7qHxQo6
 j43Z3c0UvZzNq1TUfLDsf783U37C80zHaVUR+K9q4ku7fhI5w0Wez8VrvNuZP0qO+qQMV3pnUXA
 Da83ZaKPoD2O7Y3k9wURX4WwKruok15tDyd7RDSAwrhhj/ECPX9zmJSuFJXcesTcmThHuTl4Plg
 tdAeNHDgm20HltJ3A0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220018

On 12/22/2026 5:55 AM, Tyler Baker wrote:
> On Mon, Dec 21, 2026 at 05:25:46PM +0530, Nihal Kumar Gupta wrote:
>> We did not hit the strong-pull issue in our testing. Could you share how
>> you reproduced it?
> 
> It's just a stock Hawi MTP with the sensor on i2c9 at 1 MHz. It probes
> and reads the chip ID fine, then the long register writes at stream on
> start failing and s5kjn5 gives up on the init table [1]. With the
> pinctrl patch and bias-pull-up = <2200> the same setup streams [2].
> 
> Were you running i2c9 at 1 MHz too, or was that on the CCI rework?
> 

Hi Tyler, I saw a similar issue on Kaanapali and Pakala when running QUP 
I2C9 above 100 or 400 kHz.

We also tried to configure a stronger pull-up, similar to bias-pull-up = 
<2200>, but the pinctrl driver didn't support specifying the pull-up 
strength explicitly at that time. Maybe this fixing can be contained in now.

The issue only occurred on QUP, since CCI bus always has external 
pull-up resistors on the board. Thanks for sharing!

---
Best regards,
Hangxiang
