Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465399;
	b=wFBKmoO0NF99FH5zsc06Oms2OkVZpwGsn6NLaEcrmVp+MV5hBVWBL8rLwfrlmJWUbMXj
	 jGYpidKUGL+UqjJNY82pTbRTxUmrWJt+cf/NEm1kKwxLgb9dsMraIAUQkJBTNNZJt2sO6
	 oZfRB8atiqZztASwTF8mLZiaxYykrWbUs3WUwDXsW9W0mnBr3QjJLISFPlp14L+aVCRA8
	 39t/CJAlDr7TK1csQPk1ojA5mP5vzzJgMBn5hriaydCXThNJpHWyuetZFeeptuwtjBRiL
	 tKVAmvcQhjr9L0FVbR+Kl1E5gmpl98UDz1x0yx95EiIeM4+nQC+zb47uUnDUKyvRbXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+SEwMGuG5ZoGhHQiA+ZjeG2D4kzo8okFSlDgZQL1iFM=;
	b=H0mHiiRW3BLszk+1jjVSxq77emc6ch7GMuLnIbsJCKPJQktssyqIN0qc2l3XngxyYuo4
	 Fs8s3aBauXrtorvCeJLeqaqZqJQZYYcUoIqxfdc7ngV9sO3Rtr+PrNlvcUftcHaawqXYl
	 smfQvKOCZHXGAarzZFP4sysfbUla6yZtG8k2kZ9g9P3d3CVAFw5Vf6ImcNfaoEabt1nJV
	 HslP5dlxEglImvAt9cjCEQuP9uTYY8KmsAcqy1PgZcviOrHWQBoOZy3folzM/+qBJO1sZ
	 6Z3BNRdvc+PDBlOpDBZcYsbs7bqpTjYsdUCejmp3HvreAyZBV8BUE9lUAiksC6Jyq8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DPiWgz5g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPhLAlby;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13880606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13880606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DPiWgz5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPhLAlby
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpchY085421
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:43:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+SEwMGuG5ZoGhHQiA+ZjeG2D4kzo8okFSlDgZQL1iFM=; b=DPiWgz5gTqMbPSGY
	uZS4/V6i7K1Br0Gox6c6r5h9OqWFgNHAGEgHG5BPEAE4yLm+RBE1QB/Vhp9X1A0t
	165RUVf+Yl5a5hrCYYVCmjPkDxerEz3kEAU3AeM0SiO63LzRKuXGm0+SnB2ihGAp
	IAGivpi5xDBIcU4cas6aEl1rJwvKZnO8zLL6rbjCY9qFLoVsSgJ3fq7DZDPe23Vq
	sZEZXCUHoR+3K+iSJZNkmP0CWP0BUIz7wFEPNEF4Z1PvR/80HDwoXQ1pU3hMtbUo
	u63WB1ERquG60shonlASGWDrMER1OiafoVJj89buo09iDtTc0m2WZ5Kn+zVtHFN2
	z60XCg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh5da8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:43:16 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so6449029a12.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465396; x=1799070196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+SEwMGuG5ZoGhHQiA+ZjeG2D4kzo8okFSlDgZQL1iFM=;
        b=LPhLAlbyg2Y1URz5cBPQaxyYr4BULYD1pVDPG/voK2f3kKozNKhTXKVExow0lxdvso
         AolfHDUT6XNOyo2njsKnfIwGwEqebuAal+oLN/yMFKMb06WFXVDeJawK2Vr3SWImah5X
         wWrXFnI4hp9m6Di1ko62ZQNokOgCMxzCBTVrK2nrZmWkNE2ROg3/bhL60N+XE8qWFTll
         rQfZa+G0LY2PTONl5wtzhNvjjGIFEj68krQ252e4Td8ZNl6V6aTj4rMHIZfJRpuwbJh1
         8c6bNoeFB12DIgiEVEv6mrW/FQLbrPWlzhvYE43MBmC5klyx2yHCT2HLpWxHYtWD8L8U
         /tsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465396; x=1799070196;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+SEwMGuG5ZoGhHQiA+ZjeG2D4kzo8okFSlDgZQL1iFM=;
        b=GD5wwtUPmyW7Lyu8FCrB6rZWnB28dIOCh6wWfUxetvnrtL7dOYjCVnPTwMKC6zWgKn
         XJvherURDkEjMqVw6LP7dxr0fBZvDCnkVi5yV4Bs6pLs6RdumtPO+MHslkg5sO5imqEj
         i4hPPEy0UPeHPDCN/Z8KyVTz2rrZUy9WYMz7Y4Vajm6vBQWCD8eaunCx5yE2J+w0W/ZI
         8BqgXdmhcZJ5Na7pVAHYsEK08mhyK/bb3TkqVbK/wdtEmsaYTxxRy2VYErdZS++XZLPb
         hyU2igVlT9A45ctiQa5JB3H4KPC6C/9OmvN7YEneOvHfmfAXb89HbQE9q1Dij9mOvCtc
         WEmg==
X-Forwarded-Encrypted: i=1; AL+hErGv9ujk3cCcb21QlzxQxnry5nEv8qwBz8U8+rBurDMFZN9h0rDLc6sqkycMysaYusG23DOz4z1i0kqk@vger.kernel.org
X-Gm-Message-State: AB4q+uFI77SMVz1SHLV/HzRbTQ2IaAHCi5uOIlGbtcN7wKkxAYzHbhAX
	Xi4k7+/8Rl+H7bQmKWvaLJnld6gwul868IZJSo8vHcruIsjmgGiQfjsO5m53bAhNTLOTXCdx/M6
	7d8Z7sAfyJs3bSpyji6Rwrk7EbpxN56/exDOhym63R7rvomttmsHKbcDfIlDJhZqH
X-Gm-Gg: AZFdTZdvYA4PZmr3U6/AqgnwME8VKK8xkuSXQkKI8pWUYcS5zIfcVXILg4fghwa+rmO
	K1u0Qz1esjWMixzcASMbCnpDMpnwsV2ed8gjTCOxhkLDicca9vUOZ+q5EIonOnM+JhLu2OScr4g
	13ntQSrR9U4yyxsG0DVFRoxkM5H7zlcfN4bsBgHNisEX67js5qim1A1bxtp1EQ+gkVfWfudJKzw
	3BOdQXtgi9HLSzDgGA3GyTPIOB7A6feeIisfRuvE26ZbDInWdAu4uJMvAfPPnqaQqcwY3xXkweh
	63AkU1VGDgFTGTksi4hCNj2sQRmfzohLTx/YbLJVoKM6lul8lde2osj4IsAy9RnD8uwl8ZCyqgi
	DfCiq/IxE032Ol4wvTjneAvLHzOwaHhQ4ZDEA/Xsf8DRXtAilOrrt4uWyeEWlOR0kBQFL5HkveW
	i7b2umvhtrgukS31OmjyN2i6Vblmhcu3cbzmiBB8M3mICOKDm3ayaBlg==
X-Received: by 2002:a17:90b:1c09:b0:3ba:d4f:77e8 with SMTP id 98e67ed59e1d1-3bbbbbcc91dmr16780526a91.67.1798465395584;
        Mon, 28 Dec 2026 05:43:15 -0800 (PST)
X-Received: by 2002:a17:90b:1c09:b0:3ba:d4f:77e8 with SMTP id 98e67ed59e1d1-3bbbbbcc91dmr16780505a91.67.1798465395062;
        Mon, 28 Dec 2026 05:43:15 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm34328645a91.8.2026.12.28.05.43.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 05:43:14 -0800 (PST)
Message-ID: <cfc9087b-8647-49d6-8591-1ef87e841dd2@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 21:43:09 +0800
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
Subject: Re: [PATCH 02/14] cpufreq: qcom-cpufreq-hw: report the applied
 frequency on OSM platforms
To: dmitry.baryshkov@oss.qualcomm.com,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1MyBTYWx0ZWRfX83PO7UlJAXIy
 g66qYgTV6vO/21Qx+4SYDDEw80xTe03YS+/6Znyxu0sZeWfiTq6oJ4FuNo2Vke27KOrD3nzIRiD
 AZJWbHlbQvrWReJgjUrYyCK5xlUqtRJnZ9LUaahfYvIxD+0lU6mdZHldUX+vgamx7/0GC5mXxgk
 ojB97Ha3gWG7N2atQ6CzdW3A/lgADzRt09nxvuA1bmnISLbPoDYEeNth7xjl1DOjZG+IaGWCh84
 gYNZHRXp7csTM1Jh6u8w5mudn3AjjHPMiEaDo7eW8a+BzyV7gqVboMmX4QwwVJG19i75mnVi5c2
 v5EH3ZjmVTP935J9kyO6YfUB/Bi4S7MVu17y/x4C5/mvhkM+861ZdY7HELpwao+w7pTik/mx3a/
 MUzcMDXS4X2QgJjkxlykeOviLxjXPxNobY5TG0UZA4ei+cOIUbh2RiOVFC0NVQOw0PC1qC0FGjy
 gO3dJab21AgG7rG2aOQ==
X-Proofpoint-ORIG-GUID: y_XG_mLCvRXIOBYWWWWu1vSy0v_SfKRf
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b326774 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=rfcGvpclrC_oI6WEMNQA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1MyBTYWx0ZWRfX8M6rrVRmgIT5
 g/fvRJAk+IM7o7HdOuZk6A+E4cKfanZHr93r/Z9//ft/Tz2sNYbJB75lfEL8LL4LlPSA6DSFVrV
 G8jk1G0qvLFOkoo6BIYReXvi0DI4R9c=
X-Proofpoint-GUID: y_XG_mLCvRXIOBYWWWWu1vSy0v_SfKRf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280053

On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> On OSM platforms with an LMh interrupt, such as Qualcomm SDM845 and
> QCM2290, cpufreq_driver->get() returns the frequency from register
> 0x704. That register holds the LMh frequency limit rather than the
> frequency the cluster runs at: it reads 2995.2 MHz whenever the cluster
> is not throttled, whatever cpufreq has requested, so cpuinfo_cur_freq
> reports a frequency the CPU never runs at.
> 
> Bits 23:16 of register 0x700 hold the L value OSM applies: the request,
> capped by the active limits. On SDM845, QCM2290 and SM8150 it follows
> the requested frequency and the LMh throttling. Report it instead. Keep
> using the limit for the HW pressure, as it describes the capacity
> available regardless of the current request.
> 
> Fixes: c72cf0cb1d77 ("cpufreq: qcom-hw: Fix the frequency returned by cpufreq_driver->get()")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 26 +++++++++++++++++++++-----
>   1 file changed, 21 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 8c9e5017278d..a93277b89836 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -43,6 +43,7 @@ struct qcom_cpufreq_soc_data {
>   	u32 reg_perf_state;
>   	u32 lut_max_entries;
>   	u8 lut_row_size;
> +	u8 domain_state_lval_shift;
>   };
>   
>   struct qcom_cpufreq_data {
> @@ -132,16 +133,27 @@ static int qcom_cpufreq_hw_target_index(struct cpufreq_policy *policy,
>   	return 0;
>   }
>   
> +static unsigned long qcom_cpufreq_get_domain_state_freq(struct qcom_cpufreq_data *data)
> +{
> +	const struct qcom_cpufreq_soc_data *soc_data = qcom_cpufreq.soc_data;
> +	unsigned int lval;
> +
> +	lval = readl_relaxed(data->base + soc_data->reg_domain_state);
> +	lval = (lval >> soc_data->domain_state_lval_shift) & LUT_L_VAL;
> +
> +	return lval * xo_rate;
> +}
> +
>   static unsigned long qcom_lmh_get_throttle_freq(struct qcom_cpufreq_data *data)
>   {
>   	unsigned int lval;
>   
> -	if (qcom_cpufreq.soc_data->reg_current_vote)
> +	if (qcom_cpufreq.soc_data->reg_current_vote) {
>   		lval = readl_relaxed(data->base + qcom_cpufreq.soc_data->reg_current_vote) & 0x3ff;
> -	else
> -		lval = readl_relaxed(data->base + qcom_cpufreq.soc_data->reg_domain_state) & 0xff;
> +		return lval * xo_rate;
> +	}
>   
> -	return lval * xo_rate;
> +	return qcom_cpufreq_get_domain_state_freq(data);
>   }
>   
>   /* Get the frequency requested by the cpufreq core for the CPU */
> @@ -173,7 +185,7 @@ static unsigned int __qcom_cpufreq_hw_get(struct cpufreq_policy *policy)
>   	data = policy->driver_data;
>   
>   	if (data->throttle_irq >= 0)
> -		return qcom_lmh_get_throttle_freq(data) / HZ_PER_KHZ;
> +		return qcom_cpufreq_get_domain_state_freq(data) / HZ_PER_KHZ;
>   
>   	return qcom_cpufreq_get_freq(policy);
>   }
> @@ -405,6 +417,7 @@ static irqreturn_t qcom_lmh_dcvs_handle_irq(int irq, void *data)
>   
>   static const struct qcom_cpufreq_soc_data qcom_soc_data = {
>   	.reg_enable = 0x0,
> +	.reg_domain_state = 0x700,
>   	.reg_dcvs_ctrl = 0xbc,
>   	.reg_freq_lut = 0x110,
>   	.reg_volt_lut = 0x114,
> @@ -412,6 +425,7 @@ static const struct qcom_cpufreq_soc_data qcom_soc_data = {
>   	.reg_perf_state = 0x920,
>   	.lut_row_size = 32,
>   	.lut_max_entries = LUT_MAX_ENTRIES,
> +	.domain_state_lval_shift = 16,
>   };
>   
>   static const struct qcom_cpufreq_soc_data epss_soc_data = {
> @@ -424,6 +438,7 @@ static const struct qcom_cpufreq_soc_data epss_soc_data = {
>   	.reg_perf_state = 0x320,
>   	.lut_row_size = 4,
>   	.lut_max_entries = LUT_MAX_ENTRIES,
> +	.domain_state_lval_shift = 0,
>   };
>   
>   static const struct qcom_cpufreq_soc_data shikra_epss_soc_data = {
> @@ -436,6 +451,7 @@ static const struct qcom_cpufreq_soc_data shikra_epss_soc_data = {
>   	.reg_perf_state = 0x320,
>   	.lut_row_size = 4,
>   	.lut_max_entries = 12,
> +	.domain_state_lval_shift = 0,
>   };
>   
>   static const struct of_device_id qcom_cpufreq_hw_match[] = {
> 


-- 
Thx and BRs,
Zhongqiu Han
