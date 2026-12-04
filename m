Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363565;
	b=y6QhYBN5UvYNyuHFSSIu658BLYJv/pIGzvcqkfDXnNla6itZm/IpB1KYnGtDIrSIzrHm
	 3DDsxrtAtd718Q+0tFR1P98Yoc79CnbrmN9f2iAlfUBLkfCkfPTPYrMOVbP/zWLtGS3vj
	 GWGFrflkp/qIWIw2ZjpUElxQ8YRgpVYhLHlZQHbYxp6Ggn2vzO3VZUL7I4vk4axONiDjD
	 HCo5p1brGxhhI880fM3l+JJIR59BqdwKquazesS8fP0wNGe6XTC8EvKHmemgVhdia92oM
	 dPJH8M25/qtkL5ugMWL9/ZhUrrSQWEjHveV5MM33fEVNSUMRi0GVWZc9mfp7jHoHGHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=;
	b=brULoC9PWKkwyyNJ1gDvOqM4936kQHRk/Y3mcgKboFQ4XrOex8H7ErtGWWPRmN2/UGhq
	 g91gfM/hALR3+wBdv50sMOHyZpJZur4y1upP1Y9Fj+LfWpdx9tAoH7tgKoWVfUdikagw1
	 Qob5CsPd/mjg9hAhgXJmW1CPCv1jkeTZutXkRoqQm9uYUWY/nXTXuS8edrWt9lKI+oOrv
	 4jDZ19JRWvPWEVFulehiF5DKzor0sA5tRxZTgopAJBjMfJC2TlwW9JtAOXwFe42gVnzn5
	 T4R/NVjLq2Nd32Ygwiin+5d9D7YriOrIKFc07kYar70n8cieDMQ2Zegv6RuWESnxWpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JFtUd4Sp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aj1EXUpb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7801606A334
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 05:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7801606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JFtUd4Sp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aj1EXUpb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45HlE13648683
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 05:52:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=; b=JFtUd4SpN5U7+J1y
	93RkHqh54dsIpPtpHlfODCmdd5fsgcl9LIieTz1t+5ZDgyS7wHvEHb+EL6gHEb6D
	rUyT93vLg935Xk56tQYKEfY2D034ITGx40za/GB7OlLeJJfPQRszOLD0IK9R0Jd5
	0EmbidJadvV75q9VB1AxhBr6y656LZtsav1/scJQ0agnKgXqioZdx9j0O8vi0zVS
	0wrWVLxJaFXFrjzM9m2Py5FEMEQ9hVKDVthHBLsCsvX9o5D+jxOeliQJSTaW+Y5X
	WanTULnb8dkyBrBfg3YlGtMjkvA5+OUbsUrdl9ZLnzbeEgqTV5+jOnvHFTWt+FUw
	y8IBnQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w84k7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 05:52:43 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso557535a91.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 21:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363562; x=1796968362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=;
        b=Aj1EXUpbBYbptLzNmea1VCzF/6aauoHDivz/NuPLIaCIiydg0TBN7Oc03vakilYCtY
         IWwRraewVjZDZpMAn+l9iSOb/GhyUu2fZt1XZUbtz2jE6NHbFXAJVLOYE8BnzrG0fhlu
         XX2CZwCfTsuVtGns1EW6xIGN8IJgM6HsjkVuTLAMsdWbPfzUj8OiXGA+1CDiJOlkiLN9
         3I6x97MkLaWbmjy5hx3s1FQlJ9K2vVsxQ5FdQ589TatdKyV7XhrjXyuSEjWBlKFMnQED
         0/mt1PvuqeSlobhbEom1VpbgpkHck9/HzUoCwwtFAHDBqDEZjDEddrabBqsJc4VdSdip
         sTVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363562; x=1796968362;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=;
        b=ywZuf4VqXuBZFYlDmC9tYfhsGL4B+Dvzc56IFGP+SvACwlHh261bl3yBHz0doCwLgm
         eoUtbwT5+bPvsSMA6k8SFAJU8tgxy7bx4S0qqu9bc4HQNTmK9Px0f6laooB+Ghc1L1ml
         4vawrBYGxS3GmxiwPPGk2jyFoIs8BVFFL3I+TfR6Cba6KsWnDcWpOTYpUBh5dFSnfpB4
         ejx5loKoNdbG/wSlKz7ru60SnZmMLLLTsUpKF4BKBNftjU/HTw0v2f0NWPr1gcUG9S7Y
         cGmaTWMxgoQ2qIHbjYVqARD7kreXgpZY+IPWevxsmzio1/kUJM/kfScOnZTsvuo53YQl
         6ukw==
X-Forwarded-Encrypted: i=1; AL+hErHJnZGf+DCgNDD7lU4mX3pCtmeMBeYuW/8mof9U3BPb11v2XlbHXOODV6o5EYUFPlumrMrzNM4rq9Ki@vger.kernel.org
X-Gm-Message-State: APuU4Z9iJ3B6Ib0f9hybtLvoCVDqemtcv1mO0NY8O/0B/lK618U7L+7/
	+Bhvw826jMJWXbiHv6uRDLqzU/JeqCzYEJmAn9wvM4PlcUZyGb/tjP+2MTc6AwvG9BLwm1s3DB/
	mAAhCmafSAzJMn9sfhUOI8dLuOJsqAIAhOFx2AYtr3P78exVIJHSNiKz3vPpNRoiS
X-Gm-Gg: AZFdTZeJAZSf4TBbrBvo6hTBFRrcFBsdynzGsMGrqSwIRcK8wNFdD4RmU04umYZ9xyD
	sVlPDy7qMsqn9odoVvjaBiAlTJUDyeDgaMijT4h5W/aQta7rtS+Q/CftkGfJulM6mcuKQWBHD+q
	Wo6J6KIFJxWSUmEv7N5nc/DjOajrutLw2JMri03G5wMHJwz19SmJYwfu58/s2SuFUQxhesP6yfk
	gFNm871ZXbOQRlf3IDl1lthrB4oAQ5i8U1ylU89BgLEjZ0f3MPnroNPALAYuGOMDdtrWw666eDh
	qmcpyNYCoXNQSu+7mD5qcAyQec4DMXPNoWq2mC1HkRMR/Q/F1ALuw1xLQB32CmyG1zD1W58wspN
	b9IKudQwVf1KpWqWc/zCm0RGUYq4D5Dg7wMysLwdk8+KlMk89jJPR2Ns/UbjHd8jzH2AhasTs0F
	pm/gWWaC4=
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr756718a91.24.1796363561423;
        Thu, 03 Dec 2026 21:52:41 -0800 (PST)
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr756688a91.24.1796363560911;
        Thu, 03 Dec 2026 21:52:40 -0800 (PST)
Received: from [192.168.1.102] ([157.48.129.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm2019164a91.14.2026.12.03.21.52.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 21:52:40 -0800 (PST)
Message-ID: <ee30c110-b91c-4f09-83e4-8e0d327b596a@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 11:22:32 +0530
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
Subject: Re: [PATCH v5 0/7] mfd: qcom-pm8008: Add support for PM8010 over I2C
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
 <20261202165724.GO43081@kernel.org>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <20261202165724.GO43081@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX9mUG1ATgVg/z
 23oGeBOOWw8++0PzydzxVQYQ3RtJztm8O9gyLHceAy1RGegsviBb384TQRjuoIe3HlBeGDkxx2P
 UamRj6uCUAlceXiU0yY4BbPRuHwt1uTmQWze2cdgkDrU0y0UAoxM52nkRKtMpuBcooDUwy53jAP
 UbAtu2kcgFHly6adtjRu4Zz3fXAiNUkazDfAeexovQfh2zoWMeMqpdkIMflQBCo6GZ9XzIKLZWZ
 zGzBTiqte+VsIMgbQYN2thuNHzXheSX8TNFSJRK2WwCeBJOEtvi+NpiIVNXgDZmy5MKxQVJ22zM
 +57SjIIRcPLZt0CscmdBk5LqSusmqDZq4vseubnvweEBz6NtMNHXJgRWIXgL8pBJ8xxRnjUJ0G0
 KWRbzudlqs2jVCoywICLgj5IZbAHnbALNntlwLy2f9Txe+RstqTzBhDuEcBOayqNJiVZ9meBXZn
 mCQq2yDh+Kop5okVccQ==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b12552b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fBJvoH9xoVUJs2kXBR+3hA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZT4s7uTawWzJdlgTruIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfXzBqCcjmW4WoD
 /f+RGYO7KJO8BL1pSPdBcQWwALO/j3i2IxKS6KtQHnAQgXZ3fEjIEh5BYF/sbJAcKZ+ShirGk7E
 1ymbsMBGp6Cn0gNxm7PWlOCmUar2IkU=
X-Proofpoint-GUID: uDwJx-X4X9hYXgL_zrXImHKaWiTpFPfX
X-Proofpoint-ORIG-GUID: uDwJx-X4X9hYXgL_zrXImHKaWiTpFPfX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

Hi Lee,

On 12/2/2026 10:27 PM, Lee Jones wrote:
> On Mon, 16 Nov 2026, Jishnu Prakash wrote:
> 
>> PM8010 is the next generation PMIC following PM8008 and has similar
>> functionality, providing 7 LDOs that power camera sensors and associated
>> hardware, with some differences from PM8008 LDOs. The series also adds
>> support for skipping interrupt configurations which is needed to support
>> SoCs where the PMIC's interrupt pin is grounded, such as Glymur.
> 
> 4-7 do not apply to for-mfd-next.
> 
> Please rebase onto it directly or -next.

I have pushed the next patch series, now rebased to for-mfd-next:
https://lore.kernel.org/all/20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com/.

Please note that patches 4-7 of the previous series are now
5-8 in the latest series as I had to add one binding patch in the
middle to address a suggestion from Mark. I have confirmed that
patch 1 followed by patches 5-8 also apply cleanly on for-mfd-next,
so you should be able to apply this combination. The only change
I have made in these patches is to fix one merge conflict in
"mfd: qcom-pm8008: Add PM8010 support".

Thanks,
Jishnu

> 

