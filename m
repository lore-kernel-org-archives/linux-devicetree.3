Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941642;
	b=y/hFiZSlkqnESkCKkBz14COFhgDxyDFTxHA82/yCEzBg+JVTL3XrZRgXmZqJYWgl+uq9
	 BF7JBTPwznQZwOVAidR61YATF9UumFdPKer14JXW2mp2KjQOJZbRGTkuQ2qrJprIxNM8T
	 /23gmr5WCmUP8Rs7Sk4fTtygQlNmuuOyvO1XqnbrjrfrYresi/I6C8lrLAY3LIZgSn3qs
	 awgs41cl3y9YYm/k/Y/s1Wyn04B4sgn2jHpq/UM0K2BiMWxQzuyVop3hQNhjdqPeeHZzU
	 D0Q7VjgkBiZfN0oYM2qqTa3LTlegrrw0L8wHY2DsooEvWUSV8X0l4kR3SU5YrNb44GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
	b=NEcyMtMwjDpo+ChzMT8sGJtLQCV7NTJyfJW8VE1R8P3l7XxL9YvcI+C+3N9d48JfLW+m
	 ftFXrlh3xY97LUQI43K0tjqhbIenRso8mIlYpmwJxpRUy8X5STGkQQT7OtqwzUT6xl8Mr
	 MA3n/704oymXOILdALm3CGaH4RT7tU6408gIgRNjKGJctlp+qaLYMJ663IeGrQmSC6RMW
	 Oa/JcEL8E+C5XCfzV/wZT55bFzuNXctkbKWrqaRSNAm7uZ6NpNKM//frxM++A8mGAY/9A
	 dqcq0TOZCyodxFt3lp7gNcF9Mp9F+E11qCcu0mc8eZW5bZlxlif9gwfmy+XyUyrRACA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+gegeAo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IwiFa6dl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46037606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46037606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+gegeAo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IwiFa6dl
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9B6X61076128
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:14:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=; b=R+gegeAoA8XC6nLc
	jpxhQafsleAmcieoYrx8UkvG5ylwy/TJ3S6NO707GjG/x/GrlTik1m1XJGG+SKla
	Np7bhBXiApOuVGq4vZW8UPD0JCWlqRRD1FYhs9SnwwryZyDv55moxTJYLv1Op8lJ
	8r9tP3cRVeIyuskaQAtq5ERotqnRh7GZwTkCJxS+SbI4et+0nOto3VZ1Tg0RunmE
	Cl1mU/pbtUZgaUyyhGMmdSownhVE7xv/pDP6ZaSSp6NCuUccJ5HcXVaWB1DfCyb/
	yVe9pkB983rWNoefy+bveV70VcqDOXzTyThUxTJVdORAe78ZEjvSW4UooeUcWBYs
	LMH+5g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0ub717-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:14:00 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9308eafb465so118839285a.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797941640; x=1798546440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
        b=IwiFa6dltAhHaOKyN52wi1fJqQyPlGYvwm8XXM3BS3fXeG2EAAIdl1VoUIMJe/BkNo
         CeZCAqS5yqCp7pOLYtdTmc+JQhY37KqiIH2uwuB6BTD1HBoZUIdVDtTmD70UZYqXttS5
         Z3SvEMqtRKgwoLI62GXlU5E3Ce3f84jFZmDukRX7x9X3ABvL+5i1kJ29x4gK8qAKBfm4
         WVMxxWf1Ka+6tlD5cZVmWi3GlfGy5nVIXcCUAKVabUQMCEkmdQ7aN8tsEY6PGvYak4ws
         B9O4eN7CoYjraLpGQEgNuVkXGF71ms5qj74MWyz0yGyELQ3xx9JUs38beae6wa486sSS
         78qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941640; x=1798546440;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
        b=Dfbp7A0dgydyKB0Wrn+U/XF86BUeajRDjT9oKla6/1sX64stu3vFN49t9nyRKUZ5Qc
         3XFRcCmcqL9okHbndavM8kFB9xSJXsJ7OIkS4uVO8D3nPYaOzkwz326CZBGJ+U7PvEw8
         OxoQGhwqLYEFlW1A6hJU0PmqoZ6ZKAWlketf4WCERJO0EjHRnspaFHue222kegcgpMWS
         jpWqBFZfXR2NtVCRtTJ1nnYqRcxWKFg1ufj4aMmfMXs09PiTG4iRInhLjFP+5fxNGYkM
         S4Y0G+oWP/9qI6DSdy8qRRRzOraPI3dDZO5VrJLw9U+Yy1Uep6DB1aH5WqMRdlVXY+uX
         hkHA==
X-Forwarded-Encrypted: i=1; AL+hErHBiDRu6TonHp7V2cLdiG7zWor5asTY0iKsBKpZb2lacayUiBLj4FlQ3kNZ/5Y/K7uSzUBSaqhuanGz@vger.kernel.org
X-Gm-Message-State: AB4q+uFZkq8vPGidH7Bd69269r/yDR/vKAAqchDRbV8XtZawryJmKQya
	5uJwg053Y+klruJrbYCEd7wLsw2CcDM6Aemg6rsZzqCpL1tKbbSR/Qzw4OTpDId313XM35qUnuv
	1DixNNah/JTU+Gipcqd3bLRzgLmQz6netjI3QRAyWuVoEzaifpyg6jUvclUpqnxJt
X-Gm-Gg: AZFdTZcZVl8JqhjL311Un2XSaxrXz9dO82eL6BIq/n16Ph4N+EW+obT0UMwkNk8J81t
	c9zjKO5zyaHEXtHL0WKaa8Y1jmjOGEvBdenjfKVlh0ZT48bxBw2xj7qFkNeh3heSaizI+lBal3x
	UkvTAaxUMtIVgeB6UosIucBUvYE9pi+k8Fa7sT0x7pCILxdPYwEBlrtYyyTPWBq8RPVnzvaAHCZ
	lqmLamvDFpCksd5W45kPrFJMLCkMdGvnN+CJf0KH0lDZhs32gqdsZFnFNDSjvEh/3EiK998s2ht
	U/NezYeD1cTUwnKPWXTitUiUu87CmTH542EeAQQNeAZFCjTsxSCQ6JG8m77mz9A70Amx8MMJAP9
	2ezncJNBn34X+nAG7kbLFZI8X4J6t1kH8ii2Of11TFa9KXzpwXNTvvb8Ze3nWA6t9Z8J0fHxaQv
	DU4hGeK3BW3zt2L7g=
X-Received: by 2002:a05:620a:a20f:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-9562c9b8e98mr225855285a.75.1797941639442;
        Tue, 22 Dec 2026 04:13:59 -0800 (PST)
X-Received: by 2002:a05:620a:a20f:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-9562c9b8e98mr225849185a.75.1797941638672;
        Tue, 22 Dec 2026 04:13:58 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm219596275e9.4.2026.12.22.04.13.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:13:57 -0800 (PST)
Message-ID: <16bd7c8f-31ee-4352-b47c-c93192df0151@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:13:54 +0200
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
Subject: Re: [PATCH v3 02/10] dt-bindings: interconnect: add the Qualcomm
 SC7280 Titan camera NoC
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org, mchehab@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
 <20261218141704.3506896-3-atanas.filipov@oss.qualcomm.com>
 <20261220-spicy-loyal-deer-236e2f@quoll>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <20261220-spicy-loyal-deer-236e2f@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: i7813KVjpSOGS_LSb_n1ztKArutSTh4U
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a6988 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=iLfvnFTTotw6X-NzCrQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX+w1whAfMJokW
 /hovWhiWGVj93c2jcuQHKnBQJ43c0BTpP4ctgVlOvvEscfse2ojIBmjHu5whpp/FE9cUlK6thR5
 w5mTspD51Be8ZTcrzXIHVQjgo8dsZJU=
X-Proofpoint-GUID: i7813KVjpSOGS_LSb_n1ztKArutSTh4U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX3Fo6r4Yy+WaA
 YgmmXvqPcgQ+w2/g/hf3m33+cns0OkUrjpbpLqdDBRZasQOB+tbF24bF8wTlov2eh0GRdfW6ML2
 EXsGLgxnag9rATv1f2LZFctGE01C0a83qEcWRtq2PG5DUSXUyObafrqIZy/IgbqmITLma4l8EQs
 lpBz/EKxW+f8kyr12uil0uTNxJQmf1dYNs9EfZQDpOBmWcs60w0+VnU83dy0NiET6BXM9qGcRrz
 xGjsJG0igQnhpjGkYf39m/3JJODS6YmVdkbWpJD483KO34nMTlFE7+WKlrDj/zTL/WPS1V5jOkN
 VUPBHSFU9BVphQbf9+yXJu2hdaS6UJ3BfUJmwKsbW9wzn3uUAdh1LZxxDbK4Mnj2RFy0yQWREel
 /iQzfDb2BhNAdPIbsOkW7bq0m09w9lLcIpOy+MKVvMUBIYYtZzxPOvZcHxpZX+I33YtFlhiRTBw
 TVRZ/h/gAjpe8gdfRAw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220032

On 12/20/2026 8:55 PM, Krzysztof Kozlowski wrote:
> On Fri, Dec 18, 2026 at 04:16:56PM +0200, Atanas Filipov wrote:
>> Add the Titan camera NoC of SC7280. It is an interconnect provider for
>> the camera clients, with one node per camera NoC port and one node for
>> the camera AHB path. Compared to SM8250, the camera NoC registers are at
>> a different address.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   .../interconnect/qcom,sc7280-camicc.yaml      | 147 ++++++++++++++++++
> 
> What is exactly the difference against other file in patch #1?
> 
> Best regards,
> Krzysztof

The schema differs only in the second power domain. SC7280 uses CX
for the camera NoC clock rate, SM8250 uses MMCX. The node IDs in the
header are also different. SC7280 has IFE_PIXEL_WR and IFE2_PIXEL_WR,
and it has no IFE_LINEAR_WR and no IFE_RDI_RD.

Best regards,
Atanas
