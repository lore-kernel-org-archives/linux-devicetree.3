Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426033;
	b=1bXtadMyqiVbaOTmp730J9w6Rbky605QTr2e8ssj5Bwuwgf2lSr5OBkHJJYHLotXSCz+
	 As4yrYhv8JSbt2kF2YX1vFXeE3m3jAn1Zo0h0NplGMrJThsQjVym66WzrzXjvvJgAlrtm
	 izPiCbIa2znGDKpepOCXvupG8l5WwWQ9+SdGLw0BP+hQT699hSASecGnhdxQvX/jv3NX9
	 LzWN+zg1kkyRLxNZhYp6sATGH+TGfWgPnwF8+EmIjcyHREL4PiyzkKqAZ76UOqfgL0yz+
	 OVULULulfqoZNU1gp/rcBaneVbbkFVN3lYPE03W0ioi9ZTIMGMNKX1BKdPcv7mpcpWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426033;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KyTP+WwgsHooBWY2tiKOoOLLLCd8gGmdCX/tDtqqMPw=;
	b=NKd/rsKNg0KobkyMihjqlcDDv3VP5hUoqYcDkQHDVPqphQC3NnhHaQaJe5a9yeqNh7Pt
	 oO0DJ2TiFgmjIi+IWEzyPnqZaJchGMsxCPRYNAvWMZ2QDppxJ7bLemMjAa153abTbtLM1
	 fjo5x2HVSHhAEVuDqQI/iZ++8wynsqLwkDguMNrOHR8Tkkn5WDqmt7Rj08AYWIt0VMbZR
	 LtdUlcNWLlo704ZqgPAJP1gijP7d/Xbo/vlvqyFE5Bpe8iEdryxM8p9FGeYQs1VHtbEjz
	 jV8TYmk9vVWW1/AZ/fUBMDinNqxbY5qx4fj0XF6I2dM9U9wvH13VrC5G6F6zLDxRAQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z4iUd+gH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NjXe1hAx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88630606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88630606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z4iUd+gH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NjXe1hAx
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFOO2331049
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:00:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KyTP+WwgsHooBWY2tiKOoOLLLCd8gGmdCX/tDtqqMPw=; b=Z4iUd+gHTZHGBiku
	4UtbgGw406h8hKlkgTdeXdZkt7GzauirxWpq0H0Tly34YwZQBp9GAGOM7ctn9dSF
	GsUuasTQLwLeW529nWm7na61lKiAHGFVlyfrgOOytBE9bHwVF1ppqgjCQ6SWEFhx
	I9PLv7yI/XETKrjOiSnpOrG5G2ztNoJ0T3d6TkcN2WJYZ+tQGmR6baoR5btkGbhO
	68ulHGhArgTU2cNRIP+qOJkKexjR43sYRkheHFUBr+NSaWciwP6VVo0r24HG4lEn
	Xi1GQApYAbvXlYF06/3rc9budRvbTbcRu0//aVddVb5zi/ALhNvTU+qXvUACMm9Q
	he8XNA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53uyj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:00:31 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2693611cf.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426030; x=1798030830; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KyTP+WwgsHooBWY2tiKOoOLLLCd8gGmdCX/tDtqqMPw=;
        b=NjXe1hAxG1LC8sPsX0zUWWaw9Qvb4BCHWxJAV9ctIKpmOKJK0uZjWopAv0T5vl/8pJ
         cPlzJdnpw3ZhZo6Nm/Ukcd4FdI0SN9pZeIHX2tLagYsGYjVZ7+qLe98/37e4McV2FuPK
         dKshh1B/zUZKhTB0rW5Z0g24vIp68rUASurVGpH5fnNs+4pmsWXTpiOarN9dCH83G+sb
         dUHm47X8tWy6VfKV89hSokee7OdVMfrRwRdl46WWRZ9BECPZQbiu5KVKpbEXKH5sm1xB
         oipFjxgnzI8wyEnJe+9YZ0sMq33nCBkgqNDaoXUbJtmBC74i/ursPTU+l4MqfchpFm3R
         OJwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426030; x=1798030830;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KyTP+WwgsHooBWY2tiKOoOLLLCd8gGmdCX/tDtqqMPw=;
        b=0dkQS+6UGCVmSpiyW4hfZHrXxI3/frELLCDJ6AgLrJorerCd+375RtI49TXoNHzkCO
         PEi2GS8HeTLUiHQ83osSvOFCGODqb5PY8FyYEhrFmOQS8ehKKvI9WhoGipLN9rm0Sk8U
         M/WgoaXLsGBBDQadyLvhgpOWa2hnR0iIh4ofiUq/fxJ8Hz8tRU8/1l8ldsvfdpr0LsI0
         i7SFdnol+0WYhgFct8niQpueMTvzmuuUdOkOfBniIIFPjNTJB3niI5Fy6rGXIQAGJ1IJ
         QLvo08TZ2iewbmJx1wGOxAOkY+dPqeOds+JatrTZTWlNLZGGINtvxRIH4RV0D1M0MZ0w
         D2sA==
X-Forwarded-Encrypted: i=1; AL+hErGPyc6/6pZQUtA3/P+SNnEggVjIG+dB45hLrNUwYiswyQvl6O7YEarZ7LEFFH9zgrNWQkpLP1N5zHjr@vger.kernel.org
X-Gm-Message-State: AB4q+uGxVXCc9f64Zu4tmzKBF2RRFNNoRBPt+v2ApbD+BZB5OMN7c5sm
	fAAVo786DHxdvSnpkYWvCDbRiQUhYzswyYK1ElJg+RDVhj0gps4fPKghCU2mRZsIwbde49G0gWz
	t5YW50VviiF2FG4g5++JlK12Y3uoTXacztdOBWmfcUx296bfbabP/X5YeiD8WefOq
X-Gm-Gg: AZFdTZdjB+ibm6YbfKDSLxprmt4legSdwasQtOgVAfDzu72I9brl4VldlaJZ+SFY0Kt
	BJqaF4vd9wC/cFua7t5BUGdDaQq993jrO4uOdCq3vaYDgCZXDQsGTcoA2S7JlwLtS3d4qtUIohs
	LplyT0WEl0neRVXKS/1dm4IHcoZKo4J2n95AdwDjVawKZdYUvDUVMZcyTUEUhNPm2qAmar0p+O+
	Aous4S0a9DgOwuN3xs5iM4NEjLNSRJBzOg7qN+Q7d3392rpnUzgI5ZejJa4rBefxId7S69KLfaB
	iIgzbbX6VhKTQGGn6dQqN68/nKdvuYM764YAc5xYIz2nsYh/I9BowY7qMF/T4r7qUwfZQ7q2sGN
	jaHhX22I/MtnNCEIwewWU8kD/7BXWoAbNImFubWu+ZcZ5kJ+OKXCLxeZIUJwDB08KcI3+WajeCb
	rBFBgYEA==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr48553491cf.0.1797426028876;
        Wed, 16 Dec 2026 05:00:28 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr48548911cf.0.1797426025691;
        Wed, 16 Dec 2026 05:00:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5eacsm76678266b.71.2026.12.16.05.00.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:00:24 -0800 (PST)
Message-ID: <ca8e1fe0-b849-4301-8363-66d4b528f2c2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:00:22 +0100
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
Subject: Re: [PATCH v10 2/2] arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo
 Legion Y700 Gen4, a Qualcomm SM8750-based tablet
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, andersson@kernel.org,
        konradybcio@kernel.org
Cc: abelvesa@kernel.org, mitltlatltl@gmail.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126052057.1544590-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261126052057.1544590-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126052057.1544590-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: CfdmAoV-mft7_NvWyTgnFCmLd3byq6ZG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXy2Q0P6akd/yj
 jdCivUTYb/uAmW5BFVOec/gkl+ySmhkjjH47rtGxZ4zp9+8wTSA2ZJfdx7Nylmg19t6nxCr/woN
 CGsoJR9N5yGalRe01oyWIkNHT099tjw=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b228b6f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Zmd0VXE0YId7WjPWGW4A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXzWiWDxwwCfqj
 nys3r0EHx5n2i0+hTRXo1KfGNvNgjNG0P6mSm6nynVTgcko21ekWeEmC/b4TOnzingUSfe2HvP+
 cisO2OUbecV6HkRXSv74Dx1eDMODwKiyBerlQJG8DrxE366xgdjMfOAlv+W17DKJOMSfpX0gdTJ
 Uj8n3yBRw0u+ZxOXY1gAIcj20eUrJLmV9EDwr0zbmkqs8di8M8GG34vy+QZxwSJ5+E0nNA3RI6N
 sRiYCT2NRK+NmrrrtJwiFq1hc2UKbMo06/0sEyk0gb8Jl6MkeqvOXKM6sBy27iMEUv58jVbnBjp
 Bmd0Y4XRPSfP4qIGjei2ZLj+4ho473C4mPcr2y29nxy8fTM6ZGhhH1S66FSY7dqjKXF66hM9Ytt
 L/hnaZGW3G6sPO457tq+LCf3ByMolUf66L+Rzjx5C5Kc1AAAUn4KebEJT+0aVlIEh/pag1TiwN5
 mo3JZ64BxxTYV1rwqVg==
X-Proofpoint-ORIG-GUID: CfdmAoV-mft7_NvWyTgnFCmLd3byq6ZG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051

On 11/26/26 6:20 AM, Qianhui Xu wrote:
> The Lenovo Legion Y700 Gen4 (TB322FC) is an SM8750 tablet.  Add its
> devicetree with the board compatible, the chassis type, the GPIOs the boot
> firmware reserves and the board clocks, which the SM8750 dtsi consumes: the
> XO and sleep clocks and the two divided CXO derivatives, as on the other
> SM8750 boards.
> 
> The camera devices are powered by a WL2868C camera PMIC on i2c10: LDO1
> feeds the rear sensor DVDD, LDO2 the front sensor DVDD, LDO3 the front
> sensor AVDD, LDO4 the rear sensor AVDD, LDO5 the VCM VDD, LDO7 the DOVDD of
> both sensors and the VCM VDDIO, all at fixed voltages including the offsets
> programmed by the stock firmware.  LDO6 is not wired out on this board.
> 
> The camera PMIC has five inputs on this board: VSYS, which powers its
> control logic and its I2C interface, and VIN12, VIN34, VIN5 and VIN7, which
> feed the LDOs in use.  The SPMI PMICs that generate those rails are not
> described yet, so all five are modelled as one always-on fixed regulator
> standing in for them; the board's actual input wiring is not documented in
> the sources this file was derived from.  VIN6 is left out together with
> LDO6.
> 
> This is one logical action - "add this new hardware" - so the board and the
> regulators it carries are described in a single commit.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---

This device tree seems a bit useless as-is - no USB, no serial,
no framebuffer


> +		regulators {
> +			/* Voltages include the offsets programmed by stock firmware. */

This comment is superfluous

[...]

> +&tlmm {
> +	gpio-reserved-ranges = <39 1>, <74 1>;

Do we know what they correspond do? It's commongly NFC eSE, FP
scanner etc. If you do, please add a comment like the one in
glymur-crd.dtsi

Konrad
