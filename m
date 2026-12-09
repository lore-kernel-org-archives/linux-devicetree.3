Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795756;
	b=gCsp/w2CPa1a2fw3N2vpk2ykJnTUnhBAwNZmZI6rfC++76zXEGq52CjZF97xSNH6To83
	 YxlgnYLRLfENXL8dimjHmmm7FeDAhnz116qPEYbCy6HO3r9BiFmosKs0OzXz3Zhi0Tbc4
	 4+BT4TxJK5nvOk3d6u4mBlH46k9NiCWZlw7VWJDVuMOJIX1YuO0TKKllkIPNQPmo3cN8i
	 /yg0Q3Od2uPGvZ/eqV7M6HB1PXBRr0nlMlKSjMc6y1YQcy2X9Iqz8wiyNe+OyYKWhOXH7
	 K7gSDxUx1dUqjodhDKtQkVEbifN5vyXMnzH2cgKcu9EQi0jHulKEYQc0qqJEDRkOn9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=;
	b=aq7bFufyEkIccpqn7KKCcaFj/81siJk7oxQV4OzqUQDqSFgBzwhKX6s6xokHIhtOiZT8
	 oipFkNw5J5sjPrNS8kyFTsYnAhWfln+BEHA53KdQVPhXPyebA9oNDzR7d61dFzqdGnftk
	 regMnM/pvnv1e4OsLz6+sNr8BO1Ft3mRTUkdzcDalwbHEWt3OBJa2OXhUwBcC/UrJ3qWZ
	 p/zxRfjtvE4Kib02Ijsr2EMl7x3EjaJuXivhxaybFpM/yzEGkyMoBogYHm6Y+D6OzF6du
	 NaYI+1rmIXo3mWzPlEkRmj72GQ0JT5n9aUaViFWktWLx6ylHZpin6nH+jqr7Mq6IRbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UH/j/anM";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bA+A1wyd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33F8606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 05:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UH/j/anM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bA+A1wyd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B948Vjj3771336
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 05:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=; b=UH/j/anM0Ra0nGRZ
	ENEXJe2zYC/1TnutD+NbYZe+pCiE8VEfmbTjtbHEfr1DWioUgCM1IcWMwYMQFwRp
	OyY3qQez2YvNG+OhED2OE+UJSjnfr1UUQa2p2M6AMV5FB9uIQBjW4Mo+mzDyxLOL
	LhwDlNzzOO2qhR1IMH4EptdBUWgDPaoOiPRTa2DLwDV++Nz0Zv7DMx/hkNWdPLnD
	866gZX2FZO7ZZXzxtbzXU7a0ww7KBzodLgND2wTYQFOBJMCbmtlB50TRRgWIt+WX
	w0yFrqPHlM/Xr+qLRBhZrvvIOHwp/KYUQtAUBNFXQ8JvZ9BK/xoMAbdjukWQMpvE
	eTOnKQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres9vn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 05:55:55 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0a0afb55dso1171765ad.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 21:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796795754; x=1797400554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=;
        b=bA+A1wydypRmjSc9/5+86QF6as0GCuGrCxIPvYlkK+BSRdqA73X4xK5M25HB/SXH/1
         LumcHy4LB62VPmgFUD8R2ZvgVNdNSUSo9nOXVqC7v7HOC/9vaIr5JmFD9l9pmYRaOODu
         b4xI61s+nAN2ycaOkDCm8H0pROtfl2sMZCq/fgSw7O+v16Spx8huOHxLreip4rG4z9Nz
         PKuX+sJSC+zo/vwywEM9k1poBaqjpP4tN+Qh3m4lXojBVKn7xBttC1iwMeGIOdX9b949
         YD0MNCwu/l0F5eg6TlAxkaDtvHP2Hp2ILFIkAJgQYMLDcjq6xrYlTOpOP8rmpyh9l5ao
         ieKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795754; x=1797400554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=;
        b=McZcpitZUT8eCX1Cwmw+Yt2Vqwax9Nx/IEnFWRgNSWtiTBKQZ0v3Qs8JtZuSoctYhO
         dweaqcE9ivB7Zu1NzkcPMy2LvgpNQF8AjmRjebR6qWB3toeoR9uMmcEjwwIjjSE7l5m3
         vHbc3AvNAO+hjFMhbmCC/HEWDndTxGiPbccphoRki2OmDNYSt8+jxbQG7400bg7LW6J+
         xwVECXiNV05sGIo+Ua3btuVIinGesZWCW57mJElHZdcEPCJsbAmI4FDGKaz+8UBJ7Fvp
         X2mSyD4rC8eg2h1JAjkyBSYVNYFrRhsQZXoSka6qZr7HD04frFaFgt+UdP5CQehU7V6f
         lfkg==
X-Forwarded-Encrypted: i=1; AL+hErEJ58k0jNkQxqMYxDgUWCdXov7S/EgZ2D+VMP/a9J4buvO3k/+5kNayKWf0zmAbl6SSlSD7xjHloYwD@vger.kernel.org
X-Gm-Message-State: AB4q+uFPtzKbIYV4+41kjpy2gJnD6EVzhv8mVYleAqLLipUmQ056YoDQ
	8dxENvquCIecIJBjY5ffTHRzkJW4/QEhqjC4J7sy75TY5+jygLxnlO/8u5S4l6PoLk+lY95u7A1
	t/LWNA3f7dVmp01qORquYThHbh+T23fyBaosrFHs9MRC5zZNjqN+wkABvbOr7ijQe
X-Gm-Gg: AZFdTZdZX2fpj/aDkmPOB1TB/zlUd9ylwWgW7vtyg1XtoUoLoRcKayqaaGF+8GCD58/
	rOuhraneDk9iCOx3dYgG+3t2vHs8RUXlA8fNmSmXMee1jR1ZmtVOsfqss9v7mHSA67ukcMvMhlN
	rjTDkMxHrkHcekiEq3SEtZ7oWfdKdorzQl83d0aJEe7IAFFPNCAEFudUnB0qS1+6d0xbJ/nHJzr
	G6Z/g2170pR+6HHM9JY21p6ZvtXOi4Qkftbp7dJMiHlE8+pdKV0GpTbBjbg3A7X3qx9Fhm17JKK
	7aW3U3WoGiWdcja2TuyfTSKrjjCX+9PWmQ35dTHwQuxaHWkgMSqR3qB/rCKNzDPewkP0v5rtyVd
	lEgs+j8P6d8suaXP1Oubbl1g3CFBimZPtFlBQAzJPlhqh4go8qT36X/h/KshV5bl2yBgyW6lv/q
	o1MZ4IIUOsyTtaDWq+nNzgrCVy+KjZR8RK
X-Received: by 2002:a17:903:184c:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f438e8a6a0mr6140535ad.0.1796795754424;
        Tue, 08 Dec 2026 21:55:54 -0800 (PST)
X-Received: by 2002:a17:903:184c:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f438e8a6a0mr6140215ad.0.1796795753914;
        Tue, 08 Dec 2026 21:55:53 -0800 (PST)
Received: from [10.110.97.41] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c334798sm8357135ad.5.2026.12.08.21.55.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 21:55:53 -0800 (PST)
Message-ID: <5993fd9b-4570-4d20-bb9b-980ffee9e785@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 21:55:51 -0800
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
Subject: Re: [PATCH v3 1/3] dt-bindings: media: qcom,mahua-iris: Add Mahua
 video codec
To: Rob Herring <robh@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
 <20261130-mahua_iris_enable-v3-1-311fdb15a11e@oss.qualcomm.com>
 <20261208154126.GA373793-robh@kernel.org>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261208154126.GA373793-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX4KxOtTU1WJGO
 i6XLdx/prI1FYbc/opH5jFDawrGnSnZ8wos2YRGSHDQ60UN+R9pMD2JKa7u/UxCFUcE2diPWziO
 bSslHNBmoqQrvJK5T5BN7l5/nbI+ZxA=
X-Proofpoint-ORIG-GUID: Pa_VtbHtiq01JYO1kSl7tVCp5Ga86kUD
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b18ed6b cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=swvzy3COHgrqm_aUyRwA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX/2b2dBgGskYm
 FcJPTBKqYTUZOOFEY7+dKmXT9fCwob/olj0hxMJG3JkPBCz0EeILPH7cE9kF+wWUmxxG4jXoRyi
 siw21faGIL8nN70+wRlENtMUxTL0qbvWQuCk3vwNGjou5zFZqv+rYsx6R2wb/MafJ02cinGSJdN
 UcJP9PD2IDzWU3n0IEOoP3tJEgEBDBIPdNO6Hf8YdrNpDu+/6LJ5Y0jVELkjlLhuf8ZcITcL7Y8
 DV+AYZFw4JyEL1hc0qHujGB2ob1e7+IhVrt+boM5vcXwmNMoeZxRnHX38wsxC+0YcMZ4pBdkWT5
 kl8nMyErkDM2icNMJsnsfJiiktMHsJ+kMiTa41OLixrZKZW1+ZlBOsOJTWbznHZw3GyiAwnkmD2
 L8kvFlJ3YqjYyagK0XQszWBhaUo7VXZ4VQu/KVlyOMODjYUKc8zv0V+D4GXj7vYaynHuokBO6hl
 n1tiiyDQjLSsk2E892Q==
X-Proofpoint-GUID: Pa_VtbHtiq01JYO1kSl7tVCp5Ga86kUD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090020

On 12/8/2026 7:41 AM, Rob Herring wrote:
> On Mon, Nov 30, 2026 at 04:00:16PM -0800, Deepa Guthyappa Madivalara wrote:
>> Add a devicetree binding for the Iris3.9 video encoder and decoder block
>> found on the Qualcomm Mahua SoC. This is a single core derivative,
>> leveraging most of Glymur data with the clks, resets present only
>> for vcodec0 core.
>>
>> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
>> ---
>>   .../devicetree/bindings/media/qcom,mahua-iris.yaml | 200 +++++++++++++++++++++
>>   1 file changed, 200 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
>> new file mode 100644
>> index 0000000000000000000000000000000000000000..5a96fd4ea08422daf3eb0fa832a75a4994e86ffa
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
>> @@ -0,0 +1,200 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/media/qcom,mahua-iris.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm Mahua SoC Iris video encoder and decoder
>> +
>> +maintainers:
>> +  - Vikash Garodia <vikash.garodia@oss.qualcomm.com>
>> +
>> +description:
>> +  The Iris video processing unit on Qualcomm Mahua SoC is a video encode and
>> +  decode accelerator.
>> +
>> +properties:
>> +  compatible:
>> +    const: qcom,mahua-iris
>> +
>> +  clocks:
>> +    maxItems: 6
>> +
>> +  clock-names:
>> +    items:
>> +      - const: core_iface
>> +      - const: core
>> +      - const: vcodec0_core
>> +      - const: vcodec0_iface
>> +      - const: core_freerun
>> +      - const: vcodec0_core_freerun
>> +
>> +  dma-coherent: true
>> +
>> +  interconnects:
>> +    maxItems: 2
>> +
>> +  interconnect-names:
>> +    items:
>> +      - const: cpu-cfg
>> +      - const: video-mem
>> +
>> +  non-pixel:
> Nodes go last in property ordering.
>
>> +    type: object
> blank line
Thanks for the review. Updated in v4.
>> +    properties:
>> +      iommus:
>> +        maxItems: 3
