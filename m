Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546082;
	b=1jvYz71k8xA5TvtRUvZbxasTY5EHudLQp0f4vlAhAjUOju1X9cjf7/BWoAwdloKbm3+g
	 8js/e9nUQV9wYc1CusP7lFjAIKFY21SJX711RTfFp3RysVtNRmBBKu9o87Tbu2st1ObKM
	 C4hPWiBeZlANYT0vn4oobV+nc//PbEfmmTG/elJMZ0yJ0J/lFIqf+/zml91e0T0EykmC9
	 ores5eldALM28TcX6Mw6Zg0GxkfxdKLbo+1q7J46Qs+SUuxtdt+GBb4K+qkhTQ0/blm7l
	 tKtsi4Ey7LpmhqDlL9SKGOC2cuvO8xynN9QzHCAbPGU1CVKVhh3RYUGlO7RmpPDy3Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546082;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Lhztad6b5hZXEt96TVdJmyISKUiA3ndrtJb9ZvDSGiA=;
	b=X8xbwbrqAIjEstBMu9Q73ek7S7e0ecHHLNOkeAaSSda5XvPjIuRU79VSapxWVKxS/71z
	 usE2WPX+j5F0dWfBirWQvV5Kcf/F1hjIMOdTeeDMlqh+zuIVwLBR0j01SLLMWWBDw1lQB
	 LV+XgVjtmUFKfWgy/u0OroM6rN681+0Z0N4X8ozn0aPAATwy3AwlqkkqTMrz4oIgRu32O
	 nYeE+kn5K0dT1JTz5mXhIAl8sYglYz7BHed0X3ec9C4V3AeK4ZU/So2Z/caYh1TRkHF5H
	 Lfm8Dw/T8vjEgShC8+DV5EXGgjOdcrVO1nnOEI1Dr/bf9sm/rXuIzKbw2mmPyDXux0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fClrMAox;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O0W4RDsB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE12606A686
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE12606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fClrMAox;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O0W4RDsB
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkSID4018183
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:08:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Lhztad6b5hZXEt96TVdJmyISKUiA3ndrtJb9ZvDSGiA=; b=fClrMAox9iGCnQEz
	h63leRTYJsYvjCbWEO6OmrUPaIFsFFJ6eIXSczIV0D/Bb1rtHY8CnWQ0KeLZmJ0Y
	0Gr/gjuAq2LeFu7UzFw/boW1EaT8qviAAIu8sMIFqQaMLnMUt+OaHaKpY3Dv7Nax
	SZ1nMqdfEMTUFAMC5xhA5EAroBpSNpVRrMBi9RhtPmZ5b/9j6FKbZ8OFDAQbSWCq
	YhGS2Rkg/f01ipaCLKhWZpPcHIBSiu6YtMQi7urdyYDzGin4s2rHFVepj24u0U7Y
	0KgdGycC2nv+Po8yaWhCwCagZekonj4JRaYJPh0YBPTcHSjtX5GQI11198mGtpoa
	fHn5ow==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justrb7w8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:08:00 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso4568451b3a.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798546079; x=1799150879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lhztad6b5hZXEt96TVdJmyISKUiA3ndrtJb9ZvDSGiA=;
        b=O0W4RDsBccqKvxR8h+DFA2pvlkFFaxc08hyyy9i5hvochoTLaNIDj7fIBJCc4cAZ9t
         uuxei6rOUeWxlCqoYGLpAX5Zk80uv5EDbY6RTbcMlleOiHKfubERHYcNuynuBkZIPv3u
         p8vEJaJ/YtZ75pTAzlVRrPw7tuWqFly78bcrAHHAQXklkkY37VYpt+lZPdGyvXaBcClF
         K+iKaOi38RTKtqoC5BVNQrNZueIqsx0ux3Omnz3Ys4vraymGobOwkc66lRrlaynLBB4i
         x7dStQrtDKHlA4JDFPRHck4OMuNR2bRfD3Q/RcDsi1XKyRTfeX2e+/RO/pqVc7Yms3tn
         VaAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546079; x=1799150879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lhztad6b5hZXEt96TVdJmyISKUiA3ndrtJb9ZvDSGiA=;
        b=Wp12ZV5GS7xloVWr8aaOmstI7E3D2m3MZCwSiXLbR6vkFW+e7+tnsOXLLzeRCfBhCd
         Sj272jP071CgUQWE6QEPfarEeKDHYFvqbNSzpXgt8+Jxoqc7kb1I0+sa9hC7vUcBIkjO
         yZUeOtJngouRV+SQtWHRwmXyJNENj0lz1enXUg5adTxOlBSozFJtkqaEG55VCDgGjZfx
         wcWEsmXbPYst+0kV+6DDv3xzL6fj0MJBj+kRg7e9C3obP7XqRrZOPicQv9VBnaYgYtNP
         RA+J9mjRZdTnfpsSBfOzP6MDYJ7W15Pj9ENh57a6Tx3RkrA6IbU/0yTfCaGkkyhlqCIG
         KtlQ==
X-Forwarded-Encrypted: i=1; AL+hErFOzXIVwiUH/8G3WXgbBQ7T+tpUxzn1+/OWW1nsu/Uf3/Yrj0hazl1oRP/IRfQkd135VMKfXp7IB0kp@vger.kernel.org
X-Gm-Message-State: AB4q+uE2JftJXeRzLI1X3dJAg1l3OZo2B80KBcJTIAp5y3vgEtshpCP4
	XrtpNu3tXr7XGVHrl5Y+66WIw3InZbpmfe4e5pVw1W70cY+IU0fqNSAxhyhO/2qa7VpCI8I/V9S
	GP5qY7d7LSwYmZpNm01quUR3c2hJAC87Ojb57gxfntN0o5z4BiRUXZdDUftGP7q+q
X-Gm-Gg: AZFdTZdh0xBPHuvf1YyAdqLmfJkQyOJhDvppytmV1AxeP03L7Kqh7P1BDTkvrUHbklq
	7Oh6KH7z01iIRXl10bAAV8ZkV63Wbz9Y3MsbxzSXznTLpJY7spsDwct3XRRZ6787h8JL64B97Xx
	jRRm+zvDCBjOfiUuPCuZW/Tevjj+B9IflNxSQHDmQmn8ZozveHFQiqDTtpPo15HpFqawEv/zGWK
	tKJzKusuopSyTaV/y0GCnpXYiAy8LiccsoymYhb6jynXmOeIpWWB7SDzUFoaIJtS2NU/lao7GpE
	+8EPXFZ20NPQqTrkNLRY/qZzTJqWCly6xBOX/hMzHQsZfhaqPGP0OU4RWEHifwxG6qPAMOyHNz6
	PFFtENmV/I/ZPfUW1jgCbem0kCTpox1bhtVIo11+YEaSgyfOxNY++p7QjYW7ikzs3MQw+tiU4rv
	5E33z6CrYxmQ7QBA==
X-Received: by 2002:a17:90b:5628:b0:3bc:be52:4258 with SMTP id 98e67ed59e1d1-3bcbe524452mr807980a91.5.1798546079320;
        Tue, 29 Dec 2026 04:07:59 -0800 (PST)
X-Received: by 2002:a17:90b:5628:b0:3bc:be52:4258 with SMTP id 98e67ed59e1d1-3bcbe524452mr807960a91.5.1798546078830;
        Tue, 29 Dec 2026 04:07:58 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm5698385a12.22.2026.12.29.04.07.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:07:58 -0800 (PST)
Message-ID: <d62e5784-0f23-431d-83de-9df82ee99a7b@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 20:07:53 +0800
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
Subject: Re: [PATCH 06/14] cpufreq: qcom-cpufreq-hw: skip LUT rows without an
 OPP quietly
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
 <20261223-qcom-cpufreq-hw-fixes-v1-6-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-6-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfX5WlVxNEyOCU2
 Qv+8z1vCawYAO9Nb5VTX3OWK/9lXIQtjY880z500xSubc7OZtmK27djatWgpbPbKn242xJ2hPBf
 CzJzHAZgHXUe1AqgFRkjNsKSNWyGg1s=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b33a2a0 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=-XiJ6wNy6HSoTKgo2EIA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: 73_Vc7usyEvEFuQggZZkLdfQ2zMioNAj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfX7u446hCRksTm
 GJ0LC5unOrIYq3ajDhDN+wSNW6POVEPXRdqzXHt3jOr+P3nC6YYA2Zziaia8j4wYKgJrd2SFzLk
 ysBRbolMtufZ5a9WohisOIRWsBiI1q25RN9zh5NxL+FimQvIfcCeJZjQAdOITuhCkA66X7Pl4xb
 FwQZxefgTEFIEuK0rkKDmi0UgdZKw+v+Mq5EwZd3KUitClJ39nTDIqOMfMIykam9ejnJPOogsOs
 +H67jSbgUc1JVhesqYrrnz4wXorshMzQ/fYZAjRxvuHt2nwtxbHWGxUx+IuYKRH8d5R5TI0gzZD
 YSkZmiGczOMTmAzeWu1cKRAzsKQ3PgT8zVlCoODK1xDvHo6ld1Hl2ryFHLXYqXxg30+gCHP4zAH
 cEN9kvsTd+5pYBnUVz+YFbn9Fq2HYnWa9Z404aB3KNwetxzUJn3B5U+68FeRO/Y+lUmznI3h8Nu
 FnZISvS6U/GBZLeQEEQ==
X-Proofpoint-GUID: 73_Vc7usyEvEFuQggZZkLdfQ2zMioNAj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290048

On 12/23/2026 8:19 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> With interconnect scaling, the driver can only use the LUT rows that
> have an OPP in the DT, and it warns about every other row. The LUT
> depends on the speed bin of the part, so a DT OPP table can't match
> every LUT, and leaving out an OPP is also the only way for the DT to
> keep a row from being used.
> 
> Skip rows without an OPP with a debug message instead of a warning, and
> keep warning about the other OPP update failures.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

(With nit inline)

> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 11 +++++++++--
>   1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 9a4781afbbc7..ca13d9dce6c0 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -107,6 +107,8 @@ static int qcom_cpufreq_update_opp(struct device *cpu_dev,
>   		return dev_pm_opp_add(cpu_dev, freq_hz, volt);
>   
>   	ret = dev_pm_opp_adjust_voltage(cpu_dev, freq_hz, volt, volt, volt);
> +	if (ret == -ENODEV)
> +		return ret;
>   	if (ret) {
>   		dev_err(cpu_dev, "Voltage update failed freq=%ld\n", freq_khz);
>   		return ret;
> @@ -274,12 +276,17 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
>   		}
>   
>   		if (freq != prev_freq && core_count != LUT_TURBO_IND) {
> -			if (!qcom_cpufreq_update_opp(cpu_dev, freq, volt)) {
> +			ret = qcom_cpufreq_update_opp(cpu_dev, freq, volt);
> +			if (!ret) {
>   				table[i].frequency = freq;
>   				dev_dbg(cpu_dev, "index=%d freq=%d, core_count %d\n", i,
>   				freq, core_count);
>   			} else {
> -				dev_warn(cpu_dev, "failed to update OPP for freq=%d\n", freq);
> +				if (ret == -ENODEV)
> +					dev_dbg(cpu_dev, "no OPP for freq=%d\n", freq);
> +				else
> +					dev_warn(cpu_dev, "failed to update OPP for freq=%d\n",

Nit: freq is u32, so %u would be more accurate in both prints.

> +						 freq);
>   				table[i].frequency = CPUFREQ_ENTRY_INVALID;
>   			}
>   
> 


-- 
Thx and BRs,
Zhongqiu Han
