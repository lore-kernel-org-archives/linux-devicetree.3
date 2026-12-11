Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981471;
	b=DYYnyyyqIwwVe0P9FZwRVBLScBu5GkxycIvVYV8NNk3YTRUW7MRhmaDNrKs/D1DMO74p
	 ABvnfrB3bVn8V0OTltVXObNOcnBPvUp5nnLIJbQ7OLRBkQpS6DXPLngw9ex8rfcxMmqcL
	 JDZLIAA2H/hrTYXcLiz6foEudE0OGSRDl1x8zdxeK1F9OWw3nElLHGwGm20VJs2IuQSdi
	 GwPqb00p+YUEd8I/bZf7huIgy1C3fBY+KyV8cOPndhLmkcUE1CSSazHP0vDR2hhtSDTCj
	 E+mbRNleOE7l1xUiSdVCk1oFWsLmvXBTFjb1mqdJLm02W0N0KLLOeb7lwF8NC5OhjFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981471;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rN4EgKdTBfpal24RQjbc43mRFzX07nO3B67YVUpMX/M=;
	b=uYLUt9FJMjcQx80G9+eHYdvBlII3O2YYID2+Hialq4W4cPIk6qgRllrj6gZg7jyIXcRZ
	 AbdTp/T0XZKInUCAoWwLWH7lLdzUwxExvFVHv6EmXcZk5GcLpn489rS/zMt/ll60YjruF
	 bEHRUx37W+Wu7FLHGo5HTL/yXXOIbDjjOvKyD8WZh+afrcXSYHk8LBlOOTRWbcUfAWeRv
	 u3b1A2ACsz+FdYnlNiAPJssCCHcsgOVLYxp/OSeuLlGkN5E6tZkHM69F3OZwIhl0+FJKD
	 /G+Dm/10I5u9jvME9z4nMKPC/dJcksfwOXjTsMSoF1KLZkDz7LWaIpplTz6uQGnShMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGOwI9PA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdiMi59Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47571606A330
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47571606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGOwI9PA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdiMi59Z
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pW8k2956625
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:31:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rN4EgKdTBfpal24RQjbc43mRFzX07nO3B67YVUpMX/M=; b=DGOwI9PAW0vVYj+Q
	7E6GxwMou6DHl6dzZ5jKgLYNS7Qj69ypNf+TZJ2Q++MYd/J5nuR2RVQhEeuhfA2c
	aUUpiXadrxK+Y3KBx1mPsJtZp8BevIgWKv6I/BDE3tKLD1V0vjLO4LjH8B8UCphj
	Eh06VsnkbyGXlwlKE7fAB/7EzM6Bl6tUm4j1d7wVoLbM6StVAOjamiDd1GwyNb6E
	z+Q5DCwYSfwZC6Yl0zW60bO9wWrUQP7JEMwAirLInIGhjO2hSy5lQZWsEEn4FCUm
	J6Uh+ywoRKzIVaw3IijBITmApLJMDBOZQdq4Y+Vtt2dJnHbgtY2goDLqvmdgqmYT
	BfQ2YA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2ccf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:31:09 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e66b88b31so8026981cf.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981469; x=1797586269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rN4EgKdTBfpal24RQjbc43mRFzX07nO3B67YVUpMX/M=;
        b=hdiMi59ZbNJObOMblKB2AixaxHzoCnceo6lijxtaIRnp0QEyT4K+jPfQhfQWXqUqhl
         VuL7592/PDOkvKSxfFIE7JkMkPPSHvMUgtWgafCj1ZI1nHkK+6iULWofU2JG4oF/HAaw
         Y2oqTKXrP0DRMRYJMjtOXpPKZmu9YT0ve7Ud05v/FD0J0x5ySQvYX3Z1fmkGokunSvHk
         wY4bd8aBMeUuZWoOCW9yRN/JOvqcdZ0cCupnYDrOyOJo1HMKVUU38m9yYhhKcQVcK5Ku
         5mWK35FSzDTxGJdNHNjZKB8rLCAXgI0zKo83Jd6RQ3gQ7jGBbndGFOTRtCyeBofu0RjG
         /Qnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981469; x=1797586269;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rN4EgKdTBfpal24RQjbc43mRFzX07nO3B67YVUpMX/M=;
        b=MEfqXs3mokimONTPw6O/N6LF5O8F3zhwAYuGW3TciugoRe3bHtvpz9bm/gKDMhg8MQ
         ePKCmV7+g5CX53T8HxRslfNqsDghn5hJMHeUNXyr4HxGmUPXkRYFpjPdEaUrSn/9GFUo
         pilK+hINAIRF1rst7vkEY93DM/xqN4GWvWQbm3rIDqbdnH89BxVE+rrkwWk/Ea6Ev+4C
         D8h/ZRzH2lcpBvMS6M/2kXMJwGBmsXXyfkFFlcqh6WOSPUaGDHJcEVmtGP22Za/dEmcN
         S8MMu++/fgT6lRiPfRTAkj8GKyU0pI8SnhhT1sYVNgxeod7bicWgeKHEtgp1TLyLfMCF
         0xVg==
X-Forwarded-Encrypted: i=1; AL+hErFNoZtMlN1Mis5Lx6QpXj7AMK0g61lwD1e8VlpnQBMloHiwRLfcsvDBhrO/bbWnkjO36VlzAz0vCLzV@vger.kernel.org
X-Gm-Message-State: APuU4Z83QF4xoriZXR13ePqMtJLRCP113NOwXRfvSFfmNYTjDvaB34Y3
	itAIQjNJxmfOO37XbTYSh3mdOujQGXK6PH5fLjOEkc9yWXCXhgMaRymTk0L93l5D1yg87yAbRHn
	2dGcPdynnGGuX/cMa3XrGOQtQ1W+tmrQSuXx6deLTvdgl9siGknh02IAHr7yoOvCQ
X-Gm-Gg: AZFdTZfzjdBDEvGP/bDfNa3qunI7h1tMjHzYLCY6G8+Y+8k1l/OTMSty59/NaDGwM1N
	zDRPn8iD1tW5C6oM8aPZhVnMbUrB6xpay914vpTaThhG93GeudZv5sYCPOhzOtVxnlNbTYSDqx5
	HDQTj4BHs0RtxkuTZeNW9PyAI/MWlWWrpSuA9qhSt4t+B1rKIlm/IX3On6Kxv6v30860LufMeYy
	jUJ6STdZ2EmcIiCufmx3DEu4fxnHM+Yjmoe41P0WleiVf7i0E81tj76kAd1dgyyMZewzbF3snny
	INgD/7yBGVGJvpx1F30hnz3yFaRLqNJZzLlCQH4Amw5wYjGgvf43xkKleJ7acFa83j7wYKV2Ez5
	PSUZB1Qa4QTd5bTM1Jf7ULMZSlAv26Ey2xWBUb0KaN3lwdONSxOTLK7RmgnZ7T7tGRylF2mV8J0
	qgvudC2e/21KRf3w==
X-Received: by 2002:a05:622a:651:b0:55c:9c2:f3de with SMTP id d75a77b69052e-55e991f26fcmr38463511cf.64.1796981469180;
        Fri, 11 Dec 2026 01:31:09 -0800 (PST)
X-Received: by 2002:a05:622a:651:b0:55c:9c2:f3de with SMTP id d75a77b69052e-55e991f26fcmr38462981cf.64.1796981468512;
        Fri, 11 Dec 2026 01:31:08 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7836f4sm35132935e9.8.2026.12.11.01.31.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:31:07 -0800 (PST)
Message-ID: <72dee93a-ee97-41bd-93aa-a6a423e322bd@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:31:05 +0200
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
Subject: Re: [PATCH v2 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Georgi Djakov <djakov@kernel.org>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>, bod@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-5-atanas.filipov@oss.qualcomm.com>
 <bf1acd88-83bf-4c33-aa81-d38ac66285b8@kernel.org>
 <e91858b1-0282-4165-8f51-b9e9e60ba1a8@oss.qualcomm.com>
 <271b316f-d99e-4030-b2f7-f5bef880cae0@kernel.org>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <271b316f-d99e-4030-b2f7-f5bef880cae0@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX381bBTbufA9X
 u2GMWHYgQcRMY2hV9XlWskBZKMP3eEzc8GRcrbgSphhvYes+Rrt9WAGSFVcuvhb9Q6D1JjazRwp
 rj0wV0Bu445VlaJNn1BqXZykhKgUmnhOS1pqBy8Oh+GIzC8teVHSH09Cdsx2bv+nqix9oymEth2
 SvJ62PwMjna+e3kMJnCI+FnBKZ9e7NDFrsFO2WGEvYuXulBPqU1bgkvLwRZ7+zAAzHveRjo8ce8
 2XGs+JT45L1YjLoNvHWlGCM9xnqDleoA5UjB8+D1D2BuovOiPy9fxI2PddNqA3fwDQw1BA9XOYE
 zp0QaqYP3IN9pLaWZgUFbvOnA4LG0AAMuo+evRCXU94OGmH3ZAj8xtHsF8fcQCkDi2G9AYommPu
 zZ2k5s/PDEJvC1kRH+3j+5mS/Q8ogOd7/OeRHDlTP5WgEXzYap3B9kC2Z0rLzzuVYeilS+fszif
 N38qUR6Wo1xWDrKqt3Q==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bc2dd cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=9kV24CoqPET-6cmp8SkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: MxnvYB9redMJd_FbKl4Cg7wtxTbtzZPG
X-Proofpoint-GUID: MxnvYB9redMJd_FbKl4Cg7wtxTbtzZPG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfXyXbELc3tKs9W
 vZ4U6U39CjTjLmapRbMNncvcQ4jNtXVd70N+YUZpWy1oVIw4YDbR+31XCYKFPsUQirXAzkY23cH
 iiAXmFI/YRvk7561Q/dUP6Yf6lqa+mk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037

Hi Georgi,

On 12/11/2026 11:12 AM, Georgi Djakov wrote:
> On 12/10/26 3:33 PM, Atanas Filipov wrote:
>> On 12/4/2026 2:25 PM, Georgi Djakov wrote:
>>> Hi Atanas,
>>>
>>> On 12/4/26 9:53 AM, Atanas Filipov wrote:
>>>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>>>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>>>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>>>> aggregated votes, and the rail level through an OPP table.
>>>>
>>>> On every runtime resume the driver writes the static QoS settings and
>>>> enables the camera NoC error interrupt.
>>>>
>>>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> [..]
>>>> +
>>>> +static int qcom_cam_icc_set_axi_rate(struct qcom_cam_icc *camnoc, u64 rate)
>>>> +{
>>>> +    unsigned long freq = min_t(u64, rate, ULONG_MAX);
>>>> +    struct dev_pm_opp *opp;
>>>> +    int ret;
>>>> +
>>>> +    if (!rate) {
>>>> +        ret = clk_set_min_rate(camnoc->axi_clk, 0);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        ret = clk_set_rate(camnoc->axi_clk, 0);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        return dev_pm_opp_set_opp(camnoc->dev, NULL);
>>>> +    }
>>>> +
>>>> +    opp = dev_pm_opp_find_freq_ceil(camnoc->dev, &freq);
>>>> +    if (IS_ERR(opp))
>>>> +        opp = dev_pm_opp_find_freq_floor(camnoc->dev, &freq);
>>>> +    if (IS_ERR(opp))
>>>> +        return PTR_ERR(opp);
>>>> +
>>>> +    ret = dev_pm_opp_set_opp(camnoc->dev, opp);
>>>> +    dev_pm_opp_put(opp);
>>>> +
>>>> +    return ret;
>>>> +}
>>>
>>> Have you tried to run this with a real client and PROVE_LOCKING enabled?
>>>
>>
>> Thanks, good point. With PROVE_LOCKING on RB3 Gen2 (SC7280) and CAMSS
>> as the client, lockdep reports this chain:
>> icc_bw_lock -> prepare_lock (clock calls in set()),
>> prepare_lock -> fs_reclaim (clock registration),
>> fs_reclaim -> icc_bw_lock (icc_init()).
> 
> Right, this is what i am expecting. And there is also an OPP call that makes it
> wider than just the clock lock. The dev_pm_opp_set_opp() under icc_bw_lock also
> takes the OPP table and genpd locks for the rail performance state etc.
> 
> Probably the best would be a commit step in the core, outside the icc_bw_lock,
> if all this can't be handled in the OPP layer. But actually can it?

It seems we have more general issue :/
The camnoc is real hw block within the camera subsystem and as such it
shares gdsc, axi and ahb clocks with other camss cores.
So per my understanding it holds the requirements for an interconnect
provider.

However with the current icc framework and the things you have mentioned
it seems we have an architecture issue.

Maybe the main question to be answered is:

Can we have icc provider with his own clocks and his own opp as of today.
And the next question will be: shall we support such an internal interconnects
in the ICC framework.

~Gjorgji 
> 
> Thanks,
> Georgi
> 
>> In v3 set() will only store the target rates and queue a work on a
>> kthread worker with SCHED_FIFO. The worker will set the clock rates
>> and the OPP outside of icc_bw_lock.
>>
> 

