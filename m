Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864612;
	b=N7hRB6yKjkeqWs0TdTax/UGyCA53MXKlXSHPF/gugbeVKLxUt7xXCQZQXfqaJ6AIkrxS
	 5XiDwCpAtqkmjt/7Ir2+/ZqyWmVQjGiVyDrJXKV2zx0nQTCblGVtPusFsbVu4KlZMMwj8
	 PCZR21CjHBVl4RDIUKuxMLBkK+XlopVkzDFHMabeEk1reY2cMcaym+KU9E1nGbttBcIT1
	 yJFclfQu4vx/QRDS68QVSUkcWnFZVBkvnA8G+Oy1qpm7pB8xWEgXViqLoMOvn0FJhYwix
	 LndFFB3quNs00qUWvIgfFm32i+K36zX60LuqGbev+91zbjFtqI0yI+DXigmtAYq1cOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IJehrRsJYkqceAzZpqQ6sEj24jHkkL+0mwaBq5Vj7kQ=;
	b=f83Lpd3Z4wzmSEyAzWlRtHJ5s6ToLRsFoT4B4DhtD8o3ulNQ4uAQs6JsWeYeecmsUy2o
	 ObqNPtDtuHC7egE00OTQYMd+WeGaFXPnn208IPhqsXGjPezw6q+AGjnoibZEudZpfPWEO
	 OdWrZXeeQUyCqLhErMmm2w0OyI6Z21xaKXIp3s+Vc7L1t4FAHfAE2Icp88g7W916F0K2o
	 k8AKRz44yvwjI2dzUDUdgfBO3JgNRp0kmTQJt72mX6yC9jaNLOYRvdBldeCA4KBEL7YaK
	 +dpkespdB7KPEQ5dd5cTR7giWV0+LNfMtM86Ln298mrOGHR9r6JZm2m8E7G083zoyPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NNJzowf0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJ2AsGkb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B60606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B60606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NNJzowf0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJ2AsGkb
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVBon2349950
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:50:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IJehrRsJYkqceAzZpqQ6sEj24jHkkL+0mwaBq5Vj7kQ=; b=NNJzowf05tWEaw94
	l7rZ+nZuAlhluVFqBpOcX8luOvGteq8C/l0eUROSZS1CwGMtqSi1NImzcDTSn6MP
	4V0xRfC1D9lel639ISB8LKPTB2q+IOyxJu5YazNlE7Yr5eI2CoEALGphwhvV403v
	FE36/u87w5QqmdqQvmal+t29eZrjDA9l6M5q7z1/yxEfdjE1AHTfffpGLJKr0CRo
	IloA0kfhqxjRjZTDEb+efmkbzl1vOyReiNlZD8d7by5RLlCzrUXtDFAN+0mVbihB
	9ANClWnpbK0+H30IunbudidrkkUcRrxdmFTmHCawMTJwtb3mMjT2MsiuTbc7AQAL
	Vn2RtA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j9m3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:50:11 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71d93650aso12617795ad.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797864611; x=1798469411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IJehrRsJYkqceAzZpqQ6sEj24jHkkL+0mwaBq5Vj7kQ=;
        b=aJ2AsGkbykXgH+u+GWBVEZE+qHTFfm2rlIIFDx6asfVyZiisd+CHrHLnO5gm95xP1X
         ZCv/jWdJCcTJYAbAGa/BpQLt3DsSxUpZkAxiWQicK/qKxjIkpE3xvHoouMsdWHydYUgD
         EKmKPlZiHcErBJxrIHvi0WujybHG6bLEyNoBncKMh1FyEifXUQBo/Lk5Xp/+n33aky3X
         OgPOGPkNmLA1SMyiIilQKNuagQCVczVLxyUoxbN2GW5fBdFnTrosPyw3ksDXgBJ9LhEh
         q6yTRtc68+BxXpYUVrxOTj54YneL1IRywmodsKDI6kAQZkFIdNmCdmq5/dAHvsyiWgbJ
         JrqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864611; x=1798469411;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJehrRsJYkqceAzZpqQ6sEj24jHkkL+0mwaBq5Vj7kQ=;
        b=FFSiHzQtRl9ETkyfeYvU5a34Xmok3QiCJoerqSu2gZI3fdNyUFA0Jh9XnAuv4JXBn6
         qPpCHPkKldhzm7RU9PcWoHa/kIPZogm28tl/jbdu7OhfelzWqKUvziSWfLP+4TXTc0AJ
         Z+lSxpxV4c5+0dC0IxsLIw35Zyicg7evB0lauGl17sixdB7fSI7N6hNCP3JbMoBn9Rel
         wLHRHyHxmgi9MLZZYYStfUH6uR/4RUFYVfMEIPILWxG36ehz063LptA5M/N+Af7vfqTB
         QgtWHkr13HNY2Y48bFWjRg1umcaUE6dIfW0dwLPGtrp/rajvyKPqCSrUa4SsRuOqaZLt
         nsFQ==
X-Forwarded-Encrypted: i=1; AL+hErEcckTPWAb5l/w+8q//xYLEvIFN5FVKfNEGLGBXypBbFz5XzbJ1nDC8jmzsBdiyCbahyPBzbciXDIaU@vger.kernel.org
X-Gm-Message-State: AB4q+uHxuekLlVRjmlk0anBw0azkCyJD9xsxPLCLmNnZ8G5vqDWZ3WMl
	yMpQ7s/zrrQLyT3kbtdTF708vXFm3o0gnLFlxC2QAcIIj6DYnFyNR7TH58rVA92zWd93tlLX+Sd
	y+QHRmwHSmyvWDJwUAmuFwixJjT86gSig2+yoZgpWq6orRN56DKdYjfmExeOQDUQ/
X-Gm-Gg: AZFdTZeuWBlqllpY7nc6EfztLcaM8I3TvncpkxYvnqDcO2OVMEIUan7hDMsPkyJ8dGb
	P32LFAFXGg6Eyj/xDsC66ZkTvEzRLnBa6Z//k+W0H1N2oCEHWEdaZUjzT5vAkj7PytVCxrmC/y2
	89ug5/K8TTfKsVFhBQ+mWeYBCP8jnOHDFE+pn0HM67NUYNHI6H9CqNrOjkRg45e5XP3kuZCQiwo
	Okjn3iaEmyb220GQN6A5SvGNmvDhp+nuinhOBAnNN3/BB7CIzo1Y4QBFzkyDuAJU5BDNrGrluKV
	8HU6HUibIdxpJvRNPp+Phfu2hMH+cbXXuiwiMZD2fghghEg4PG/fyYT40vtHOGJEwjeYDqrRYAV
	tM/N6duWjimVBWrBkrwG5vqkBdXcztkpXzwQ8EdnJVBLkztChgsSgKxwB6BnlJSbT9yrTIJgulj
	SIgY7xtnUE4vJnyA==
X-Received: by 2002:a17:903:32c2:b0:2f5:335:9ccd with SMTP id d9443c01a7336-2f58cb3bac3mr54572815ad.5.1797864610650;
        Mon, 21 Dec 2026 06:50:10 -0800 (PST)
X-Received: by 2002:a17:903:32c2:b0:2f5:335:9ccd with SMTP id d9443c01a7336-2f58cb3bac3mr54572495ad.5.1797864610021;
        Mon, 21 Dec 2026 06:50:10 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4fdc52sm48505315ad.27.2026.12.21.06.50.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:50:09 -0800 (PST)
Message-ID: <0d146564-a1be-4327-a7cc-a45b41af65fa@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:20:02 +0530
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
Subject: Re: [PATCH v5 2/3] media: iris: add mahua platform data and enable
 qcom,mahua-iris
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
 <20261216-mahua_iris_enable-v5-2-524f89fa4c91@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261216-mahua_iris_enable-v5-2-524f89fa4c91@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX3CqNeShVGNZj
 r+DfVhhfvfMRkUOsWdwB5SfSnK4qx6wNeHCFjF2OA1kEoC6fr8T3iPm6mQvMiUaolgNkzb7THau
 d1uLaGgSFT3a/KuiUPbh6CJT0sNwaOk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX/fRw5i3nhsx9
 2wNXBLGVOIWXZyjb0Rwpb8r+bQ8Lo6aYntmI/hIqzOBysk+nnZ4civBSRHNDJmApzk02/behVpo
 9sTQvMh9jALFt/q4KnQuojdWoDer/AQU4dVLtZDzwKcyyZ8aUnJb0N5b2VXBfhbc0fXLxWyL54N
 XkyEDzYQkUdsbrl6HVqrMm+E9n2+6f7ux5v57BU6Iw316Tm6ZnGqhndJ+oZdeMeNAnCIxzGTpn9
 0CGBBjbwfac0B/eyZjbRDoqCZsRCCilj+UZmB//WzqXybOmQQOCWlmRxeGk7nauy78rRdGWoQau
 NQjw6gdRUY4zHUM/P6hBUzKrx5S1pEbo2OW8P74JxxS0p14w+yKazuQxJ58pyLqrEG9xPeU1hjS
 iUssD0/Su0C/qy3F8hvWJKxo5vFUIa0jnz8d+/0YLYDS7QgU8R60PxNZRT4I3Q6TSiWo+vTL/CH
 mGyEgjm0ms+bATAKEow==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b293ca3 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=v78yI0JWudHbC036GMIA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: 9CXq0aZWuuJizPCwLYSJVjTS0AJ9Z4Cf
X-Proofpoint-GUID: 9CXq0aZWuuJizPCwLYSJVjTS0AJ9Z4Cf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035

On 12/17/2026 12:45 AM, Deepa Guthyappa Madivalara wrote:
> Add qcom,mahua-iris compatible to initialize the hardware
> and necessary Mahua platform data describing the needed clock
> resets and powerdomain tables only for one core, vcodec0.
> Most of the data is leveraged from Glymur as they are the same
> Iris variant. Firmware, vpu ops, buffer sizes are the same as for
> Glymur.
> 
> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/Makefile          |  1 +
>  .../platform/qcom/iris/iris_platform_common.h      |  1 +
>  .../media/platform/qcom/iris/iris_platform_mahua.c | 44 ++++++++++++++++++++++
>  .../media/platform/qcom/iris/iris_platform_mahua.h | 14 +++++++
>  .../media/platform/qcom/iris/iris_platform_vpu3x.c | 33 ++++++++++++++++
>  drivers/media/platform/qcom/iris/iris_probe.c      |  4 ++
>  drivers/media/platform/qcom/iris/iris_vpu3x.c      | 10 +++++
>  7 files changed, 107 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/Makefile b/drivers/media/platform/qcom/iris/Makefile
> index 4a70e124e75f6ea3f46cd33021dcc1f3cd7bee99..e9dbc0c94a1b4797b56917917cb6bc5c43c670ad 100644
> --- a/drivers/media/platform/qcom/iris/Makefile
> +++ b/drivers/media/platform/qcom/iris/Makefile
> @@ -13,6 +13,7 @@ qcom-iris-objs += iris_buffer.o \
>               iris_hfi_gen2_response.o \
>               iris_hfi_queue.o \
>               iris_platform_glymur.o \
> +             iris_platform_mahua.o \
>               iris_platform_vpu2.o \
>               iris_platform_vpu3x.o \
>               iris_platform_vpu_ar50lt.o \
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index 1eb8f33a7564f9cbcab6d2eaf80afb50af597e2e..a68f49ed59feb802eac6be115991db834f2c81b9 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -67,6 +67,7 @@ extern const struct platform_inst_slice_caps iris_vpu2_vpu3x_slice_caps;
>  extern const struct platform_inst_slice_caps iris_ar50lt_slice_caps;
>  
>  extern const struct iris_platform_data glymur_data;
> +extern const struct iris_platform_data mahua_data;
>  extern const struct iris_platform_data milos_data;
>  extern const struct iris_platform_data qcm2290_data;
>  extern const struct iris_platform_data qcs8300_data;
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_mahua.c b/drivers/media/platform/qcom/iris/iris_platform_mahua.c
> new file mode 100644
> index 0000000000000000000000000000000000000000..14b085426ac29cf69824d1d0da142c026266a0bb
> --- /dev/null
> +++ b/drivers/media/platform/qcom/iris/iris_platform_mahua.c
> @@ -0,0 +1,44 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Innovation Center, Inc. All rights reserved.
> + */
> +
> +#include "iris_core.h"
> +#include "iris_platform_common.h"
> +
> +const struct iris_power_domain_data iris_mahua_ctrl_data = {
> +	.pd_names = (const char *[]) {
> +		"venus",
> +	},
> +	.pd_cnt = 1,
> +	.clk_names = (const char *[]) {
> +		"core_iface", "core_freerun", "core",
> +	},
> +	.clk_cnt = 3,
> +};
> +
> +const struct iris_power_domain_data iris_mahua_vcodec_data[] = {
> +	{
> +		.pd_names = (const char *[]) {
> +			"vcodec0",
> +		},
> +		.pd_cnt = 1,
> +		.clk_names = (const char *[]) {
> +			"vcodec0_iface", "vcodec0_core_freerun", "vcodec0_core",
> +		},
> +		.clk_cnt = 3,
> +	},
> +};
> +
> +const char * const iris_mahua_clk_reset_table[] = {
> +	"core_bus",
> +	"vcodec0_bus",
> +	"core",
> +	"vcodec0_core",
> +};
> +
> +const char * const iris_mahua_opp_clk_table[] = {
> +	"vcodec0_core",
> +	"core",
> +	NULL,
> +};
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_mahua.h b/drivers/media/platform/qcom/iris/iris_platform_mahua.h
> new file mode 100644
> index 0000000000000000000000000000000000000000..fa30f33c5b03b515fa57e52a1b7413406cf5823e
> --- /dev/null
> +++ b/drivers/media/platform/qcom/iris/iris_platform_mahua.h
> @@ -0,0 +1,14 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) Qualcomm Innovation Center, Inc. All rights reserved.
> + */
> +
> +#ifndef __IRIS_PLATFORM_MAHUA_H__
> +#define __IRIS_PLATFORM_MAHUA_H__
> +
> +extern const struct iris_power_domain_data iris_mahua_ctrl_data;
> +extern const struct iris_power_domain_data iris_mahua_vcodec_data[1];
> +extern const char * const iris_mahua_clk_reset_table[4];
> +extern const char * const iris_mahua_opp_clk_table[2];

The opp clock table has 3 entries (two names and NULL), so this should
be [3]. iris_platform_mahua.c also does not include this header, so the
compiler cannot catch it. With the include added it warns:

  iris_platform_mahua.c:44:9: warning: excess elements in array

As this is minor,
Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>

> +
> +#endif /* __IRIS_PLATFORM_MAHUA_H__ */
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c b/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
> index 6ed4de2d15ceca24d018628ec55b2cb3c42b3168..1962d27c181404998c4f31fbb7626bc9f0cc74bc 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
> +++ b/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
> @@ -13,6 +13,7 @@
>  #include "iris_vpu_common.h"
>  
>  #include "iris_platform_glymur.h"
> +#include "iris_platform_mahua.h"
>  #include "iris_platform_qcs8300.h"
>  #include "iris_platform_sm8550.h"
>  #include "iris_platform_sm8650.h"
> @@ -120,6 +121,38 @@ const struct iris_platform_data glymur_data = {
>  	.max_core_mbps = ((8192 * 4320) / 256) * 60,
>  };
>  
> +/*
> + * Shares most of Glymur data except, num_cores
> + */
> +const struct iris_platform_data mahua_data = {
> +	.firmware_desc_gen2 = &iris_vpu36_p4_s7_gen2_desc,
> +	.vpu_ops = &iris_vpu36_ops,
> +	.icc_tbl = iris_icc_info_vpu3x,
> +	.icc_tbl_size = ARRAY_SIZE(iris_icc_info_vpu3x),
> +	.clk_rst_tbl = iris_mahua_clk_reset_table,
> +	.clk_rst_tbl_size = ARRAY_SIZE(iris_mahua_clk_reset_table),
> +	.bw_tbl_dec = iris_bw_table_dec_vpu3x,
> +	.bw_tbl_dec_size = ARRAY_SIZE(iris_bw_table_dec_vpu3x),
> +	.ctrl_data = &iris_mahua_ctrl_data,
> +	.vcodec_data = iris_mahua_vcodec_data,
> +	.opp_pd_tbl = iris_opp_pd_table_vpu3x,
> +	.opp_pd_tbl_size = ARRAY_SIZE(iris_opp_pd_table_vpu3x),
> +	.opp_clk_tbl = iris_mahua_opp_clk_table,
> +	/* Upper bound of DMA address range */
> +	.dma_mask = 0xffe00000 - 1,
> +	.inst_iris_fmts = iris_fmts_vpu3x_dec,
> +	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_vpu3x_dec),
> +	.inst_caps = &platform_inst_cap_sm8550,
> +	.slice_caps = &iris_vpu2_vpu3x_slice_caps,
> +	.tz_cp_config_data = iris_glymur_tz_cp_config,
> +	.tz_cp_config_data_size = ARRAY_SIZE(iris_glymur_tz_cp_config),
> +	.num_vpp_pipe = 4,
> +	.max_session_count = 16,
> +	.num_cores = 1,
> +	.max_core_mbpf = NUM_MBS_8K * 2,
> +	.max_core_mbps = ((7680 * 4320) / 256) * 60,
> +};
> +
>  /*
>   * Shares most of SM8550 data except:
>   * - inst_caps to platform_inst_cap_qcs8300
> diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
> index f5e5044ec3be01c23eb9fdcf54d144b91b03fc28..e784e3e5c2b6309450d0e899d1e46b8e301c7055 100644
> --- a/drivers/media/platform/qcom/iris/iris_probe.c
> +++ b/drivers/media/platform/qcom/iris/iris_probe.c
> @@ -643,6 +643,10 @@ static const struct of_device_id iris_dt_match[] = {
>  		.compatible = "qcom,glymur-iris",
>  		.data = &glymur_data,
>  	},
> +	{
> +		.compatible = "qcom,mahua-iris",
> +		.data = &mahua_data,
> +	},
>  	{
>  		.compatible = "qcom,milos-iris",
>  		.data = &milos_data,
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu3x.c b/drivers/media/platform/qcom/iris/iris_vpu3x.c
> index f7260eda7f459ed371b5579a3e8582c1691e4190..93bc222629d4aa6a809fd2785d82098a50b48b05 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu3x.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu3x.c
> @@ -365,6 +365,16 @@ static int iris_vpu36_check_core_load(struct iris_inst *inst, bool mbpf)
>  	new_load = mbpf ? iris_get_mbpf(inst) : iris_get_mbps(inst);
>  
>  	select_core0 = core0_load + new_load <= max_load && core0_session_cnt < max_session_cnt;
> +
> +	if (platform_data->num_cores == 1) {
> +		if (select_core0) {
> +			inst->core_id = IRIS_VCODEC0;
> +			return 0;
> +		}
> +
> +		return -ENOMEM;
> +	}
> +
>  	select_core1 = core1_load + new_load <= max_load && core1_session_cnt < max_session_cnt;
>  
>  	if (select_core0 && select_core1)
> 

