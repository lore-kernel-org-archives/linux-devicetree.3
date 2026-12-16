Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435677;
	b=0CvcxliBXMtx85/3SdLyal6ELcsb7elP1VC6QDH4x1/qmdIGKsuv4Qf7Wv/mKanAVoZ8
	 fJduVIauD1vKQx980jyyne/uofh8Qcdu3AXcZmafqbhODG1xJc36WnWIERWtzjBieTjUs
	 VMED3gEOMoMqkmJ9KoVWgg89CUM3X66j+GVp882ccCR4KidspbnjIcrfAOQa9yoR023XK
	 VRDCbTkJaPcJ+IlNRSv/PIgFhpChfYR/x79pVXsEOMqTukYOwJgwBuNRKKIuwvQPIJpM1
	 gEtFNquTtnAQYOUGH/F7BS1y6cMAdpaC0DPEGenjkjTp+4+PUJYRd8oLLIF45Ba6pbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R7rs95KwMtxImANxAAKb92R4TnugEszNqSmnAPw20oc=;
	b=3LuZNWPTGrwm3WI8gWd8ZOCzQ8sTBA7KvM9fuOmp3l50yZ3wNkVkn/+IwXFFrVgilJ0t
	 i22F9EwmWwY8zzlqFEHNdgLoAXyXWu82vGyZhY2JtEg+bdsdwHtS66gdF/hQPoAuE3Dt5
	 jzQsZ9VrrGXcB+FRwXTF7MvfE2o5epdfgHykBaGknZhndjLybczB9wKqAwSkSSXRsmMhA
	 aLNt+PH49KRTEoOpZu2ryGDBu8gsAN3aJqFmxAr0Sqn/PqcaXAdD9gWf5qoEFFptLmqdk
	 gIxcRL/W3NbETMkUnGdgpCuW7G767yPFEdq/DhZTzIoFnUajEOgR1iFUHprQ8tYFyDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ODDAXsZ/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EwziybC2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967A4606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 967A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ODDAXsZ/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EwziybC2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHQok2686117
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:41:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R7rs95KwMtxImANxAAKb92R4TnugEszNqSmnAPw20oc=; b=ODDAXsZ/kJTC2tQ6
	3XiztpAwmnJc34I9GwjLT+U7Ic8x09fHzuUOsgcqAFagp5ZTHTrC1f7t2xUMTh1Y
	+QhQz2VooHE98klj8kA6AKdu6MqKriJm4T67QiQT1EBM7QS7ys4b/aigNGFQ5quE
	GnOmO2rMmWxUgeKSny9UFDgZLfCb7MJlz70X+dALx3kXBXwQUGbcoaww3uHu7CRm
	r9CAUVII9kMgNkBwe5KRwID0w+eX/GHM2Wbbd6AYkLOmiDVt2kYgfTGGEQmnW+5Q
	CTB1YYhzN6jS46tCkA5uJnT5eRRHRwtwj3j1mRX08My52hpwjq442tQAI/htzvk0
	xsLvFg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9craf3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:41:15 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so142876e0c.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435675; x=1798040475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7rs95KwMtxImANxAAKb92R4TnugEszNqSmnAPw20oc=;
        b=EwziybC2A0qHdYGiXqSg87tamlBLo9P1DxH8Fp+UGxGK7pa1Z+eYMlj3gamwK29KXm
         yApGVd+IKxWJ0XVzISgx7bhA3WhhLy/BkqYaLFSRFlIz7WM5cvW/CH3iYjSPHsHUnn37
         Z+5DsyZUa8XWdgnCjcCe5lQ5BAN8vjpKgBkS5ScSWa+u7mJNQf5hyuBGxN1LskpgzYSe
         X+EtQiUG0+Thq63LFYJuMdc74B9Dr+hdICotDQYIndQ0txLQ+9uYx5/CvAj1uvwy2GWm
         6QYsMv4p6u9ev5qqZSc+qZHxJpRnfVYamWhlCeVg4SY0+JPv2ugaxSY0baredDbmY4B1
         X/Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435675; x=1798040475;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7rs95KwMtxImANxAAKb92R4TnugEszNqSmnAPw20oc=;
        b=vPR62vHpR3IfGR/j0EOjCHy+xkzrn+YciLrYWMO0tMMgZJXWCLwRwyNXisAkpVcm6a
         RzL+vS1LsIlicqrHONJ3XNiJcKIvQ1vZW7eOBvP0gY7WBWUemycMubQ/wN3HjQyrbidU
         HN3IHUTN7C6JP+IjgjOvuQ4xncV6Go5qeAul0sBD3W4l5KBvxeXRSwKNaokMpjdId2G8
         9a7Ay0whJEtRtvGlvaE/fDdOkLnmtdz4jURuj1ZxU6JCGhhrjuS7XlRkECY2RYiJSr85
         Yg2jmUnTsP71pis8EWbQ0j4g82z4seUvvXnF1U99797naIgHTO0NnYgrci8VQW14WiY/
         A2Hw==
X-Forwarded-Encrypted: i=1; AL+hErFyH44LX9m6VKBMXNjm6CvvRUMSVzN+t0u2I/bJSOyW5dqyhAVtD3kQnzbGxWWXvDs+7b02zqrCW6pv@vger.kernel.org
X-Gm-Message-State: AB4q+uEejo7RHYOoLhuuEPRe98ykMTusDaLHjpK7TwwM4CRWeVFHAiy8
	VAL1zBe61DNQPAiy0EsSl7m43YdkxoyLCWNJXRJjA4Ec4KmMCFVr+jKjAG1AZmaeRzlR5LhdKH1
	D4blkHSg7ZV2iPF6IHitiDm1v7XgAwqYWmh1f1364Ew6Yus/mue5ca8JNdxmFMq3U
X-Gm-Gg: AZFdTZckKgXN/eFkNEVL5u3bvKR8lcrXT2vwnVVKBBoY5j4l04KJ8J6j7yGZTWkLBej
	zBLMUUv2p3cCud62pygMo4ozM+btZBljP4K2eTsJSGw1yiorFFpzc8geXEapG0BMUwUKWEYdpPn
	xK2xyHFSTDuQKhFGTez/GlU7a9gwtrz4qtwsCmhL6xs963codSMgqaR8x7h8ft2aGtjjtpdAYhU
	7Q+j1s1E+YB9X6S0FNUZgFtode2VFcDvbZGaROvHVetmuePGOqgeyAMrNV5Pg/X6FRAS3Jcf10B
	NBkNG1u3rf6PjmRQ2NitXi9PP4b+vq/QjvU2B43Pdpn61hB3NvdXYSM67dClChnP/aYIY+5d53a
	cGINRh9JmIBWS3ZPZmcyQeJEd0vrhEz1qfy4cv2egUhn5tcewOai3tkW/x4SB4PRL6kw+JyvCOK
	vwb4xeIQ==
X-Received: by 2002:a05:6123:4204:10b0:5f0:3fbb:a905 with SMTP id 71dfb90a1353d-5f1ab68a6e5mr1972489e0c.3.1797435674771;
        Wed, 16 Dec 2026 07:41:14 -0800 (PST)
X-Received: by 2002:a05:6123:4204:10b0:5f0:3fbb:a905 with SMTP id 71dfb90a1353d-5f1ab68a6e5mr1972446e0c.3.1797435674210;
        Wed, 16 Dec 2026 07:41:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90823sm90738066b.30.2026.12.16.07.41.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:41:13 -0800 (PST)
Message-ID: <fa72530a-b0af-4a4a-8019-0b574910e312@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:41:11 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: Add X1P64100 dtsi with fused-off
 cores removed
To: Dale Whinham <daleyo@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22b11b cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8 a=RicEkzRr8COnbafLahwA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXx1nuE8mQfmHl
 3hYiVkD9e9UJ8UWFJwVrulJaxm142eMkBkAwfP9+c+pZ92qqBjkPrXMaCRnGcsKvQaUTPOmqV+V
 sffR4+LKOQxIDwWxhesDIw4HzfzbEfs=
X-Proofpoint-ORIG-GUID: S23QaKbel2k0cjyPQ8zXnw0FGgVdHrXk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX4uygm0ozJe8G
 77YRNCBucwULDLoPrPxzKtT5VhQK8cqvSz5wJVmC0rAhaK5tbGXtvm/9rORvPq2LD+mYZGcMA3p
 24xNEHiWrrtWfAMyyIECh+BF+mZ1tfUGqwh4Ma9vMQMRzWsZhg+KyHph1oScjiUlg6EefXECSC9
 ANpYnHF3rKl9yzRC6N9mWtKBMql9TIHh8eeaByYh2PWeJ7/q75mykwn6j9oOzmGFwV0flAdSeH2
 4a5GNMuV7wPwFIhn9TSzhwQx4AwGHvKXf75IrgXZx8h/25oUeqKNfsyAaj4dB6ZX0EhVzFynKsM
 8C/4KBZL66I1dliWxX6LxMh86F+Q6EggjAg6yio2UbFGFXJbS3CANDrwyeGaST2ObaerXVQ7zVN
 WekedddXJAWzCEuw7n+njtASM0hqJc4ayGVNeLCI4V83JER030ipNyL4pgK1/MHrmQUDcBmE5Kf
 VNNi97hDTE+QADDFqtg==
X-Proofpoint-GUID: S23QaKbel2k0cjyPQ8zXnw0FGgVdHrXk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160062

On 12/6/26 3:28 PM, Dale Whinham wrote:
> X1P64100 is a 10-core binning of hamoa: the last core of clusters 1 and
> 2 (MPIDR 0x10300 and 0x20300) is fused off. The Surface Pro 11 LCD MADT
> marks these two GICC entries as disabled, and booting them via PSCI
> fails:
> 
>   psci: failed to boot CPU7 (-22)
>   psci: failed to boot CPU11 (-22)
> 
> They also show up in the cpufreq policies' related_cpus.
> 
> Add an x1p64100.dtsi on top of hamoa.dtsi that drops cpu7, cpu11, their
> idle power domains and their cpu-map entries, and use it for the
> Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
> can be deleted by reference.
> 
> Signed-off-by: Dale Whinham <daleyo@gmail.com>
> ---
> Changes in v2:
> - Label the cpu-map core nodes in hamoa.dtsi and delete them by
>   reference instead of by path (Konrad)
> - Link to v1: https://patch.msgid.link/20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com
> ---
>  arch/arm64/boot/dts/qcom/hamoa.dtsi                    |  4 ++--
>  arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts |  2 +-
>  arch/arm64/boot/dts/qcom/x1p64100.dtsi                 | 14 ++++++++++++++

I gave it some more thought and I think it would be more obvious
if we just called it hamoa-10core.dtsi

Regarding my comment from v1, it seems like for the 10c variant
it's always the same cores that are removed

Konrad
