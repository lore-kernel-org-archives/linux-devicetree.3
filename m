Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228715;
	b=g8GZL+zEyQ5Oucw6g8bY0sKMO3SZrvx+wmA0lbARk6wRbs6jNsZwMwMe0v4wftDKI//P
	 x3wciZYlWZk3c+T+HUhkG5lyAVdRlFgeBn5wOWSB1m4kgZx/bIoDL6czrYQh/jhasY3QV
	 nbtWINb1L1tTbYY9jjcsq/sGbbRixlbkK0BqQFiui/ihKU1AP6C869uSlytz3LKa8okMx
	 H8Uu79iwiLLIhtkQYf3+0mFSHmEfhj2kHmAdR2e6jhV14QnOXLYTiMDmsPrwcP0gRn3Ex
	 sH9IOnCkXdQ1ZR+BOi65lZBPnQ0t/BB6wH5aCs1dU14XIO+CZvktsUkwnS0E8fmbnoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=;
	b=M3gZrph/FhXA9MMa3oIKACaKgqgrndu2l/BccmTASVGwmB5KTnQw5pcm5sxk0r3qTeJb
	 UiSZkLhdpIh7SbwTKxr7pQabCddSftZXmS6wl/Majyo9q9VDrcoFEnrMKmmyX9gh6M7Q5
	 Nk6MVRgBLz+pFs2j4YwP5KwsK0Ow6ZlpqEvKoBGLqTioBvLxGLSxBFkw6PBlkaAwkFURf
	 L1TdhhPUEYG2bFzx3EIc2Tew4/JmLvYC9LDzp/mtHCW8n2vghUf0CxA6Y2bz1vtYoVwDS
	 b0vktz8r421G6QydHHwjesJ+7DI/Dw1cSengxGO7N/SgAZLHq42FXCUMYwWu/eprspQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKOJDTJ8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fh5IYCoB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B19606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B19606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKOJDTJ8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fh5IYCoB
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQ7lX038438
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 16:25:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=; b=AKOJDTJ8/Tvy3R+L
	q3zdm4alq/wZ/j6zvFUF/NH5XfmsCEimZT8ik7+ueSRpqSLnub0QcJGJNsvOTC5l
	wAtouX1GdjUS/T4c2F7ug6+6UCsQyOPwpeyj8Wbg5QEemb3nHjEyOF2145lwoymt
	/Hl+KelckYY4gWN5/XHyjwWy9WUpDarLmIxye9Q8LUnWbaz5v26a7FSijqovvtw2
	0uZ3flOVL+byjlv8/EO22cc1jlf8ApKH7Lijo6A4Pv7rQVIT9pkJtg0oGatB9mtZ
	vKjz7umUmeoURme+xLEX/yKeBtxH5U9UisOtntSlQvhvU5Pkv2zzJmViUBsm1w6z
	VNPm6g==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx1hqe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 16:25:13 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f0099faf4fso30925e0c.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228713; x=1796833513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=;
        b=fh5IYCoBJlXrVHg1dCn6vXeLb62G7WaqO16+fzcA++8kJXjBWDPJL9GElN6ZVwxfP9
         U13F9fBXijrcbxAlFJTJKmgJawh+1Q1/0CcqssGJw7Jq4nKingDVXQLsQ8SUS1lYudYD
         zsnD9FLk4VCPFBrs4HDgQPBrvzH1lYiYIvcA1ylEKKgM/xXqWbZZVSFZ2s4c3Wj8Lecv
         fYWWy44agcYrm/1oYfilB/pXWGulzXUAhbpL1DkjbFc2+9ac1CtPeXtMT9NCyDhwq5CL
         3vm1pQOlayACeg1Wwqiq/weL54igliq7mbGdQNm8bUog+/Yl3iL8isAx3G28qo9PL4Kb
         +HDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228713; x=1796833513;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=;
        b=z1jn72qgDjSw+y9GA5Uu9upuL9JRBejgUvHenSrQMtYlS6noEKfISAUi01jrJztF2H
         3wueagynQkbim03A7166NG2sBeWmo9gqUntdzUtcqlGxityen9GnZgSart7ujXEIYH8t
         2e9OQhjiEMotL+aaTIYVRi92T5GjvkW3kt4kbTdyvkiRtR5E2qzoSVfF4XlK+GgoquZe
         +Dra//AWZM4GA6QJgOQsClKSbBVqGkGMKMG7OmfXlYJQl+TdKaMaO5b3o8OIdpa/yTbP
         FSpY06X6RwGU63BaasmePhZ7W3H9tf26f0BWX4db3L4JXOpQ0szEX8IYl99GE53DDb9L
         nWKw==
X-Forwarded-Encrypted: i=1; AL+hErEYMyyq2CIsjMKwC93lnPawAkRUw2m6XsIeD3YgiK8I/0BWzHDiKBfLqkZp70g2Nz4P6lJpiZkFaHpb@vger.kernel.org
X-Gm-Message-State: APuU4Z/zTsVDT05igdaOfGiPG4aTqEGROvtezcCvSa5gu7P5Sl+f+YPy
	LIdy4syLOkeV4GH8cvLgyBKGrerWlAKwe1mcxM/Xwxxf/9uXqupFCiA/eDjy2XrlzYdyAwJlkKD
	kJz40c07mBdsZDcft/SHa2Gpi0oh11XYhSGbAsupv65NqPreepIGcdtORadq06Hza
X-Gm-Gg: AZFdTZeAepQGXHvTwsWBtyqkQOSGkgJD50lHgCgrpNgsjymbI6fPIeS31xyY60xbBCY
	eiIbmTNSiyDclpVsyBSrOa/iljWsfM0C59pEN5MNP5qB+M3q9IM0hMt1ktqqg+GTdo1Nd7yNGMv
	IDQAO9gnwkj0yfSJrV9kYYXFPEf/qKPNEVHFU5NJ/bMPve6r0Rincve2D+k4w2/0oEgZADUwlSP
	u0+0T1dj3utG8IPLuVsrFDFp6vFMkoI3sQGRyuUcPJ8zm318fJRZptbN0fhBzGIY2P/oNymSdQE
	UpgD5R/6kAASGywi5cPcQl3nUJ5n9ndENZ1n7P9uRAkjPjynGgedY7Rqaq5dDyfLmvZphjUaKWH
	wiJWCwi4h9p2JCUum19mMdagd77fo4as6p9V9mqnKGhcim6cwE4273ISmAqTSjL9c6kIldg==
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr40544098e0c.2.1796228712584;
        Wed, 02 Dec 2026 08:25:12 -0800 (PST)
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr40544041e0c.2.1796228712110;
        Wed, 02 Dec 2026 08:25:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1358014866b.35.2026.12.02.08.25.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:25:11 -0800 (PST)
Message-ID: <1b0e5b60-7490-4118-88f4-acb1f7b65732@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:25:09 +0100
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
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: msm8916-samsung-j5: Add
 proximity sensor
To: Christoph Rudorff <chris@rudorff.com>, Linus Walleij <linusw@kernel.org>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261106-iio-light-gp2ap002-v5-0-070631a7252c@rudorff.com>
 <20261106-iio-light-gp2ap002-v5-3-070631a7252c@rudorff.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-iio-light-gp2ap002-v5-3-070631a7252c@rudorff.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b104669 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=qfT2Yf8mAAAA:8 a=EUspDBNiAAAA:8 a=2qrD7GC35twE_FXrOnEA:9
 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22 a=nKa2voRIl820JbUdVH2x:22
X-Proofpoint-GUID: MnDqBDLEz1DFsKF_UM_GcjVDj0zrlovH
X-Proofpoint-ORIG-GUID: MnDqBDLEz1DFsKF_UM_GcjVDj0zrlovH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX93SGuaOPArQT
 uctCUCz3OfZ5J7ZWhjQwJ6j5GaQn/3LD8xkwkKIiMY5fR/9UkCBKN2RNQybbv/eGAyhExtOCCMk
 vbbA57hvyC7Bf+vdmdUaAg281gFdNaA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX+mS+liN427hl
 lCDPe+4fXO4ivbdv09qAHRQRelSQUm9svfn5Y6nXAT1YZDkMk2+JmXWS8XALp5CXDR4Hc63ptSS
 PKVsvZrpmzkj/pNaTVPNiXeSmxTfsErl5bSTHbzfil6AoP1eetSCVC6cko5v3FgnhUmSpUsDdU3
 M0OMUyaLujCrwMmV9lVITpSEkOp+8ruRue2eDnv6LCuDI9wHYxaDg8LlzdFG7MBP/dRhcpU0SE2
 yYvVN20b1Yr5tywcX4POiSvrqhRDdE4rtVQcYgfe/6Idi2vogpTDNBF2b2jQ2bUscGLqL10G+NB
 gYG3mPJ41oAgtkQD7jMooMxb8ZrdfLmFXco45kVY7EC9OGiDSXxK8TmkWs5ZhsbjVqdAvNsl9BE
 +Ja5huP+c2nXQwCbs1ezrwqUCaZucU6Yf94BbHCGmC6L19nU3zAgTfa1+LuJKUMNUgUa4BNwnwe
 EL15/9LelwQx0Wn5EGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020065

On 11/6/26 10:33 AM, Christoph Rudorff wrote:
> J5 got a gp2ap002 sensor, add it and it's supplies to the device tree
> 
> Reviewed-by: Linus Walleij <linusw@kernel.org>
> Signed-off-by: Christoph Rudorff <chris@rudorff.com>
> ---
> v4: moved declarations from j5-common to j5
> ---

Still doesn't quite answer if this sensor is used on more than
J5 specifically (and not on all the common variants) but someone
with those devices can always move this to common afterwards

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
