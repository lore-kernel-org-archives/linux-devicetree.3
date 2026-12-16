Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427659;
	b=An7OzlWSMVAF8vlUnGLuENTImqm/+ubqwlIyfDefyXpCHUUqM4nfvYLqFSP/820YoJwV
	 sCgdOiV6N0w2YfOiFbTgAZx5rZtwlCKKGmVApzSL4Mi4W+yWe6dTscE8lYAqFJUNJZxB9
	 IqHcGCtL8gHTdI7wO1t1ZUsx3d2AlmMomjDPbnPtUfPNaqi19jjC4s+3E7qEcFRgE4tNP
	 7K/WD1fjuS18kQjKKnd29fKGbMUVXatFEssCxE7G/JblCtFv+xBksDBZ3dWbDw523Uxon
	 vEY69cLao3HipdX0F6V+jVU2LFYsumZhaF0kH5xgLNSbK5iA0Lki3A73fEGWtfbOyUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C1UU7UiCcMzUsIgLW3ooSzEUPyCPpjr1+z+hkpMeC/0=;
	b=xPIICBn7cF22YW6cEVJvKcaAALmail1T+ZmuafQgZAovm7KhBnEnjVJVbI5Js38Szs8P
	 FfVrw4RPPvPqQQws4Y6nozI3KeQtWOg9GGwEs3t+yrdxpoc010zffPabDd3cG+cAC1hPa
	 g/oJgaGtAlF1JvyGbhzUTOfEsGxEyGqHnYxwKEgK9z+68vYtI3wUgyPQMGFBmXotmMO2X
	 EA2byveBOMvUiZIDrr6j47vfqOB+R7eUMOprNdNPSU0VqHRWjaseGqLlrfeQkP0+SI3al
	 xbqd46mMQfuAjD7k0G/xsaZWvcHd6PjnQt67387FtFxLsoQAJzdCfYG6dB1hmKaEHjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKMVq+KF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M5as1TY4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8497606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8497606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKMVq+KF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M5as1TY4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6eK3380538
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:27:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C1UU7UiCcMzUsIgLW3ooSzEUPyCPpjr1+z+hkpMeC/0=; b=AKMVq+KFt6qDnUFr
	CWYVSlxOb8mxSH+fTu9JtoU0sItAcPGwCLpDbfCnyPhnkgn4XrivwrJCFttMarSf
	whR6f424CI17kzgzPnrF9Syj0sCzOPkzgjvx1wRMCPzd2Dkw7rLGjq/ZN2mP1+3a
	gG1CuPdJ01JE9yPwnP6BNxPLqiSWe2FA0UJahjI8AR9d7xCFbB64fYrIUJ8oqWwA
	D5z5w4djmmRdYBLKfbF8SZYmbwLqVEL+bIMz+TpS24pefgv+6/zEZVv3QlvTP+83
	/Uyo3cIbG1HLTxcm4ueQsPRjyL2psC/9KX2f5Tf4ae2HED4s1qqMVT54ZQQAJ8px
	SBAKLg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a99p4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:27:37 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1dd962a3eso1717207a12.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427657; x=1798032457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1UU7UiCcMzUsIgLW3ooSzEUPyCPpjr1+z+hkpMeC/0=;
        b=M5as1TY4guj9nf8AMrJ1VECTrQc/6xNXbvjOQtpFPyBB1vX6L1Wc4L1XJF+2bw0JBe
         NWb6Imdjy6KfwL61J6gVSqmqUD9igacdTjEwR7Vmp3zwQIW0ispW9ZfYfZpqdXYzbMf8
         z5I6NQSMBWWXXEtOCiR4e0V+86JfRjTfEOitGS9M46X2CYf4SS4nXLAy3TDLuMol0hsN
         Jfw3PHzFJOvRXAQjEy3CjA9CdwMNmZQTNN7+8Mzsnnjbhuvt7RHdNT/va2+Ql3orsprE
         KHIeqMej1Ecp6eEoK+j2hxJjqAtnlpJU6XWWC9MW6QvQBITIYF/0QlDVhtmV0x3O7oZj
         4X2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427657; x=1798032457;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1UU7UiCcMzUsIgLW3ooSzEUPyCPpjr1+z+hkpMeC/0=;
        b=DFPuHrx1BfjzJ3zr310bg3jyqVj25W0q5G99iyLjuWcK/RKTvn5V+5m+VtCc31Su8m
         Sh0jR4mHQ3Lj5I3RbhWb5qGsRtNPrAKJU86o6nhZyjwZQbT6zaA1EQMWInmrYE1cyE1t
         nSXpNJlNPKaHAHdIAwpVfC27mRUk/wb41za6K14AGNP0luzImoafVTkg5LQBYuKtqzu6
         WjjjD3/KhI5QEx8NPaZsmv/A703PYd3jXiPgbUu8zUFUTm4r/7kN+EHCXOoL0Y358W79
         f42C6WnPpYcGuU6bTEM0sDnqxs38l7RRblTZlF5hrtGfsg/MqP3tWmPOrQzPESD9uyba
         /rGQ==
X-Forwarded-Encrypted: i=1; AL+hErFpQxyDeJiPISCc5zmfoGWU6M1Da/FHqOvHk7B0OWFaYgQLKvV3zXbVmaLqS5vVOO3/fuRQg9r1Hf3h@vger.kernel.org
X-Gm-Message-State: AB4q+uG18zkyrfonIE4EyNZxP0ToBPPSTm/S262FkeNFHEqa7bbPw6JG
	kw6R+Ak1pxFdDyFdmvn/ehKccvlEF42wCRg9q7wJjH5a1x48cxiXT7qHud0AG2c7PQ1izaGWNWy
	+YzOOJtvoCoT/rbwQ9GS466bJnL7AZxw3wuTSVi5bS47/A7+dKlbbJfiQUeNYcTBV
X-Gm-Gg: AZFdTZfY5vigTCckxkUPPgEfp2eFIcpqWU/+PmZtQINZzHykl+GKzDFkZ+i3wATArvo
	xZAlodYT4slxbCIPxWHWwJjuWLtSg2tVsSFyJAY7ChsCc0amPUvC3tij7oS1QNbGrcbBbCW64Q2
	5lsoh/tdNFpYniWtS4MetPwbVo7VdjP9n3xIo8ANuIA/BuhjNBACtLgbdgJJCwYaeyj/03r6ru2
	Oq7ZftTrOuZABW8IeUrFvW4E26jBtQ5NSOQBLyiW0X1Eypw9EUn138OtNj9qdcmfbeN3y1Rp1A4
	cOhGrNaAb/bG+D2nVihTJGBeEOaUXl2f6vhbLJ1Kv9wVBXOS5JUGgogZadgW/8JqG3mpo4gDZfx
	uLH3OTnw7oRkgP9NQg0A2508YBaUVjhvp7ugqGZqj9hM0LI6Cy//uqgbqFWBx5oEE/BudSbVyXO
	Juw96BNOqUbTcm7aDcbg==
X-Received: by 2002:a05:6300:210b:b0:41c:4cea:f06 with SMTP id adf61e73a8af0-4285fc9ce2cmr2364185637.51.1797427657176;
        Wed, 16 Dec 2026 05:27:37 -0800 (PST)
X-Received: by 2002:a05:6300:210b:b0:41c:4cea:f06 with SMTP id adf61e73a8af0-4285fc9ce2cmr2364148637.51.1797427656490;
        Wed, 16 Dec 2026 05:27:36 -0800 (PST)
Received: from [192.168.2.4] ([183.83.173.126])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm2701752a12.9.2026.12.16.05.27.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:27:36 -0800 (PST)
Message-ID: <4361bbfe-3354-47a5-a4e7-f7c3ac2fc1e2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:57:28 +0530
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
Subject: Re: [PATCH v6 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-1-ba9d6842bd2c@oss.qualcomm.com>
 <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b2291c9 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Vr6TMahvwDGgwkmHNE6+8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=wg2axTnUDG2IPDjIJY4A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: 1HElK7eTM248cLeaKvIRrEptL1epOFb5
X-Proofpoint-GUID: 1HElK7eTM248cLeaKvIRrEptL1epOFb5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX4XzMajosm0ns
 /Q9wA+s6MoX9OWx7xGCDfMsPx+9PrjNPORMpvuxtBraB/uzH7zDV29fnVT7mfDo7jArZDzGzSCq
 CzZZvGxBadNC1QevQFFlPJqlnayp9+o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfXyLHV6R8sAjV8
 jTq9gr7sweV174ygL0C47jxzV1g4VD01+YtsL0N0NZFklv5BfphQH3OLDy8U8xcaVCLkS62lXUy
 xHpLOqRrp5XpVupSNzS1b4PJKa6JYVsnY/RfkEtltGPdZmn0a2l9plAPuUTJMu6WsMSY+CMIQ6h
 JyRtc7aCnna9gIM3CGoYfDSQFoljMKqWFyyp+8nQALLH6f6cuE2BhLZXupKf8UZbly5kxN57cNu
 nGHrbMm30Yg/pDQgfzqa9HKPtI2Lwt1TsLWrLIykwAKiU2CeTwGojYWdTMM//QVvtbaIbmrytcj
 EpvP6cp2XKhmQvv1VLHbT9ZS6KELsvOfDcMeLVponowc13GyYdVqXptyCjLYrto1jcv1RMrEp7Z
 bRJtQX1Aefa643khDLIysoA1W1lLdEtvCiGcLON6WlrW9vkyBn5yd+8ezXypP5Qwz26gK6qb/Bl
 goLkS1+kTYS9TLhjxcA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053

Hi Krzysztof,

On 12/16/2026 1:13 PM, Krzysztof Kozlowski wrote:
> On 15/12/2026 16:13, Manaf Meethalavalappu Pallikunhi wrote:
>> The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
>> that provides power monitoring and limiting capabilities for various
>> power domains in Qualcomm SoCs.
>>
>> SPEL enforces power consumption limits to prevent thermal overload,
>> maintain system stability, and comply with platform power budgets.
>> It provides:
>> - Hardware-enforced power capping with configurable power limits
>> - Time window controls for power averaging
>> - Energy counter monitoring for each power domain
>> - Automatic throttling when power limits are exceeded
>>
>> The hardware supports multiple power domains including system (SYS), SoC,
>> CPU clusters, GPU, memory, and peripheral subsystems, each with independent
>> energy monitoring. Configurable power limits are currently supported on the
>> SYS and SoC domains.
>>
>> Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>> Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
>> Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
> 
> Drop both.

ACK

Thanks,
Manaf
> 
> Please drop the tag, this did not happen. In the future, please add only
> applicable tags. Otherwise share how this code was executed and tested
> on the actual hardware (make process, like building code, is obviously
> not testing).
> 
> 
> Best regards,
> Krzysztof

