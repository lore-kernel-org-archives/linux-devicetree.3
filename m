Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501846;
	b=QgVFR0YDuAwCCT1XJ/ajBQc2Nk+uSWMFaqeLiZdGOm6jCqE2VAvlSi8F7brLFxuT0Su+
	 br9k/PXg8ibuUK9gPGzPNP2eDD3Iddgid6PlKh7cI1h4YjQRHyLb70qpUFKsNCC0zDahE
	 ON4fk/lpRQzHXmsOaH8vFFN5ezAsKYJ5PP7lqKK267BDVLmr3rC20ALBvWi2qqUddAo/l
	 eo5fDwiQ/xdF51miaGiI5P87UPvkDeIfQtxtLXQxf9MtVUIsUQW1xe1XrdjrAu75siwje
	 N/IQ6wjGVR36YDphXfgrR48yY72T5ouWChRyi43kI6r0ZrXyAukqbtZPIwPpegIkzxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zPW+DGSzWSFaXDLeChGfp4djnWaHNn0jcNiucYL/d7U=;
	b=VcpG462Ry0IwSWnwVY8t7UM8N4YINq+tzHNitqNmLNr3z/Bnp/ocy2EHX/ru8dwpul6h
	 WkqTkRQ3FJbRTnbNCE6qH9j0BsfAJ/Dr/AfHkYEJFW0dHfndA1R6oPFYsypuantgKWpls
	 e/UI9sgZMbkXuC1R7HnUrvqIT9wSZXIThvWMZ8GvvAjUrMGTDP8lZ99nveS6pUXfkcVd0
	 UnHBxQtnnNw/jJ30UDcZzMR5pmbCg5PdzYTTnAIkvi/iLgUaDu7dXYIO2o/rpf46Rzr1o
	 MHSVQ4oml8h77D6YrkOX1uJ4LFNSqUgtsL56ETHOsU+NzCzgj57cDIWbmDAUUN4GbZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kBvtAEQS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjZUDDVN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C22E606A33A
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C22E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kBvtAEQS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjZUDDVN
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bwwr4127806
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zPW+DGSzWSFaXDLeChGfp4djnWaHNn0jcNiucYL/d7U=; b=kBvtAEQSAx1BFUzF
	KSrI2CotKM8dYSm8+tDA+qTulAgn9KvxYolpxN0BMnB6N26IsMf/YvMCmMnbIPlU
	hKKpyOLHRkV0EX0A8dg7dMuO4cL0WYPTursUge3zWNvIh7i7aQ5azuoMZOEO6J6Z
	ZDtf+UXrYaZM0OWVSmznIm7NdQaJk99Qm//xnkWfcaAcjSy+X2ujV0v8I6qFAMxM
	tOHxdoF837JFUJn/6l2Zv+qZ/pniPBW4Wj54EfOhO3k4l7/a+oQtCt6FQEJbxIC3
	Gla+yreZnD+fd9HQQoQj1T5wQr4+ZXZsVFIZ7oG3+T70Mcbkrs0qG9twhU1pa4n3
	IT0ung==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rksh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:05 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso1324341cf.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501845; x=1798106645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPW+DGSzWSFaXDLeChGfp4djnWaHNn0jcNiucYL/d7U=;
        b=OjZUDDVNW8wXhj4cT8UqdZHjttT0aTayLeUjAAeWsIO42RndHeWJUh/vAkjqz/Bj8T
         zl3VgV9wksIwQwFz2uKCXVbuzU2g9K7b9iLMpJXrQuktd1ZpnEdP9o5vWyD2ZEDEn3Sf
         e/0Fmlvvezkm53isPAxMsKWI5e7XJGdmXBbGjKop8u0XTNhZ6PZ8EEL1Q2S04Ugdtxz2
         ymE6M63c1kbeU5AKavdL5xcRmOX+53jE0E2NhicGAQDMgBo+nCe8PuktXX5/geovwqah
         e95pGfj/pC5LnVd7NTS/gq8NhB75czdcm6HbpQW2nUkqcCQcHUO18NGD7uR1MuLK/6yq
         NsSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501845; x=1798106645;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zPW+DGSzWSFaXDLeChGfp4djnWaHNn0jcNiucYL/d7U=;
        b=nwzIMNA+dkC8StLDLfe2JSsk/nFffZCXXoCOV1SjXxgAWpMdWBfgFw25Vh15pq3jHn
         1g/x+W1/i4TOhiZFdtp6sJiEUx1EYknplQoPkNK7np+JMl162MYHh39xall+hZsMfFcU
         uLZtDkeVFM0t4brXxfg1ZeCWnqDMr0UlTxCKaAhcPATg1lDLXts7tzN3acfjFdOYu1Cm
         7MI3sh6D6r5Ac/pr0pyK2cVPzoi60YwKWkx4YBawAPaGZrBZlVseGCDHMo1QAOcnFFF5
         uGlZCBGzyIvuYlJEJkxMRvSjS1jK3bXQe+4lGiIwpkVM5w9idb/jmIh9JOaiDJcA7d2N
         igVw==
X-Forwarded-Encrypted: i=1; AL+hErHcifc65Zo4hwHUb1CmXghMyvYEc/30fNTF7XtTqG7Coli7jWKuQZzHI12WXE6nBlNLbvAL35Bisbsa@vger.kernel.org
X-Gm-Message-State: AB4q+uHw+OGeCGTDfaWW8fIhrnLyAa+8W+WFv/V+vvb4/ExwUMpkrk62
	nT7+PS9ZH2yo77ulG3rongrfr18zlR1i2YroGwiPbeBwpGAzvkjFJARF9UrMBKGZGJCUkh0jfPd
	C2YOQ2rkFyPSL74igrkwGFpajOpSQPQJw+PpiACtZ5fMh6atPy2Q9ggWmtXeS2fMD
X-Gm-Gg: AZFdTZfk55DmoUkcyR9DIAGjiAH4GI8pJre16ssBq9+fDt9FOCvB57trUgFvi1PzOm2
	zU7RaqTcRXJwuC8dazVRSjA5evH6MpDA6t2b5Rsry5Xyay82rFOnbkM5KXBjJKrmOwko0UYSdPh
	wNvXjgiE7hYvFUm4xif/uTTO8oPqU5f4UpqMx8P5caMC/KRWTNfbx4xj0GfD5s25PvqNFLcapR0
	1VbRKIeRGdseQ+8m23/PYmuG18UD1lf7uXuDtDs05jW25wMozCzNFxRnV7VpWXaIlNM8cahZZlN
	Rn2+s2xLBqvPogx/0nCenUXrhQZop2fCJcCIUn44gcnRz1VIC41WAuc6DfXMfJiFuTtdMadIgQA
	KMJm2+8pAoLyZtmM4iU9iC1I5nbkGzhe8JxZ0n1hsgBTD9Rf1jk1sa6hkyvD0C96vLFKAl5Db7O
	pk6pQzUg==
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr20369481cf.3.1797501844590;
        Thu, 17 Dec 2026 02:04:04 -0800 (PST)
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr20369041cf.3.1797501844091;
        Thu, 17 Dec 2026 02:04:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567895047bsm136038266b.51.2026.12.17.02.04.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:04:03 -0800 (PST)
Message-ID: <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:04:00 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: add missing Iris IOMMU SID
To: sophon@radxa.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        David Heidelberg <david@ixit.cz>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dragon@radxa.com
References: <20261030-sc8280xp-iris-iommu-v1-1-1e3fb8562b3d@radxa.com>
 <e1d97fe8-3af1-4429-978e-9f2ce59e87b1@oss.qualcomm.com>
 <A31EF798FBEB36C7+17454013-501a-429a-8918-1087baefd339@radxa.com>
 <8771620c-3ef4-4d8e-8c7b-cfc7681753c4@oss.qualcomm.com>
 <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: XhI5ZgJYj66qNTgO0WKoLQ2L5PcamcLB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX6Hokncnh5A5d
 xwFDsRfXuUVvCvSbaF0aNaOJ7gje6khC/VaBrKvuZKMLEY5DJE72CPZ0JFM+WBiOxsNA3zo+oWY
 E6DNJ7+QSM+KM9yPScL0PNbPCAKsolM=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23b395 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ksxQWNrZAAAA:8 a=v_iMiq4B6vuxTWRpY4kA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX8nDp9AYYvIZx
 HuOMTnoYZFZgwLhOdJIGVyVYaDi3H6a+pmRRDQZxcYI89BB50CmF9Dl/vQwDwPLfhPWlct/Ezyf
 jny4IlVEjnZWqusQsl5NH9bIgD0B+d/8OzgYNV2sq5FW1Bt73PbACrCpudcyS1AIgz6jnBOF9fH
 qKh2pCfPZoEjAdahdRH0HYDMTmjD8UrYPRIcQfuwvNWr977ZKYKQe+5euZ1M7RTQXoRnWEct2qv
 cFie+pPVIOUotRD4Z138F/XulkCSdC+R3E1aZ3E5ZGRmTtC6O/2HH8bcyqXcWaHfHYgRqNDf5l/
 SeniBFMKc+Ij1SJQ/ahzFXSxBEbgz8ArsgftI3tfoOZrO0YlTC34PuDYqTv9kdzNmltNQgdNvhS
 bNR9bCvsAqGbS4CQenehlNyQgARwl5CPVcdQLGIYXB7IOD1ptXkGvOfWUaboRDeYl6SpezOxwuZ
 a2IJ8PuHO9K8SedqQ1w==
X-Proofpoint-GUID: XhI5ZgJYj66qNTgO0WKoLQ2L5PcamcLB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170039

On 12/10/26 3:40 PM, Xilin Wu wrote:
> On 11/27/2026 10:21 PM, Konrad Dybcio wrote:
>> On 11/27/26 9:31 AM, Xilin Wu wrote:
>>> On 10/30/2026 8:54 PM, Konrad Dybcio wrote:
>>>> On 10/29/26 5:14 PM, Xilin Wu wrote:
>>>>> The Iris VPU on SC8280XP can issue memory transactions using stream ID
>>>>> 0x2a07. With only the 0x2a00 SID described in the IOMMU list, those
>>>>> transactions are not attached to the Iris IOMMU domain and can trigger a
>>>>> non-secure SMMU global fault during video decode.
>>>>>
>>>>> This was observed while decoding H.264, where the faulting address fell
>>>>> inside a DPB buffer mapped for the Iris device.
>>>>>
>>>>> Add the missing 0x2a07 stream ID so both Iris access paths are mapped by
>>>>> the SMMU.
>>>>>
>>>>> Note that the issue was observed using Gen2 HFI firmware.
>>>>>
>>>>> Signed-off-by: Xilin Wu <sophon@radxa.com>
>>>>> ---
>>>>
>>>> Any chance you're running into this?
>>>>
>>>> https://lore.kernel.org/linux-arm-msm/20260926-vpu_iommu_iova_handling-v5-0-0322ca5dc10c@oss.qualcomm.com/
>>>>
>>>> Konrad
>>>
>>> Sorry for the late reply. But I don't think so. That series is about context faults on the non-pixel stream when an IOVA lands below 0x25800000. What I see is an unidentified stream fault for SID 0x2a07, at an IOVA well above that boundary. This is from the TZ log, captured with a minidump:
>>>
>>>    SMMU:>> 0x15000000 NonSec Global Fault: NSGFSR=0x80000002, NSGFAR0=0xcfc03000, NSGFSYNR0=0x2, NSGFSYNR1=0x2a072a07, NSCR0=0x280406
>>>    Fatal Error type: TZBSP_ERR_FATAL_SMMU_FAULT
>>>
>>> 0x2a07 is the VPU's non-secure pixel stream, the counterpart of 0x1947 on SM8550. The Gen1 firmware sends all non-secure traffic through 0x2a00, but the Gen2 firmware puts pixel traffic on 0x2a07. No SMR covers that stream today, so TZ resets the SoC.
>>
>> 0x2a00 is the video non-protected stream
>> 0x2a07 is the video non-protected pixel stream
>>
>> I believe the subnodes patch will solve your issue too (and also
>> guard against the iova limitations)
>>
> 
> You are right. I tried it on top of v7: with 0x2a00 in a non-pixel subnode (with the iommu-ranges restriction) and 0x2a07 in a pixel subnode, the Gen2 firmware decodes fine on Dragon Q8B and the SoC no longer resets.
> 
> One question before I send it: SC8280XP still has the "qcom,sm8250-venus" fallback, and Venus binds it when Iris is not enabled. Venus does not handle the subnodes, so it would lose its IOMMU. Is it OK to convert SC8280XP now (and drop the flat-list v2), or should it wait until it is moved off Venus, as the v7 cover letter suggests for VPU2x?

I think we should do something like

0016f9cbcf87 ("media: venus: skip QCM2290 if Iris driver is enabled")

And given Dmitry's semi-recent advancements in gen1 firmware feature
parity, I think we may just drop venus support for newer-than-sdm845
in a cycle or two.

Perhaps someone with enough tokens would be interested to move that
needle even further back one day (+David?)

Konrad
