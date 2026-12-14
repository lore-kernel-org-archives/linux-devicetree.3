Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239155;
	b=Q0T5m7THSvcgiLGGKGFS97KL/O4kcmU8emt0wMKUNNGcw+quFZ0SHDpRbQWe1TTxrjrj
	 AdjcCdqjFijcOmK7xy0cI9b0BC7vvDrs6rnRCkVh5tg9XR8oOyK/lB3Zds4Dtmw99sv8d
	 lGjpyq1scfBhzpFiLgCTnrrwRjMJxxdq804xaJvzKe3naybBNxb2D5jBwLOCGCVNPepYM
	 AaE9sqOwav+BHJd1fKwvPy3vyrfTs1pr0CAILv8rd1DBhZvnquO7CsCjv/v1R4qtWTEwm
	 +m6OEfOiNE5TaC8PAsgdMTCi8E93x0MJn358Nb2PTx1z2miEUS1W+TX1zYTuNcT2EKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=;
	b=0GDHxYaHm8FI8f23Tz3PAvAm9T6A/fZCNo8dR9h7j9jHcC74qlsDc0fHrPa6f+H+Wrtb
	 7K2vVHSGoKaj05JHnACPjUZgKbUowwGZyXv9iaDFm2/NXOHpg8ZLK7162vqN8T48gQizs
	 x/4KjSlPXg+STSPdGZeYJpVbm0EoGEv1BvM4/yuvhud6sj/dKBKsQE7kjNyC1kgkzq6xL
	 1uKb/8WrESakbtexvZ/wlU3z4q1eZWK7dfIufdQjnsy2ePYeUE7nVfewK/c1tyzZWNF4T
	 ynvNgWdKYZdnPjlwwZTgD7jCxI10i+TnZ4srEiycVgb9Nw3rzkoP35NhtdAvJXNB16g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdwlNegH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSYhBvAy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC0B606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdwlNegH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSYhBvAy
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8vgGg2988415
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:05:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=; b=LdwlNegH03RasO0P
	ptSeNCX1m4d7EimBjnBRbakm7EAsHheK4aIp06aO2T13ojgMymVL3xnaRD8D09sT
	OhHd4hLf8yO2Ab4zr7aSmtu5yI7ZLNGBwyGaU8mg0fENuOgpSN39ueeSi83wzC+p
	nOl1m++SeQQMRWUemO0tt43tH0lkR203DfDLd034SJj9n7sf1b0ZYpJiZBKy3iGE
	tkWaXiT9odPLAcQkPQY492UbccmueURQtRqoXbNECkhKREYtZiWTjtD1RdqCIUP1
	J7Is4vwGDH62/F8MNWdxmkSePRSPozeXJ5F7ivmE06PmzkfhIQUzxNofgsQdOpiF
	rDgOyQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9811y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:05:54 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b036d5778so7247985a.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797239153; x=1797843953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=;
        b=MSYhBvAy2ODwF2AniQMxGzoxy0oR8oMKJu/LdZlZTpE5vwOQ0OsEwRPC1hrZZnUaj+
         p+GpJkwL34ymG43KTZ+GI5FpE0wJDE16lJ075mi0QJ0jalQTq+1YSgoQp7tKOnDpr9Ge
         pANUgxLOjFafJ9zWz7vBV/ba/I2cjXIZdOqgmJ9uteh8sVfNUGdZsJK5hrIUzG2HTuZ2
         bY2k+mCeq4NTQHlJIfVwKKxIDjnaF69VD1DfedItVh1JxBiEtHxOThbCBv0OStAQHnSA
         XRKmyE4yjIfsMOBc94/CJfQvQaA1suh8OZglF9qXqLEK4j2DQdT0ULPZeKfJ9FmoIoVt
         oXCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239153; x=1797843953;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=;
        b=POsVbutdkKMZfRedFs14zM5RoWVf8CsAbNAtSigS1TsbAlLQ4/U24gqsE4Kg6x97gJ
         0QUPs9kLBES7PJcOMl2P3qCF9NQ6quOPWHik3kksc+umv5LrwSDIZdcFT02jyfpvzIKC
         Jp9kZHpj97Qo0q7SZyrYbG5q+sVwMjcR0VNG/xWJiCZyH4TF+Sni/IKhcr9JF8fDHhGG
         4Vl0Ycz71vQoHGZyKKPF7I5PHM66PHHxaUmLsSNSuIcGQiQEFwfl/McfnEQQpndwUliK
         DcK7RU9mWSpZ238k5k7NofbLsp39PHvq96Uz2TrmA/CO/IYHM6gEyrU2L1a9vt/kPjp4
         hV6Q==
X-Forwarded-Encrypted: i=1; AL+hErH3VLMWQ+JZm+SfbDLOjOTldOj8IT2H5I464piyB3zXbeaminXy19gG6g/+3ubvpdvUmvQwdKTUv6jo@vger.kernel.org
X-Gm-Message-State: AB4q+uFcCBNk91mqn86VlGjfiMSLe4Ig7htOcrhaVdmV84/mJmMgwd1u
	0bIqdNBQZyienGqBcyWpN2njCmMOYS38lu2kRKk/XWwZ3QggbM/Dvp9eKz2mQNsynrL4kYTv/3u
	xwkYVe81PRlAviy0NFsw2hu9mMgwRbtGE9SP3OBESpAWGoV3MxNnszZ8k7YEgU2Ly
X-Gm-Gg: AZFdTZdN4Ylip1+ikwXMeKBRLr9rKBJPWp3u6ktnowuCS11wcAagEzujPzinXeC5yBX
	uCXqJfqKhfo34WQhVjyRtm3mnc/0aK4QPkYY42naZTqV9TpAOrx03oYeKPu1hHiiYSC49+KsTUK
	h2olc6UvmGuj0JJ2UYFw6GpwHWfCy/ZoJAAwU4J4zKix2gXc5Cxecoz1XYiRV9RHRJBF/DQ7UIH
	7ktSwS//rBMrYnOVTj3kjneE9+T8Ig3K385NeTlMMKkjyGT+JgzQKXg+/HChiuEu4VslbBpaB0h
	JLWwZuQ71ev2iYnlTVjkZvnO44LYD+XGn8P633vm4ApXBN1jpzWjTTA2Xqitx0kZZHhrhKr3lGG
	oxCtysOyI14eFRk/zRgTTsrvgT4+y84h9hXrDeaXTes/nUQe/h8uSqFDhQPQpgvDyZkMYcmo=
X-Received: by 2002:a05:620a:561b:b0:94c:9c7c:ab5c with SMTP id af79cd13be357-94c9c7cabaemr183133985a.6.1797239153080;
        Mon, 14 Dec 2026 01:05:53 -0800 (PST)
X-Received: by 2002:a05:620a:561b:b0:94c:9c7c:ab5c with SMTP id af79cd13be357-94c9c7cabaemr183128385a.6.1797239152499;
        Mon, 14 Dec 2026 01:05:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0f148fsm1920212a12.28.2026.12.14.01.05.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:05:51 -0800 (PST)
Message-ID: <e9602a66-914d-4144-aa76-97fd0d9826f7@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:05:47 +0100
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
Subject: Re: [PATCH v5 0/2] drm/msm/dsi: reparent the DISPCC link clocks at
 runtime
To: Krzysztof Kozlowski <krzk@kernel.org>, Yong Zhang <zy349931@163.com>,
        robin.clark@oss.qualcomm.com, lumag@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213232043.9933-1-zy349931@163.com>
 <c115e689-f39a-4a7c-951a-37a8906b2726@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c115e689-f39a-4a7c-951a-37a8906b2726@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fb172 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=yVgkzcpbXMcUTM2A3iIA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: O9n9uIj-P1GJ6zDcomCttAYgkTIGGlr_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX0Hc2E9E6cRRj
 pWF19Ad4fAWMwcn3PmeVbs0+A2ez8nnqVt9nnZLpuPlaStvO/9Ae7KmBGi7LpBbxxcvcV6t2x1s
 5Sy7cEDwL908WP/aJ01tpWqe1OxEDTnnIRdrAlv8fnJiIYvi8LrEyDi3fLS6eQ4kKuTeJYTnQyN
 HLiqHDrmNaiTg139aMiPHRgCJyXGu/LEo6PIBgPICdaiqEy4iTsVWdmnHgrrMBb1VYDNfn1xKki
 C9F20WlYgt03pgnsCjYcr0/17p1YxfP4442nmsuOoIMzSlGmZbx6+hxSOaVoibwKuZONO/a+YQp
 vQki0UpVqfvvXcrVTqm39QzeGHGglZ6rM2tse/zkTTJyA89b7yamSGDBsmCxIOh6uN8rBv334RB
 VRXMGJk8xgMC7tMytw0qZWvBupdd90qmNrteTWtXqL0nrKfCY8yhYH4+7P7f2vLNiDD2MYa7pR0
 ajxJHfRdowlm6/xHPeQ==
X-Proofpoint-ORIG-GUID: O9n9uIj-P1GJ6zDcomCttAYgkTIGGlr_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX2YBcIhlwm56Z
 vo82VRWySylBO7Nf/LqlMzBPhm8fSJyKauAVTK/D/Hp46Cl5iBMQMBRbXUIgsdn3zMFJdWYxiCy
 ADOPOqgQEbB3xjmVt5pQJeYoLLHtOjA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140035

On 12/14/26 9:51 AM, Krzysztof Kozlowski wrote:
> On 14/12/2026 00:20, Yong Zhang wrote:
>> This series makes the DISPCC byte and pixel RCGs reparent to the DSI PHY
>> PLLs at runtime instead of through assigned-clock-parents, which are
>> applied at probe time while the PLLs are not running.
>>
>> Patch 1 moves the reparenting into the DSI driver, after the PHY has been
>> enabled.  The link clocks are not enabled yet at that point, so the
>> driver prepares the PLLs around the mux update and the rate changes and
>> drops the reference afterwards; the link clock enable takes its own
>> reference.  Patch 2 drops assigned-clock-parents from the DTS and passes
>> the PLL and RCG clocks to the DSI hosts; a bonded slave takes the master
>> PHY PLL clocks.
>>
>> The clocks are fetched optionally, so platforms that still assign the
>> parents in DT are not affected.  The new DT requires a kernel with the
>> runtime reparenting; the DTB and the kernel are shipped together.
>>
>> The dsi-controller binding update that allows the additional clocks was
>> posted separately.
>>
>> Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clock tree
>> work, and no RCG update or PLL lock failure is logged.
>>
>> Yong Zhang (2):
>>   drm/msm/dsi: reparent the DISPCC link clocks at runtime
>>   arm64: dts: qcom: reparent the DSI link clocks at runtime
> 
> NAK to all patches from you till you slow down and read the docs or
> tutorials how to submit patches upstream.

Likewise Yong, I'm dropping all of your patches from my review
queue. Please have your LLM read the documentation thoroughly
and have it scan the last 10'000 messages on linux-arm-msm to
adjust its behavior accordingly

Konrad

