Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508936;
	b=cZtYYsR35QsRYkJBUU4jyBPzfy2FkrUwB+4N/8JGN9y5fBVXr2Ay3QofwydqayqPQDOt
	 N5NaeXNSvD8ff5znETJrlrw3Jau2cLK4oV8cLPmkdxRo+37q/AiUBsGsiDweVakB8XoSc
	 PdYWcLw8GAQlpOJc7DWR1FVC6gagqo95PN8OaiPNaVqGDmzA3neCdi9mDAFcVgHQcJYt5
	 olteFzAqEL/Nn3D7gUjtRVJGBeABZEchuotfndagQyn0KMmPKVOyTOCS//jwkPE9z/bgG
	 mAg7QLKtuf3aFIqIBmq2h5MdDJEstQ+Jw/9aiEZPUpQlD1Jd+sGmUUyGCXNiR04ymgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
	b=WzbKJke9Zg3Mkhj/pqEltcTlm53t7FpP1XTocXwxomscgevxyhNccO8E9dQgb52buy1N
	 cGYBCcb7QQ20k+OK0v5zQnBBlgfD2IicTS8NuVXEMcYKIKVUjX0AoXHm6pqxp1hYYCb+q
	 EV82OOHEq21hRdfmcJIJWK6ARPkYtF2PDfu57JssJ6Yop3SDHbHP9FwmAeWfG+kv+UaIj
	 YW/dUgXkIa14CvbgfKa+2GTqPMB+6jksC5dLXbIRbxcqBzbzcpbeckaR/LYWbwz5jNtJW
	 3mt/W1Tt+/dfjR4z8MU0r8mSfSj4GCpI6u2LyK75FwwbHf9AJhYolRl3wApi0xBCscQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TMcM5Aov;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo1fScHX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4561606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4561606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TMcM5Aov;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo1fScHX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQkd33289896
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:02:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=; b=TMcM5AoveiOpCI1c
	UJI+WJadFvTqWjn2/l+0H3R672s1Nn3FIdwzez0V8RL+Y7pEwdm9lN2iClwzQ6jW
	J6Yesk/o+kYMqdNHmEH+8YpIamBPbGC8l7TsxnlaePCTqFXNh2iIFX4jT2S9bNCx
	m4rrWEsm/qH4GXPaGx2T1Yc/LxPk8vIBMe03bJQqN/cSYIg0Yz2W7+m4Y1N60ZsG
	BI05c0VvtoNOU2dum2VjbEmcQ54PTRaZKWmAXSkXq7/qp87Z+SGnr5l128kms6Sn
	mWsEQtTpXtpFaP69XpMaiQ47/HVPUwj9LUEbT/UX5Jt6z2awbox4taTCnxfqMDwF
	2v4b1w==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yh2ux-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:02:15 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71e0241d335so22875eaf.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797508934; x=1798113734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
        b=jo1fScHXzkPc28kxAAfho5wtbCh0gGcsXbn+6ftg/xSHr3miQCIHwLtzNFfy/nH9Bq
         9Zx5gEOiodEDRl2nHdE4dCpjUZgtXpw/C8YDCJfx1D7SOkq13tb34PcgPIMKSMU0L2pj
         jgPCDg7NlwGK8EvxLFTpfz2eIFLYf38Ju3R5VT8o2+ci1nnn2GfqVpb1oJCiOwqxG1uD
         xJkGZRQ7ZHNMlSMgo78qFvKo/BRZ9qzBWiWl124hYhxv4rlMQVtXXgcTL/DQplc8W5Gj
         25PLab0EtQsoTynio7xWN3djH1Xewd9nKcKFUH6KWUaBSMVAJsA5nvzIxk5h+T28RF2L
         k3Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508934; x=1798113734;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
        b=EzSGHXorMYcuCfh0U2gWNCmgFbsp8TlGe8CFNwgHPM2iyS6NXXdbW7UkPSJ7rdftWp
         rxFt9+67EJ7sCp9StHUGGqk/DkpcNB8/illQVnLhyZH1zoYukv044dGQxDRJDvGb7CiP
         6p7O0x4m+YkFzKFB9lhiYdW8N8e+M27iHFagNwW7PPLeQkZ2udVM4ZpMdxlqgmhFz/xW
         ZC+eLrvSak8fdsrec9qKQKF87jV/1oddhfqeXae5k+DgsNNH0YWWz3RU/CB7R5tittLn
         28erCu6wAEpjxQOfP5pjYH5xJwujfWCcfc7qjUrFuNyCEjTqGI3Q2SIMp9zVsR4QL1F/
         Z97w==
X-Forwarded-Encrypted: i=1; AL+hErFNPbb4BGrKhAaiN1+OS5C6UMgrkLZVWDInPQiP/B03h1QTLYm2PPYHp3i8849IUoMy4JS+VC5fSIjO@vger.kernel.org
X-Gm-Message-State: AB4q+uEg7uMBLrQUltVLpZpIzXA+8jHksn1vdlN5lHUbqMRnIilhToKn
	zgdqzU+kRi6hggqQCYhDJ2Xv+t4vQV8RsXB2s9N+8sVMwKzE6AqbyjEn7jVazpz1PW11F8t7Xt+
	/SzFGADQplSjd3bX5qJRC2kcxYKyZmQB6tUFiKPVu7qxh/Hoie+KLQ/PouwVCBKH3
X-Gm-Gg: AZFdTZc03EW5fH+Bgf0CWiKbc6DFC/ocgTilSlJGHiJ0X/WhGYZ+Gr8fJY5bWcInanY
	D92KvvSoWRPGcwrpnJ89etigl6a+7S3c0ZTbDlYfoUbvzoUQsSkQul8SP/EFETZSPJJLRRGHo8/
	90vAybb/mxYK4saMENIqjzrC1H+m4bDGNBigG682RkiZkUYbMlKbv4nm4J6a487GSqor71/TA/h
	8CRp58FEDmr0kd4mPBKc2VsMQybrtAcjrVaKPnpqth1OwE8cw0OW0jYzkSxnQogU+2FlPTufT8K
	QfKB5oLNWWE+WkD9lkPNv9mPoCeYSjJ5luiB//2Nzkuhtt41Z0KBde0v55zNk5dEyF6VEyCmfI0
	h5ABOZ9AtkVaLHt0KkDIw51gO6fRigT3myu7c4701QPib6gdnUeIg48KNynqLUXm1Fqhat6T99d
	kwK9Ed0A==
X-Received: by 2002:a05:6808:88c8:b0:53a:5069:cdef with SMTP id 5614622812f47-58272c9c7cfmr1101260b6e.4.1797508934073;
        Thu, 17 Dec 2026 04:02:14 -0800 (PST)
X-Received: by 2002:a05:6808:88c8:b0:53a:5069:cdef with SMTP id 5614622812f47-58272c9c7cfmr1101207b6e.4.1797508933573;
        Thu, 17 Dec 2026 04:02:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm170053966b.0.2026.12.17.04.02.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:02:12 -0800 (PST)
Message-ID: <bfb4e80a-284a-4c47-a2ec-b127744e6c4f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:02:09 +0100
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
Subject: Re: [PATCH v4 02/12] hwmon: Add Qualcomm PMIC BCL driver
To: Guenter Roeck <linux@roeck-us.net>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-2-50b9a8c730b7@oss.qualcomm.com>
 <b7bc5c82-6812-4df6-9820-122a4c957036@oss.qualcomm.com>
 <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
 <5397149c-5ce0-4519-975f-fadd8d94e2df@oss.qualcomm.com>
 <f63d6b11-3286-4c5f-80f3-7c756da83a76@roeck-us.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f63d6b11-3286-4c5f-80f3-7c756da83a76@roeck-us.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23cf47 cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=DBlh3qYbkfOjP6_FUZ4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfX+MGBFeK/ktAz
 hZjenSxTMQ5331N0XFqSLyEx9ktDUnW+t2+e0HZUwhxQeGPPqcb90sGzXkYIuO2oknLiCh6bMLv
 aa3JKyii0oiqh+nxJhFo9CXh1BtAouY=
X-Proofpoint-ORIG-GUID: ZrxoQ9R-8weuyPcmmKSVOBKPLWaE8r4o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfX3cxWvs4HI3fU
 kUltjGZX/3rRlsBEWw4FNR5ftzAIxYzRlGbNpw7s7EhjBZGQvBu5+9N7j+DRmkDxlh+LOaN2WTm
 T5QO+sHP56mmrgdKvdLVP1S0vsoq2WMdBmrulw9vtcazGBYkC8ebRPrqZIFPXLpD+Bb32vq9wK1
 /VjislcUWYtTvsiIdQzc0WrbjfMCe2rRWcLlZl9U+rgZVPkETmKvCUcoaepQGH7Ks97hBOVLQ5J
 Rz8NyyeT/z+RaRBsznxJiN4TB8EWwqCbWJnP7jeNXFHZMCMc8KkRtcajndYWc4eflljqt6CQHmW
 8ohYsH6uCHwUX8RWF/Ur7CWM/EKH0E++PKWoJjd361RvPZdI4+miiVJUKhnpg3pgcYRaII8ttGt
 0An48KSAGmV3Qcaw+ZV9kzFwSA0kXfhAdlMBuqlDFflZgTursv+xG12pvv7CGXfSkd+1KpZQ4jz
 PSBU0MjBMclcV1poCEA==
X-Proofpoint-GUID: ZrxoQ9R-8weuyPcmmKSVOBKPLWaE8r4o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170047

On 12/17/26 12:42 PM, Guenter Roeck wrote:
> On 12/17/26 03:02, Konrad Dybcio wrote:
>> On 11/4/26 1:26 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Hi Konrad,
>>>
>>>
>>> On 10/12/2026 4:59 PM, Konrad Dybcio wrote:
>>>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>>>> Add driver for Qualcomm SPMI PMIC Battery Current Limiting (BCL)
>>>>> hardware monitor. The driver exposes battery voltage and current
>>>>> monitoring through hwmon interface.
>>
>> [...]
>>
>>>>> +static int bcl_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
>>>>> +               u32 attr, int channel, long val)
>>>>
>>>> Do we expect userland to program these, or are the default limits
>>>> sensible?
>>>
>>> There are some usecases where userspace needs to modify these settings
>>> like in different ambient condition.
>>
>> Can you elaborate more? You're adding an interface to let one
>> completely reshuffle these settings, so it'd make sense to give
>> some background
>>
> Opposite question: Unless I am missing something, those are standard
> hardware monitoring attributes, which are traditionally writeable if
> supported by the chip. Why would this chip be different ?
> 
> In other words, this is not an "added interface", this is expected
> functionality for a hardware monitoring driver. If writing the attributes
> is supported by the chip, it is expected to be implemented and does not
> require explanation. _Not_ implementing those attributes as writeable
> attributes would require explanation.

Right, my point here is questioning the in-driver presets to make
sure that this hardware is reasonably configured OOTB without a
need to defer that to some bespoke userspace daemon.

Konrad
