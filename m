Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905757;
	b=OX9wvuyTXHB0sVWPG9tnh19VzEtNVMWxv7Hf3I8PFGAb/vCHcxlnYO+qWAc0FvWn45WB
	 qAB4dRHO5YUVOYHP/U8YuvSgulIN7EIInb0WeYoYKSA/V1nVdoEf/Xcr8s93niXgnw629
	 lnOQOjazJbtaBpXuovfmcm/aYTA3zVhT0mRe6fbFQ4mcBJbs8pwuUuuvXrrtTZ/T7dV9E
	 Q8rJZ4A1uaj5SfxjjnLmKxuLKqh8GS1XF92JYG94tZRZML3cudrGIDh9VEOctvHFwCfhR
	 scMO2kV0+3YjoOAtcydbX8jO1C7zuNKFqgx/Lv++nYZiSEwRfz8LFgu5VtEFXoRQUAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
	b=ypAqgydSHMiL53FBO1KcpYvJNQ4O+ossfOVfeVfWW09LwNwJz9UbuNtlvwpbrScaETLQ
	 t2ioLGGyYpVncYbXsezYb5mOYKn7qaj+P5olbaIw6p9y447WiQFtQRtJkjosA69UgrVge
	 b1xQI6RpZHXG7STUNKYzn2+7kUWfNs3uCJkBuy3pGLeR+ZK3FvJvrQApLxfCR22Js/KnF
	 TgMztrzQTWNq0SEGusDoFLmh0rrYOVDJLGhK6F3VBVkFk+TBtsMUzDKM2Lu2OfeqsmUhm
	 PepU7zMGGkAzmw5UKbs3eDtk4NR0nH7Qq2islXUn/bgewfVLtjzTQGHUUDP/aUWMzRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVCU0m3P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bipE4YZ7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB72606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB72606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVCU0m3P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bipE4YZ7
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA82GJj513344
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=; b=dVCU0m3PdgUASMXg
	oHX0MHvKgBhj6pV5n0d9d1mGnqQvbWNty8WQK5Sq15onrkCPEfxBYis7eqs2ovwf
	w6gLETOKay5vJX/+svNB3ypJzSpWFUBAhRogKqNJEUWEdgTf3rFWovXBXgBTesy7
	xohBjxPMKEquJmKjPEpIy6CShFA7tKkRTG4OFrXRZmbA9ypvxhAnEyKrL/gWQ2Dx
	3773tNtMbtaEMDkATawWidvxXTVSdXbmyMMek+5TTyCI80mBE1izR2dq9cu608/x
	suFYMOLhP5uz6Hl+mveOf9dzQr/Bms7AP9I6DczB1X94hMLRSIJJb164BCue1GQd
	LAT2Xg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3qsr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2c5f10ddso37316331cf.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905755; x=1797510555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
        b=bipE4YZ72x+nitNldUoSK8YNu79MY9kWt4GluLG7v7+qhg/CmghDwRWIbJ+rNJfEor
         OrOKCwGX/w0RKXDfP2RzyiX7Pe4VuI4kPAlOl1INx91m1/Ex6FfIhfeYycmRpHA/0AKO
         XPk0qtB9ra+Uno55X13v1HyNvivmHAyH6mn60usCVHYaiGI3E2CA9BXt0o+OluQUnUzA
         +Tnj7hPCshnZbGmL6CKhvnL0/sYCn0GuZAwkmohWNqdX43bPtLIYdOlEm6GQFJoZfyzs
         Fu6zKdCqKgSAyEAfuw/gjR9s6Rsl/EQKZeCTmGhO0jQyJfXlpsNclKqPVOglXwmY3D9Y
         Uksg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905755; x=1797510555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
        b=ZA1jhtcm6SDdfj09LtmtXP7EitzFZK6fDqWobgp1E02ZS8vbITs24dHV+pNqu/6Yep
         tVk4rwWT0pQv9V2SB4SDA/1pJPgQtepjXsphDOoFftk39Jogs0PwzEmPqxfpPfrdxO/r
         ZDZOj0CF/PcFYwxkPsBnkY1OZ16k2fQed68xQZAcdNkpCoYJ+0GV4UwlFM2tp6UUPL9X
         bRw+pouCo6bwactfr599NSwfDyzkuTPf9DL5XlUnZTI5KCJ4afbr4GYS0M5rqOHXnwr5
         cNofV7bOb38rSGhGOox/Lr6HIYNoea4/vakv11McMPx1cbx/+wQU4PcZ9uX1iKlg8qUg
         wIVQ==
X-Forwarded-Encrypted: i=1; AL+hErFVwArsP9MCHZxVGjQogYjf6mZ5xndQ0ZA4J7IwHUCFlZwXfBWI2aKBP1LC5JXamAeyZjFYhsWah7vx@vger.kernel.org
X-Gm-Message-State: APuU4Z+2QToXSq+lGquaoy2QRQmVtRfPyxKdJMfaCmpLCN1KGDoExRx1
	C/7eN4ZFueFJFYPLT0kihL1/iBAFlH3Kr1QqTzaj/LWZ6I7nZ63TGJKcPxTAdD/5qyuca0jGKwT
	cZ5+FfqIZgcygP1AvCSwDio/8pEeGRQ56wawTG5S1YQdb8IlA9gsiRZUzsnWTmBvi
X-Gm-Gg: AZFdTZdCB25cK1+1u3zcRDxu6XQrwtpylfT1DFr247sthCPe79F9/y+Qhl30AxXh9bL
	jPwBpcGGAZG0KorxQZTmIl3a1UuQfrnUcZjmr59Sm/KyVQ06ry9y41b6/raBRmuwdNH9XSsguq2
	vmsRaCHiEAKK0X7m43Y+seoWGaasg3+To9xWSj2qfarIsmfEp4VlOfIvmVtf/eDCy+Ia2XlX6wm
	dV2eqa0NBFBf3ynyeYPa0W8B+cf1n6HTPHKhr29aMfkBFWCD22YzUUvE79tMJRRKrZBFmcWcX2m
	eGgkL1Wn9aWgX81FRijlfT1bdZoxQ0mFb7Nm1+m969JHeA7Fb0lPdo+Wa7Cy3W/AAzOr5CK12xQ
	KJjOkk8om4YAR23e+Pa+eO3bmmzv0hja5BfU6L/GdAL71yzYoyCEYzgtvTEo9pJB5XoOjH+oqpi
	UZhT7l
X-Received: by 2002:a05:622a:13ce:b0:55c:b800:ebef with SMTP id d75a77b69052e-55e7da59ff0mr86003551cf.50.1796905755218;
        Thu, 10 Dec 2026 04:29:15 -0800 (PST)
X-Received: by 2002:a05:622a:13ce:b0:55c:b800:ebef with SMTP id d75a77b69052e-55e7da59ff0mr86003061cf.50.1796905754607;
        Thu, 10 Dec 2026 04:29:14 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551dasm61371975e9.1.2026.12.10.04.29.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:29:13 -0800 (PST)
Message-ID: <9044ba77-b985-4f11-9021-99d84657c73a@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:29:11 +0200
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
Subject: Re: [PATCH v2 03/10] dt-bindings: interconnect: add the Qualcomm
 SA8775P Titan camera NoC
To: Bryan O'Donoghue <bod@kernel.org>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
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
 <aQxahBTYfnNKvb-vJJhSHhtPre8fdTAfRXAjhtQPqITsNUsf3qAdqn1sAxnufb3NxKpltXZ0D582JnXzOR9mQA==@protonmail.internalid>
 <20261204075339.4077387-4-atanas.filipov@oss.qualcomm.com>
 <ad6bde39-fe0e-4c02-b41c-3d75797396c5@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <ad6bde39-fe0e-4c02-b41c-3d75797396c5@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: jvHGFCcIXL3x0y0_DA1wK1mAyMvHIs4I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX1K+yxxNzvoJJ
 Y3RCY7IOhefOON9AU4Gq9u7WcTbInFrfrztKm/OBZUkTkQTPuqMu4PvpOeHiULHoFm+Zia5tQqb
 cX8TPbXhcVFsCC+GhUXvEKJSW0YIO2k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX/pObaycJGfg4
 mF2vnnser9CSiEPnFkGu/93r5vsnH0DT0eKdwaDHaM8zF8h8W//jSkvKsWKTIvOseszVtezlQIU
 f4CqjGALES5oDM/fppmXuNaRZ/FE5NGKJf/mUs7xmNTFILIQujwIXhk0B4Vl5gGvvNg7JnL6E3+
 +qDFz6r08SFUqXDofRuZdFTlh/jHgTWnqFIuFabkKtGbQ9b4WkgfIqM56MDhilUYaLNkAHrtgki
 wh4t8bmjc2t3a8CF/1UlxVTMYxUoK/7DTVkVj++cLXDp3u1i89puIV4gE+4Ny5Wiv1fv5v1/TU5
 ZKCrkxju6xhKhJjolD6mV1bkJWQpkEGrgi9z2vs82d2CxTAoutY0v9KaAI8duIGLqRWuIz/CwIT
 op3d2CR3ESKTyRLe0zeYSxlOyAp/GzEl50TAx1DAXQDQ6+7cG3WlgVuH25iDJUPT+wbgJ7pFPpH
 rFE2Doh1EuJHF9+hyzQ==
X-Proofpoint-ORIG-GUID: jvHGFCcIXL3x0y0_DA1wK1mAyMvHIs4I
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a9b1c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=GcbJ7pkdiHHq6avSSUQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

On 12/4/2026 1:14 PM, Bryan O'Donoghue wrote:
> On 04/12/2026 07:53, Atanas Filipov wrote:
>> +  clocks:
>> +    items:
>> +      - description: GCC camera AHB clock
>> +      - description: GCC camera HF AXI clock
>> +      - description: GCC camera SF AXI clock
>> +      - description: CPAS AHB clock
>> +      - description: camera core AHB clock
>> +      - description: CPAS fast AHB clock
>> +      - description: camera NoC AXI clock
>> +
>> +  clock-names:
>> +    items:
>> +      - const: iface
>> +      - const: gcc_axi_hf
>> +      - const: gcc_axi_sf
>> +      - const: cpas_ahb
>> +      - const: core_ahb
>> +      - const: cpas_fast_ahb
>> +      - const: camnoc_axi
> 
> Right so this maps back to the comment I just gave. I think one of these 
> clocks is the core ahb/axi confusingly core_ahb is missing from sc7280.
> 
> So, I think you should have an ahb, axi and cpas_ahb clock in 7280 then, 
> based on this list and I suggest core_ahb and camnoc_axi become "ahb" 
> and "axi" here.
> 
> ---
> bod

Agreed. In v3 all three bindings will list only the two clocks the
driver uses: "ahb" (cpas_ahb) and "axi" (camnoc_axi).

Thanks,
Atanas
