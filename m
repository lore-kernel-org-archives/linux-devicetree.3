Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593976;
	b=xpHFgLQ1jLHpy77gP8DVYQsjk1Q6so8Qf/WQNKJ7hh+CH/LDPZ+ra9aM1jOgmBd7yZDO
	 6+rLkix11AYYoWqiRDT75fhzSjjN+dYDZTiMAZKAE7+Urpj46WRllXbxqKf2pq5tCz0wV
	 zA/PfSKS+vFZ7oQnFz/0NTpN4g+hKfT6g+m2Fnr5hYbqBmuqVbB6YrWFCjQYc73zUeevG
	 BZuTDeq22cJS+77l80auv/i0KB5F1c4hMyJDibF3XWMelSAEXEXKH938f1vMepx/ZLS0l
	 zYbBBNMYkrcA1LfM7TEglP9I/QB0xuvgdxqDUwXIFGlB5P7NlqFSbbjLvGoglTkJzfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593976;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xCUvuehUkdkwmdi5qQHvCG4doa/KClQWgNgKWRqNTjI=;
	b=FcfGK82K14+YY0pLCFYlm1H2T8ezT/5jerwsKzVsA/3usCbGC3rG/h3Rwx271jNaMlRR
	 zkMhWo1MrJN037QOFpis/DvvwbMOxKITD92yrAAolBsPFX9/MVpQhu/Ls93Ebh/7YPTDM
	 CzeQjma+dyio6y5McconcUoLzZPzPVCE03BrSYQNJ2+IR5r3ojOtp2DUyr/JudkfgEcN3
	 ZQTS7mINicb0PBBn9mvTzjaEp+N5fGO4lb1hncgmDrDz5F3LlVTIOViQkwdadAhP5shVF
	 xb2BVj4vHXklycV7M5HyY0CJGSehji8dpDNVqrhk0JT84e/c7fG2KHxIMDQ05bo9bng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bs6xSsA0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FyIPt3ka;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062A2606A33D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 062A2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bs6xSsA0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FyIPt3ka
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PstA2852078
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:39:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xCUvuehUkdkwmdi5qQHvCG4doa/KClQWgNgKWRqNTjI=; b=bs6xSsA0j+g54hqS
	hTMk9cOd8wSzBp9mQ4iLK3x2Ure2pJJ9+PMf2nqYjybUmvyX4zG7Wg7vGkSSm2Gm
	H6iUL+jXfxSfdbmsHIB1x06Oy++a1Wn8I5r7z9ngE1yytL5lLQ2YLnILeek24ecn
	G88d1NsJgVuWWPA3jQGHX6CW2dWc4P4tdQRO60uDkdNXrtyERnssZun3leMwao6l
	axAfuetkrbTKiBHtTGpAjm33GCbHif0CTWwYUZzhHOCOdnGLOlVErZnANBW87HL8
	UxkFSxbFIwAdljg+tHzxUXhwAraobPXbrl7me7AcCBlLj7y15WMLP2Anlq3iG/73
	Ka0knw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9810-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:39:35 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92442d1b657so2209216d6.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593974; x=1798198774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xCUvuehUkdkwmdi5qQHvCG4doa/KClQWgNgKWRqNTjI=;
        b=FyIPt3kaFg0QtJ1F37tUWizYAg5Owst0g1d1I7aXkhozujXQJIarsC8x0zKS4xBzR2
         zddrc43601tE8Hxc2MhCWN9bp77m9KsRYo63NiHslGwwhxi8FKtTZItupK6YtWa9kgnC
         qgWa3QQfsGphWZw1lczN10rQ6lvJB5YHZCUxvnsWhqGh4FGZ/8lrSvq/WG44WeY7K5hj
         1VSnHGH2HpUnoD29mKPw7pMlyJ/McvTyH+3QK3u9LkQKs7A5fnR3oaiVgo5kmC8kKez2
         P8OyHCZ1NTFNyCFJc3+19hGrdvd5n4TIVKXUioT4Eh1ugJgFvcpr8QYkNfAVBLrIOFDm
         ZqNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593974; x=1798198774;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCUvuehUkdkwmdi5qQHvCG4doa/KClQWgNgKWRqNTjI=;
        b=mMt5I1DaHJTcrg5CsLzi8VTSvzW4lVCK7dzGWcAL4H8N+z5of5YWbHdMjzm/aMnkdW
         GaqgQBDJEyrX3Lu4321wd9gdXuMWmFtgi3OBcpWdlWbMjWH4GsVRkWFns3rKNuSo9d7q
         feNLykHOlAL+gQWaJbHbYf8qol52x2tM8milupIMBkKtZ2Kr72FZwwDVwbQgnMPqlTYk
         oksIlGyo+azlnqHQYw3RxKMLZS0NV91afC4OsCIIOeWjEeibu+qkOgF9ZTZ5PMtqP/Yq
         HxHfIBXO9wQejK4tv8Ntutf33Zggq8JeF4tZ1/MTjbHj7lQQLSoRraVBMXUMFLvvuNNi
         nVcQ==
X-Forwarded-Encrypted: i=1; AL+hErGigmr+Lv2XRV1tIaMGfXSDCTEoc0X+MNU6f64giWn3ExhdZycFqaS517gmJli2yL2/LEt634Cb/Rw0@vger.kernel.org
X-Gm-Message-State: AB4q+uFeUJmp14MSqfFgdWEhOXThVA929P01bQt155y78pE1EaG3gB7E
	OxenjouOzt229Ium4v2Mil69UGGoLR1X/6ES23fhIUsHlzHwVgIU/HxPDMdF3HeGqDbWbMPVwmT
	wEIJA6ArUOnChKZU60kNfuon/LbfJkPRiXS1ArM8V/DHRtW4WZWCuaxk6YHfdvSaz
X-Gm-Gg: AZFdTZeDTk1n29K1/EZmJtJgzBKUVtPKyd/KtiwXQ2H0E0aI28dOH9Kl0i0R1sk98jJ
	B/ZNfeaDX28asmQwc8IZ0b7VtECm27unpjPJKFXfxXY+IzOp93E5vbAtlnA1idp9NUVU4Uqg7z/
	NXx9jbZi7tXsonBTQSDu6ryEPsMqLFWQblRsa1HPKeE/wFpZecoqhbqXL0rzjW7KwEaSkDA4mKm
	uoNhEQQ6voMYivU8OOxykjyQ/HR0R7Zy8OyeGgbb7VmQ4duRhZ3qNwQN1JQkZiFr+E06O/zczHK
	tEwTnm8rqa3L7eUXfnWTQqMxreobYAJu2A4FTTqbipiiOX+KamjE/HEyP7s/SsdqLLbkT3hJSSM
	apXlv5db8JjC5NKf3NzgFkoYGoZnmhj6VA4PPXC+e0WrzhpxlKdp7HbXQ6O4LQTyn2vnHlZuQMI
	tuBXojlg==
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr85379521cf.5.1797593974369;
        Fri, 18 Dec 2026 03:39:34 -0800 (PST)
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr85379231cf.5.1797593973831;
        Fri, 18 Dec 2026 03:39:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e904acsm256667966b.22.2026.12.18.03.39.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:39:33 -0800 (PST)
Message-ID: <140006fc-1b3c-45e7-8d39-48f9978def2e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:39:31 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: add
 DisplayPort audio
To: azkali.limited@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-pocketds-additions-v1-0-f7bb09360b0a@gmail.com>
 <20261217-pocketds-additions-v1-2-f7bb09360b0a@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-pocketds-additions-v1-2-f7bb09360b0a@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 0mAs1vPj6Sewuc2muAiuY1jF90eRGRpB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX1cP4A1wbFqOp
 kXbwZE8SNAyBZLH6grHaxoiDQVgpsyBt4VpbSx8JVvkyGhBAnVEbtPW9JgDK+68thS3gvFhG940
 0loaMlkrIkkuCUzobzj0OWfisk+W9x4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX5GHg2+n2u8K3
 rvRN8hXle+lbsUBYMB10wuDeB83sTC558HSE9HhozYwlXymjQAnBgd/KFKR8Z8LLfyVuAL3kZKf
 dVeJZV1JJWKp/ugmShEz7LoJEt/0GYt02AF4UfiHlDn0/mz7gWqMjlDOLLB0vG/VCTDa0hxGQ4x
 xM4V/oep9LHH3o38pVNEJ20ZderJOIC22Bgt4gje3yCjLlMLZGFUKOKilGUk9ViLfCaOQZwsMGV
 pE1U3/WAYayAL3caDxLqUqyjJc637Madi0RFfmTa7+6Ma6JL9jvSKGdG8b7uSClYGU23hf/ii3Q
 onSPgJPIqWDK3iPDJITdUV5wWaG2q3x1aCM68n+Px/qqBShaoadQen126xoJEqGt41clezPcPdk
 cRyeZlAjrbtVRIDaw/uXpMgtZT9L1v5XfehkpaWA81L0nP096vjEUYTSgjHP+pEAtawz9+9VywN
 LJpAtq9+qjisTkNJEvw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b251b77 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=jloyXPPdimJxAP_sZ2YA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: 0mAs1vPj6Sewuc2muAiuY1jF90eRGRpB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

On 12/17/26 5:13 PM, Alexandre Hamamdjian via B4 Relay wrote:
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> 
> Add the DP0 Playback link so audio follows the picture over the USB-C
> DisplayPort output.
> 
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> index 044c25ef2753..e95d6dbe399f 100644
> --- a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> @@ -234,6 +234,22 @@ platform {
>  			};
>  		};
>  
> +		dp0-dai-link {

Please keep the subnodes ordered by address

Konrad
