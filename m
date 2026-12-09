Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803683;
	b=w3CEqSB+nkOdQQJBzjvwtIEwKUpEODC06R5Zpq7uWoltVWvdjThU27nx02lbsaYkdDEh
	 fZwIsDpGiI6/k1CyQ6nnFBCQEvcL3s1IgRZbuV0vvUSTMwYZDHqZFpHzUXS0IhxvAcKL6
	 yv3H1ZpCN6BsWhUymw12W8midaZ5aMcKY1gZRtmDzA5tgLXNpvl6LsUxFeA2i/Mx/hbAn
	 vq7pG4vazVlBw8uv05mtqdBrKDXmtoAnYAZ+8UXaf2nWLmq3pGXYkBWpGAAs2XI5BEypk
	 wffHGI9OvHdYRc3nbgtj4gEwIX/ua6TitaYdBDVO9Fole+QxYiPoSppg5oaoy+EWyjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803683;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=;
	b=XWHzumBxbVBj9C+vwenSHfABx93jyMA/mUMaY+CegLeZ+B5VqqZVAC+WuC9ltKoBVnId
	 3Iv/TipF9gIgd0kN8nFqhNRedFDqhN7OJtF0ONroP0fXjylylFkU74dxUeWEYzJJr0ZSl
	 ga+WA+t8d/KCIfyvwWd0pKYuyK4k/jqFohh8sAnSIyV7cxjPF7SU3WibaOOEb7Q9Pkmxw
	 BZS+pn87K6rTWOT06NIL7DeStHdlmB8cKCBLD0I1HAIflF68/KiIeHd53sKOBfb5e28Mi
	 uwTfqSsNlRvQ2GA3at71r+VQs3omCOBJA2uPqo5fpsN+3euQwNYqcmTTz+zvqF9oYXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3C+Q+My;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtwfBTTu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD30F606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD30F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3C+Q+My;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtwfBTTu
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a9P0502601
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 08:08:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=; b=V3C+Q+MyhjvNSy+x
	UZn4xSdl5dhCpKQyMYaMjDehH5fNDmZiG1CZ544LcA6SW7zWHMvSjZYc5D738SP3
	dpyH5ntoPmTXZZk0AnK1IkgNQ2BusCLUN6lxVHbT+hjMGR/lJwbXVv7w0J6GwdBW
	DYl4OwvdxW6zyxABs9UTnRO4nFXajEyIoREUXEAwkHxEr8d/4YvrxrWwpSB6fkfQ
	PA6Llg6Z0vjePoIPR39UEJqNVK2M98ORIjH6KPuamOCYr87GEb/VdBz+sJBocfcu
	W9QV4VrGng0lv0QOD/NNnlS4EQcIRIvLNfxuz3fycY7jNedZoje67YNdLYUtddSw
	/F+MlA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtms6dj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:08:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso1703331cf.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803681; x=1797408481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=;
        b=RtwfBTTu/wPTrzSS5EZS3G1WRBUa6eJiEscqhMuUP28bRJ8EqbsE0J0RbI5Q+TT/XW
         DQI+0rjWNeCoThFfuPdAGGE3Dt0On6Sxs3K9nQihLuqNKPV/TQJLTv6hK5EGe0cToTh3
         9NsQ6hUDp+n0x+HvFGdzSh+E4puWarmUo1soxaoVSmVmjMVN/B8uSkunJyquLDtVgr4x
         9dOLLObgpwW81xr6plO8NGYK3fUUSl/US3qRdHDxwAKwHCWsiUa++sa6FeyDYGmxKcVo
         DZKydcAWzd0BM52zq6e7GXFNZ7t6WihP+GybNR+axa5emtla2OEBt8QLMf629Sm6Chxf
         weFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803681; x=1797408481;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=;
        b=OTIUWxIHjwWk0Os0/isFeWzwl7g7aHH/6C4Hf1fZnvWsPqV12xWnHF6scWp3/MDm4Y
         7J6itSXNDo6Cwa+p5ss6iBiSIEElLtyTHXvYEr0YOZ5Y47sNzKf1aZirqDf5qWblkvqD
         h4C36EDi3wKqRhj7FKTLZdSE+wnrHt4Zjx8BQ3U02Wy7EDKNyHavux5y1dOtooBWBNDE
         V85mwY0rYxPq57hrnNaovXOtptYS1UY/bxPrDtbc/SxFhqVtRGysoc8tLgDb6CkiJBnG
         IWEuWO5UdebSz14YOdXLPV8HylnqL7wiuky7R0v+RnpzfIRXgoZN+XseIEpT/ngFsEPP
         S3Bg==
X-Forwarded-Encrypted: i=1; AL+hErG8LXaO+cz/QKaZBHXQBEOWZeNhmTXZYH018ovgVygBQ6dCcIS0jTDtkzXXzKJQNEr05zLlgbjdT3AO@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZgUc1zd+j0N9Es2eoic/4CzgAUazbOySd8qz0TRUXU9UIW94C
	1DVg6iFP/qLykosoJClPeizVjyxddjzl74eB1QMzi1+EfMKBHdTQmpC0dJFgiWgy3zuMhwQ5XYv
	qC76XzO94uHmFEX4jL3E6u51VgQfAZX8TIWtJQWu2CzmFf1c0Et2jZtsa5fpzMss8
X-Gm-Gg: AZFdTZd+rTB1HA6NOkEaK5pQI4yu0wSYtZqd/k3OQOMHBFgxUGWXz3AeLvhW2U4dzra
	sQ0HVgWjitX+GJ/cyJOEHGh3YdU1vuNVKHE/TVCHUHUaAfahqPH8LhXmOUigQZQmimgb1KaaHZQ
	BmTwWeTeNMKQGyklPP5d7kPcPeibpq28m8CKFwA2rygnwG34uWuGvufg5UH1VObKyIZWCNHGg67
	GiXhB5VgIxNHQs0Was0JUX7fXKzLwE3kTVflNS53NU/9AQ78EhHqw/a2Lrq2ZhJG+VlubVfMyhU
	AjTkdSJJJMrcbLmHlm6We2Zl8cpWdoTUbjcXNTOwvLiDSGJJCoTJPq42SJjLgMaqG9U3bw+bC8y
	0Qszhr5YddGwYkR9tEdrud574b9FqefLnxQNadMtAdmVr9MxC3tzb6FdwDjvrBiqNufO9YA==
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr22073421cf.4.1796803681279;
        Wed, 09 Dec 2026 00:08:01 -0800 (PST)
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr22073071cf.4.1796803680673;
        Wed, 09 Dec 2026 00:08:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm56963166b.39.2026.12.09.00.07.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:07:59 -0800 (PST)
Message-ID: <575a9f20-c473-4c34-ade2-55869b61711c@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:07:57 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845-shift-axolotl: Fix battery
 minimum design voltage
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b190c62 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DUlCjFTK77gxRkzEdHMA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: gU5bwQPqhWDkh_jCqViAWScdymG4xmYY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX/FWrPCXeufgS
 hRRxsu2Fll7G2astv3uAlOT7ZlvVGrEs0nO5unimxxAUohTLZX835ur/iTNH+Zy5C2XAv2Xsg6X
 dS6Bxw1DzpWuHtS/TTGFGdvTqGyLQRs=
X-Proofpoint-GUID: gU5bwQPqhWDkh_jCqViAWScdymG4xmYY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX9k6zTic1c/Pn
 bOQiCIInkTU6I2vuGubCn1QxIWufrMfFY30Xt72Wb1d2Vt67ViIHnpfgDbl49w3dITwqcKJNeue
 PA0oamsTA3jjCFmlR1DlrK+zy5/sfeY+vT6QUHLnwV8HULGuNfAqfRshunMyGSeKgxGzE/xmhCr
 JqywabserF+k3wGzpcjebNtoGwELgv0jJQcagg9pLWMJQwDzFg6a7vlz0wS7kVH4hAwIWvdNQNA
 NnAl4C/oVBpGj106GuuqpxQHfS1RTscguRo2PzvGay89NOSbiIQ4002thcXj7YB5G6+a4QwvqZ1
 2BdeG0uCdlW1DGnbKw4s+HmjrMKB1R5xrS92A2BV1pUDoBny5hyVVpJZL7bKc2cXvivxepKDRlf
 XlM5npnyFFTU8CYGHT9vV/lpj987bdGte2TXdjrTJl3PtdyMCZhRRYk7aA/8cDnfiIG0YlW97k+
 nnqQwKuwSR0y0x+zkBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090029

On 12/8/26 12:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The SHIFT6mq (axolotl) downstream battery configuration uses the
> PMI8998 fuel gauge default cutoff voltage of 3.2 V. Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown while substantial charge
> remains.
> 
> Update voltage-min-design-microvolt to 3200000 uV to match Android
> values. In the future, after careful testing and verification, we could
> potentionally go even lower to 3.0 V, but let's play safe to not
> accidentally shorten the battery life.
> 
> Fixes: 45882459159d ("arm64: dts: qcom: sdm845: add device tree for SHIFT6mq")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
