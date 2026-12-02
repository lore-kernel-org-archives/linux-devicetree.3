Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213739;
	b=22HzpbifTopkT19VZFyehAgSTlzjCcdlDdyWDZdAoQ8GtnqqJR/leqHlG12/y+cYYApk
	 SOjz7986gCq0IoLC03uEwXQsz8ExHhf0uks8qs1rVsrOhBxn3UeEoWLVJzx89JIOWkUEL
	 orVJ+1Kc354GVUsitpNZfoNN0lK1AOVYq29nARi/leiBVH+yAGBWKC7M3IFV7yg94vuhZ
	 XyIi2fZolBrBCvakKFs+vWawm0i9K7EIkw0z58N1g10ir1Z8fOwqHmU9q7xj8DxZXsYwo
	 dM+e0xcD7gWofLMOGh2S3J86JX4/JWwEp9gXIffiABn9uzWaj6jTgF2PxBqfkB+DepQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
	b=pJmwOJ4YRrFUkhWV+QSjPMVb3UI8Nrp1lUyQtklp0w5mU2xV7A0q/8bG1B1RblqICxkG
	 4DYhaU326W7maUibYu7K7Gr7sBLoPgomdz9fTloREc9vu8QzomIAODuHcgdTI3qK5pj7d
	 stwq/QPXlW+P3oICRB5O0LWF9DPnRZfRyjYNu6WIvWPdIJ/JqDDqFv5Vaz7DSRKKCSo1M
	 SWO37bOGNInz22fGnl+K9Zae3BvEsaeU92a4m1j1sXLakBk+cn9ekMnOZza3zUXoxQmQd
	 aYCcHvHGwyA1kaBC61+xRFeN6bD6UqpWLyZkTFO2FTUKSoO+FZR8dQ3xuEPsjfhxjUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Us5G0nWz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L15qFess;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4272B606A330
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4272B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Us5G0nWz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L15qFess
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AmmcP459723
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 12:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=; b=Us5G0nWzESAcMilc
	+LbH4zg2p/2T2xyBBBPZg6Sr18x8LvZ2N8MOKRaD6KSr58Nu4Deql2qZo9NGUWnc
	lfOzuDzPkecljmH+CFfz4uOcPDyKxmhd9LL5uIrxEGf4q3s8V1AVmAI4MSpIPPKy
	zbePtnE+s2FxoYI/5Hy5955G6WJ3foQawZhKxMjpYnYb3K96zRgrJs6wq9zASzCY
	qRtbYI8u+az7VZK9kAA7xTxAJMe9nQzDV+5xNcYct38EDnUVpOcUoA0K61W+nlmi
	ikR4EiC8cV2IRnwYyc9HrFNngQDiMWGvPXo7rSjJWba7JJfOzC50DTja00AQIq87
	rTA+Vw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjraf8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 12:15:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94965dfec53so129264185a.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 04:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213736; x=1796818536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
        b=L15qFessEfomHV/a2L+H6FfpF3nue7FofOICLrOp+DitayAAlD/ps1q0fudBWwupPW
         LcUD/y17Kyqweb0Exi93DaziKObU3h6/+S+AGD7x7aX9UiVTACcXEqaVDvYv8bhnz4cq
         GBCqHyDMIKtFbTpkORUhdC+ZS0S9+KIOnsebAboKC0aGjgUBHbFILhOwx4D7pTxT+lT4
         srlwpvvUSUuFKPDvhj6cIKTqvXYR887RP207VaMxHvXaOtsg0V0KeqSC5Agx+K2+sWb7
         hdxZYjq6LHCxgd/j57ru8vS7Q+qpyXf6sw+aE/rg4ml72zRaZNOl8lX0QB4a7iHSHQak
         FxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213736; x=1796818536;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
        b=BfCiBm34z1TdDcg0FV7/YTevxd8sZlx61Z2XqMFPyYf4A2hPJZ9g32GJUF5T4/LeEN
         09qF4ICPLAWhoQyZmOpXZLJsyTtd0b6Z7BQGhzOMrqV4+3UnMYlvPYOfU+Rc5FhOA1dR
         BrPrEnUhH3DgDeiMjsYVdlj9HJ0Xs3J+ANxXSc5BDgVYYx86Q+x2kHy2sUgqBUSOHUr6
         HqYKZ+jdmqwl3UKjF6e6soUhXvGTSqb5YBLCWsOBWT8KLAJn/71vseOfCPy3tjctkQw5
         Y1cSHB8AvKsJjXXjdR3r7XeL7UDyPZuyTRnCxzsGuT3abCk8awxXYayDMPPEq0Vxbgmi
         Z/Ng==
X-Forwarded-Encrypted: i=1; AL+hErHVm4LEL0fe75ZjcVY/vj+uBH5EFDXvykuvn1cgBzrPZbANPZuJZhuJZdwp0HoHPe2smengLDAxp+wP@vger.kernel.org
X-Gm-Message-State: APuU4Z+i1TUFkx++qrYcDD5csUOCHUQN7+yhF8JL/6wfkgRu50NjlSti
	iu94jG3O4PVFrX6ZCOUvtRDE3xq4H6DPxwshKDYQhhmh5IyAslZsEYlm9lzWib+tEXPEPk0vcuy
	ZtgN38UG4/T1GY9aXh91z4FCA+CtF2iUe7sndWsUejs6325e1pa3J6Cn0CQAV7wbd2uM+8Ux/
X-Gm-Gg: AZFdTZeMYm7Ig6nHOIBADyOVJrn+OW/faqsdKptIWEOcLl0DRGGrLbdI747UVhQfjhX
	rJuPT5X4XgcKSU1PwFyQ144NXavu/x0mOmRBG3qgj83iC5cQhw1zdmq0Bs60baYkRfRlMnoRK9q
	FLdGFlcCFch5Q7zjJbQgr+XYK5/BvSHcpCoHKrcid8ExHHMJLflcY5LlKIlGeaKyCoiwarwF994
	PBDoi47wbsL4pli6Ne830WRFRBETQRgzB7O2EqNizT0SG6rCQE7pXT/xEg45/B3GgSi9gqgD9Ii
	Pl3pC1DvwSPGj5pWotFyau4AM0lLdzEtzgsOOHEol6eOce2KJjTqKI2gORFPo1aUyd3X9lL4rOz
	IFgknQiJoq103taHpI4nYW1/cD1Fh4eQbADJAh8p0CaYDuyPRhKuNvZ81+SglJFbDdGLd6w==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7322641585a.4.1796213735938;
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7322632485a.4.1796213735416;
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1342496666b.23.2026.12.02.04.15.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:15:34 -0800 (PST)
Message-ID: <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:15:32 +0100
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: fW2oqc07uSpOZcxrpnkiIQNNnhd9aT-j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX+w+4Bz/kSpCi
 ZSMIeFdpNonu1+2NxiRGeOJQGZB/bUgfNN3K7b5Kx21Zq1eRFGx5TfE/aF/vko8Wub8QFdj0AD3
 iU0flnVhGBfy+3MS5h7Wv3rfFgcki1k=
X-Proofpoint-GUID: fW2oqc07uSpOZcxrpnkiIQNNnhd9aT-j
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b100be9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Fd0jXNLfNPL6Mm0AG3wA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXwd3+JraX1eMj
 urBJrnHl1/CMtvTevxhXAwRkuM3bqJPC2odLEgfg6VAMGhTgLDwOk4cqtQ1wuAlSQ5q4BQfrZeN
 Jwj0unE8K04bMkI39qY5ZkKV/pAwDIJFIDNpwRtRpQ8vyBARyuvEMoZQ6vbWcfi3+AZN5mIYIBw
 IAkrsEE2o34JLedKXGHYgR6Y2UrgPPLgKvQ7StCKOd2AUo8IqgOPPe4boPcWRwOVv5w3Eb/BJ9b
 nWI1QxbTmDrzepFISD7hHlKEKLQjaA7/9oJuIhNk0etzx6zvYkYO0JVHDRHDv3X9A3r0EmCUlam
 nhEgw2+0GpnYHXR/BhML+gClfqaGzM35j7qZrbGHDN47K/S12jF4vZsfPqLQYdxn94to3x1fkSb
 VnkWxhUxqg2YmgfURl90ROFqZniQnN0UhuBqlxCki+fm0djXGrrMjrJOFwm8ARU4qp6KwG4Njfi
 d9bSSE92qgWxnsWf+Pw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020048

On 11/23/26 8:51 PM, Taniya Das wrote:
> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
> Shikra. This lets GP_MND select the supported PDM source clock rates.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

[...]

> --- a/drivers/clk/qcom/gcc-shikra.c
> +++ b/drivers/clk/qcom/gcc-shikra.c
> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>  	},
>  };
>  
> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
> +	.reg = 0x20028,
> +	.shift = 0,
> +	.width = 4,

My robot found out that on shikra, the register reference claims the
field is only 2 bits wide

Konrad
