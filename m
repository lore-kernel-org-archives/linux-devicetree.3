Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595764;
	b=IYcDcnJxuW/HUH78A3XaIU7ON0WPr+yhhiYeVI+V3ws9FbMZZScoyvRWsLyBNfJ2VRll
	 GZEsb+7DelBTRtlTlm7SDQ0n9SowOFNrBH4DhF3V/p0AvEAHebcglVBDTCDMeUqcVxkLG
	 0RCEbNZkDdHXRiLuM/kUkfQyhd0A93//uleQCYQrnfr2dtzDNG9kwMULvctxsswchYAVE
	 EqhTXHT1/MvKXa/RoYWcYrEDgLl6IHVNxf/z7Ij0TGixzKxbGrk9PSGkXdGTd52hfrUwE
	 TFFAjmvzX+/o2PLcpTyamC04K0XH+vTrOnb5T8PpTR15/qHUy7YkUCQfJKQBZqNpvdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hU/3CrbZLFPmwGe9K/01UIO8NSYuB5/rWo0Sh2HJE8Y=;
	b=iw6TCHYeTTLfOz/WOCs6mkTH8tefV+rrI39WDIPNRKodwbxPOc8Z3bQTwone4tZVqiz2
	 ej2EuTne+CQhNHqGBpJJoQirvxfzzC4nkFLKCIC9iyMhD7TZoI+fDSc9VY6Omvv0mRiBK
	 DjkIr7ygYcau/pEBmPBHrCQa/7dNTSmkJi0HTGIg3Jp9+zvKIwlt+zNjlyx+CvFI6IU6T
	 j1X3bwxY1l0XAbYtrzVAQd8ajXXwnu/wLT4WEAJkcAN5mBMgFlX+goFh22zc9cagIPgDt
	 m88+M5KaV7w3YRYvGy0tfm4Sh5naMsOdC+q6PjW3uyiQAGaXU18MzRseLK5tDpGwFoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ginf9f+C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TTw3/t9e";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7F4606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ginf9f+C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTw3/t9e
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2EC3795590
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:09:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hU/3CrbZLFPmwGe9K/01UIO8NSYuB5/rWo0Sh2HJE8Y=; b=Ginf9f+C7+VFYqSq
	8fqvpk5YRJF8NRQTzCGsQbkvCi3VlxlT5HA/Koa5FebquiKxvEfICHNsq2B0FR4o
	NUmDG3Ss8c0cHBv+lYflv/YIQ1EVQH+MyJQthnThl2UKACVIB/zc/K2SKWBRGGdj
	0CGEcZmYChftSyUvNwB7T1sZzmbGAkx7Sn6FjYrlxgUqHXw38R+O8NXCrzqvhx7f
	iniHDlof+wcIzexbknag3y47Nqm22vpRzA7dibOTKM9iBPS4n7fZqdbAz85S5KAO
	W9CgLJMPLQaXFQbO7n4Fp74P+aHFm1PRLn4xvs6VvRSMi+d14W8aTh1tYsDLimCA
	snu3Ew==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3145yu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:09:22 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd82fa3a57so9094137.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595762; x=1798200562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hU/3CrbZLFPmwGe9K/01UIO8NSYuB5/rWo0Sh2HJE8Y=;
        b=TTw3/t9e44xW7yiOaEtZZbdFLRqnsQEuh4Aq2OJZdDC3BxX9LHeXY9t5zA/JqOFhrX
         H6CWLiHyYg36rD/dIperS/svRtAQHA0P8lGJElvEMKKFY56lnDErXfHAUF8HmwwKKpMf
         g7zAryJ7NE78VCO5ggJCtHyDRcFkfEFnmAC1hGZwHcYjL5lB7HdE/MEbj6uyxMFI+Ran
         kv18JVG51tZkxYyvC/NTu80oWaDgz/YkWAEn8Uf/MAEsvjYrw/ulRBbfgHjW15UYbmPh
         XXlgaur6bDycJ1BKuup7iruS3ByooBOHS/5hyYfRlfF7zHBd+ZgBWfnhfhs2jOEekNxj
         yZZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595762; x=1798200562;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hU/3CrbZLFPmwGe9K/01UIO8NSYuB5/rWo0Sh2HJE8Y=;
        b=bj5ZMqKF+jiN+VDgeeIv0Aff7ggeDgE6PAk502YJ9RnZd5vNOBL/rwnaT+C74N/flR
         034+2NuvSOMcsF27YQnp8qiPQymGD/cwRPfZe1/ny6TvdAdlSze4/srhq+Bskc+UTual
         +TlA+XH4SRtKVm6idIWDbyZpCAzrFvdo8gY+9JdNHC/Op38Nt9kcoan8+qXDq3JDdgyE
         L60DHICeu+aN1gqwvJSHOhGBvTCPRXaxSmjuvM6h6vN9FSZCXBJObVzxYLIsYr29uEUp
         alj0HfpYGzfQT0j1EZGIliLndqB3F8/t/9OSXqPB2GUPYBwtYoZpFLNKJe3mtCBbotIv
         nzyg==
X-Forwarded-Encrypted: i=1; AL+hErH9AKYIjCV3PBwv17Xmy7D5wEPzqquBnQUHMGwwdxsicCmFUzmE8U4knfftqeObP3MXubKu0O59gLkA@vger.kernel.org
X-Gm-Message-State: AB4q+uE3oZmbAX0dLRNEJMPaOVXAuS9eZJQQAPGRHuMW4Rhlg+2sP0lU
	UDJVRhg+pojoQSWbAvZ1mpm01pyaP+wlJsQhbgieRFgtHoeTV2hGQhBSfEQN1xXhSTlfjKaUZSW
	2cpSjtPJncQKQpXIRSo4gHmKBgmJfX5OpULUrYESjtDrWJ/cdLZFJIiIuRlUrtLJ7
X-Gm-Gg: AZFdTZc2l5uci5DQUU2oVcomkbiUa+aqtt3yyfZi82SCHy+MrWldVQdy1YcL4Z6XVH6
	PKM2REx+XUwKpTz2z0iQp6J7hkCiOHqdqQdX4s9hrgRMCxMiLU+2NGOa9St2l5OHo3jWiKeBI3k
	W4ziGCjeOnPU7aWZtUjcVxCqTH23xEj7abdd7yERm28PpuAagNLpuVwnixqgw7Qa5N7WUcZgoOq
	NXN6t0pF4x9BQbOgBRwOdi7VtA69seM77Tfut3gieKFDUIrbw4iUSKKHBDizc093vcCrkvlEjLY
	bfOFbbM/PSp4047zZFUeEf1uGcsltZg1FKRrd2p3D5yRTHd7NiNJjd7JMgeJGj/dQhzXCFA/xIu
	76tQqBl3tAHWtb+MDQEBBL7dAZ8a98wX5XdKPHbZ2HRrghrG3oA8O+yEUqnpM6r4ZJgtxVNu8oR
	b71cc+bg==
X-Received: by 2002:a05:6102:40ce:20b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd7e229552mr459955137.3.1797595762379;
        Fri, 18 Dec 2026 04:09:22 -0800 (PST)
X-Received: by 2002:a05:6102:40ce:20b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd7e229552mr459924137.3.1797595761620;
        Fri, 18 Dec 2026 04:09:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb1fc01302sm1743773a12.2.2026.12.18.04.09.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:09:20 -0800 (PST)
Message-ID: <7c2131b3-7ed3-4acc-a142-084a84a8edaf@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:09:17 +0100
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
Subject: Re: [PATCH v5 3/5] drm/msm/a6xx: Program the PDC sequencer on Adreno
 620
To: Ishu Brar <patches@brar.si>, Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
 <c082bd36-0892-4644-8e88-29be67034bc7@oss.qualcomm.com>
 <010601a284851ca0-db3cfd26-a476-4d3a-a8df-717ff9a36d19-000000@ap-northeast-1.amazonses.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <010601a284851ca0-db3cfd26-a476-4d3a-a8df-717ff9a36d19-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX7wdPwDrxrzTC
 kJ+qz2FBOLTTlzxKDG+dj4l0HJDItv1qiy5IGjs33T+iJPwp6oncY8yEiTHLyHoCcn0jNCJEMaH
 9ZTFiTBYSHHZZOBd4k0fHGeJX4S+2hU=
X-Proofpoint-GUID: NzWrt2OVW5aCMbr19yoHz4SxoIoxps3W
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b252273 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=j2lA4qITCwEF9Sj9PmoA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfXydJIrvvTgEBk
 svtxSbl7SP+zzSMX2A6JuYL99DHbTs7Dy++9VbT8bFr4VAHn0z9voRRpjd1HQQsD36meIaJwQtR
 Lty1VUVjhPTfwcGkNA6QgKyUz610J4S5Lm3ZU5N3/nllATq7aOCJOMl9tVaw2lq9sWp3Bxn0flc
 fZjWt87nZvuQnSf0DLiuyvD/dTgAcNGP25exD2EI/KeMgH/Lf+O8IofTIXQAJtd9lwvG8k6zfyH
 PKnnKs/Kj+PMtnKdLfLaSYlNZA5cuFMWOvqfS7W7jfZOVk+nvqjZa0I2SqjJ6GkirUBUF+Fj5G6
 O7JZ7aBNUhphc073usrqtBrw6ZpEIZ17+rAOoSoXsbVKA5/bvbbNuPjgZEzMIP1mLM4lyskJv2m
 I5yy3NVBC/KK60gmKM8weA6rk88iCIUtTZEJaVaw73IkltHtTloqmAANVTTg83q3LJHWeyWn66y
 lMkx6Zkl9n3ewYs7kbA==
X-Proofpoint-ORIG-GUID: NzWrt2OVW5aCMbr19yoHz4SxoIoxps3W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180048

On 12/17/26 4:00 PM, Ishu Brar wrote:
> On Thu, 17 Dec 2026 10:28:22 +0100, Konrad Dybcio wrote:
>> On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
>>> From: Ishu Brar <patches@brar.si>
>>>
>>> Unlike the rest of the A650 family, the A620 does not get its PDC set up
>>> by AOP (the downstream devicetree has no pdc_in_aop for it). Without the
>>> sequence, the RSC never acks the second power-up ("Unable to power on
>>> the GPU RSC") and the device hangs.
>>>
>>> Program the sequence from the driver on A620. Like the downstream kgsl
>>> driver, also program the VRM command when cmd-db has a vrm.soc
>>> resource. Add adreno_is_a620() for the selection.
>>>
>>> Signed-off-by: Ishu Brar <patches@brar.si>
>>> ---
>>
>> The Sashiko comment claiming this write end up being inert on the
>> RPMH side is intriguing..
>>
>> For a quick test, if you drop this commit, do you observe any
>> change in behavior?
>>
>> Konrad
> 
> 
> Tested both on next-20261215.
> 
> With this commit dropped, first GPU power-up works, second one fails:
> 
>   adreno_gmu 3d6a000.gmu: [drm:a6xx_gmu_resume] *ERROR* Unable to power on the GPU RSC
> 
> and phone hangs after it, so sequence itself is needed.
> 
> Sashiko comment is only about VRM command, and I think it's right.
> Enable mask stays 7, so 4th command is never sent. kgsl does same, it
> writes cmd3 for vrm.soc but leaves PDC_GPU_TCS1/3_CMD_ENABLE_BANK at 7,
> I copied it as is. v1 of this patch had no VRM command at all and GPU
> worked same.
> 
> I also tried mask 0xf when vrm.soc is there (0x43400 on this phone), 
> I can see any difference, GPU power cycles and system suspend/resume work
> same as with 7.
> 
> Should i drop VRM command, or keep it with mask fixed?

I think we should keep it, with the fix.
Akhil, any concerns?

Konrad
