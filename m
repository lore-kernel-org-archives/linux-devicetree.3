Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598885;
	b=rYzFWTDFofjp7GYTpSM0JjlmvzOCAI+9b4rWV5dDD7T4IwMvhfrlPWXXe8cO3gd6pOAb
	 GiabaDmQdA3AC6FcjTuv2wAI1eG+ecQQE34qDHQKcH6Miw91iLiSxdF+HGgUHKnohICSJ
	 Hs0w5YhhCty1gVb74j+ty61FRbkjsG8F1bz29vNl4ZxskRM9BJVX0fxqI54VhXXZeUrfk
	 3wokiCdMsqIVoCb7uy3/Bq49tSwSqSV+tdmyDAdaoGtBf56cYiuT6bLZNfsF4evEbiHRC
	 HyBBnpZ6KvXFLJGagb8jl+E1Eq3mD9ll7L8DckVtCs3KrlTl4QJg51r+He3RinHxPgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598885;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I7N/nQ5+thWKo01O2tvUUT9YnAR85iXWT6RL8Qgr4dI=;
	b=MWTFo+NZ1F3HzqJUmikKueeL7j8gmNIGvcksLCDEnBFe8Q27nEODVTL1c3eCYJQQ5Qx2
	 4RopX/qzvs4YkDSexZdGhmR5jLBwy5qB9kEhMV8x6Mxhq2sNMRfKMC3+CpqrIlLU/2Ira
	 93NvHnWOOlVXwc/0QiFx/qU5LZO9iu3EZp+2sOW5Sn9S4pwleQFDDEWOcVFiUZtTqhIQw
	 Qwbb6srxHJQpmuwjRVhMzVfilNTEDCiI+v7UxVpcfKnriAhi1+yXbw3kwsSWlbaQ5xpLf
	 65wFhVZDpBb9jglMYuPGnlWYuRc5pva/hDUYWojCT090JzkhziBmgIz8nbX9DZk8LVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCwQwzSC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fUmEOOoS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC24060A2630
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC24060A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCwQwzSC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fUmEOOoS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg1Da1084117
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:01:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I7N/nQ5+thWKo01O2tvUUT9YnAR85iXWT6RL8Qgr4dI=; b=dCwQwzSC/v30dFfl
	KpxuFsdEdPF7oGraOi6pJIV39L1hoHc9S+8rDkU0pRTLL8yANAXfJWJxuG0g6nf7
	eUgsZhpCdfRWeafy6Djyk41LH3FbATRUxsnlZD8fYVJm8hriylPT5jMLj3cZdPlv
	2s5/eMhlZJLLF872C04xgFHDiqEnKsnRSvZKhO3lbJ+GVHd5yUrVZCCDXtYV7fsD
	6re5DlHoNe4Q18viwcfeslkB1qQO+03XIBu7xVx+lLj9KLJN+CD0KzIw4vZQQM75
	7WORMUta/F0+uyczxpKRf51V8RKWQqDYTJ3u0S4pthhYqMd8QMrXwGD15snvO/Q3
	ngCH3w==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbt58-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:01:23 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1a4053a0eso83201e0c.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797598882; x=1798203682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7N/nQ5+thWKo01O2tvUUT9YnAR85iXWT6RL8Qgr4dI=;
        b=fUmEOOoSJ20BovXmbqhfwOx2yCYcWXY22djx+nmmxhPlBdHivm1YMDmmQcTU+vuftI
         1yN+8W0+1KS9NO7PzNvRrsrcRyndbX2YDAdIuEcaR1wNNcvbN+fgfA+j12VeLLLl9Bhg
         f4RYLksUBNpUjnhX3ynA77XjGGNYK9N7xOPrBJN0WRCKwpFUgxG6VYe2Nn8vVuGz2WUA
         qokJtPUfQRTyW7IPcU2jHmFwQiXhXStYr/WBJDPOZCNfJnOR1nC6ZeX3X46HMsGxdBAs
         3Gc3y409bpsJGLcIExqQtcQI87ZsJB5ulbLw78bsH5bQASOQe97i4kzh0gU3fFX90/2S
         AG+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598882; x=1798203682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7N/nQ5+thWKo01O2tvUUT9YnAR85iXWT6RL8Qgr4dI=;
        b=hLXUVFqAg24GxDq0Sgij1/Ces83a2VKvm9feETZCVALuiLDX834ZrKv4ef/fADiVZh
         7XBGmqoeljdUYIRE2bfmA210pNFGPYk/iabJzjM1ByyjYMmJRlLRz4T6fxGnGauUWzjD
         lSWOIHKFBtqfuoNclq020w5jF9eECo3U9lJtnegoIgDaDQIYX5jCfXbjfwFGTgMI2/Pq
         YyuNuxfnE60G5reY+eCh2MteFVKHJVhA6ZaAeE8F0VQxKs6poIYo4RIGPNnJL4Cr0BIo
         fQRa9LQobKxGsHd1H2Ha/HMWWknz3Njcu3uUWZLLBHUwUoYYTRu88FFR7t/xKLfiPwmg
         0YTA==
X-Forwarded-Encrypted: i=1; AL+hErEur+L1NSBVeL7KhjQOqqihMu6L4l1kG2FR3BTp8Cg173A0JubXH1Op6tWWMTj3jFaNeqk148c/EW1L@vger.kernel.org
X-Gm-Message-State: AB4q+uH4ob+6rUd7S9w6WXJ4jrmV0/1MMR6/XQotRaKjyvjMtUth7eCq
	QHQT9Gn5t/iz/sLpdCiLDQXYvYC8oPG0+3wNTajACB78KPGVRHc01YnZq9xFMKsH70aiAWxJcd4
	QYhGKoByoIuF7+SGgyFbGTpNaRHuFeO96VSfb4EjOg40Od/v58W/fAI0Fiy85TcrF5CRSPw==
X-Gm-Gg: AZFdTZfCjvyR1TCLszS8yuEU6C4XwYPC7G+6o8VfuvZ4nSD05t2/rQmrIE7CkE3NhCf
	1NUGkSepMFRlFtEOSa8LJisYxhIMvU+z325qCq5tcI3FAdEv2t/LnO8EL5TrwkHPTNmo4vQRJN1
	C9lj2xRRMVCzGOf9G17e+mCd3STQLla45DTa2CodlqJOOvAt+ucuXDpDY95NU0MVyv/SBiL+2mt
	dvLwiS9hzHnJpnBRUVSfXbc88+r8+O/o9CuD16bVmyeWX9vzsa306EN5vEHeznv1s12m8TbYGrD
	MMzxilJzXTERU7h0EqZMaCku61fl6ZUuAAhRiAVDds1f/aEJJhPiVigqx58+tbljpXTNp430viS
	Q+kggL2Pi0/nMNGmIP08PT5QHsgnDZHcl+UTKlzuUYmJu0Eeabb3QNbWOS1jv0u7pi2rzLGN5i5
	kTRGKuSA==
X-Received: by 2002:a05:6122:6844:20b0:5f1:cb96:99f0 with SMTP id 71dfb90a1353d-5f1cb969bc5mr586905e0c.4.1797598881759;
        Fri, 18 Dec 2026 05:01:21 -0800 (PST)
X-Received: by 2002:a05:6122:6844:20b0:5f1:cb96:99f0 with SMTP id 71dfb90a1353d-5f1cb969bc5mr586744e0c.4.1797598881083;
        Fri, 18 Dec 2026 05:01:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ecesm264742766b.78.2026.12.18.05.01.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:01:20 -0800 (PST)
Message-ID: <997c4bf0-d1e6-46e2-a1a2-f4e23903f52d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:01:18 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: gaokun3: Disable the cluster idle state
To: getfeus@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <CA+m4KrB1p2u_y92phm-xpn3up=kebi1OmiVc3X4CCdFzHT9-5Q@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CA+m4KrB1p2u_y92phm-xpn3up=kebi1OmiVc3X4CCdFzHT9-5Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX1YSzXqNydsky
 ZkyWWHzGD/rQRQbewEVcFSgvsEFl0CTqB+JtMQy7UgNYbKF8ISqsO55hv2qq1kKKX+nN0+VxtGZ
 YnPNwdMH6ufo/u2kH16ymTEBHtQ94t5Pwf9fdKmo2sS7YXyO5CF3Q7VFZzB53HBc80XYaGzrZVs
 FnslkLoYjJO3RYmmFtewJW7VU0OcYGjlTvYW2RChnybCcFlL1yhfZvitZc5sPnQdpbBXuuQj+O/
 NjIJMhTwRUvaJMImXHHlST8K+M/LCzPiA0UDQ42j8o05W3oJmQ+y/4rMSjQxrmkZe2cI9QD1l1e
 wjVtArmpsGfvN46/g2HS1JVgOiwP7sUWRSWfuSmBnvwdKd2aj770mXAKP+tDGADCcggL87UXRsd
 Fsfggi5LZFPEUSjAVyETz1opdu+IAULDf3/k7AFgJ3auqEI+xjuHkmUhcEp8on4PzTOI0Wb4gwv
 dga9hIPFxd6PWk5AQTQ==
X-Proofpoint-ORIG-GUID: MtCMqXfXZ6TqTOdK1m5aEkdbsOiZzkiN
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b252ea3 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=foaXouvCAAAA:8 a=pGLkceISAAAA:8 a=EwZssfJniK0XEB3xBjkA:9
 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22 a=lBkOZJTZZNyIbKe29SIT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX0adiWBdU3VSg
 FIbB0g4tacTFzJKO+rBuliECP5HDNdTy0eUxZIF23ozvrMLLyRlIBTPAIf3fmsmATgazUJ2tGAT
 PCHAog4YekOwW0M73fbFQN1XFS1K67s=
X-Proofpoint-GUID: MtCMqXfXZ6TqTOdK1m5aEkdbsOiZzkiN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180051

On 11/27/26 10:28 AM, getfeus@gmail.com wrote:
> The Huawei MateBook E Go fails to resume from suspend-to-idle when the
> SC8280XP cluster idle state (PSCI parameter 0x4100c344) is available.
> In a same-kernel and same-initramfs comparison with the RTC alarm
> disabled, the power-button wake led to the boot menu with the state
> available. With only the cluster idle state reference removed, the
> system resumed in the same boot.
> 
> Remove the cluster's domain-idle-states property from the gaokun3
> board description. Keep the CPU power-domain topology and per-CPU
> idle states. This also removes the shared cluster state from runtime
> idle on this board.
> 
> Verified on a GK-W7X with firmware 2.18. Using the same local kernel
> and a DTB differing only by this property, the system resumed in the
> same boot after 5 minutes and 19 minutes on AC power.

Can you check if

https://lore.kernel.org/linux-arm-msm/20261208213516.3216-1-alex@ironrobin.net/

helps by chance?

Konrad
