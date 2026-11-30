Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057902;
	b=Pop9FAtLI1ZGlBqneJWF3gKQX7AWGQ/M2uIhEDGeNobcE7Zbnrd61QSuuKUJybiG8tPj
	 LEQJ8ZIgg6crk30XwWqe/sTF4ijTp1kyFI+vC3JTSer4T+vz1DlHW1bs6VkdDAqW11JXq
	 /zJMTsCUcBlU2RmPqFSjd+S6mb6MciLnKUNtlRPTR8gyV+x8mgIP4Y0mFlePpVPP1RY/Z
	 XL8TkMgh8VCgR7n02/g0griIA0TNKZw3RoGktbP3wEON+m9hrWb7SPX52YQUvrr6U94YT
	 tkF/hFOfPHvxiPOUV4rTch3rQt+ClK/9F9eKLCfytodMoxi3PMBlLZdupca9kITTZFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zytauTnc7FkbfpQW0FS0G8Pkbn42/Tj8StUgcVvo7Jw=;
	b=e88WqYh2d2G6nOOqB8qMpl5g+ElmpYfv/tSRdh8U5DeLc4vJz1xa5rcQYCL/m2lcFuR/
	 e8WhzkNRCRsGDhE/KTLfiYJI16sAIX78i7z2DHjCvHF4uG4i31ZTf8LQZUy8Lk2Fe4KEB
	 1CSCXA1dFqovPFUq7R3xDbuDYKjlRuEtgiSVv4Iu2SLvbZsq+9xIyPpab9d1lCnwBa7vv
	 KgC39Qz+v644ysrLyowqXjc7o9WxtJOSNaTacTRhEmdq+RBXiQEoQNhnzw8PW7uhJNgKO
	 OxpC90j6uJGw01PlqY6SSKLDgXBhFv/HMJ1hvflbnTksTC3qIzaDOVNIGTpj9jONDtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Bt+qv/94";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZC3qZ2e4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53FD606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 16:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A53FD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bt+qv/94;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZC3qZ2e4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrjr3116114
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 16:58:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zytauTnc7FkbfpQW0FS0G8Pkbn42/Tj8StUgcVvo7Jw=; b=Bt+qv/94TMDHIh2e
	lCLkOMoXsSX6fz+UICVgqvlPkncbGowpVtCnu5RcXjH0PgkyRt9W4AVWUm4/l459
	4Vm9o+LnmAOGeJ54QuB9FHWxHS1N5CQduJrffROFeoazzhmPgkbvRmx6MJ7YUgBF
	pGplQ+PC4IYQXXhobpgIJvgnsjTUEI17vdCVPFIhqFcykUPKvSJsMrxUdKeOkZfp
	XsqhoC8UJRRJRD3g4xP+MBXkbMRuUKuQNpDCZM1iY45/u62iXOulH73UbFbluV5O
	f97NQxQFiyKXkqYR20hLHimM4Ah/PIMQhtH/XywZfD+VRGdSYIZWcRa1+EvbhPxs
	D6yp5w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndt232-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 16:58:20 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3854627c1c8so13861253eec.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:58:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057900; x=1796662700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zytauTnc7FkbfpQW0FS0G8Pkbn42/Tj8StUgcVvo7Jw=;
        b=ZC3qZ2e442UrQpoKUaYjsRDWCH4d0n5bL/VVc8kOU0Ntn1hyaoZpgWkZeZYI1INZdC
         5aM5ryiojjfyzcqNm7dEqWXzSNxeK3KUr1M2nsIKDJUMQMpqCwtKXbYt2i+IvwTJNq37
         O8VD0vMmS9QspznvmImfUOp40FsHOLu4iChybZ9+5M8kYGmO/hE6mWF2QnS6VRY7dqrt
         vYFUdnd2PwTezdf7d4MI+mIJFxCbA+EgaM6PCswOpxY8DZ415Fv/oESBdWpFjQDQOzvl
         kfPRNnKjZub74bFeRjM6Iu/FgPyZ9hkRy9bQxthTzOWjWcuLs+SGJ82UVpaei9hQMswA
         S5uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057900; x=1796662700;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zytauTnc7FkbfpQW0FS0G8Pkbn42/Tj8StUgcVvo7Jw=;
        b=0in1BFuPC4jdxaf1dTI88Qxzb7P2zDGendDNxtgXrWOzi/W3gPvxeNezhNRZ2FQQxI
         n50afkZrQVx3YmFR7XAwcAjIzD4Zrg3UvlfnjRgdDODHnE3Rthfj38lD56nw8Yqat+tz
         um3duZJiTODUozXkzD4Fuc4RkK1YGmi/iD3J91pf4XVp6kJnKal87F3ZS4ttwsX0x3QY
         mUNDCGB321DvFjbHfh/ptEDXDtO4ezUf0j+sqPoDJwfdwV8PTYw2QZhNbDDz2hTy7e4E
         N4L/EZXVOLxLGwHQMAvN/qXs4yQYld1EcLFPphyvwzsxPfBQc3IF611HdQXdpgQKCw7X
         mYHA==
X-Forwarded-Encrypted: i=1; AL+hErGN69p6aoB3a/8LxwtPCdA6qLC3VE1KrTk38tqtm8UZ9LVYz8gAy4XQEMgjCjYiKclO6u6ZNkEVPv/l@vger.kernel.org
X-Gm-Message-State: APuU4Z/UrMK2wwTaA32C8sHyXZnOiOpOo1fk4MeEhxLADWdzzgKsxPsL
	reQy3GidmHk8Miwqjt/rvYdAQNafMisxf8mUdMMuGOil66af+ZKU8Aa+xybfU0mRaKd9gJ4Herm
	ie1PVJdyawIEoBuz8GwCRyMfXU0LuklJIlr20HwpNCghYXvJxs89aQODzYMljeVEj
X-Gm-Gg: AZFdTZdTi7C6Lmt5ePQOM1bd9N12BH2T4VZZSI+9bKgq7Jo97YWzqWnVmLODg0rYklM
	IWw6jwwPxLwL3qPVUhpHdOf8mueQHO6IYqZYpcs4cyayiaKoz1wG3Es+uTjPwwTmO6CPUWP/btO
	3qKNwkNmVH/AFCAybJU5dY20sBX/6WYZSXL4AhNlkxxEA5OlTt/uGqNH82lHa7gZhEFjK/liaxk
	YEys7F3kH299yAYuVg34W2wtIiWa4qXGHAzHEXEvYaTLqg7YSGnJaIrHE16sWSvm6Z4c1fWqjpF
	q3AVR2YonT19TELbit4BSTxUYXzMkhPNgsRpTagAM3Ih1pmJSR/StBC0VEXzaXqpdUcLHG771H9
	mzyCc6qZJduG7Hf7Uql5ke8RoXaZ3oiOf16cxxixRCM2uo/eHXgCpqfAX2DK4u+zX81qskH6STX
	YGcCU=
X-Received: by 2002:a05:693c:8947:20b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-3869ef28fe2mr25319648eec.0.1796057899979;
        Mon, 30 Nov 2026 08:58:19 -0800 (PST)
X-Received: by 2002:a05:693c:8947:20b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-3869ef28fe2mr25319622eec.0.1796057899240;
        Mon, 30 Nov 2026 08:58:19 -0800 (PST)
Received: from [192.168.1.9] ([106.222.229.100])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm88597121eec.19.2026.11.30.08.58.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 08:58:18 -0800 (PST)
Message-ID: <dcc204e8-898a-42cd-b2cb-f0702171def9@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 22:28:09 +0530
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
Subject: Re: [PATCH v3 1/6] dt-bindings: thermal: thermal-zones: add
 hardware-binning trip properties
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
 <rdunlap@infradead.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>
References: <20261113-thermal_bin-v3-0-878df6eef8bc@oss.qualcomm.com>
 <20261113-thermal_bin-v3-1-878df6eef8bc@oss.qualcomm.com>
 <20261118205056.GA839455-robh@kernel.org>
 <eb44a4e1-fa9e-466d-9e97-f87f365ce44f@oss.qualcomm.com>
 <8d6f9b42-a7cb-4403-9718-e7752324b048@oss.qualcomm.com>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <8d6f9b42-a7cb-4403-9718-e7752324b048@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0dab2c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=3wEmEGQDlUa/GQSy6TfBNg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=BMCTAA__F29u2XsngHwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 5Z3r2Z1JFlLXJLT_dEcOZ50gWYrlM8PS
X-Proofpoint-ORIG-GUID: 5Z3r2Z1JFlLXJLT_dEcOZ50gWYrlM8PS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX9L7HvhiN6DNk
 7SqMeFGJWDFQ8fFLcFo/VDBiX1Arjgqcwg44yScsOiFStEteytkeLGOir+7eLYq5AZ8bd4xeMw9
 4XSqjYcJ1Fm2w/0JjECLfpJMr9DMoXY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXx3j6hABrUtFb
 MDOKlMv27p6RjLTCQuwrH9dRgwO1NgTqpwvJJCbbNQnOq7H70in4hDsq6RTpCEyIhrUaH6/xvGL
 IZoFO+3DxqdC49l3yajrgFJEZ6CjVPiImowXpR5S8Y0rQg7L8VPouijmUt9SlMGCwmpyKfuPTTc
 nSe4HFR+tKNTl6BQpPYZA50URQgvgc9Oh1j1hTgY5zDCwy+vWavhFlzbxZRzZ3BkoRLP0Lzp9n0
 VzUfgIcng49u4iCUv6yDrYQET5sF8t/OTgsoIVoUORqxQ030GacESYobTeiuiIpU6nrPc1JLwJG
 v/gr1ff9CiloLTC6QKlKVlWPVVE9PQ6Dc+mAwpl/Ru6moPPcZXwCLVv+vjpGAf2LfSQSOwHT5Ua
 4PQ1Lnf/Ik2dcaIqI+PXdrH57sHdrrtsSJ4hzBr2xomm8sIdsN5fKXXK3tKbYtN07Yjy3KG6R2W
 II1RbClc8gGDHufu2Lg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300067



On 11/27/2026 2:55 PM, Daniel Lezcano wrote:
> On 11/20/26 07:47, Gaurav Kohli wrote:
>>
>>
>> On 11/19/2026 2:20 AM, Rob Herring wrote:
>>> On Fri, Nov 13, 2026 at 02:13:44PM +0530, Gaurav Kohli wrote:
>>>> From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
>>>>
>>>> Differences in SoC packaging can be used to provide multiple SoC 
>>>> SKUs at
>>>> different thermal and performance characteristics. The underlying SoC
>>>> remains the same except for how much heat the packaging can dissipate,
>>>> thereby influencing the critical trip point at which an SoC SKU 
>>>> needs to
>>>> be throttled. This SKU-specific data is typically burned into fuses
>>>> during manufacturing and can be read back at runtime.
>>>>
>>>> Add two optional trip-point properties to describe this:
>>>>
>>>>    - 'temperature-bin': an array of per-bin trip temperatures, used
>>>>      instead of 'temperature' when the trip depends on the hardware
>>>>      revision encoded in fuses.
>>>>
>>>>    - 'thermal-hw-bin': one or more bitmask groups describing the 
>>>> hardware
>>>>      revisions for which a trip point is valid, modeled on the
>>>>      'opp-supported-hw' property of the OPP framework.
>>>>
>>>> Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
>>>> Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
>>>> ---
>>>>   .../devicetree/bindings/thermal/thermal-zones.yaml | 60 ++++++++++ 
>>>> + ++++++++++-
>>>>   1 file changed, 59 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/Documentation/devicetree/bindings/thermal/thermal- 
>>>> zones.yaml b/Documentation/devicetree/bindings/thermal/thermal- 
>>>> zones.yaml
>>>> index 999ad40a20d5..cb9a8c96d053 100644
>>>> --- a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
>>>> +++ b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
>>>> @@ -152,6 +152,58 @@ patternProperties:
>>>>                   situation where the trip gets constantly triggered 
>>>> soon after
>>>>                   cooling action is removed.
>>>> +            temperature-bin:
>>>
>>> Use the standard unit suffix.
>>
>> Sorry, my previous reply was sent only to linux-arm-msm by mistake. 
>> Resending to the full list.
>>
>> Thanks Rob for the review.
>>
>> Would temperature-bin-millicelsius work for the unit-suffixed name?
> 
> +1 that's the suffix used in the other documentations
> 

thanks for the reply, will send v4 with this.

>> I’ll also add minItems: 2 and maxItems: 32 in the next revision.
>>
>>>
>>>> +              $ref: /schemas/types.yaml#/definitions/int32-array
>>>> +              items:
>>>> +                minimum: -273000
>>>> +                maximum: 200000
>>>
>>> minItems: 2
>>> maxItems: 32 ?
>>
> 

