Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421689;
	b=AeSQ18Lv+CLhXc+gg3kvhwGr50i0ArOi+iBqCbJl5EWMClMykkaKz2/HnIt17tVkfJ6r
	 HbrE7MuU3jdo2F6tPB6LxsRZsZgzbQF9F1U7olqo9m2vVB58fMesbXPBPKy3rr1BKyjQt
	 Bk/dMhhXUxseYs/0OxVfmGb8TVIWmeEh+D8LEsfilZqdSQsEYkRkt5/NrGJLR5qwXWXtv
	 u0f0HI6iWAYvxDDX2e/tHevamaDCBON/hz/pzbp+8qXVHJeJtD8VsZJdRtRI8qR/n5Iv9
	 JDG3b51ok6bo9QnZhWtQAyQbgVdAdj02/1Y5UpFVaALtpGZnMxMUZ8eUR5J8PkRJBhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421689;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
	b=ldMA6pou73wFRQ5ypEot9gvA9y0ISnfqm6HIfQLLFL8S04b2aV/XSqGTOgXh0MeLLhlZ
	 I5MfkJ01edPfxUgRjfYf9dXC1QoCnN/9a0oaxmgWQEzRUW3wTgddN2RWeCRxz40VPRKWS
	 IhnARzNxP3bKpl2YVt70Nj+i3Bd+MQx41Jm/dmAgAKbzwqlKorHjFARDrFvw40yTezDWG
	 mYqBR50oDSnhOCVWT2MWhA8+hVb85n4lrkbzEKf29CLyU71GukEP9F910p4VEMLZ5lFf1
	 SAYTTyioRt/3AWWkLl0p8CqqOOC5uNtg23vlf7P2n1/b6fqAMlu0MFk5+pNlHAl7sFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZclCSZn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYtZnVj8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B0D606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B0D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZclCSZn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYtZnVj8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBawwP102069
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=; b=ZZclCSZnN7fa98Pf
	ZjhqVJv5v9oUM6W4PTB6UNjQAUCAvg9iaRzqhSlzlMowfuN4M38RePuMyo0CVQ+Y
	+4TmTwPIiHj7qxfGuRJMkVCRUFbwCT9npf+oCvvqb3RJilb6HY1YeBwuPMtxDye0
	aa0Y/e+dJ9zS0B3WgMeTeMw1YKnsMdOoE0Tcn76Nq3iAfBDzbwbD1G4iYeU66DuL
	vK7e1nTDBIGMLfRX7Z+BnaBpf5BfXkO4ssWKAXKNTL4zlDm2+foJdx6qtThuMXIO
	WEpzGNfE15JYQ5JWhTi5e0nej8ctoja/5qkQyp1hCXG62tu/0MEKYxptFRjay7XN
	kd+M1g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsr6k0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:48:07 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56033a7dc23so2297751cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421687; x=1798026487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
        b=iYtZnVj8003mykADjWg3xxsf3oqTnC2f1lHRnXMTbSkuFqCO/hJbit0MdILhZqXxQZ
         AZPvN42NL2NHgb3hFIpFt3uX9db3cQFORZRxIGgl5aif4sizSViBVbE7gokDv4fOt+FC
         ltrQjZJYac5qlLizaLwU+t5zr3KRu+3miEKH4CqbfLNTwoE+CKl5eqPQgQpXBYZ5SLsP
         OfNZ+8XC2zLVclYF/00gnTRIH+WuEbDqulN3ku5wu4O/88BGQSo75i6pW7CZG/RrmXWv
         m1Pfxt0Krm8NkcY7YzkXqgB6W+8YzfyXEaLmUe3n0r4QCj0Xv5kf1/jsKL7THKeF7smq
         I7qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421687; x=1798026487;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
        b=wZTDPZcpxAwQoRjABMM/Y0U184YwOSiJxctnfj85xTNZNdvO8mzFGaN2elwtfO3kBt
         O2sb8iDMs5686zwBhl/eCXTtnNLWLvQ2EOjOzGR9YCGxEj2KKb7GbMmO9yhJDmbVjKTJ
         aKTFBde1EpTIRD5R9OIIAU/zXt6nrofiDzpLUD15GKqeffs5bgDL30Ut6u2Od1GAyLon
         /m5pkolyBDUJCjRLK03npYF59O68WoND6H/rAz6WvDRZglh0aYpnFth+NDdhGJv3NZ5A
         slvbuACPd8nVfu8AytDN+9MOSK54uRo1GlNwjAjaDPrUkBCgBkCep1A/C9sWj/lZtuRJ
         Idsg==
X-Forwarded-Encrypted: i=1; AL+hErEGw07Uf6KqpV0AUO8l82V5dICpxrYNH60tjWxGX61gvanNYeVSV3I40BHDAL7JBXqGqndFG3Mo+0Ht@vger.kernel.org
X-Gm-Message-State: AB4q+uHaSIijThczc4qHVk/ghQk57IOF2SrvIS+6YZtujk+CDGk8cycI
	F63hWN0PXKgt8YvIxbhdVN8SzWGOLTeaknw+oX0/OIbGYyCCdzFdu/0T1qZ30Yx/vXfo3Eya1HY
	kbDONxidibcs1XTqc0fuMgNYlNw1sY0/39qtbIoaFDWKoqH04K8ofThOmOnI7V4aS
X-Gm-Gg: AZFdTZffK9sLiVlPuFTOHfAT7AN95yPiTVbcfZ4a1OMtmPTX8xuAZ62aqwfNfw7/dPg
	382tYTFXXtVGPJNN3y+tsnT5GzLGKoRnC+M6NDfsvN1w7PnYnh88WUNrIApK099eOaHW4rHMVCY
	U6BU3SlzVhQWRDGhf9kffYQdrX227+m/51H5t0YLTd6ha21S6k167OtUXEwASt15PInOMQgoNkN
	74Kn8+w2pp2CrIEyoKb2h6CwOA8yQET3GXRxH0lUExdQjrY7+14a42FmH4iha+zymAvWTEoyx0Z
	RJTsmHL1SdVEfWeUY4Pp4foXsR6/eOroVdCNMbWb9j1SyDueJ/v4IjfznqjTpPnfq3/qdwvuOjN
	Jxt9Vut9FXlaQyjrgjv3PgHAmajV+hmvLcHnFm5fKYSOcRaemXhgQAY2hIFvcdK8mtRQ4KeBTAk
	uupMpPvA==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr55039771cf.5.1797421686896;
        Wed, 16 Dec 2026 03:48:06 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr55039341cf.5.1797421686346;
        Wed, 16 Dec 2026 03:48:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm73179466b.12.2026.12.16.03.48.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:48:05 -0800 (PST)
Message-ID: <66b06433-3463-4630-af91-db5ec9cc4bd4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:48:03 +0100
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
Subject: Re: [PATCH v2 07/10] media: qcom: cam-icc: add the SA8775P data
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        bod@kernel.org, linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b227a78 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=QK44UmQ26xBUvoXE8iQA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: zDM4r87p-VXBUGPOWMOGG7tYZvdMOOxW
X-Proofpoint-ORIG-GUID: zDM4r87p-VXBUGPOWMOGG7tYZvdMOOxW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX8J2GrL13IgUN
 8qnovKyQKPAYT+cjA/KFTJhtAJlcDFKi5n9R8Nf1F+MpYhqrLp9gmuXCMbzIbaLK89SRzs8bmob
 mH95heawE+GDwUyKM4SxImcGayrQwDEQwcQYk2PZ3wDF/Pb5cuxc4t9deArYf9N8G8+IgBJ42rp
 jZyOT4WAwDnnUwdo2oZCFA/JgvX6BAADnfimXO4BbrGuQXRkwmnNu0MJXOxgxogxa+JmzMLXxvB
 nDRkbnM5HOrN5GJhFkuERl+CkrQLXJMydyBQLA9OQNz/ZyaXzbeaQVSagVTkr6YLVJH/FYjIs2k
 ZrGlavyb878Sh9TjzZyJ1mVeN+2bF7Tsn1O9ywqcohUms1kM+Lb2RLV80EhZFtlgyiOFhIPLRSl
 XnAboaWNDW5ig0Ry6CHs4gh3lzhUdPHml7USExBEA0IScskVymUHa0tj6MA0HZ6QQdicxgPKN2H
 9aU6KZTtPcGjaNrGzpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX1USCh2oLxK61
 gZTpFUDpc/Ux2UmSdolonviuINm4GtuQ+CWsXu7AgOOJeshYR+qPGWbmcq6Y2Crpi9NLWZB0ql7
 24tpI45px9ht8Z5YMRs6PHUG18trOnA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/4/26 8:53 AM, Atanas Filipov wrote:
> Add the SA8775P camera NoC nodes, MMCX and MXC rails, static QoS
> settings and error interrupt sources. The port list, the rail levels
> and the QoS values are taken from the downstream camera driver of this
> SoC.

[...]


> +#define SA8775P_RT0		0x6200
> +#define SA8775P_RT1		0x6400
> +#define SA8775P_RT2		0x6600
> +#define SA8775P_NRT0		0x5c00
> +#define SA8775P_NRT1		0x5e00
> +#define SA8775P_NRT2		0x6000

I think it makes more sense to keep them sorted by address

Let's also match the names - 0x5e00 is NRT_1_NIU_SWID etc.

Konrad
