Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596732;
	b=t6CpaMDCjVV18s25DEAODknPvp8TLZKJNd8wHDV/PRtcOvkLrTrmit2LpMN3Dq4yImut
	 L+612yYV3SfW24KT7hIt63mwzZgoEo40j5yBDB1TdVvupn2/w36nC1osqTeRTI0ifD0Fi
	 Jnv7kj67NDMENcEEnT9z4P70YpNSUb74Qg2LpV8EKNIXc/LEyXFgQ9VmVSinOlpFh5YY3
	 kSyovv0NP5ne+SjZEzFHJP5/Hz5Qb3FgdIUd2o+WpG+J3+A3hnYeKewziyDUXwqPmF0Hv
	 7ZBxJz8OKNQZ9o7gH7w4gTWGpT5k05Dj7BCrFDITfV6zgzhaKH1VaBA1ULwr1lrya/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=;
	b=c7eBbjcM0aWR7hqdsH4rFzG8NYy4WqD54AHWqlpva/+AEC4jjzrOqBwHs0BF3z8wfejD
	 MDZIstCd6pjxeaOJ37sSM3wUphleInrapONnDcmDrLnjOnKz9Wsw7DB1e3mnkZ07jmkzo
	 LMvcWfGC26N3qzxUtaFNNI2yZFhsYWEYIl+SCg/8AM2Pyp6n6uHs1M05C1bQUTVoJ1pwA
	 9Kg4+wPolplYBLxIEiWcDjYn4Vvgll+RCaQml6UgWnQrsUhUAf200Puah/PviWrE+SVqU
	 udZjyjllR96ug/pa0b5tiv6t1pdNnOlnGV9phVzIwapAIi+zQ9f4u/ikUS3hyuTshkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQ2GwTgl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A96SDjft;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D361606A332
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D361606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQ2GwTgl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A96SDjft
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfju83727253
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=; b=GQ2GwTgllR/sXdJF
	OlP+ToTZFgziJiwSkJWCt5Lk2KRRVdSx3f9oUz5MtKOOPdiZj/HwZTKScvBGqrAt
	j+KtIkITScTKt4SCPGphl8SARO+L6zlhOZtetbc4sPa6g3ZsIf8lL0pykzo4cgat
	fvrK1q87dKomBNW7L2vZlLxoSdyFb9wCVX6H/duJIlg3ZqOoWFvf7+/FOgf44gcD
	runXyuf2f1Tk1XP/QLWwpl8YY2GgYhbByQcrhf5xi6uQJ43c/bNfb25Pkc2n6rTg
	hTqYrn4zTrewLd7aQYyqfRRaIjY+ZJHwg0PtvqwChwYzxScWjbD+q9tBa19QZHxy
	wso7LA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9e4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:25:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b0b5cdadfso182922285a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596731; x=1798201531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=;
        b=A96SDjftMPLrDIkCIWdmk6W/Vp1bzX5XoijZr3k9r6067kGa8KtYzoTaG8OHDSa/wA
         rezgXD3UTzxZKgPgM5b+UFm6bpni+UBhXq6zYmENRTSfCKgNkNH1q79W6MdMadWlKr9t
         e3sCVfsIspochpkrauksNegbGA/sAKo1FAOLYXFn8NiRPaUCmpaJqd1ZPEVi7aDVLCwF
         QD2zTkokLpM+en1VGTg5uwwbYC0IWUJpFlFdGLYnnSkVcA6yKtKNr3auEnBNc1QOrDGX
         r5hQ7LS5aOZLLGdeR5+/RJi2zy3xO9iuJqpb+aWtCBoktXfL/XL0QFEzOn3tVn1mG7uW
         KkSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596731; x=1798201531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=;
        b=DmElMWqy9nONgh+XDxqNMcUsUsqRv03XJibLuSTvgfKzUcm5IDXy7Owc4zB5w9H2dR
         qJiDNuDaEIaiC2J7rEjJpkCJWlmb+72oINxL1n/Vcht/brfK2/qFORPl5lxg42Ul5JAE
         v+cgrfa1z/1VzE+rFDkLuQwBLMQlAyBm75vk7z2IdRVQynsfB6/FN70SSI/G1Kv7yLRw
         m9TvpjbGxYR0vPOznKCzo5TphAUBRMc5BX9HjJ5LY1Q36jni3/4TdZpW9sfD0r1C6OUo
         vNVHbL8NfWB+iTXW0ApKo9gEw5HCxTXdNm66hdX3Vh+pwSnPwIAr+aJlFvgYpbni4mln
         G42g==
X-Forwarded-Encrypted: i=1; AL+hErFqT51s9nL2hiJs+S49eRW2k+G8Aais30ds89fp5frvJB/ibWC/y+CzYYzqytLjkLBOkVXkujAdb2f+@vger.kernel.org
X-Gm-Message-State: AB4q+uGi8FWFY3dXMLOKvjz+v1doUb78V0OVtpPq8nYZc0BjXLlKn8fW
	Zwuwnjo25/uwopGgyn4uMSMWgkx8gmw65DIwyJ8S2/YDeUcfiVoApI/dDg9KgedtwardvLlNT0O
	78Qqz1LY0gsrxdDwt5TFw1fJMwUatBdivZQgSkeWI9974TqPRHG7lTqNwCcR87/Qw
X-Gm-Gg: AZFdTZdeb2pYA2i/nCz8C/Fvquulvx1sGSGkV7pzg5DmLlIdS7rcUcmXzps06X5kXrd
	s5FadqyjVB/nsbG3TPDnml+3qekJ0dT9S6ddgneEb7NkuXzaCLyCstLjpAUYvWBjIf1oCz+PHrf
	nSqDJSnFUKO3bb9lRWRdduBbpR8NZpfSR05TUV680d09w9HFB8Ir2jie7yUmGGMRdUBYWZ4QxtN
	yn6PBKWZRESK7aGq3rvd6yb7Wt2firv0c6jnDFRDwP2yiM8HRpFo+qfzSrDrYp0eimZEiqkmvjM
	mhWPDZnVKwqWSjNpubA8f96PbLWoLZZEgbykXs3FZGDlL80ywdi3PgNBQSlTd5PT+DIQMQ9cU8W
	1/M4bTyLayTh6wsoeAu2Ezh45IMuO3/wDZxms9LAJfgVHOUabf0pNEi9NuSM4VOKaWiwCNUyctz
	+2F6UBOee245QoKF4=
X-Received: by 2002:a05:620a:4001:b0:949:8fcb:5cc2 with SMTP id af79cd13be357-94e6cb8236fmr1225241085a.12.1797596730519;
        Fri, 18 Dec 2026 04:25:30 -0800 (PST)
X-Received: by 2002:a05:620a:4001:b0:949:8fcb:5cc2 with SMTP id af79cd13be357-94e6cb8236fmr1225238685a.12.1797596730126;
        Fri, 18 Dec 2026 04:25:30 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a2csm254910266b.36.2026.12.18.04.25.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:25:29 -0800 (PST)
Message-ID: <3c2db406-2910-4c65-9e7e-e75cca4d0ce7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:25:27 +0200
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, djakov@kernel.org,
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
 <66b06433-3463-4630-af91-db5ec9cc4bd4@oss.qualcomm.com>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <66b06433-3463-4630-af91-db5ec9cc4bd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX/2jew0P/fVTc
 7e6SRErwFidOH6zMrau+Sggu5s+rrdTAW7S30tQqumUUqTOnS9PI9fh/EyZ0dSpuQlmEvnjeiDx
 jwX0LCB0qGnJUnQUuiZw2Y9ZPu2DjJy39bzMnKHTosc3sAZtPhXuWzmSbPWLHVK3IVm84Va/g5s
 PxKX6AY+8W2oxVVIq+VMm4D/rnDmhCUY24w8VFLfgiYweirX7zwPSujMwRNcQZkJZCeWdXmMK+W
 fh7z2O2ctL9QltUrvjRmlh3ixllY0H7IYQ4231Goo7PUI9hBx7utdHXzO/xZ+FiuMrRw83mKoma
 nOlGasBd05wZJQw5hsi5XpWrZ6+YpHU/c0E+hxcXkoKOTDxVlDVXO6yjdQgO8ImChN51wKA1q5R
 ymH2d9Mv6N0/+yTsmybqoy3U9NhiNhkk3bBw36yw6l6CIxX1krIlHaEriqZr9IutfN7VAQcLh/V
 Fa1XiHcJQolnXnCKIGA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b25263b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=_dxAuWobT3OqyNlPcWcA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: EXqUoGB4K4jlQrhL8SQJoW-KfKXx-SMJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXwdB0rf47iYOX
 Skf9r74Y9azmOMMydN0fx34Ugk6gi471A0vRnrgPqCAXcNYCow1sxIiHczqMTA/H04nfAXD+sH2
 jMIiwUIkLBsyEfMddobhLw6p0Mc/zTs=
X-Proofpoint-GUID: EXqUoGB4K4jlQrhL8SQJoW-KfKXx-SMJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180049

On 12/16/2026 1:48 PM, Konrad Dybcio wrote:
> On 12/4/26 8:53 AM, Atanas Filipov wrote:
>> Add the SA8775P camera NoC nodes, MMCX and MXC rails, static QoS
>> settings and error interrupt sources. The port list, the rail levels
>> and the QoS values are taken from the downstream camera driver of this
>> SoC.
> 
> [...]
> 
> 
>> +#define SA8775P_RT0		0x6200
>> +#define SA8775P_RT1		0x6400
>> +#define SA8775P_RT2		0x6600
>> +#define SA8775P_NRT0		0x5c00
>> +#define SA8775P_NRT1		0x5e00
>> +#define SA8775P_NRT2		0x6000
> 
> I think it makes more sense to keep them sorted by address
> 
> Let's also match the names - 0x5e00 is NRT_1_NIU_SWID etc.
> 
> Konrad

Agreed. v3 will sort them by address and use the hardware names.
I will do the same for the other SoCs.

Thanks,
Atanas
