Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195641;
	b=o4spTIgxTgTDdHegfPHBYc6skk21w6TUTK/Kd5RczR/K97OiEui6tE9NfkvPEZZIu03J
	 JnwLUSz0ICSVC116Tv4otTV1da6QK8ryrD+iOb7CNcgFCv811DPpoTWJcbW5zSthy64UE
	 xkWKVHd4YIeVGKt075YJz2MA2GqWZZEMw5EJ3H5ARe0S4voo8DCMvtZozhLO35XnrlUPM
	 F1cCJ+UdOqzq+sYCi55n90I8gAZd8u68dzju0ctHATLyOEf5CDCwDcxeX/NZjQUGay/bR
	 KS3MlkCfRzzG/DcuG3arWmDJXqdUm9su69APLRmSrb5fmiz+2l7P7W9qHetqIT3KWEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jodT8uWb6FT30xVmP/LTiZD2BxS1N6uqrdSii5AFOhg=;
	b=AEgXvBxb8JJ4RPK9YgblM0Ja14Q/bI0dOzqHrOANlYlpx4ktr22ohX7t8zEBV9X0BLNw
	 BIXtrD06zokHtGErNwl9bb1ORmz9KaiH0X6eOgvq4bwrX/ABCWCugcs8IM68hvQuAtOPD
	 dN7MgnEvjdUDb+UWqo97vfEh100/XKJwVuUx4Lm/9B8SFTIrkQU6UXLkrlqCTh/HUB+xY
	 qJNgyM14FJMGXjj6RGDbyFDLBhSK0fmI2X77IpFn6SeF8aOxj038CwNKDKffwvVUvRhia
	 lz7Mh8q319bMn0mJ4Pz8QCsg8ga2+JI8BabMTVjG7lp+u6b8Tty56UFrqc7c94sNQtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkpddyAU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cNUzzcj/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902FF606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 07:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 902FF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkpddyAU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cNUzzcj/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2Ss2201407
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 07:13:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jodT8uWb6FT30xVmP/LTiZD2BxS1N6uqrdSii5AFOhg=; b=VkpddyAU8QJkr4o9
	rNjvYoFI379Ge7trgEIBI/CyFcILOch4sDGRDIWGlY5/p3TBJbEIFuFOYKqt6Qbg
	3zv4/JRaUdelmxRZ/CxvI5WQFlJyLG4tDpT3CuKnoADE1kplJ2T3/mM/D9HaVBIr
	C2zrJVRaKJAfE8Tk9GKJLJjQ68u0KXK7NvE+rHHVlmQCANS8NNuhYr0EohuQRZIR
	uNyBJwN5M2D3UUN4G491rZd4bbRYGvgPy2exZo13qwsKu9Ap7XurVKL1kqirGdC6
	E2ZszzllhThxzfwIfeQtrK6NZFZzFgfZ1p3pLVXoRm6IRhmRZxHe5OsEQuKy+m2c
	PkzajQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3hhk6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:13:51 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92111028a03so218137266d6.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 23:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796195631; x=1796800431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jodT8uWb6FT30xVmP/LTiZD2BxS1N6uqrdSii5AFOhg=;
        b=cNUzzcj/+OEEdfLgreW05YPpISFL/1v4UfQn4oG36NogI5IZk9iIv3297iDn+C9+hK
         7LVQ5u10Jf5UlTezfDxdUwyhkAqxZiwgpgFIQnZ2OlvEXqfdHbyTlQdbsDfheX/2gT9t
         pq7CDZCjM4dFHEXtrtauTjj0W0MFU9/oooAH/XIC7FL36fvcqf3lUjfU5eq+lMD5wMCJ
         L0RVcshCR9NcdL+PAXmPvGamkywMSZwMjkXLOGRACNoCZE+cHy9WyaxP+5snnBMDtXBY
         rbwsWINQgaRwNURwUCA2yXmZOlve6+7gx8qvRXCyTedJ8fygcWloRutSurVxAQtmJTRL
         R3Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195631; x=1796800431;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jodT8uWb6FT30xVmP/LTiZD2BxS1N6uqrdSii5AFOhg=;
        b=p4eMW0M5dOBDmN9UHtUIvdolWvWNx1UnnWCqEE3jucJ/pcLsr8JDmhMGlFUy2S3h7n
         iiaJwnpOrjQ5Lth9GxuHU1FaAG9EI882ImDvoS2ZA+q8rq9vI9KqxFh8GSXivV/7gfVH
         H6W7eJKed4XHVe+Ff2lal/UctbcPRJc6OeUzzQoU4zKKBkdpZPhizvr5jpcoYe+oo3oe
         ggMed4JbIsGayBjsyZB3ONskzIIyvjM1c8/ci8vTCq+q6Za1CUxbD9Vr9SxqY3/Ey2ME
         xQgIa5U3YcjDMYECJtMi71dp121JGc5U6vgOuLL5PRMfhVWLA79/gBXXGK4TBM1X5arS
         FvdA==
X-Forwarded-Encrypted: i=1; AL+hErFOf7oV4GmsM2/kYWBXL8J1zdfIwAufWXuoYXRmmg1yghEnlXTnCP6aT5E9Ylw8/PfOdGIAJCyCEKjX@vger.kernel.org
X-Gm-Message-State: APuU4Z/o97AYX3rVuwdFyVXUS+E0eDEZyCqpK7QJtyRIxqskeqxNWAjp
	IfNPK4b+dPaK+DUqrC/PrHiV0mG5ndO9+ncEguu0vpTLYG0kXdZlHMEJnbresAnMYpaBucjUnqb
	sMSPJ3E8kEt0HbMhKKypqV7E2EuycyQrMctD8lrFXGMZcitGR5uh4WwtHQv9fFqx4
X-Gm-Gg: AZFdTZdD1Q93ZN43YgJdCNo5oh3pu+IlxNy9ef2YhZpD85YwY7ipE4L6YfUtMla2ACD
	LHjcpUXHGKKdqhbabQhCKmOUQOlNx0iAnLjFvscLfUiRjDtd2pOucWAWlQa9vz/MKJtxYNTS8+A
	gDHsVJYvn/yaoV7ivRrrox9GDyzJ0NTcoFyEzQ635PKzrxR6j3wg6IlAHzOu1Le3M2Ah9pt5QzC
	SNldDFO/p/0MFHGkiX6DSz4Jl8YBSbw6PqxqAxEZFk9HXM9y7d9M4IEQBCj9SiqRUKwLZS32KED
	emxf7dz5Ti/nG8b+SwLu1v5Bzi4u367ucQ0oI3cbSZFkVsIHDuewAZSngt+MEYwKCQH0HARtru8
	v/eN6rmgkJKIl6Cs/4OXg31VBdJyJYzl2mQf/aQssuoNGtNJYM0bgquMT3x7NVesB1iGqrqPSgA
	/d
X-Received: by 2002:a05:620a:2a05:b0:93f:57c5:3e38 with SMTP id af79cd13be357-949bab0d48emr7768665985a.65.1796195631270;
        Tue, 01 Dec 2026 23:13:51 -0800 (PST)
X-Received: by 2002:a05:620a:2a05:b0:93f:57c5:3e38 with SMTP id af79cd13be357-949bab0d48emr7768663085a.65.1796195630757;
        Tue, 01 Dec 2026 23:13:50 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm75185325f8f.51.2026.12.01.23.13.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:13:49 -0800 (PST)
Message-ID: <6ebd7ef7-beac-49e5-b24f-0ea1d6a2baf8@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 07:13:49 +0000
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
Subject: Re: [PATCH v15 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
To: sarath.ganapathiraju@oss.qualcomm.com, andersson@kernel.org,
        abelvesa@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        prasad.kumpatla@oss.qualcomm.com
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com>
 <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fc52f cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=LehUhHGcymRZP_ZdWPIA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: SKosnb-nuBJBtDntFm50mOgyiiqn5l-r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOCBTYWx0ZWRfX0879OqoJZAv5
 vC2SBLmwbyiXbp2n53TVnPYX6ph+hM1IQ5eRNpf1oZStZp8jz270YRdsbNt1Upgom0ZNFc7H1Ob
 +hcEzjxEL+AamAzYRqS4X7brKsbvULs=
X-Proofpoint-ORIG-GUID: SKosnb-nuBJBtDntFm50mOgyiiqn5l-r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOCBTYWx0ZWRfX+JLzDjwLadQh
 a3er58T+F3J4SnA7zT/tYuRY+3o7Kg/u6oZD0BQFEjOBBHYPZrnN0oTdENII5UNGwIdrqNHWrZj
 DGIDjoFHRafZKiWragH4D4fEpxEKeEIoFEr+W3QjljOAPHdujox0Y9VItK+5mq0Gc2GStPzbMYI
 vtTi+ZIgEsJNwR1bdqxI8DTXqnMZ8pulLDCbFAtYlUHTmUG9lZt3XoZGSd/hS4WYM+h3sr/19UK
 274oHOsNzQ1/dys98h/QRORgXP0nQqUZta+UIISx1jIhh54XI2gMFWWJKjvOG+EQn/cMbcbVSWR
 73R/9QZeD82rQyMii3CNJ238kYVqYK5Ldi2p8Kcoofo9h9F8b8drAV5koMArDiDSI7MOKXU/8oc
 OCjoMNvrtIvTcTvqmS4aLxOB/1rhyAuhH5uCO2K5Y5ppMNQ8x+Iyx6LoOwzPVAW0UavrAWWAwjB
 gfQ1dimb8UiriGHv2hw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020028

On 11/30/26 3:34 PM, Sarath Ganapathiraju via B4 Relay wrote:
> From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
> 
> The HeartBeat Pulse, also known as RateGen Pulse, synchronizes the
> start of DMAs and Codec Interfaces for the audio usecases and can
> serve as a periodic wakeup source for the DSP.
> 
> Add the LPASS VA CSR driver that models the rate generator as a clock
> provider so consumers can enable and disable it through the common
> clock framework.
> 
> Attach the DT vote clocks to runtime PM and program the rate generator
> counter and delay registers from runtime resume after the votes are
> enabled. This restores the state if the LPASS register context is lost
> across runtime suspend.
> 
> Rely on the clock core provider runtime PM handling around clock
> prepare and unprepare to keep the votes active for regmap gate
> accesses. Use the same runtime suspend and resume callbacks for
> system sleep so the vote clocks are enabled before restoring the
> rate generator after suspend. Track the heartbeat gate state in the
> clock callbacks and restore LPASS_RATE_GEN_CTRL on resume when the
> clock was enabled before the LPASS register context was lost.
> 
> Signed-off-by: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/Kconfig        |  15 +++
>  drivers/clk/qcom/Makefile       |   1 +
>  drivers/clk/qcom/lpass-va-csr.c | 210 ++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 226 insertions(+)
> 
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index e6c58e8b1849..f4f4b48e1e5d 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -2159,6 +2159,21 @@ config CLK_GFM_LPASS_SM8250
>  	  Support for the Glitch Free Mux (GFM) Low power audio
>            subsystem (LPASS) clocks found on SM8250 SoCs.
>  
> +config QCOM_CLK_LPASS_HEARTBEAT_PULSE
> +	tristate "Qualcomm LPASS VA CSR heartbeat pulse clock provider"
> +	depends on COMMON_CLK
> +	depends on ARM64 || COMPILE_TEST
> +	depends on PM_CLK
> +	select REGMAP_MMIO
> +	default m if ARCH_QCOM
> +	help
> +	  Qualcomm LPASS VA CSR block contains the rate generator hardware
> +	  that produces the HeartBeat Pulse (also known as RateGen Pulse).
> +	  This driver models the rate generator as a clock provider so
> +	  that consumers can enable or disable it via the common clock
> +	  framework, and it can be used to synchronize the start of DMAs
> +	  and Codec Interfaces or as a periodic wakeup source for the DSP.
> +
>  config SM_VIDEOCC_8450
>  	tristate "SM8450 Video Clock Controller"
>  	depends on ARM64 || COMPILE_TEST
> diff --git a/drivers/clk/qcom/Makefile b/drivers/clk/qcom/Makefile
> index f84d7343a3a4..89cdc43a6b03 100644
> --- a/drivers/clk/qcom/Makefile
> +++ b/drivers/clk/qcom/Makefile
> @@ -112,6 +112,7 @@ obj-$(CONFIG_QCOM_A7PLL) += a7-pll.o
>  obj-$(CONFIG_QCOM_CLK_APCS_MSM8916) += apcs-msm8916.o
>  obj-$(CONFIG_QCOM_CLK_APCC_MSM8996) += apcs-msm8996.o clk-cpu-8996.o clk-cbf-8996.o
>  obj-$(CONFIG_QCOM_CLK_APCS_SDX55) += apcs-sdx55.o
> +obj-$(CONFIG_QCOM_CLK_LPASS_HEARTBEAT_PULSE) += lpass-va-csr.o
>  obj-$(CONFIG_QCOM_CLK_RPM) += clk-rpm.o
>  obj-$(CONFIG_QCOM_CLK_RPMH) += clk-rpmh.o
>  obj-$(CONFIG_QCOM_CLK_SMD_RPM) += clk-smd-rpm.o
> diff --git a/drivers/clk/qcom/lpass-va-csr.c b/drivers/clk/qcom/lpass-va-csr.c
> new file mode 100644
> index 000000000000..b4257e8d74e4
> --- /dev/null
> +++ b/drivers/clk/qcom/lpass-va-csr.c
> @@ -0,0 +1,210 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <linux/clk-provider.h>
> +#include <linux/device.h>
> +#include <linux/module.h>
> +#include <linux/of_clk.h>
> +#include <linux/pm_clock.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/regmap.h>
> +
> +#include "clk-regmap.h"
> +
> +#define LPASS_RATE_GEN_CTRL		0xd000
> +#define LPASS_RATE_GEN_COUNTER_0	0xd004
> +#define LPASS_RATE_GEN_DELAY		0xd010
> +
> +#define LPASS_RATE_GEN_MAX_REG		LPASS_RATE_GEN_DELAY
> +
> +#define LPASS_RG_CTRL_EN		BIT(0)
> +
> +struct lpass_va_csr_data {
> +	u32 counter_0;
> +	u32 delay;
> +};
> +
> +static const struct lpass_va_csr_data hawi_csr_data = {
> +	.counter_0 = 0x960,
> +	.delay = 0x16,
> +};
> +
> +static const struct regmap_config lpass_rate_gen_regmap_config = {
> +	.name = "lpass_rate_gen",
> +	.reg_bits = 32,
> +	.val_bits = 32,
> +	.reg_stride = 4,
> +	.max_register = LPASS_RATE_GEN_MAX_REG,
> +};
> +
> +struct lpass_va_csr {
> +	const struct lpass_va_csr_data *data;
> +	struct clk_regmap hb;
> +	bool hb_enabled;
> +};
> +
> +static int lpass_va_csr_hb_enable(struct clk_hw *hw)
> +{
> +	struct lpass_va_csr *csr = container_of(to_clk_regmap(hw),
> +					       struct lpass_va_csr, hb);
> +	int ret;
> +
> +	ret = clk_enable_regmap(hw);
> +	if (ret)
> +		return ret;
> +
> +	csr->hb_enabled = true;
> +
> +	return 0;
> +}
> +
> +static void lpass_va_csr_hb_disable(struct clk_hw *hw)
> +{
> +	struct lpass_va_csr *csr = container_of(to_clk_regmap(hw),
> +					       struct lpass_va_csr, hb);
> +
> +	clk_disable_regmap(hw);
> +	csr->hb_enabled = false;
> +}
> +
> +static const struct clk_ops lpass_va_csr_hb_ops = {
> +	.enable = lpass_va_csr_hb_enable,
> +	.disable = lpass_va_csr_hb_disable,
> +	.is_enabled = clk_is_enabled_regmap,
> +};
> +
> +static int lpass_va_csr_runtime_resume(struct device *dev)
> +{
> +	struct lpass_va_csr *csr = dev_get_drvdata(dev);
> +	const struct lpass_va_csr_data *data = csr->data;
> +	int ret;
> +
> +	ret = pm_clk_resume(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_write(csr->hb.regmap, LPASS_RATE_GEN_COUNTER_0,
> +			   data->counter_0);
> +	if (ret)
> +		goto err_pm_clk_suspend;
> +
> +	ret = regmap_write(csr->hb.regmap, LPASS_RATE_GEN_DELAY, data->delay);
> +	if (ret)
> +		goto err_pm_clk_suspend;
> +
> +	if (csr->hb_enabled) {
> +		ret = regmap_update_bits(csr->hb.regmap, LPASS_RATE_GEN_CTRL,
> +					 LPASS_RG_CTRL_EN, LPASS_RG_CTRL_EN);
> +		if (ret)
> +			goto err_pm_clk_suspend;
> +	}
> +
> +	return 0;
> +
> +err_pm_clk_suspend:
> +	pm_clk_suspend(dev);
> +	return ret;
> +}
> +
> +static int lpass_va_csr_runtime_suspend(struct device *dev)
> +{
> +	return pm_clk_suspend(dev);
> +}
> +
> +static int lpass_va_csr_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	const struct lpass_va_csr_data *data = of_device_get_match_data(dev);
> +	struct lpass_va_csr *csr;
> +	struct clk_init_data init = {
> +		.name = "lpass_heartbeat_pulse",
s/lpass_heartbeat_pulse/lpass-heartbeat-pulse

> +		.ops = &lpass_va_csr_hb_ops,
> +	};
> +	struct regmap *regmap;
> +	void __iomem *base;
> +	int ret;
> +
> +	csr = devm_kzalloc(dev, sizeof(*csr), GFP_KERNEL);
> +	if (!csr)
> +		return -ENOMEM;
> +
Pl get the data here.
data = of_device_get_match_data(dev);
> +	if (!data)
> +		return dev_err_probe(dev, -EINVAL, "missing match data\n");
you should never have this error because your dirver will never be
probed without the matching compatiblity.

> +
> +	base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);
> +
> +	regmap = devm_regmap_init_mmio(dev, base,
> +				       &lpass_rate_gen_regmap_config);
> +	if (IS_ERR(regmap))
> +		return dev_err_probe(dev, PTR_ERR(regmap),
> +				     "failed to init regmap\n");
> +
> +	csr->data = data;
> +	csr->hb.regmap = regmap;
> +	csr->hb.enable_reg = LPASS_RATE_GEN_CTRL;
> +	csr->hb.enable_mask = LPASS_RG_CTRL_EN;
> +	csr->hb.hw.init = &init;
> +
> +	platform_set_drvdata(pdev, csr);
> +
> +	ret = devm_pm_clk_create(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = of_pm_clk_add_clks(dev);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "failed to get vote clocks\n");
> +
> +	ret = devm_pm_runtime_enable(dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to enable PM runtime\n");
> +
> +	ret = pm_runtime_resume_and_get(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_clk_register_regmap(dev, &csr->hb);
> +	if (ret) {
> +		pm_runtime_put_sync(dev);
> +		return ret;
> +	}
> +
> +	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &csr->hb.hw);
> +	if (ret) {
> +		pm_runtime_put_sync(dev);
> +		return ret;
> +	}
> +
may be just add err label here and goto from the two err cases.

Once those are addressed.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
--srini
> +	pm_runtime_put_sync(dev);
> +
> +	return 0;
> +}
> +
> +static const struct of_device_id lpass_va_csr_dt_match[] = {
> +	{ .compatible = "qcom,hawi-lpass-va-csr", .data = &hawi_csr_data },
> +	{}
> +};
> +MODULE_DEVICE_TABLE(of, lpass_va_csr_dt_match);
> +
> +static DEFINE_RUNTIME_DEV_PM_OPS(lpass_va_csr_pm_ops,
> +				 lpass_va_csr_runtime_suspend,
> +				 lpass_va_csr_runtime_resume, NULL);
> +
> +static struct platform_driver lpass_va_csr_driver = {
> +	.driver = {
> +		.name = "qcom-lpass-va-csr",
> +		.of_match_table = lpass_va_csr_dt_match,
> +		.pm = pm_ptr(&lpass_va_csr_pm_ops),
> +	},
> +	.probe = lpass_va_csr_probe,
> +};
> +
> +module_platform_driver(lpass_va_csr_driver);
> +
> +MODULE_DESCRIPTION("Qualcomm LPASS VA CSR heartbeat pulse clock provider");
> +MODULE_LICENSE("GPL");
> 

