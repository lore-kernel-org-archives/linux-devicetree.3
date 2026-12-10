Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917040;
	b=NLKSaBlU18JRBo+O4Z7fbvjC34u16JGBJBfUiFIxtKN4St47K0DvVu8GRHzzRLuH/qGy
	 fNWXgA0Fl1qUv7F2Rjn1NFchGBXr+eq3ZYsm3CQ+rOmSqZ0Od8o6QmleW5lbVlinYUzU7
	 eSPj067T1u5isTPh65zBpvT0TpNhLqOAy5iraTnN2PwEjKN1kFiTz837mHjBVtQDc080J
	 XslbRZJ5Rjs/wzvBF5xLJ09fWsIswv+3aXT8dayrqogehpN7zqmBRRhJq0adK9IxfMAsA
	 nF9MMt7sk3hvGSdjBjCGv8uPO/uqLk4tngIayWnbpvVOGin1aSDnnC+XZ7ZT5ty3rTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FNbUXZYbMSxARCJGgNmsI5XXZ4F/UTQygSnmVABT2Lg=;
	b=f/XoW6zkthDlrf0eTuEOTH3cA01fBIKUYAU/gPf2fzwViAcOy9OlsjdDaygWaIKsMsNk
	 GSaDrQMo6STPf9XcfVDdsHs+zonXixjp2PtKvIE//avsK4y1wpNfA690IvnfjROPwhwEt
	 tmcoPQF2xNLDWj+rJVrWGPooRIJr/P77UBTMptaRWiVwwHfQAerM2+iqWF9mMINOUInVm
	 TCBwtqZlAxtufHANf5cy0xIu5LA4x5m4WjzTcospqerKnSpV44oP5/lYxVtCEBL+8xWHD
	 56ZDqkmjM0NoEGUyH5o/o9fQbSqYLjC9UxVic8Uzos4WezdbHvyIHUxDsTIc89aSLCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sk34Smig;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahxMjpZE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6D8606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B6D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sk34Smig;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahxMjpZE
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWbK53227568
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:37:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FNbUXZYbMSxARCJGgNmsI5XXZ4F/UTQygSnmVABT2Lg=; b=Sk34Smig0/PmrpgH
	8uEnZbwHDR90Jpa2g9YBoZtCa1VG1pd44UjzqeVp9L3sF0we1yEcIyXJeOWisEVs
	NCmLp7rr5X0H1vadL4//NFEtIyghSNadFiYzjgzciXPFbTDUOEqm0Vjim6Z1yAgr
	BgG3ZmyGCsXY0R2iUM/5bGh5ufJ9AdYW9wlXO0a8Cn4zOORNWdjVFNy+m7BeLv4c
	oDSMipxxeV0MaPqrKTOd3QT2a4O7Qa7HDLV6wJW+U+SE0J9XQKzFkb5dPgsG03cu
	mI+rXq1WFYRtq94oQ13uNgox5Yunxj39k6cu8L1yhBkFqrnFuVaFo0ilMGA4fs3U
	UvlQGg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg8a5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:37:19 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d3747ef323so67015137.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796917038; x=1797521838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FNbUXZYbMSxARCJGgNmsI5XXZ4F/UTQygSnmVABT2Lg=;
        b=ahxMjpZEpGX+FDQW/pN2ncAdHhgs0kx0ROGdOGrX5TnraGZfp//16ma/L2dWL+LEER
         ZviPwq8VrxmGREfL12NZBTbYTqPigeZXPqNs7SVG1MX5bopNTrPSsLtAtimtA1twsWHF
         HUbX5J/bpOWNf8XjebYkWW3nki7l5X++pcWurQ8ts8mniB7xQcYKzWnkLiKhCD4V2KH9
         2KYLKAsutddxPdN0UXPMQGx3ntY4zzY40OEj9M/+N8+O3bbp5XSZBQVyixlcXF/naqNH
         1HbaWWCQOWQlXCKdLt3nWrU5UzuPWTEwcdQhBuk0XL3oxKtE5phYo6yjtioeHdGRtpQU
         2+VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917038; x=1797521838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FNbUXZYbMSxARCJGgNmsI5XXZ4F/UTQygSnmVABT2Lg=;
        b=bWRijVrEcE/LAGj8e4Vb8KWmYDen1N1K8poXUe5F0raB5tPrMyuLZiMN0mghB7SdqE
         Yv2btWU29SZGXiZ/VKnmHrkVlHblwGWCdzCWfVYF5Aa0+AteMN1ivcnva0KTWa/JNmeP
         sFanPOqo2ofdH2tblVjSweaJmBB9KbQEficPMNlIDe/pMLSfdxRVK8Z5Py74h4AddDhP
         XUB1bty+T4tfWDv5uAGVbzwAwIFaC80siUcYgFjHT62/kIqqqsFP9nScbSwGqB5XdZMc
         xDEGbh5ciN+MwKY6rH6Vi/mIyO+Icf/2uIJM9Atvj9h9scGItCyPZLIjPaisAu5l3ivZ
         UC8A==
X-Forwarded-Encrypted: i=1; AL+hErEP9j1hj15v0xfRLcxgQAHZ/1oW9X45R0dS4rf26f52pWGv5LGOZWF1onro2tJcduv1Od7GXMvmqSFO@vger.kernel.org
X-Gm-Message-State: AB4q+uHaYRYKUxLqrOTTK9MqTX60XByXdpWFrPk4Ux1S9/fp9yjDH4QW
	JLVqYVkzA6n1SIyGCBrU7nRlxGoOEL0wtfJE56sVfJfNnWk8Cjcp7F8rIFisjZkoPSWxygozR0K
	Aco6smuEtJEdzRIUnWXpXW0O2BFUh5F/Zxc9LHspMj39wqX8ySDTDB1VbuB9K+QRf
X-Gm-Gg: AZFdTZcSOZJTCgbXScPqyYzkrPUCW5ssT2eJBsKaaY/nUV66DY/X5FMtC9c1uDrHO5l
	Mq+VhE66mLVOibacmRECvRqLZOVVNjHcR2E8CdxrJjc/cSSindAVXPl5Ni5eqt9oIhD3TLXFKdd
	unKj7Yap3BBHDCv67hgmt0l0zWD0K010Cga9P8SYHL/M8xkt76r5oRLChYUoimEAXSdrq81l1eK
	6M8IdIAKPqYW5Rcs/tazlmyugwyC4x8nXHH08xYxNTmG9BgYhjzY5QO7bBLxOakkCy9pweeu2vL
	NnSQeej+H6eHgQct5SNt1NBjESPcJRVfRWiEhoY3ym/OkLapxV+FA/LQ1X7/AsilWrG0v9f9/Rs
	y7oOqsUvvS5WB0QZwvodVqYP4pz+rK+FnQso//pHJviyDu7ktlfIy1JWjTW2Qw/LHP24WX4s=
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3266938e0c.5.1796917038437;
        Thu, 10 Dec 2026 07:37:18 -0800 (PST)
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3266915e0c.5.1796917037951;
        Thu, 10 Dec 2026 07:37:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c114f5sm203137366b.52.2026.12.10.07.37.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:37:17 -0800 (PST)
Message-ID: <cddfdf41-0590-48d6-b424-6e978b03e6da@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:37:14 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Xiaomi Mi 8 family
 compatibles
To: David Heidelberg <david@ixit.cz>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20260915-dipper-v2-0-cbade54919ee@ixit.cz>
 <20260915-dipper-v2-1-cbade54919ee@ixit.cz>
 <20260917-heavenly-weasel-of-criticism-1add6b@quoll>
 <b324f0b8-0875-457f-936c-89b858d082fa@ixit.cz>
 <0fd3e0a5-33f7-4bc6-9146-dcaf035c3ef5@kernel.org>
 <222ff97d-2c06-4c84-8234-8495602abbcf@ixit.cz>
 <59ee0ea9-64ce-4cd5-8fc6-83557aaeaba2@oss.qualcomm.com>
 <e5349413-8d9e-4675-8932-d874937c1e53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <e5349413-8d9e-4675-8932-d874937c1e53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX/mvQFBMBIj7/
 h088WsCZAFnO3OaENCScRO3JW/z/hP6JXiCKy8Qlk/IRtM8nf86cKfzkLXRvtSPLx/j1AfPiGao
 5yOMtk4vgxgxSV/J0ZPTcfe4XrX0y5UJ4/eG6aagyC4VykjGIqDEi/u9dcEZ1xTgn8UDfKebumC
 kl13coKcPPe1fZkmAiTcDHMqs5a/F1dT9x6f+HPHHr9BlAqU9dvxGIeRQfoAQ3lLM9+Aa3KtUmi
 4IHOWJXkM/9qS76rVCpR7U1EAPsn5CBP4GuNFDFzb08yXppva7VPFAUxFNchVpDJ9P7Ap+tOxK0
 oxfWbqM1kRQFO7SspcZEFWPgjOwug27gLq+Eo+z7Is8v/P+vMCv3Y1HPMPnCkZ0uRFDLZEsFi5U
 00aG6R1g9wXWl3P5T3WY9q5o0KA/z8IVJmnKXAScWOPY4mHXcaSHh7O0uIzPmcjB9uGcAdcQA2J
 N8LXoS8C/3onkb7dBzQ==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ac72f cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=HjORF-uA023Pm5YzAOwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: jZBuNhzZaM1_ABo8mIipQqyU6fhfOPNk
X-Proofpoint-GUID: jZBuNhzZaM1_ABo8mIipQqyU6fhfOPNk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX/NjJw87unz2r
 x5vNISrja3cEFp6NTmBiUBM9sklPPs0q79MFlSvGnNt0S1LIPe8yDvGcW8VQAXBiC2s+ghMltVB
 JSPc1KA10/5aDRys5dykQHtFXhOaBko=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062

On 12/9/26 10:53 PM, David Heidelberg wrote:
> On 09/12/2026 15:13, Konrad Dybcio wrote:
>> On 11/25/26 8:38 PM, David Heidelberg wrote:
>>> On 18/09/2026 10:40, Krzysztof Kozlowski wrote:
>>>> On 17/09/2026 12:25, David Heidelberg wrote:
>>
>> [...]
>>
>>> The change would be such as:
>>>
>>>         - description: Xiaomi Mi 8 family
>>>           items:
>>>             - enum:
>>>                 - xiaomi,dipper
>>>                 - xiaomi,equuleus
>>>                 - xiaomi,ursa
>>> -          - const: xiaomi,dipper-common
>>> +          - const: xiaomi,mi8-family
>>>             - const: qcom,sdm845
>>>
>>>
>>> The files like (because the dipper doesn't imply shared base):
>>>
>>> -#include "sdm845-xiaomi-dipper-common.dtsi"
>>> +#include "sdm845-xiaomi-mi8-common.dtsi"
>>>
>>> firmwares would be:
>>>
>>> -       firmware-name = "qcom/sdm845/Xiaomi/dipper/ipa_fws.mbn";
>>> +       firmware-name = "qcom/sdm845/Xiaomi/mi8/ipa_fws.mbn";
>>>
>>> but for specific devices inside dipper/equuleus/ursa.
>>>
>>> Would be that reasonable from your POV?
>>
>> Why do you need to show this lineage in the compatible string in
>> the first place?
> 
> Heya,
> 
> I would say for userspace, e.g. mostly the middle name (e.g. xiaomi,mi8-family) is here to relief userspace from listing 3 codenames for almost identical phones (maybe some fancy fine-tuning of haptics, firmwares interaction etc.)

But one of them has a 3D IR camera, and others don't

What if one of them has a different fancy-tune of haptics, firmware
interaction etc.?

I think it's a pointless exercise to be frank

> The facts:
> 1. all sdm845 using Android codenames (thus introduce one or two different doesn't make that much sense IMHO)
> 2. I would prefer product market names (thou maybe for new generations of devices? but only when it will be enforced for the majority of devices)

I think codenames make more sense for the individual devices. As
stated above, I also think that the family codename is an
attractively-looking tech debt

i.e. I would just expect:

- enum:
    - xiaomi,dipper
    - xiaomi,equuleus
    - xiaomi,ursa
- const: qcom,sdm845

Konrad
