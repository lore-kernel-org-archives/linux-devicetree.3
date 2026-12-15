Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327983;
	b=HPxQz84nx4LT0AKy62/GoDxPoJm4iXwJzaSBK7V5w/SgxWe4NRWzrBxWVj1YOoPi7ydJ
	 AIRHSOwG0S3FLHMu2FiA+aCCJ2hC06hjELH5XUF3srpsO7+uQSF/Bc/wKG+fwiY+GiJJm
	 XbIykjorfF+hTpvr5I8wZerCmhLvdA2wS/ZkbCsr7mN6TYXTXHlwXLyu09jWFdPHvDM9R
	 RDLOj7BJsuByJl70HuNf1ocbZp7GXweT6qvVPTXzzXyZv/J2pCvNfSrlf3vIUSOIKMtIV
	 cWIKzCI50VOL13RiFDSzM08m83HPJJ7u3Xuz966M38X0NwJfY2TK/w5AsdUMHlaMTcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
	b=iDER8xKr2Lp+DiSHzCVYFK3S6tpRts5HfUkyK0IWuZz/P6KP3aHPDEZfdsLI9H4NskV/
	 Gy8tULALOFFwGB69yiTX6Wl5GcuRCkEZGpxwPsdHr8T2lTRN76W9NIUXaDlJhWxTmDShc
	 WxFUUXcIcscmm1QTcNE+VCvFs79uSmtTykTxtT30dL8T2CAYdWbY8stb9BcH31K5/Vwqi
	 iKDIGR8wQpCCgW5MC3PEP1lZ9D8D6av+bnwxcpQOLlrTpTi+Qdb8xRd49H5KH5hcLOgto
	 f5YNfGdKcmwxOwapgfJXOjaA5Lp9U04rvC6Mo4T9z/eh65xmtCAx+QgiWnLNg9IbRXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ly6YZoQn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A88606A326
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A88606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ly6YZoQn
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Xw6V4029526
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:46:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=; b=IV+ra+lX/dZqIsFH
	PXL1MpGpHUByZWEy0UZXK2joTrlC70FRJhrmGs6TgXFXvsWx5kQkkUqdMBgnTA9V
	ZlfolBUkOAe/4wHkZATXSfNkhWLt1j5ZsIidXhAIC4ZwByh1m/cj/27rks2Z9TDA
	87OXm5fy+HwAxdGQMc0JVWvI71LhEPJFvJCuSmzP6lhRT1bmA1DLX3hYaxFgSY3x
	MS0UnMmcv0QxhHj6yeaf/7cAJWbaYDzbNXEfzr33xI9n+ufGcuAjFZZ2JGRbekOh
	MYKe3BEzOH+F42TFxVJOAVT/d+fXnDCVIUFuGvHmAiM1Z2R3lfcbPUI6dezFTh2P
	wMxdjg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0918w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:46:21 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c7a10ce9fso16301185a.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327981; x=1797932781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=Ly6YZoQnUYlPq5uT4ztlZaodZDgMt1A0ziUluJ6rOgIKc0yGfsy6mn9WLMj7y64Gsf
         zxy1xOZ3H7lfOmavvDotDRD1qEZXvKi9TuiThScR+MJSvDknOqBQHR/3ILbr6cDyVp3g
         w7PfFQffcZMB6Ax4IawOVf5YaTUvQB62twEP6Sc4uWUNq1HbsXGLVB1f/PWLuWMI6wZa
         HhAFe0COGf9/kT8nhHfckJl7oHmvcLg/OMutVGjqREinftHhe3bqXBtLTZXCGQX18ePn
         qhOJVYqjBX9EEX4Kdtuklt0uQNQkmMIYu8EmiG7lURxjuK2SDVM3ESwuyJb1hK0Dam8o
         8wlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327981; x=1797932781;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=lOTxz+4dvhVp9TF1Cm3Z9f10CPxJgCC0mzlY4CaDsHlF8ocoO3+d0OVcz1AHRf2fYu
         Kw5hRBPK5JMGSjyQ/rpv4ORJ3WpSpK0CHIODaJm0XLx34OPOZxN70jyTVMiWcz9ZQFKs
         2cm9HNFLh2v55VDlewD3og+EkUIq9Y7jB3N0rtedWV0u+iyxk6Ex2rHws9OILFy+gmJc
         8udw3RsmX17LnvnNEmCX7U1R6Pc8OpCo8QHWMbR3e3J0Nwymp6/HwPfr+Ymu7pwud8hc
         3fZ4zdT6fQzIeXR5owy1JIpxG7ZX7U/BpttgUjwHbmRjXwIrpa8f2Cj2P3dIUNBDSZqr
         +TAw==
X-Forwarded-Encrypted: i=1; AL+hErG0SNxpj6xPa0G42x1qvmffjAnj/c/7qBHcWbempjMA/DQgNE3c+m6zX8HXyGUrRMrIMwvAa5QAHR7Z@vger.kernel.org
X-Gm-Message-State: APuU4Z869R54NbnzFzbYqN5DtXwsbO33/cM6t2ePqjLTFGYUvZk3iC+S
	PZrwdhZVxXYo092hjTwxMy6qx7N/ubtvrTFDHnMJg++l1nH0wBURQgDKBDiJW7HCbLLqG+hDZSn
	euZ4X28UspqDdTWlwD/Tq41LSeCToEtE3Dkbzi6dwiwYbPMle6MGC61WPgqplVDiG
X-Gm-Gg: AZFdTZd76tkZqhatCvceq6PVRvwyjBtrC0eEinoHIo0cte+AmKuriSko6LIpcIeDirf
	f4agrL0IWsEBhO3gm0q2KhGfF3Y8U7umtwIUEuKptF+K8QisU9e+QwghC/BzwxujdlJeBDmfTe3
	vqpvpluCV3KDDw5gIUVLFBs2BGOOm7lZKGjeNLKSZ4DmWLbeWLKdkGpw7oZAC8FWcYRBZp0n9sv
	ktjpNljcxEaVSS1oU2Ny2rvik/EIPYXX7kmejM3CRxbWJ6cT2Cs60pAQQfUbUnBGiVucFZW0RSx
	nopie47bW2vcp5NAeEDMWclhd/HiKOcFOdlN7QZdG39DAyWvFtRiMoqdGGdI7Wq9L/oMY9/+Px7
	QSryXZYxLorRkd7N9Pl1k9zforAmobFjhXbokKlSi+Eero27gzIqtITpnLQVoljATZxZyrns=
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247870185a.1.1797327980852;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247865385a.1.1797327980254;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036263d9sm505404a12.1.2026.12.15.01.46.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:18 -0800 (PST)
Message-ID: <13ee244a-243f-472a-b992-1afc2a56f16b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:12 +0100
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
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXxUahz/rN7w+W
 jxzDWRqX5zqoIOskv5srGeZtzLNvEs/IxUWax4tn2jKbrGci/cJLc4DWMtHOc4/CdG4AOGR9N27
 hmxtOsLCw3U4FNR4TZ0KvmPrPCeiz2vvaptWNwPLFo6ArCmJqKqhni2YBvrvmVw3utdcrNSSSxk
 i5M2NoiESchFE4dDLggNHEzwJFfRNFPiqTxCk3lvIOLDq/bJUQGg+huOJGgJcIOZDEgvXpey1O1
 NRk5sYO3Ze6OE4CuHmIJbAqBygEW06XjeBRDcicAe0v1pCcEGORL0qJpGVp6f1FbqA7jWIp+1IP
 7AhKfEDnPpqhkKNoAo+lnBC8IhERxX0RzAnVfVx9l6Jy6xpr4Cktbpfn5INPf/4sLeGa34p6TGF
 BHXcNWye8XGDqxXDgRcCvm9hnHEUBk3TeYM5LPQ5yqYUvR6fJDSUXBs0esHdtP8yIcaMECIjtWn
 sspVB0WzKXVC1PvPeAQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b210c6d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=OuZLqq7tAAAA:8 a=NR863tVgglks16w-jwIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXx6X3Ti5OA632
 0o04eG0gJ2w9GPnu8tGyNFjkjb0V9MfGqIyGFtK6ChC0hMXnC8WRCZAQslV71hUeAM7laLyH0Si
 nEnKGzyv+MtM8GEtNCvU3dEPLHpZ3U8=
X-Proofpoint-ORIG-GUID: y5UI4NKpC_HJiY62vbi9ZgCAny5q4hhG
X-Proofpoint-GUID: y5UI4NKpC_HJiY62vbi9ZgCAny5q4hhG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
> 
> AI help is used for calculating qfprom nodes.
> 
> Downstream reference for port is [1] which is very lightly modified
> version of [2].

[...]


> +			blsp1_spi4_default: blsp1-spi4-default-state {
> +				cs-pins {
> +					pins = "gpio14";
> +					function = "blsp_spi4";
> +					drive-strength = <2>;
> +					bias-disable;
> +					output-high;

The driver will assert this pin as necessary, drop this line
(also in other places)

Konrad
