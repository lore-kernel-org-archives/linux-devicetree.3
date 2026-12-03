Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301348;
	b=jywIRiKD2qB0S8RZ8crB/AGEk9zJugomgGcMXcPOC8GZ4fjNT4qfFmHgdGsK2eegDCio
	 p3UIk7QXqlzEc1oYcy+aCseRe2T6oRAE5yzr9WtYmLSkMwwXIb0qIyTiPBAxSJrh77vMg
	 ms7Q99PVyVbPSqpqBWeK7t74iJc7/Jux9yAJ1zwnoSlqth9hFAkCnB8m/SAIMzfjttKqR
	 Z+skYv23gHjVcZ0o9OQJM3H5mfSZNgrcHXzoGzdQRIkNr1amIBl1YTcHlr4azjmxJrxNF
	 TjaC6Td4YllIfpI3N6sXfjMi6YWgfu+S9ltl+MseMezbOBBl9vTY8JfZ964A7fP57wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uGTwJCBNimK+2iN1hCO/no1imIFwwtkHIpnXSf0M7Qc=;
	b=2TJr/ZkUhQSea0MMU2cbE8cBqM+ntsWBfqVbJanGP22UXJPbUeeX9aT1k7ACAFQTQOAd
	 N6NMNFqc5l5ntOWjd2QBxcraf7KTNyOGcaxgFDIx+3yQszKNKogWFdFthh+FrUj26NRPv
	 PJ7z/vCyZHARQdnneo2TujqXYy4TUGwVryrS9nPCVb8V2Ji4Z76I1xrk09spbUYfnSKnQ
	 AzOw3gkdBsHeLoDar5UXlZDzvgQu7DOWyxyRpKHzxnYJQTjrBC7UeA19Nw5iaHkgjoocH
	 HKNJNIZqvOWeBBrFQ5n6RCO+AJ8726lwmza+FEF1yUWw4uM4aih6WbstUBtLVqMWjqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIgvyMYE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fwIAHH+r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5917E606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5917E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIgvyMYE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fwIAHH+r
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGYYG192170
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 12:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uGTwJCBNimK+2iN1hCO/no1imIFwwtkHIpnXSf0M7Qc=; b=lIgvyMYEZGYEVJGe
	LMx2bTDT6Yl2IVDc8GmOP+CPqD/Vxvh8oRFd+vxCCf2+p/54joiByPx3ZtuWt0YF
	oKhmXiGkhKdAjR0JSFOnwbESpjV/k5Ij7/Llc7i041aBFqTuokdyzTmBIlz8JrBK
	kBjLYO0xW9Dj47ZCUQ1wgF0q/TQswJJDXp5EISPA72mOkNkf2NlgiDLlVbYVpV9C
	kwAPpu5kB0fpYDFI6BhMbLl9wKrQc7tnikJrLzys2uCkTtDGjQA0jnk0TcEoYKV8
	BUX+b3YkcPif7MU/udMkZLaJkNUhtJJ5KmV6T0WAatIeMPtowCgzRiRZ9XRXsV87
	kOatjA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrku4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 12:35:47 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f14314e32eso34407195ad.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796301346; x=1796906146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGTwJCBNimK+2iN1hCO/no1imIFwwtkHIpnXSf0M7Qc=;
        b=fwIAHH+rz1vtBuFLmvLlKfJVKarYPD8IrEOVrqgb/Sr2hnnPSiFAd7u2mXN/4Y+/ur
         e+z3VXBQhOtXDddaVfVD1SQLmnoJfj4RkeWx+NwhAzS436OrEN4MzUnwWkYFkec8k2Av
         WecspPUmxQSUX05b4/cLSBP1JxkJGft3X4c+Lb14wH4PCHCq8ZXEut65O+uxhccjuSv/
         TfC3rTUcn/sr3AovrQJ4pk/pjRN0I9Np4C1MOjYEiz1KBSvtgfHUj3DFjgxaIybHrVVS
         HDy3sIjDCnBEmsCzOVqRPCNnHK89ltygSfg/rzeJRH26dKofhuAuck3YgDM9V9VY0Pm+
         qONw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301346; x=1796906146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGTwJCBNimK+2iN1hCO/no1imIFwwtkHIpnXSf0M7Qc=;
        b=AYnz21MEg4GU5cx5Kn7hkNtS5Is6GJp2JryY31HNvj/MGZZbUWciZwDvk4baxExVGj
         rPU36QkPgDcMAqqbzt9CmR+gXlzYPww4aXwn+dUb3gctlrFOQUDyfIlNb91kgsW8ElTP
         lT/gxcdmjmN1Akj3C8Kd8VloC3bVXeaoDgAAhxdJvEF2aXSChsRSpTJ6oTksuMO6zL6W
         dAFfS8SGMWsb8TXTuLIC8VEBN9jV3VIj80tUGy8qjo55+qk9CC85E61XGpTRIQa91/e8
         XJnuM9P4mQfQQkRCKxPuu8BOz1Z9OZ9NBL39kj5tyacp1XAo1lOhEv0UYyAtsT4qEVEj
         FnQw==
X-Forwarded-Encrypted: i=1; AL+hErEBEJaRtGtDTb4sqs4jx8lV2/qu1YtGF2C58Ri2zSFTfWRxOuVHNI5o93nbvigz5rzGyKnTDxpUAw35@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZYvYU9o2VcOBvyQEXbGuv8sc1/QXW3teBsjoiMbCCOm5vok4r
	0ArQEIFPYf61Mnei210sTy6zDkVSAb8fscuw9Mi8U+c8HI+AbJptosgxgkfn1xwga1QqYCKgRTr
	v7uffZD2eJk2PNkyCC/b4ipNkLkfzPieTAY0cCE5PXFOTuc27uS+TWMT6Uy9n5i2N
X-Gm-Gg: AZFdTZfva4+cwDA26axqTr/kqPGZ4K8ThHkxtSE6MDiJSY5fzTljPrLEOTTVNPiv2zu
	pgariYyG+6NLInuJ6wbrjMnjnerarWSvTnbXnELvm7k+I8NHEkkIE7HYuo57JJde8vdOoZ+ptD0
	eU82whS4XU2JovzVg7aeKYkv+Mf/1dfOq9/oxdNWvETV7Kos3lB2I3ZVBhzP8nnu/17STE04OrG
	UbG0HHBAD41n3A9wucBVh/qaCSdg+42VA4jpuD9hNLwCNnWN9rDsEE/uEgHcG4RIucJQItp0YtO
	FiU3QU9canL4N35McsiIq9gTBEmTu9GZIjd9girxBhCQO3u5sDd5XIUW7mD8Q8dU/8zUD77L1LF
	17zoo3SjnknnK0GFE4xNei7KgBwXs5zwhwgx2lf5Ul2t1GQGcPOOWyiZprrAOSvxx2y1DuAIozU
	Y=
X-Received: by 2002:a17:902:dac1:b0:2ef:f819:3aa1 with SMTP id d9443c01a7336-2f03f1f0a26mr488296705ad.56.1796301346008;
        Thu, 03 Dec 2026 04:35:46 -0800 (PST)
X-Received: by 2002:a17:902:dac1:b0:2ef:f819:3aa1 with SMTP id d9443c01a7336-2f03f1f0a26mr488296405ad.56.1796301345513;
        Thu, 03 Dec 2026 04:35:45 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04a49cfffsm210992395ad.46.2026.12.03.04.35.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:35:44 -0800 (PST)
Message-ID: <21a0c63f-991a-4fa7-9ca6-ac078b7efd95@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 18:05:38 +0530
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
Subject: Re: [PATCH 0/2] arm64: dts: qcom: Reserve hypervisor-owned memory on
 Qualcomm Hawi and Maili
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>
References: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-0-c8c894a2ef68@oss.qualcomm.com>
 <3eba4e2d-a005-45e4-b85e-3efc5da19efd@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <3eba4e2d-a005-45e4-b85e-3efc5da19efd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: zmARrO35EQ7QpglGqtRsFqC_YhWDCQru
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX3Vh8TT3yHmnG
 xtFyLTQL0okJLj+RWYMMz9ITlxg79hoUXkOlH/Lpv2Qs9vzOZUubEkXfAwSBaGgiZdy7yilvGEV
 /PjewZ46Fwz1l9lPoG6PEnUAZjwmZWI=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b116223 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=hD80L64hAAAA:8 a=TB2GziMnbc-peSqWYvIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX0l/gVAc9pE4l
 3Eu791lKYhb2ZvSM2zaxRMaGm31DoFxn0cSKHORWIc/TGqvu9PArbc09SF5aHdHcNSID6h1po4I
 nzbTnIpoCpY7Z1OCr6V/CCFfhWaZwmmIJjzcuENaTFgtWekjm4tKHYUtQG2CUXqFuefzNHsj0U2
 U59ate88ARx09QfDhTJ+tGeN49yUlXqn20K06NWKmsrEwoyw8Ip311ScYha7asCmLgWFP9dMAHK
 mqcwiRmI2msKI8dBFlD2E/vLVwenbFHeQZ8QWkcsAYLrXaa7t2dY+fiU1hZPc8ISAiJyXuTCBbA
 68S58YzlRnp3XHAlopcBdCMEzuVPfUJ7aLq52EvCGt6n1Al71Ok7qS+Efsf1MWVanf5rVazN/Wb
 So8BPjeKmBso+7HZL9AuzhsgQb2vsOnux2ju1ZtrTioh7sdHWfYQgNBwbPUkRIHCUa0kuPd+Jfo
 ZxXBLlcajmZd9Hd04rQ==
X-Proofpoint-GUID: zmARrO35EQ7QpglGqtRsFqC_YhWDCQru
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030050



On 03-12-2026 07:53, Yijie Yang wrote:
>> These faults are caused by the kernel inadvertently accessing
>> hypervisor-owned memory that is not properly marked as reserved.
>>
>> Add the missing carveouts on both platforms.
> 
> I'd rather not add the hypervisor region (0x80000000–0x80dfffff) to the kernel DT. The firmware owns that region and already describes it. UEFI leaves it out of its memory map, so a kernel booted through UEFI (EFI stub / UKI) never uses it.
> 
> The crash only happens on the legacy ABL boot path, because ABL builds /memory from the RAM partition table and ignores UEFI's memory map. A copy in the DT would also need updating whenever the firmware layout changes.
> 
> The same crash pattern is discussed upstream here:
> https://lore.kernel.org/linux-devicetree/29cfb3a7-81c2-4c52-913b-cf72e19ff0d8@samsung.com/
> 
> I suggest we boot the kernel through UEFI instead.

Thanks for the explanation.

I agree that we should not duplicate the hypervisor-owned region in the
kernel DT if firmware already owns and describes it. I was hitting this
only with the legacy ABL boot path, where /memory is built from the RAM
partition table and the region still appears usable to Linux.

I will use the UEFI boot path.
-- 
Regards,
Nihal Kumar Gupta

