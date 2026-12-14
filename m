Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242307;
	b=vidLMroHHcIYq87So7NUV9908ikIBYMdqLilCOaw99VingZDmtT3dJExkp+u+NbyyAK6
	 8FvxNJitvd7sNgmQxSiYnOxhOjg6UHDBMw+5EYGfUr3rWaAQaSdk8nvmBxRZXbof01Cxj
	 C0E6BVtbN/gv+cik2L1KMlXqsIlavPQQsTH5cRILhPYbiWZF0vQLoWNtvUhFLRIg5YSbk
	 vvFyBdvp2fumzK6gBHLYOpXW174yUEuV+3CNHrjHMyzse/wkZ07KJK7AjT0RugYIYyYAW
	 W+nTDjbeKLCgRSyjue3Hrsn5cyCKWmdeo1SuJqMiGkpxLivfFvjFy9/+bad8F18tqQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=crnQeA5yJxCvPfmdUsXP77jv9NmpNz3QimJ6OuDF5+E=;
	b=xu1uc/hTBmmHyEK7dJVD6Ih+lRICN1AdGvk7O1WU7J+zgWYIHd5Uu6I5fhG4RxeSOC1h
	 kRyX9Zet9XJaLr0A/2e7wVdAci4BH3LHrURUMpTJs5EiytdrgdLmEAXuo4fhtHTWmEtIY
	 zhliagQrqZtm5gEdsB9rdihE1bQc7hE8oG3c10BrBvBwFOwI9POkxGlG2aDyEMcObBRcv
	 a4Y4TC/m0gQtgHFoyIGIuQNw1ya8jwwH1MLCCxRYlZRgylsktEA5qt92UGJsszqo/s2Ny
	 Xo4fwV6k0PyADbeoItLucDP2yPImHt/gKk7pzZ0982RRlvScX6aRg8wC7B+mgPfp0og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VmC+RugT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6Db4+u0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A544D606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A544D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VmC+RugT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6Db4+u0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V9bK681535
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:58:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	crnQeA5yJxCvPfmdUsXP77jv9NmpNz3QimJ6OuDF5+E=; b=VmC+RugTMFzNUt9R
	oROWSz4HvG3Rf4ikMVTpB8SsRGEPvPvc9ixIN4CiA2KaSWjgAg89By/T9kswIUHD
	AEjAyZbX0LmKNONEAOZHUF7kcdP7TmDTPEyffcjoT0VpmD59iZh4CugO0vxQnKFX
	3kJY/V4wNQhTHagQ7SrVTDY7xviiWJcoQbOhKpkAh0gnYUr95A/mV/zmdDjuGhmd
	UjVYxlIj6kLxiiSaU3SCazdKcpoifgsj4X/WQTwkwyBvGC/JZMODrBGHWbcFg5+7
	QeS3a2S6tLaSsu2TkIObVYZJlVFJ/SMcsddwwyTFgyUq+gpg8uFD5/A4WnIjyDUR
	LsYgLg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkwdhu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:58:25 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso2384450a91.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242304; x=1797847104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=crnQeA5yJxCvPfmdUsXP77jv9NmpNz3QimJ6OuDF5+E=;
        b=e6Db4+u0C3wkkM1agXL7FYyO1T68FWlNIJZw42Rm3rLTddLDKAEhBj1xPZY4oIhg6f
         Y5nm2C6N/0+t0Lw42fy1maRmEfzatfHEnpzoMWryP8G0D+eVQ9JyotoMhg28z8pSLm1r
         7AvjDrVWxythmYrRxiNlAHb0fw6rO+3WzEtOPrw8gGrKxhjd9NnOOYlimpu+N9+sGrsI
         gVzcvZGELCMQqIXACVnXnVSZsaQmegU/bp2NFWJdWeE8yow+OwSm70Okfw57XF0qLW20
         mq50Xs5zt7BijJG5CECTATxnMaGpVL0lNi7l+F7wMyBn4Iq4pBTVh3gT3/aSLMCWTOrl
         qDEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242304; x=1797847104;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=crnQeA5yJxCvPfmdUsXP77jv9NmpNz3QimJ6OuDF5+E=;
        b=wSf7zIiF7zxud698f99xBTh+rHwMX9pqWEQmUDjkK4AqIeCjVDTPtJxwdLwA/PZ40h
         q3CKOjtA2xzNtB38DmXRZVb7bblHFLQkEL7orwyb1avQGcsEUcyGnREDGkMFpZzEYdtm
         MyO0WJa1ADwyOnShhImGd1mqaPwK3HdeMe/cStVceJ1axdfut1q9TddRgrrt75nuJzot
         4dyzaKaMncuOszvmZbFqesTLuZTAvfJL2PAgSX9WOe1RVxcgVBo91QG/uIbv52PXCkhU
         nQvDkUBNfHXb24FlH+ysR6hrQl1N7SSgkaejSQ5isQqcXtOOSTMjRr4DHfZVu1ycd3tP
         nTHQ==
X-Forwarded-Encrypted: i=1; AL+hErEoi2YsKJnpNxv0p0K3aDfNO/f1DW9nJSCfyngXp8ohwu5Q+wkedq2cRgNLfU6QTMxSZ70hlIc7vWHk@vger.kernel.org
X-Gm-Message-State: AB4q+uGvuCvzQ/5AC8Wvm7pJs/Ivr04ORzOqVK1jhWoPH5Yy6JnJEUxk
	0bxYmnNjp3v3OGespHuFL+UO894Ud3aG+te00m+h6A5SBQoJZ+nDMi6PnBIwOA1HRyySfKCvfOB
	M+bMiNVUqD4ZaX908mmDceGb90kBDq0vxEnhRbe2YpMgV3KKwEXlvfEDfCixGZ/MZ
X-Gm-Gg: AZFdTZfb/n54tIUK79UFarhM96OVh3uVkgXVQGIpmdiaNo8ICt4PPREyfNWNo9O23e3
	HsNS6ampxlMgM3RSwljHkc//E1G3DAz+uBNnyYvIX29Wqf1RYalWP5IzTAiuBMVxjebpfs/uM/a
	40TDIJ8UyV1JHqZEt/vv8nHF0zycWP49sf2J+2vFHVvIaAVBxCpJEB31tpz8192ztVOp1hE9E9C
	AJyKQFI2yLyuj3U7LDbXU+LwZFmTaiTRgKmzqafy4G2muZKdopGOLhijBgvRpodetumfYhhovrE
	w0DFQqAYa/ILV0G2LYx35EI1PDEAMtIh3M3FfsjIk5IhvDmMrmp/osO7OkPleblWPHf1FzD1IDt
	0t4mNpQ/vAs5cLkwS1NnCtQHJKYoGVHC6bJ1yzu4j3h4Ny91Gwx0yNvsNMp6+684GHdC87ARJFE
	e9NdoKiXH8thjbKXQrwnQ5bdjr6ZQWPmUYmrndDEtqCsb6u/GEGcuOYVlwZurRo2BEJ0mE/VbUR
	A==
X-Received: by 2002:a17:90b:4c0f:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b8e07213efmr5578668a91.55.1797242304464;
        Mon, 14 Dec 2026 01:58:24 -0800 (PST)
X-Received: by 2002:a17:90b:4c0f:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b8e07213efmr5578649a91.55.1797242304005;
        Mon, 14 Dec 2026 01:58:24 -0800 (PST)
Received: from [10.79.117.126] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm16286862a91.5.2026.12.14.01.58.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:58:23 -0800 (PST)
Message-ID: <a8de09fc-1703-42f6-8a45-20a31ac7d470@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:28:18 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur: Fix missing SMMU stream IDs for
 ADSP
From: Iranna Mundaganur <iranna.mundaganur@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
References: <20260811-adsp-smmu-fix-v1-1-a596d284c455@oss.qualcomm.com>
 <40c85916-6694-4976-95be-6ce2a2f19732@oss.qualcomm.com>
 <6ae07fc4-fa79-4c05-9958-67154e850563@oss.qualcomm.com>
 <apWp5vxhRYozKQ7Q@baldur>
 <7a73d847-ee43-4a8f-9149-2471230e3969@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <7a73d847-ee43-4a8f-9149-2471230e3969@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX+RG9T7u/HVSX
 GMHi7kndLtVPe4uldv/kjgmXUXF+5iGx/sjHrs69AtxZmJzdEFnJjJRE+E7fC46DplKCqK1jbEp
 LI9BGiYTzDkqswjIfzzkvTKxzkRPeq0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX6++HApog5blH
 yq2ukSXicWv7yiazrx531OEr9zE/E0lDU4WrpRwFWVSM8Tlm/MvZeAl5D8Ab/6nWS0rH944V9rT
 9ycxWZS5N6ZeqV/DLArtEQRrJCtQQfXlONhjSrW5vqEdNzn4dhh1CZP9yGDD645SmEhEPEdCCgO
 1YOpenrBGKxPGxU/CGvYygpYrOXRJxbY353SgctVVqzDgDN+IdTsIQtToj8/1m4jImjptmPlUUQ
 fPqLYRAHb0ZNGYLr3qIhr+fLUzXyUEoWBCCgbiuA8KsnLlUAGAC9ngn5SHu6XqHalQYwVM1hMJR
 XfIb1UpTuT7K8gZm5nC0Z3Y0QT1F3e5AjSVIlWT2a50NdpwiWTNRqI7PUh8ISEbPShJn6airVSA
 NxwVkjewcUHPKE4XVyanuHRIXxsdpIPBTuvy+74aQtF2a45XOxDde2wH1SYSXO5bK9cJJfzOQu9
 hsmZLtgZnqDtfQA2Nqw==
X-Proofpoint-GUID: djpcstwpEf_ClyeA-1APDmlBvnd-rM_s
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1fbdc1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=gtA6OWlSOCwiRRUoedMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: djpcstwpEf_ClyeA-1APDmlBvnd-rM_s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1011 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140039



On 03-09-2026 09:47, Iranna Mundaganur wrote:
> 
> On 31-08-2026 21:55, Bjorn Andersson wrote:
>> On Fri, Aug 21, 2026 at 12:54:03PM +0530, Iranna Mundaganur wrote:
>>> On 19-08-2026 17:16, Konrad Dybcio wrote:
>>>> On 8/11/26 6:44 PM, Iranna Mundaganur wrote:
>>>>> From: Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
>>>>>
>>>>> Add the missing SIDs for the LPASS eNPU masters to the ADSP
>>>>> iommus list. These masters are exercised during audio record
>>>>> use cases where Environmental Acoustic Intelligence (EAI)
>>>>> models run on the eNPUs.
>>>> Could you share a bit more details on how we can reproduce t his?
>>> This use case is not enabled upstream yet, we validate it downstream with the
>>> AudioReach application where EAI models run on eNPU0/eNPU1 and need memory
>>> access from those masters.
>>>
>> Even more reason to provide a proper commit message, clearly describing
>> the actual problem.
> 
> We are discussing this with the team and will get this fixed in the next re-spin.
> Thanks for the review, Bjorn/Konard
> 
> Thanks,
> Iranna

Drop this patch, as the required feature is not enabled in upstream.

Thanks,
Iranna
> 
>>
>>>>> Currently all transactions from these eNPU masters will result
>>>>> in global faults; fix them by adding the additional SIDs.
>>>>>
>>>>> Fixes: cd1d174c75f7 ("arm64: dts: qcom: glymur: Add ADSP and CDSP for Glymur SoC")
>>>>> Signed-off-by: Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
>>>>> Co-developed-by: Iranna Mundaganur <iranna.mundaganur@oss.qualcomm.com>
>>>>> Signed-off-by: Iranna Mundaganur <iranna.mundaganur@oss.qualcomm.com>
>>>>> ---
>>>>>  arch/arm64/boot/dts/qcom/glymur.dtsi | 4 +++-
>>>>>  1 file changed, 3 insertions(+), 1 deletion(-)
>>>>>
>>>>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>>>>> index f04058d2e089..6b06e0acbcf0 100644
>>>>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>>>>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>>>>> @@ -4084,7 +4084,9 @@ remoteproc_adsp: remoteproc@6800000 {
>>>>>  			compatible = "qcom,glymur-adsp-pas", "qcom,sm8550-adsp-pas";
>>>>>  			reg = <0x0 0x06800000 0x0 0x10000>;
>>>>>  
>>>>> -			iommus = <&apps_smmu 0x1000 0x0>;
>>>>> +			iommus = <&apps_smmu 0x1000 0x0>,
>>>>> +				 <&apps_smmu 0x1040 0x20>,
>>>> The correct SID base is 0x1060 (although the mask makes them equivalent)
>>> Yes, will fix this up in the next re-spin.
>>>
>>>>> +				 <&apps_smmu 0x1080 0x0>;
>>>> This will bind the eNPU streams together with the ADSP firmware stream
>>>> into a single iommu domain - is that your intent?
>>> Yes, we've been told that these SIDs would need access to all the memory
>>> regions ADSP firmware stream is given access to, so we want them grouped
>>> into a single domain.
>>>
>>>
>>> Thanks,
>>> Iranna
>>>

