Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274005;
	b=5glsqc2p8cQVJA4xMKJSTXdEZqPf7AoI5oVSAkZKq/H+U3hdEMVQ8QOvuu0+1q2KhN8I
	 FAeZ64SgLrFUSQ+4LCZaw/m6OvxLKCnUSxrgwdPUGDtFDt7ubadgWOWKie3s2MfJs3U4q
	 yF6rKAFqt92HWGSl00KyiDuQNMxYpPZ1/MFpLhJi9NYEKkpWvlZDnteXDSSGp0GPSSuME
	 3Wr2wgKRYRlTHs/KNVa1Cop3bZrVAEBueJUOKqkV5omA3lLJAjRuwr6GP1rhSdDh2iqT0
	 pe1KkxjMier/sNyfmtjg+mpjjqfdxQEyV1N1j/ARIAWE1JtGabLJjUydlNznRk0p1/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vD8378luLoTjgMm1+AIhrtzv3em1wf6ekjsQzYgCHl0=;
	b=LU6RJIoYQ3dXsJvCwD2SS5A9QzrUSppIQjcFMOLh0a6OnCWKrajyy7XjNo8ac571lSGf
	 HhUgMqxSbiWE+eZ20EJLNmr2g2az5miWRf6s2nk7ZSgbFY+NAfCMdr3tvBXKv/3FdOApN
	 6lHR2HI7W0czcuhyAeib5aSB/dq9S9P0OGh3jNAiiZpDEksgVLG+vyWQMbo4lfNA/HvO3
	 m72aJvfeMA5AhnJWceEH89M72Q67naR9tBM3EMyvl0qVarTfM+pC7f1uP84dI/mua/X7j
	 AV/xOqBo0+nLlApdpnnNO8zmZwWDgNiBYvTWnX1mCuTXworvfdVW4wAT++lYewpYXDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kErHzekf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UFQqhzb/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEECE606A332
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 05:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEECE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kErHzekf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFQqhzb/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336MpP098721
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 05:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vD8378luLoTjgMm1+AIhrtzv3em1wf6ekjsQzYgCHl0=; b=kErHzekfnRYkPElE
	NM/3IlTR2EwsvV4J7HJG9rTxcL/s2x/2iwhUcdMsO+0HVJf5z7nXj1RCxiL9cZRd
	fp2rzMBbIy+OIBBDS5Bd2aNe4UQxrZmFwF/DH1WhVF9Lka7vc5fk0v639qMQgIEc
	u/40qNEPpnBpiyliwQ2E2NppIZ/+a1SAktfDhRmGDVP027oGAqxBWzezHiCfTjrT
	kvWKBXAdXy9g/HDxCEswhtgaKreqsNIXbh/mDHsWWPzPURuSH7GCnimKlxroc60u
	UL9M1P8CEPwnYJtp/wvqRKtBfpWZsquxbl7tJALnO/gKuiY8fNumX0UKavGqzQbZ
	cS7YPw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdrp8h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:00:03 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so59088025ad.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 21:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796274002; x=1796878802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vD8378luLoTjgMm1+AIhrtzv3em1wf6ekjsQzYgCHl0=;
        b=UFQqhzb/EuFg0geVz10zqEExgdsFxCd8rH9PfxDKrBes/akwuE92osOFf6ZOiTN77G
         dvFuuL+A9MWx47tyMWp5Ts85O9aePld7iCFuYMK96tnDFeNAr+EFPchBZ5tCtCzUEebL
         1QwZHEX346/5E8eudrF1LN81XYu6eP13o4F/wh5QGkC4//FMAHkW6r/aGFuwqCBT8lgU
         UQrmP1W7FrDcBz3nSS7h1+pPS6mt5TiKnmYhRgDmq0K4IHplCtxyPaZIE/7n60FRuxCH
         UeEVs8VT3w0VbJxRPFBvR9f4wpdq1r6hYo5lb2ybOAFHvBoocizG27B+z3WqEU0KnL0/
         JNqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274002; x=1796878802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vD8378luLoTjgMm1+AIhrtzv3em1wf6ekjsQzYgCHl0=;
        b=Dau/yO6DbiV7dzJkoZb5tsABbNX3CuA0pC79vxvfoSPpunEvQE6zErCrxFKStvKUR8
         svePz1CWTUyxNXZItu0f054nEhWXIpSgidRnWreLpggZvjVoW79db0LZsbml5IS3EdJu
         0c8l6cpPvQruuJMMFgAi5XjO8FBoXFN++rhIrRxZlM61UdGvU4Qrc6kgO79wl1jbBS2K
         uSRmDysOkPqMyTpElSk1roBAKD6ltJ38Rqz9N+opnwMDpdMPb4aqjSrY41zI1QAELQvU
         ovtNYcseWOmQydtPMp7FK5vU8ZxVpyJSmJUhdHCNZX4OI90re5y+L9XmJ/31XubAA1pJ
         Zp2Q==
X-Forwarded-Encrypted: i=1; AL+hErHJKNC2MgwpKOQcSM95teQUa8er7LTZtg4+xg+aHfn4fOb+lBOnzH+GCURTAU4cqXJay+12YOl2838D@vger.kernel.org
X-Gm-Message-State: APuU4Z/aIAYj6qKAG9sSpX3UFTFzpaZHkDhkwzCMoQL73EcMqyXF81/s
	x63bzvZWyOW7rV/MpUIfEsZRotZjMrfuM6WTGj9wv/YJ1kdIXPY1J7/4Zu3z7MX9+XEKFGV6irz
	nIv9I3lfOJyKIC8+dLfCju+RAPwU15Fv0Dul9lt9pGO6UCcui+15llgGEJzCm9OLe
X-Gm-Gg: AZFdTZe/8TwVa/SZmqfhPnxI1GBmH0QjB2pRb7eYlDelh72I0ltql70S6q/VsubMQsB
	vVeXv5xCC9PRSN07ax/aMdor5RPaguxwbRx8NZlXBDnElqDF3GQvi2b1htCRYJnmu8dfRRTehl7
	3mrXz8ofKXFz2EpH5sg56Heqk+wcvBDsFOa6XkmIR5afDerN2t97z9PH+R0XJ9mi9mlQf97+kUO
	7rs1/lcoV4RV+ie/fejkmGScV+ik3Pe8SbYdWgnrei0HymJSZpH5AwexvZhvOdstRMIm8Do9vHZ
	cUMfeq/m0bS3oJXh7EIyW6zL4dQOe8Axouv+i5w42FXNYEEvTDudknneQ4Fn4Rw+ZcKTI4MHs2W
	4QZLIk7y/0dnitDmKnx5DEYXs0G8fEe89sJdHlmKiBYYx16jwYRdM+ht0fU6a4UKNSwrJc/7UJY
	o/73W4
X-Received: by 2002:a17:902:c942:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f03f1200eamr471325095ad.28.1796274002257;
        Wed, 02 Dec 2026 21:00:02 -0800 (PST)
X-Received: by 2002:a17:902:c942:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f03f1200eamr471324755ad.28.1796274001759;
        Wed, 02 Dec 2026 21:00:01 -0800 (PST)
Received: from [10.217.216.47] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04a49cfffsm204182295ad.46.2026.12.02.20.59.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 21:00:01 -0800 (PST)
Message-ID: <25b27896-de15-4214-8be9-d84368cd9991@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 10:29:55 +0530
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
Subject: Re: [PATCH 00/13] Add support to control clocks using CESTA Resource
 manager
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
References: <20260420-cesta-sm870-dispcc-v1-0-eb27d845df9c@oss.qualcomm.com>
Content-Language: en-US
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
In-Reply-To: <20260420-cesta-sm870-dispcc-v1-0-eb27d845df9c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: -4auvuM-Y0Tn6znD0CsbHy94fbDJ9rJm
X-Proofpoint-GUID: -4auvuM-Y0Tn6znD0CsbHy94fbDJ9rJm
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b10f753 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=YRf7fWBPp0RL-j9SrxAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfXy21s/JypCzMD
 rEdjeaCVDNDN2jN8PueXNaqzmbvBWwP+USl0debEe8ZKkw4QDDl9+RqIJ3tImeRl+G/cqXPvylT
 WiZgb7NsXe0tuPx7psbTpR6+okR8K7U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfXwxFEdyAfum98
 DzSpNZtUu7YUksfvwOiMIPUazkeFgZO7vFNXwesEQlgZTX+UzmqGiyajFfuZbQzEvgDKBk72akX
 a1SQXiSfbLq0u2lv/5V1w+DLH1HIaMgWHwrEhHSBS+9BYzmjc1txHvPamqFiLmjlTQdSri7+zBi
 zDmq5Fu+eqtQWEYAuEmbxm456+1LVn/XpZAjQX214eR9sVSS/dv2DVlb6AeOcKRwc4tacIPz0TZ
 zNUL99RYB2joG/ax0pyyXcQdpaRBjnej1jjfLj9BM85ghppuKe3/IDE6uGrei9CQVmko52cobvp
 baUhwgYQmCIlIxQru4dyqcIflePVxmv3iJaIrSiXRUFpoDtbKiJTh5ZljAGGd84iU7wVXamBmPs
 FAHkooRVHGAWcG/p/jIJa0SY6PiaW2lj3h1p9U0HFAaSwLWpxuBnmYQuc1oACU4Y1z8f3pKoGg5
 4zVM9pumqClFQNsh3iw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030019



On 4/20/2026 9:58 PM, Jagadeesh Kona wrote:
> This series adds support for managing SM8750 DISPCC MDP clocks through
> CESTA (Client-side State Aggregation). CESTA provides resource management
> (e.g clocks) for local subsystem resources.
> 
> Without CESTA, the clock driver directly programs the clock tree (PLLs,
> RCGs, CBCs). With CESTA, the clock driver instead sends a performance
> level request to the CESTA Resource Manager (CRM) driver. The CESTA
> hardware then aggregates requests and scales clocks to the required
> frequencies.
> 
> Without CESTA (direct clock programming)
> ----------------------------------------
> 
> +------------------+
> |   Clock driver   |
> +------------------+
>           |
>           |  programs PLLs / RCGs / CBCs directly
>           v
> +------------------+      +------------------+      +------------------+
> |       PLLs       | ---> |       RCGs       | ---> |       CBCs       |
> +------------------+      +------------------+      +------------------+
> 
> With CESTA (clock driver invokes CRM API's)
> ------------------------------------
> 
> +------------------+
> |   Clock driver   |
> +------------------+
>           |
>           |   sends perf_level request
>           v
> +------------------+
> |    CRM driver    |
> +------------------+
>           |
>           |   sends received request to CESTA HW 
>           |  (CESTA HW programs PLLs / RCGs / CBCs)
>           v
> +------------------+      +------------------+      +------------------+
> |       PLLs       | ---> |       RCGs       | ---> |       CBCs       |
> +------------------+      +------------------+      +------------------+
> 
> This series includes:
> 1) Base support for the CRM drivers
> 2) Clock drivers support to communicate with CRM and control clocks via
> CESTA
> 3) SM8750 DISPCC changes to control the DISPCC MDP clock and display PLL0
> using CESTA
> 
> Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
> Jagadeesh Kona (9):
>       dt-bindings: clock: qcom,sm8550-dispcc: Add display CESTA support on SM8750
>       dt-bindings: mfd: syscon: Add qcom,crmc-syscon compatible
>       clk: qcom: common: Add helpers to control clocks using CRM
>       clk: qcom: clk-alpha-pll: Add support for CRM based PLL ops
>       clk: qcom: clk-alpha-pll: Add support to skip PLL configuration
>       clk: qcom: clk-rcg2: Add support for CRM based RCG ops
>       clk: qcom: common: Add support to register and control clocks using CRM
>       clk: qcom: dispcc-sm8750: Add support to control MDP clocks using CESTA
>       arm64: dts: qcom: sm8750: Add disp_crmc node and CRM properties to dispcc
> 
> Maulik Shah (4):
>       dt-bindings: soc: Introduce device bindings for CESTA Resource Manager
>       soc: qcom: Introduce CESTA resource manager driver
>       arm64: dts: qcom: sm8750: Add Display CRM device
>       arm64: defconfig: Enable Qualcomm CESTA Resource Manager
> 
>  .../bindings/clock/qcom,sm8550-dispcc.yaml         |  48 +
>  Documentation/devicetree/bindings/mfd/syscon.yaml  |   2 +
>  .../devicetree/bindings/soc/qcom/qcom,crm.yaml     |  83 ++
>  arch/arm64/boot/dts/qcom/sm8750.dtsi               |  23 +
>  arch/arm64/configs/defconfig                       |   1 +
>  drivers/clk/qcom/clk-alpha-pll.c                   |  15 +-
>  drivers/clk/qcom/clk-alpha-pll.h                   |   3 +
>  drivers/clk/qcom/clk-rcg.h                         |  23 +-
>  drivers/clk/qcom/clk-rcg2.c                        | 242 +++++
>  drivers/clk/qcom/common.c                          |  93 ++
>  drivers/clk/qcom/common.h                          |  57 +-
>  drivers/clk/qcom/dispcc-sm8750.c                   |  89 +-
>  drivers/soc/qcom/Kconfig                           |  10 +
>  drivers/soc/qcom/Makefile                          |   2 +
>  drivers/soc/qcom/crm.c                             | 996 +++++++++++++++++++++
>  drivers/soc/qcom/trace-crm.h                       | 111 +++
>  include/soc/qcom/crm.h                             |  72 ++
>  17 files changed, 1834 insertions(+), 36 deletions(-)
> ---
> base-commit: c7275b05bc428c7373d97aa2da02d3a7fa6b9f66
> change-id: 20260419-cesta-sm870-dispcc-5e4fab72b53e
> 
> Best regards,


Thanks Krzysztof, Dmitry and Konrad for your reviews of this series.

ACK to all the comments. We’ll address them in v2.

Thanks,
Jagadeesh 

