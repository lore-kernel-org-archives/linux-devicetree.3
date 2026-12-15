Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361198;
	b=Md++zHOapHxblptNxb5YTvvT5UoCRMrdCnCwi2mKrEOG6X4lDt4963gpe+fXUBoWDGMV
	 enql6A56dxbeVJO5j4gT3KeKbbRLajrMA52x3C8GbUpBoF9Al/GUuDdz8LnuBbbltOhkN
	 0bDPOtGIIN4qLJH5Cd2RbMu6V0TPtLuM9xnry9rEJ+lCn/KLopFru1+x9MsCShh4cG47M
	 EK+bMepiYrXWr6JSn5FSqJC1gQn4c4lB0ZRkQdnIict7VQ5piabgGcsV5y2SRWcAO0vmF
	 kvQpYDxIcTW03zrlUXHDDJA5l8WGXECdQVjPyhgc2DquMRa6OUczSdFImKCPQKo6ILA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=;
	b=gX1PH0wDhPYUhyDFM9a8h3HFjzBjMsBZeFGWvuEHp0RsE7BM722P06w2vflb8XbC67R5
	 JLsCsJKFGAvqwxUAkL7iXab+DjAqRCEdmv2McBONDA0eKMOJ8hi4n9a3eCKC2tovOmppy
	 yBfE9BIs0n/QcgQy7UFx9Ub2iaYHMcyMRqrJFq4Bkvg+rXFSmQJEW4RlqVZou2d8ySOZ1
	 xeO/uJaBFxtEVLyNUysxBGqZinjP9DD6tfzvV6CiNgdZmAmiZxjk6WqChBsST/4TXjHMC
	 NVsdMf6toG8HHOTdqVMhtvRb0OgtZytjGljK1KnX6IGb+qNaBaAU6qpvkNXaBVJbUiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cKg+GyQ2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DRpg9q+N;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E9B606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cKg+GyQ2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DRpg9q+N
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwHwT434244
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:59:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=; b=cKg+GyQ2A9N4UFiW
	4lPYOJIPMPPcGh9vm9/qPwdqLwa12u+Fg1zh72yo27SQmj40SpnaAOyHocb2xv/m
	Avq60siCpgrUhXB3vzNAwSJbxfjigSRkyGWIHSFXyheJfwC7KwyMZEXmTXJA707C
	6QAMAtr2fr2Cg2S4Ts6TvWuUHlPI56ccqsYvpTYdmSiLG4qynG+dUOp3R0g3EM9c
	ffXqBqhSr9O74i+vtU42IRwg2YramoqBBInEcY9ciybT0hmN063WcJNVgTPdWq7N
	7hxr81Hu3xjit5l6l3+q70uux6lk1ofxxYASYOoT/8rLLaTdzCaaIl3BdaUMfu+r
	RcY16g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8s00c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:59:57 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea8213ca4so11016051cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797361197; x=1797965997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=;
        b=DRpg9q+Nlsd87VRiWug/hHPxlqOo/3RwMcGrysqXKkQjyuhZy0NRcdrR4Tw4dQK4Mt
         iD36rf00ZZdfcEh4HyyhzEnq4gilkHQRzamF3Thjo6CF7dKkrtIzkFDQEqsorumtrXG8
         A+KNDye9uwBaoiZr6NkTlauoF8UOy2jWvW/9eb4NIsZiO5iW4TcecH03t8EvScNnLZDG
         +QBbHboqo4fq9TEgiGGlTEwUlJBjo2G1MRlOXR4326Ihv99h6wf+uL5kHWs2u264gh+U
         LL1reUC8N664Jnmy4sCFSKEemIYfpt++3zsEVgzOSBXBCUcjGQnSNe3zNu9wZbqIaZeM
         yrOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361197; x=1797965997;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=;
        b=SjLKv26vlErmDyiQQpiYxodEzePWTzcr2O6Fl2zS3sFcDr7u1ryrxrr9t890J7BVEX
         w3C6v6gG3t1gNNcr9jQiFMhOGoq/QPdCAZ5yLX+qJ/V5n5V8xdqT/+ShKzx861SbJQzq
         KmBOpTELAGb8MeWu49m2TGdnsN2dahI5Dr2uSzEbcawmShqTOKIX9e87p37XUl1S/mxQ
         JuUjR/ZQ0rJ5CYAHgy5rgWcPUw1pOnVgT3NySBCCvIeO1T4CJohBDqeSbU2bYbbaLckV
         c6gJ5eae58c/VCHBkpcXyhMBZb/xLvdh5g6LoeCIFKwQXPGogn0wkzRsnaufz1mStgWx
         bD9A==
X-Forwarded-Encrypted: i=1; AL+hErGn4u7rbeIVPS1xatARH9s5hYPuK+lvfdug961lhEZgwUEgaM6TgnigN8zE6ZzpYjX5liW0GkKr5UDQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHeozg+jTqf9GJ2ZyKkFpoaWJMDenXE2BuK7m0Hmzf0L4QH454K
	y2Z6sc+uulnRWqTdTJSA1MafaxkRenk1zwO4Xz7vsFRwOaDbype3YiNjq2k3zA5C9K8BBqsGrXS
	3YlIuzStdFzjPYyAXjPc5FcEbs55NMKYUz0/AXz6CFiaWOXucsMTCnx+PtEe2a9Rc
X-Gm-Gg: AZFdTZdKmeUZRaj1yZ3iOR7WcFHh+Q9o2eWU0x0qslTJbwYldG5AsvVsw9FSvARQ3wX
	6Y3gS+Y4r4wLJexEW+4oAgukAnepWOrcJ67IjURK553RhGJQ5RoREZ4g+Mf3TppLzd1Oh8pocQv
	EcqlTpvG9+xgDRKi/TK0A5lNoiZ5EnW8et0bEcEGkK0WgEKfXW+kf7XIWf3Mf1SB3TKGgPmW5L/
	ZkB6aE6PKJ437c1N90PDQk4uVN6wxax/O872EcEnyFEGNaV5PJMYjS4tKAFoM1pIg2WvarNhpR7
	fDOlM5czd9UYfLT+X7/OVho/wlGTLkmH7GSDCnELDYCivMq/rPilZHZuN4jqQayGQZEP0XD2+8w
	jO6DuNjMGiMX5lSvM0hEwR87843ZTW45RjPBFnIXwTa2vmgGysAFzlPsuTgW6BPCePFPEs+KnCE
	wiV7CXAjvmlFXkVOLqHA35DKJqumHa6w==
X-Received: by 2002:a05:622a:d18:b0:55e:9e4f:d1c0 with SMTP id d75a77b69052e-5603dd193a4mr5018171cf.63.1797361196435;
        Tue, 15 Dec 2026 10:59:56 -0800 (PST)
X-Received: by 2002:a05:622a:d18:b0:55e:9e4f:d1c0 with SMTP id d75a77b69052e-5603dd193a4mr5017741cf.63.1797361195913;
        Tue, 15 Dec 2026 10:59:55 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:b6e7:fb2:3099:32c? ([2a05:6e02:1041:c10:b6e7:fb2:3099:32c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm85005425e9.15.2026.12.15.10.59.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:59:55 -0800 (PST)
Message-ID: <b99d1650-b6e1-4550-907c-0bdef341b606@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:59:54 +0100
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
Subject: Re: [PATCH v6 0/3] Add Qualcomm SPEL powercap driver
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Troels Vognbjerg <hekatombe@gmail.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b218e2d cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lP0EbZA4Ddx5CK89afcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: wBAk4FjljOSf8-vUL0PUsoZhOKr_yHc-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX0i6m5S6Wnh3r
 wkeZ1pNE5L1CfMMgwrA8+KD+R0C/Pfgm6Jl0oLf3+VCaD+ft1kZfyBFLuYzM8xMDCEBsb9pdHv/
 aMEdr37ZwK6mGZ2eP9RVqkqF4M6nnUs=
X-Proofpoint-ORIG-GUID: wBAk4FjljOSf8-vUL0PUsoZhOKr_yHc-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX6wNbBAiOfPP6
 TU52uIN+A6WuHOMm6tMUWfJqARR3CjLw0OjBKlpTQv7OLGpa5RqStWdKn5MmIc8kDZB2AdqNwaA
 EaFDpyfMz+ed9q9ZpTKxjFf4SdeY0f63BBgvFcZVdLJ9RY8YGpsq+laq3nunoATvATtGT4VuAuW
 yADf/chTgd3mAZzKHkBQaA53VJBmLSP4sSx9p0l7uiqlKqoTQ/FhcDzbZEOL6PvO8zwccXJT4Zz
 86SidFzJXDfOKb/CidKuITf+SXfJR5HRXyWE93aSH/stIe056in6ntTrBtH2FBQSQzqWxMfHWnF
 ybk0mGY2cZs6tCUcHp6ZJ00Vy80DWCELbNrh7zqtYJfVGZ+42UwUOXLeDI76NiWsAvQIhQvurxD
 recFJP0/49bc2ZbFSULsLnS0jou/HApD2JHbuKTOZvfNH0ie2U2iZPrRypisS+NhBDz2kLNU5ym
 TISdRBuzBagTB0ulMdA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150075


Hi Rafael,

On 12/15/26 16:13, Manaf Meethalavalappu Pallikunhi wrote:
> This patch series introduces support for Qualcomm's SPEL (SoC Power
> and Electrical Limits) hardware, which provides power monitoring and
> limiting capabilities for various power domains in Qualcomm SoCs.
> 
> The SPEL hardware enables:
> - Real-time energy consumption monitoring across multiple power domains
> - Hardware-enforced power limits with configurable time windows
> - Support for up to 4 power limits (PL1-PL4) per domain
> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
> 
> The driver integrates with the Linux powercap framework, exposing SPEL
> capabilities through standard sysfs interfaces. This allows userspace
> applications and thermal management daemons to monitor energy consumption
> and configure power limits for optimal power/performance balance.
> 
> This series is based on top of the powercap hierarchy patchset [1], which
> is already part of linux-next.
> 
> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>

Would it be possible to take this series?

It has been tested on several platforms over the past few months.

I realize we are late in the development cycle, but this is a new driver 
targeting a limited subset of Qualcomm platforms (Glymur), for which 
upstream enablement is still ongoing. As such, its inclusion should not 
introduce any regressions on existing platforms.

Getting this series merged in the current cycle is important to us, as 
it is required for proper thermal management support on these platforms.

If you prefer, I can send you a pull request, but I would need to base 
it on your linux-pm/linux-next branch since the series depends on the 
powercap hierarchy creation API.
