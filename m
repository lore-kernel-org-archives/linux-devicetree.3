Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827313;
	b=LxiwvPTVP0PZ0Zb4RCMEp4wXq/dV5GU9vaS9iD/evCaJ37o3PiSmPk22n987EcyyuLLJ
	 0vgayxcakE9/ayju/idSeNJqnLh/1a5El3xEu7m3nUJlIkNW57oL6MnfPb+NzkXlxUykc
	 qbYpqWr3mQBWynAWjsSS7f7cdqI89sPe03w5UjCdy02j1JQgsYcsPHS/K09YkbMtJgf8s
	 9RttVULr6zskP9TbS06PoJLqNDJLgpJ93cSufX39XvA7G0LzbBaUNaGsCEEXJyKvIHuXx
	 TNlWmeETmhEfjR2DmIR/Nw6//UD1BrSQQ2/3lTfV5MMRn0RyM8geN2+KnzRH8KOF7SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dx/gmBqEWKGJVoyp940UEiEDFDSf4Rd9PmaCU3X2SzY=;
	b=xggqgpzbG98dNbAnyqO7eHiC8bq9fFVZMQUqMG/hWYb+yWuGt2OBWPcnXBmJUa2p1kV6
	 +n7BfB50I1VQ4sAdiGVIV6GMuVext74Uc+XWPs5FlwVtwEaYKoiIl2YdKybenHALCdg16
	 RC3na4njwWHXlKK4V7K/tG/KyAfabi9AembY8/Uf96I2js5k8Cj6BSrume+TQmpnT+7v4
	 3vfQEHOCFpEAGpV7tLAc+DPoYUZABuZ1xQjG/RTKys0ll9C0B/V1kt/FCozIjPOghlOKk
	 hJWUEFwhCUDW5/z+4jBvznj4CHpWV6wouuPhLPx3DhJa9xWrSvrammeW590EMPpPMjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KmBi0X/Q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GdCDz9zb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB548606A334
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB548606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KmBi0X/Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GdCDz9zb
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASksj2234394
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:41:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dx/gmBqEWKGJVoyp940UEiEDFDSf4Rd9PmaCU3X2SzY=; b=KmBi0X/QAr0ZbUNZ
	E8/DBy3+oa1S+br/pZPVRRzaKd+JCvGKkyWXo67GlDaxzEAOHTkBWEmEshJQkIuK
	kOc3hXWM+AtxbYUwiSvcokyji+FGI6Cw3uV58hs8zYnJhNQ19avWQZ6YqF6tHpLi
	Pgrx5p5+VDUSvw7nV3GGovkzLak5fFCZ6XlVsdfFFwskstGj/jDVSEklxoiW4CIS
	gKbwDsbgvq+6RtD99ogeQDrG29beqyO279TV+vLJfHELNk7aOb6+6uByNg/Y1ev0
	WfdRq50ZVuGywjnwmHwdyV56r6ueofEf9yx0ryBpXpVtbjTfV2+Lu2oN0ovospZJ
	4mw9eg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjthh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:41:51 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc2c798d76so28003137.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827307; x=1797432107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dx/gmBqEWKGJVoyp940UEiEDFDSf4Rd9PmaCU3X2SzY=;
        b=GdCDz9zb0ttIkljdo513i6efxxj9HIIJOO6ZNtsfA9/jvdMUZZNQAXqyx9rFzMu35A
         Ulzo/dsjLodpwoNdWgVd1dJhfEruMstAOLzFp0KffeWMuzeVHfrF4wgDXd9fUlbuE2dh
         icftjYnM2VrqN1chaZmNoBKr1sHZa7RVm/VYLo/hodvNxOMxcBGM9bzbX/zWDS8NVhKo
         jR9n7x6ogXglZpRPz6eiqgWrNpv4h0tGOAJ8oIlVLojAQXJAkjLJNqhh+DwSOLyh6KjU
         PiHkMm0Ik6Oyo/BFvx/m3eLxxo8Aj28BkuN49gWR9mc2sBCnznQVzbn1Cggj9G+aV6U+
         /Ffg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827307; x=1797432107;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dx/gmBqEWKGJVoyp940UEiEDFDSf4Rd9PmaCU3X2SzY=;
        b=2G6met2+Dr+FkGgoF71PxCPm2ZVTTYOpzfV2HAg/Na5i4ow8j7CrmsvX7e4oZspF5G
         86Yn71qZs8swXTR1zzEQo40ejLZsFXy5OhOPJULcRB54TlIaWTKSfPq7+/gzggz6e7Qk
         4m/9cEAa9iLLvUy0oAFuDiY/r4VT9VcpaoWGz/yny0kG3UB1tcsTgjc44OptynKp922m
         YGdKIydB/t1LdvifzD9yDwtbDhRRBXS3QnA5I+tsYYzIwCK2LOenb0KnAFYagFR48dqi
         QM9P22S2Mm7dM+4wF55e6Yga1KKqfBi9ImmvD0Qo40J9xhYP+Ev/NHhlEw0onCnLdzxE
         YNKA==
X-Forwarded-Encrypted: i=1; AL+hErESUUuR9ItvMcs5DcMkzncwt74ulZIIXwZwRU+9GDJVSynyg8eGrpXklCEwwrwm3ZDqYzf8P81MgLCL@vger.kernel.org
X-Gm-Message-State: AB4q+uFF/a1RW57AGhLtb2ni1Adw59PQbBK/L3KMa5yDC9WPM/vPx7VD
	OHWz0gjNmdlwdZ3e4ze7mZhZ9i2H0phbkDRtyDrIg31787l0dnw8RKOj3bjxIFA87GbzjAnjRHL
	uxDXLEgpo/Fj0qQ+46dnc+3JW1iip8+mDWV8m525mdzjBnSCTAoQn4i8yoBSkOLJZ
X-Gm-Gg: AZFdTZeocZCgNZ6b+aB6EfnRoXrhJWsW5l959Kvq1eU+qx8x6OPazxGZmxTzSlbsNNE
	J9ZmbNRoE/PPgptMS5z5Gq9qhFbtw6WiX79SIKY3goRuJoB9/z6TvYkVyQmBoZgEQoHyEqyIbkN
	VBdgL2DuuenUg42ImKqqqLkOW2GGNMeG48V7c6pyvngD2h1/Z+mLDocLaw3KdOXW3lxUCND/Oqi
	K5b1SOZ0AGaVKBsCB82RTKR8SmvhR388qDcs824S3vnNioHBtT0PsrZZ8L9RB+790oGEjCHqMe2
	IKF3pLPbGLw+NpYLBRkY+Q+fzeMyE7Ngi3+302Msyb5NB64iiECX/v74BkP+MvEOb+7/lkn9h9Q
	rRvIfJKZrtQEloaN/1mqPzjZ/ULiISNyvhh6qLYYdjvUs3Js/yqUf5oWBJ5W+RDnw9onBQw==
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr588118e0c.0.1796827307522;
        Wed, 09 Dec 2026 06:41:47 -0800 (PST)
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr588089e0c.0.1796827307055;
        Wed, 09 Dec 2026 06:41:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597984ab9sm88091766b.5.2026.12.09.06.41.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:41:46 -0800 (PST)
Message-ID: <ee2097be-65b0-4602-aaee-eb1ed2f3124b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:41:43 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: sm7125-samsung: enable remoteprocs
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261207-sm7125-samsung-remoteprocs-v2-1-ee67548c1880@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sm7125-samsung-remoteprocs-v2-1-ee67548c1880@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: DOLAWQRFGG-ZkUo0arCWX4-WqwX_4hT3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX9qkoWz3+Ycyg
 oykYa3f622J2G3ETVKpvev2fmB043BXrYYSm/OznnofEIcLKVgVCYitVsK8xzlNJ27Hse6OtBsO
 hVox9ZPOtMrKTDKH1+SWBBzQA2jJBSk=
X-Proofpoint-GUID: DOLAWQRFGG-ZkUo0arCWX4-WqwX_4hT3
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b1968af cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=yWYG18yNwIF3Ul7jcgQA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX/am9U01drrW/
 AcECeSsWIaLOn00mNq8UM7AfaUpuCtKRsF6U277PAqSrr0DuJWuKvQ5SwZY7Z/UB82sHRUr8G9I
 DyrOSDxWyoC+kldUCrZTgHX30wNQ7kmF+4xQgurNQPFas25yJrLrg8VGsDcuw6UJe5Oz+rcsMqw
 AYC7pLmsBQENWzyC7ymKmt6RX5Ko0wvjW76pHfdHc+gt9rYSsbiD3Bz5XWp9eyInqkmRN98vic/
 uDqpdnNQvc6MuHhRI4CY8P6Z0V8JFKWDmGh8C7PnuJEtSa/+rm7y3AKkQxuhMqDF+ZpE6JOfKD3
 Xz+G0k7Yw7bFiDP1C/vA2luhsUMB3D+e84o/KnfMqMJ7MaNH26OgtMjqnt/RNbtOXY65mu+ZTje
 yTNWxflJEDcJ7baAW3/Trisz4rsGpcZU6JqgZGeNGjAHtgGaOpiYAeXRFWFAlWxH/ntL3NYsUfo
 Oe2FItdICrUxTZwBs7g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/7/26 5:24 PM, Erikas Bitovtas wrote:
> Enable ADSP, IPA, MPSS remoteproc and Venus video codec nodes for
> Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> +&ipa {
> +	memory-region = <&ipa_fw_mem>;
> +
> +	qcom,gsi-loader = "self";
> +};

Please see:

2279111cca4b ("arm64: dts: qcom: kodiak: consolidate IPA properties")

Konrad
