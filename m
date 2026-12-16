Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413004;
	b=BttMImC14ULLEP6jX1wH4SskEkXHdQZZdmWf4wqcYATeCLE+ZffoOUyvKh/YXHhynAYB
	 uFJhdir0aQhnU3bioiO8e7JhlPHnuM5cEFpznQC+teiwHt7MIQQQx/u5kgmesBlpycm5F
	 kVG9QS+zxw0W0f1gBr1Zt5QsEclfsb8tLA1FErYUvYMdX+c5BmOGtJF2CHspIYiDU1Skm
	 SPNqBdw0av64MaUJpiqvikOOO5z3HJxyzPm6qVTuCu2IUpxj3rVWoti9Uc+NZqX+cwjEl
	 ZNJXqHa3NWtMMmafMRIWSKmCjbyu8YlZZ/Jj843RHLOjp21gHMcEs70NCr12lL/G1aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=;
	b=ysHyM5DuHJ0HdhNw+4LZhZpv82cOdIq+NhbJqqTFCyxMxCCcxhPjBuh7vOoCzQ6cW/Cq
	 ykbgrMD+N+Bj0Eipo4ALBtuSIUH0z4xGBKEtrF1qkky2Yxh3PPTDmXfp7jWeeGHCwn8OV
	 Z33QINV/2vAS1rGwC5mIn/ZP6HXBmMxOWQ1rH6kFjKBqIMd8yVMikzznfg5Ooxi4eO2NF
	 pGzvDj+OQpwbYVhPbuGFdp/9JuhBJ5K0A0Jty/Nse/fzUgN0mJW6DzXWWjXJZ8/Uf1sre
	 76nsKq/ZhcmdXRXJkxcxwCXk+4r7yLsR8yyN+zmcLelibMYO86zwzaGfYlWosXFv+gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIz6N6uW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wg05RusE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995DE606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 995DE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIz6N6uW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wg05RusE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BHC63828006
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=; b=JIz6N6uW4cA7eqVD
	X7fgP9O4iTCzvvbSsKrhoktBXrLqh0sGk8BuDAeWegSg8hYRE96WW09lM1y593nr
	CC/o7cGsimKZffkDiYbA135Di5qVtSYb5X0rp5MscFhhngNAQciBLqJlK4NHGSZl
	67M5jg4Ni/pX7Tp7GiZ+aATkKwc3pbc6VragNp5c0ZXc10V8CRI1atffH9V1QJI6
	qLw8aceTYPkdxzdfdAIFVJhFJ8p3dgr11YZYHWPU1IphrYJICjAqQtjFt4FeWDF+
	yjCnUTP3JP31U756tJ9g85Qu0wP33QNH38a1kWkao3bVDZBNBLq+7BjibubjDFSn
	9zNrqg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f342c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:23:22 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b3ed724ecso33036685a.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413001; x=1798017801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=;
        b=Wg05RusENmOPNV0uBAj9iihSrlY6GVraM5tOonwk3wo5IQapFBMPLKiOu3yrhcS2mr
         q8aDWIjZsPqAUWfgY3BNLia4grrni64ML+Wdlkth7CYQA7mCPYP232oJbUJqU7yCjrIX
         dMIdqZdBxeN9cMYun1sKy0DSs3ORKO1RtROPEj64BX9jThpzvvUuf7ZrEzfVa7yT/sO8
         tSGKXBtrfRwOnCnXWPUy0F3tEcpPbR8TCdbvBxuXkG0VtNUPOCMGm+MVgaPECOCAdQM1
         F2oE1v5KJf+ve59Z8lUTLfCFAgflswiJqLDd/Pm8HAObgLCxjIxVZa9Ow/T1Cvk4/7yS
         NyVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413001; x=1798017801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=;
        b=KmuBiuMGueIXhoMg7HNB/VdyD/MIhM8+zT9TTmTDrRjCKw8zGJA/tZL/OJcmEABFqO
         3UqBOK7n5oLQmRyFAGNneiFWPMGSH8CSz2jeaO2uh/WmKlKBaH5RqA1fM+T0+7Hx0HIq
         7YYrxlR0nOQ+1V2zIBo626sEUPLgR35oJS/P1NYyq7qitWqScOyE8409jluaYG4uXrsz
         fnFFPmr0pMYKegAxFcdifoHV+k3qgWsT6MiyLHNbkBzG7WIYYndBg9yA55ucIqTd5+vq
         Xctdm/leOxjekGrILt2ivIPYexjFUsMyZYQAMoLM4HwhbuRSqnXQ1wXxG/nKE03LM2Lb
         UlNQ==
X-Forwarded-Encrypted: i=1; AL+hErGjd6GbQUbF/jPy4XXqk8P430CYxlYyU9W83OO+rAomYiwiS75Z10CfSXxEyjDCuFQ09+AbHgGFM0qL@vger.kernel.org
X-Gm-Message-State: AB4q+uH/MwW+E9hc2+75BdoxVd3SsMkuC8OIVApeRCZUiyGnUKpYDs4G
	W0FlFjp29F5XWPV1xRlmmzLPVYf1ywDe+yrvaXn0E6IXFiMNHUT2mJyb1zc90DNpDYYHJXVkujO
	0+1bEkhIbyuYet0bMo6BeJnFfgHypwhYZ0qO1BssmDZ+q92orIh5XFfQWSPLuVm6c
X-Gm-Gg: AZFdTZe/T1s4kBHtU8AzGnGX9H5mkqgN4qT8M78ltDpSmGOwh6BrOVxah2V+qgmx2Wi
	XHdl+5CdzLv4oajIwD+VSsZX/+nRP1/9+vIqjyNPnG76KKV5cCVQLnB/Z108WgVo1JXaX65i/Lk
	5dRdxm7LSys2ZrDCS/g7N39lTGNI13vmP57zvcpBb9Wgz0P+2chcH0JSq2vLkc4gSBvE2zDkuqG
	R2Z6Vd+H2d5E0Mjf2xWKnMnMDkO6vqy/KA7kCMxjJv0izBCusNcalrXZ3QJDj+qrQ1Kum/OrzAO
	niruNrNcmPjeHUwyu7Tb5WOBdV4aqSkjTlspkxtbpPKkDQ8bQ1mJrsaGOUVVL3A8wEUu8ZSD/yl
	2QLPBlwiC5K0No1F+Y/YwIfaU8KctIErRR7XjmKW8f0Z7tZfFM6a9rpt1HV2K7qKRdjHWlH9yDB
	VTsp/Vuw==
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331074585a.3.1797413001653;
        Wed, 16 Dec 2026 01:23:21 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331070585a.3.1797413001053;
        Wed, 16 Dec 2026 01:23:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm1699501a12.3.2026.12.16.01.23.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:23:20 -0800 (PST)
Message-ID: <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:23:16 +0100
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
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Luca Weiss <luca.weiss@fairphone.com>,
        =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
 <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
 <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: kvB2N263tYEVhVsPtaKFBbOWIPmZYbSZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXx9Rtv/YNZG9g
 BcoDCJhNGBlYlE7Cz3Y265+Yy5IvIm0lnyTP4zKjhFIZ4x9ZmvYe1BK4jHKlDPbg+vx0RJ2WxXM
 lXL8MbHKM0UrcgyWJirIevFOSfRHT/KG7cubigC4/q3zz451/B8aTYUbDVSHHDY4WGlk7f9G6uF
 cq2DDX7nLhubfzJI7ZNmzPmA0d2tV9jODYuvqED2xx3Rnq1L5n7d8zVR3dCbyfjN3E/jiwb/e10
 XweNdL+MNLv7b4MqYmrkcmzgLuGWvQRGTLk59q4Y8Nk+GiSrJFZTxz/CwdBTkDfMlx9QgCgHUWv
 HD0CXaFKBqt4WTN8jk3FIXduNOY2KBOrgxBWKUPV/gThyONrLFNIp5qaTXLeKPsYkN3Qe8aB9mS
 eGFplWqvMWRbyOm3e1fDO+nbSdOqTRkl+krtr19qewzo8+VlQiXjA2rEnd0PyiqsrWmivcy/b/8
 j+4sGGpPKjpQVEOs4Qg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXzCUtSf/EowSD
 oDkxjF7yKq5Tne/ZMWGOqy8pVvkzFEgtiateIUd849fWjtT2/3PAWtA/Lm7a7yHbY/WOpjXmpn3
 ctw3H+YxecOqJUMm8UJkFIvSrxSbPbU=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b22588a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EjmIwaLd5PXH7R5RTJIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: kvB2N263tYEVhVsPtaKFBbOWIPmZYbSZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

On 12/16/26 10:03 AM, Luca Weiss wrote:
> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>>
>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1

[...]


>>> @Dmitry: I still need to try your suggestion... didn't have much time
>>> for this platform lately :(
>>
>> Quick self-update: tried with this diff that I made a while ago and it
>> works much much better! When starting up kmscube there's still a hang
>> but after it works.
> 
> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =
> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
> that's the parent) is what's making it work (with that initial hang, but
> still)!
> 
> Dmitry, any clue what a proper fix would be?

oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
gdsc vote on that (also on a4xx, but not on a5xx onwards)

Konrad
