Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606376;
	b=1XKKFdHA0qExHoY3IuYgRwVWY23rsuwglJVRLzbRbpqfGEiUihNtfTWYxolik2w01Qj0
	 kGj87omsI3p9Q5/uFakZ7ja6wyBjyV/6/OYomtnZhm6m1TWD4R+ULfsFYhLWJanpPMhjH
	 IdAUxY1e8UPXrgT4F4NZiipf+drdGTZxlKBaX7bGwnYVXqxlz0TubRYgODK8oIvXYO9nT
	 0CUQ2Zlhr/c5UNhfiQO14BBxVDu7bX/+PsQCp/hiJsbVrzkDluzg2y9CwDCNKF2lcr+WR
	 JT2hILZLjqFy8EM/RKpTj0JKNSG4ev4DvCKM+Hk5W+A0mkEdEBwV66Cl0rZ6uzLG/hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606376;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OBYaNRTEH/hIDKpieh0YrZlcXi7xwAnkePiwt4kmrEo=;
	b=5m1K3dvfboA60iNU0ZQJ2xg0zH9DyOv6VYxTUKo8fo+m7a6d08bKsxFeD0vP3L9DIdkz
	 H3w0gSXzTDjTxOwav2OCUCAx0VnUue/VJWyCVMxk5/wF9U0Mq81a1UuurrOWCxxzZRjd0
	 vy7H0+xk280j+lVtXZR7Vq+saVSPq5ot/m8q3gwDzOvDBR636BSHz76O1NW7nzgaN/CuN
	 tlFdQTE7uljG0inKwJEffPaUDC6GxrqUPSJwUsw6roKPSZvwsk1euS4/9P5RltybvET08
	 Z6jRax33vdrIpsRnVha+7EeioBSIUGAEdoSWVdxENKDNwXCqLjkrqV0vWSLom0mlo5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BT24bZNN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HhwulgdQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF876606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 01:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF876606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BT24bZNN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HhwulgdQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706f7l1441434
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 01:19:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OBYaNRTEH/hIDKpieh0YrZlcXi7xwAnkePiwt4kmrEo=; b=BT24bZNNBUIT3oyb
	IHxmOqVQbTHjaIGoJYbwSjPIYTG64UgNvqNviDtVwyZidW+LzTVYHW3CmLyjGS1y
	15d/4KmMK3TbpKeF5wqHqZK805zxesKD8RiLyOiShoSt0go//Bt2Ya8Xk5GeNKIT
	OtsLEUXOGQg9OBIP9Kh+TxSzwFhpzBoXSYBCaw5WvymIqLMQ7AdRJSP5Sv8s7YT5
	dOgewXRYclmuO39DdeMNbsZS/L9p94bKQuG1pzdjOtwdxYy0+bqhOEOvHRfAHKHu
	qa8rBWD027TbOx27Ky5HBGHSGfjxkKvxmm/umuCBtBnqRLzZVI5tkm8+kPeZkuTa
	f97U6g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs4ycx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:19:34 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so4143785a91.2
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 17:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796606374; x=1797211174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OBYaNRTEH/hIDKpieh0YrZlcXi7xwAnkePiwt4kmrEo=;
        b=HhwulgdQLsrLP7lJPA093gOaozf+qwwrMuBuyBaJg57uPLTonsPfli95vhOItLTLgu
         0Y33owr+mvEX3tkd5Xxqm31+Uym2VtEQO9ThfV9QdyB4TxfMNq2hbA2O9xEhObZp67K6
         n6vOSVsLzgtkczATsKmDWzP/qNdKNG0fwW/dZ2NzTIVlu61q2nEqntsOrP+v7ix2DJku
         rM55hUxu+TTOlvXCHkq/u637DP1zbVyjQc5tZTg8oPzRBu38RJq7Uk/+13KG7Xkjb3kH
         uZdNnMdBMJVKKrqQYVemR9eHAt+AIpOLoP8dE8W8Vp6jVXgvvDsJTCchycgzoLdGEgp9
         jRjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606374; x=1797211174;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OBYaNRTEH/hIDKpieh0YrZlcXi7xwAnkePiwt4kmrEo=;
        b=swfudSVADqPSiJ7tkXLvS91yL917PxVNIKc2Fvt4NGL5+FssJwjt/l9aRHI1AXcrfk
         aiyOFCVLtlQXW8/Ab1XSE8j8WQpgnek557eX9ny/mkvp+SfnYdNsrM3JWKzSX3c6qjE4
         uT2QzMcWUQIYi/JjjFj4e1Ne21mhrZ2Sj6A3zx7a/vsUV8s1+aQWpquqxYgUqNPn+T/c
         JTP4jkkZwTsd465cZYIMMA9ZshXZ7ojaz6Nkjz77ruybb1C/0UPFUfsIzTlMJ9ghS5Ac
         cEm4/p9yqla4e4+Sj/Ciwyuwa/AolwlWpm8zjIVPXYTRsI87kUWnkxbPJASx1FeiZUJL
         2LuA==
X-Forwarded-Encrypted: i=1; AL+hErGnQ88JnAUTBVql5CBpD+oq7tUWS5PVuOaxkrMcyExa7+fuf++TB0fGAd9LXpv+AgpEnjUxKtw1hyoS@vger.kernel.org
X-Gm-Message-State: AB4q+uEtyjNGwQ7xJGgRbDJxhsdd6PDRG0FCVuY/IgnVwFacBbsInYDi
	wBx9n/QTnNiGIW8/NMvrkPrZfiO8B6lvnivMr4A/suM9MTFAqtGw3yoiurm2LE+kMpGTccTh12m
	AFWwey+A45z6XKMQpI78LrP76yxZ2Hz8YIK2RzmB6us/R8GV0No6JRs9j+3TAV2G3
X-Gm-Gg: AZFdTZe/pO8fAeOZnw7+15Yd7+mDJyPTJ3kqVoCeMZ+uIEJei5PQr3abIxIwccBGe58
	cc/9+T0Ro+6JbmauHDIbPQpJ0Cgfp9R1pekVikOuVNY4t1ufAjI+pYQ36GivPUCJVuIqiFhBHeT
	sS9l2sJ7jz6DfcGwRjFBjNYY6bldLbqCvugGUJ0f5Q+e06WZ/yJzwJN8iyZQTCKbkJrQ8EoISJg
	0aAKexMId2TLS/ZEhqOeMXLFrs9Z7wbRaF9pDCfxvBlGiYYBfol4Ojwyr+2Ho4PAX57iDqxH2fy
	vTVw97/XYNmTzfQS2d/xIznmN+1xt174M8MCEkcjHWJd3UaUowd2DByxfapDQeTIwr9BVPletBz
	IyJoCTl2T6b8lJZtzcxRjQGemdjOMujYTsGDGeOQpXcYv0G3wsKZh7RGN+czd3lmm0hTu
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr8341040a91.15.1796606374106;
        Sun, 06 Dec 2026 17:19:34 -0800 (PST)
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr8341022a91.15.1796606373675;
        Sun, 06 Dec 2026 17:19:33 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b616502ab2sm5453671a91.0.2026.12.06.17.19.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 17:19:33 -0800 (PST)
Message-ID: <c2a5a290-7981-4052-9e00-ff2db324ff0e@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:19:24 +0800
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
Subject: Re: (subset) [PATCH 0/4] Fix the TraceNoC probe issue on QCOM
 platform
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Rob Herring <robh@kernel.org>, Leo Yan <leo.yan@arm.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org
References: <20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com>
 <179642739288.1649732.4961249508707856828.b4-ty@b4>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <179642739288.1649732.4961249508707856828.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX+Y3WYdS5QlGL
 kKVxa8XdGt9d2bhpDO4hlb0l8Mn8C9iPLkcU2kvRtZUx9ppJ6g14rK1NybCgJCJflzxoTEaBjH1
 4DiHaY9kNyQq/kcDo536WtS7MlrGYP/ZimIr6ed9KmQ7dGwLKc2UQhE/9OVF6zrglVvmPdSbVNF
 gdSJqtyjpQa8UPu8856prqJw/k7JD72m9b93F+VzM80ftA2mFRIM8ZwAxHpDBXwhRaZ8O3Qrwie
 +KB+bMHYrCZVazSGVoKcAy1LxTm+rsbTg+Itey1CiPeDJd39yVEv23vhyefE11UE/7FRrV/ivit
 pj2uEQEvC3pIJT3FcrrPPR7+QGk6FcRln6EZjeJvoZmyWSDhy3koeE01z/gVf2Pu5XGRXUGVc1U
 zCiZc2ksED7vBYs5fF4SxY+d5/4UupFJNzpn50D9erBYkMqHk9KUzKGLnkq0qF6aoVQBYyaUbET
 eWQIrcCbzsy7RuAtiZQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b1609a6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=eD4vI5nDAl9c2b1NvE0A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX+lZo5dkjL4ER
 dCjb0pjuGm6IDb+zRn90dkergeIcazBzBNt08ffIsJGjGh1eBwj5tjxJVlNbKZQjVnuK/Y5xXxa
 ro9pkt4mM0fOzPmsQvUymfpgfVTfUdI=
X-Proofpoint-ORIG-GUID: stovahd5FVVRZJLQ2X9xU1rOH4Ue4F3c
X-Proofpoint-GUID: stovahd5FVVRZJLQ2X9xU1rOH4Ue4F3c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070001



On 12/5/2026 7:36 AM, Bjorn Andersson wrote:
> 
> On Wed, 18 Nov 2026 15:01:42 +0800, Jie Gan wrote:
>> The traceNoC (Trace Network-On-Chip) node on kaanapali, sm8750 and glymur
>> is described with the "qcom,coresight-tnoc", "arm,primecell" compatible,
>> so the device is created on the AMBA bus. To bind an AMBA device, the bus
>> reads the peripheral and component ID registers (PID/CID) at the top of
>> the device's register block and matches them against the primecell ID.
>> On these platforms the Component ID returned by the hardware is
>> 0x00000000 instead of a valid AMBA Component ID, so the AMBA probe fails
>> and the traceNoC is left stuck in deferred probe indefinitely, leaving
>> its trace path unavailable.
>>
>> [...]
> 
> Applied, thanks!
> 
> [1/4] dt-bindings: arm: coresight-tnoc: Allow arm,primecell-periphid
>        commit: 2709244c36f37b8ef01c592afb2736b6060e93ae

Hi Bjorn,

Gentle reminder.

The rest of patches also need go through QCOM tree.

Thanks,
Jie

> 
> Best regards,

