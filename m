Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597285;
	b=RGe8mVxr5lgy5K+jft8+GDtltUZtOOSebb/ekg3Wf8tIG/l+s1HKpftrw3DPyhyWUts6
	 yiQH+b/qsixFdDot07TQlmJSI6IxFXPK9ok0hirKjRaT2BOGNVWFMZXVJP9WbWwz8U2/1
	 vv9oX3aTV531dyF+IdDlxzH4ShmKkVzBXYY0chTEysrKsg8RpzPXdvYqjJQADjNRbZgGI
	 jIbU/90QJWo4tPzexF1f9qghv9X9GH9xtflpp5VDd4BaCvVYL7wedVOAzvouIe3CuDmZA
	 y2Mqg7ISFZ7XfjdQmR4895hfC8GkZfFRogY23TqN79HbVjfS5L+O3eqsjX87mB5Is9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=;
	b=1R68HIrPh5OUfY5YsVCECohI/Ol6F5EEtl3cAONlNMLnQMpaRv8wIeqBVbBBEQh8n8OY
	 tzZpQQYJokCBua5WAxOEIs22iRzWft+KpyWGiX3pHQ3LDgRAUv3pNa0nku78k3O2bZA9l
	 CQM+Cq8V+m9zpco2jmvN8aJ4fneM74PqiTiKZrVE2t/PPWdIGmaDr1ch8LL0PxqkqDmIa
	 +AQob/ZLgedu5VJ0rt6nnYilqYbLuLrGADlJyTtQ+1h6nj6aRUwntSdvg62wP3gjK68a/
	 5RI3tBQOl6lSQKKkUbRf49dur2fBujgp+dh1O6KEIfAEEtrmRFP7btadblAIq0N1frw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GALno3+p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jYXk4B5w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCF1606A688
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCF1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GALno3+p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jYXk4B5w
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsWh2075066
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:34:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=; b=GALno3+pjbMgGPGB
	ARR7qy6yCHIw9iL4Lyu7rEaBZOR5JuTLd5SE2kHjHwmmCZuJcnXMxVU0WQAVN2vl
	5xRJKCY3tCefPw8ElC6opfjQPGPMtG4HQrRU1pAuXFkDvRUMniJbH7Gzi1DnpBN2
	hBgdlBw/XUbyzDvG0VXgghbL3mnoBSjuRX7iwWUv7l8PEndiruhRYbmSSEn1Pjj8
	s7Khj1CdBumj/LDiL5Kv2rqwA7S32XobXUhaog6pKmIFVytaQzh8bF5oo57yd6f/
	aBl5YyWxee+adHU/Y19dr60GQGLX2PWA++uS7DJa7m5Bx2jT+bW4VzwONVyVc0db
	SUcGeA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5abn4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:34:44 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso4626131cf.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597283; x=1798202083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=;
        b=jYXk4B5wUxi5WrsSnCif2jUEBqs9Izt83rskaR2gosgEVD/E5nKJNeWVkp5grTo2FN
         Ia+9qZV4tfvljrRFYAYiTbAfsEloAqW5AEpVFuvxjG74sSMHVNLY0mxGZlKUm/y437uQ
         LsjGtnJ90pdQsYUVaTr+QCuXFeLxbh+tSF2dyx8ZbcjQV0erCok5oZ1VeI6/mqnbVN5p
         5mBQ1wcrHedVNisRJwvXNpFqbwFYY8ESARPXW+ddUiEQleDDoaVeW7RWOlIvPoeSIAyc
         IL6C6IpO9V5sAMwABWDT7Bk/zsc86p33AC50iWcHG114M+D4VIA6E1L9+nJanyB6a3sL
         oK9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597283; x=1798202083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=;
        b=fTG7QC90oxUm6YiXC9boPonldkYd3u9d1ePGVStNbkvMT1Ady+Y4iyvHa1sAt/gaKI
         axDikpXNt2uSFil5zkHdAzUnAz/HpKlgJWJqZjVY6uEtuwideYKDjD3Slvo1Tgr4MJNk
         HjidUzHrYmRqGgx6CTT34LOQJ6mzUfJmJX4iFZ56SnD9uq11K8/pDgpex1qKB4eV33Wd
         wA4OjAef43WSdYYbmj6IgltbIwkkGLsH4fd05aq0kozovuT7xzQYGy4pFfceLC3l7lEG
         lmLZvTADWbOTkLVjnALwHp9BUI16zBfZeHXXchrppX478v6D4jV4FyCnnXhc7Gp+1xbi
         uNDA==
X-Forwarded-Encrypted: i=1; AL+hErHyJILQPswpFVNwN+BG8/W9soRsRgOx+7V3eT9AyHWRlFd/HByJ/5z1N9Oh5rEHdvP9FIl81lBy32E0@vger.kernel.org
X-Gm-Message-State: AB4q+uH0BvIDtV7Q+sJGL7tQ4jZ7lQQYENyXIgnRaYcvNAzvA9Is8Vbs
	2iBqhQxLf3q7zrgfWOWN0T0K4/Bj+jWXd9GccfL+h8wK95nPIieJgNI8Ut6BQxBN9s1KXlnROIs
	l1pSGhKJph19/Gm0yprqGrfzzhQ20W4MDZWS5jOz9KHcj6p3Q3t7YV9FgIzhSuCoV
X-Gm-Gg: AZFdTZca6e+xIfsuivG6CEUikXEW1j1m4+lohaBGeXb9OUbt06ey17lpaZeAPOrpJHN
	n5AF+w1a3+aIFgWqdiJN2GVJCG+UEQ2Qm5Pgm9sSi1mAU2ifEpNjmhZSOZaioHanXdANtXzqVQj
	Vo0Pjo8oWSoVHnGoj/uz3Ud/I1uyffHbWk8wyA+ZTtp5ou/Dp3CcL40jk3TKKA6VBlwxHGgk+et
	/5H6xJjST8M82Vhqw3lQU3cPKjYMR51ygnEqMjuGZMteJjI63X4lKG/bZuooKvoLUwWIZvTStDW
	BQZwZPInSjV0UGpGyFIPGndYE2zGhnWAPGiKPBF/shfJ7AZ3tQpeWgR8bWkGxzd3Uz6RBwrdfOo
	F0fLWmAFnSVQ9gk/kyHsKdI++jMCOt/w6eebhWhfWWN/pd9hPXz0co3jrXtKXy5kUM5gSMrezbb
	nGTFiq5w==
X-Received: by 2002:a05:620a:aa06:b0:949:aa1b:1243 with SMTP id af79cd13be357-94f12f88cdfmr886127685a.5.1797597283332;
        Fri, 18 Dec 2026 04:34:43 -0800 (PST)
X-Received: by 2002:a05:620a:aa06:b0:949:aa1b:1243 with SMTP id af79cd13be357-94f12f88cdfmr886122185a.5.1797597282752;
        Fri, 18 Dec 2026 04:34:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef6cbfsm253910766b.80.2026.12.18.04.34.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:34:41 -0800 (PST)
Message-ID: <15569b91-685c-4f6e-a11a-b326890e33e0@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:34:38 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc7180: Add GPI DMA
To: Erikas Bitovtas <xerikasxx@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vitalii Skorkin <nikroksm@mail.ru>
References: <20261112-sc7180-gpi-dma-v1-0-2a8eceb49563@gmail.com>
 <20261112-sc7180-gpi-dma-v1-2-2a8eceb49563@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-sc7180-gpi-dma-v1-2-2a8eceb49563@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX1WWIVZlNNObg
 r5vbxFkaj8Mcg7eW4HorVyDgppY8/HmxcKE9iJHd5Jj/v01/gwV07qr3MnHgv0i4YRPiYVrr0YZ
 9PArXluY0znkAalfIjNiyMHCvJ3FQRuY74taRW7TMtFKuqBIrre15tHWsSSqzeJ57AAhcfMVV0C
 DHcjMLE3DXRQidnxvIdxfFjO+CiCwRZ7GzCjgNdb1whtMYEr0r1ZuEw3xxdsvj7WsKz6aDAfSMr
 wexD8GuF/p74z51hK1KkJ8FNWqh9yyJNwl+fwz+ivCVig+MPHSkJKmwKvziFA/TfUFxNMMQ2yOg
 pPYG7ishicXdMYrGhJu3gSRWnIaZCvgwtKjk25xl3tI+L1k+u1rOboRU2a7RTjg2CjC4AesLR2q
 BLrSaxioAJCBOKV6ZEWhYVVXG8mkztWvuJrVe5o4FMpTGWyqvElPKp9Or331T1utzpGvnXBGy9F
 lujHfS/o8KrjBfNCqkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXxTbWsEJZ7CGF
 JJTLziI7vcjp0q87NL9RJT98dVq4S27sj8QP+jbLX1dwg05uFERJxOxi4Oe+a5nuO5OZQ4oDuyZ
 ZzKM8A2rk0X4YdqCahxOvMBzH9jK3XM=
X-Proofpoint-ORIG-GUID: fLYV-mnXq0SRMIzaT8XAstN-Pke1mpsN
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b252864 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=RgBw9RmQAAAA:8 a=pGLkceISAAAA:8 a=mAKMas4A5tUi6cI__mwA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: fLYV-mnXq0SRMIzaT8XAstN-Pke1mpsN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049

On 11/12/26 1:23 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Add support for GPI DMA on SC7180. This SoC uses the same GPI DMA as
> SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
> Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
> ---

[...]

> +		gpi_dma0: dma-controller@800000  {
> +			compatible = "qcom,sc7180-gpi-dma", "qcom,sm6350-gpi-dma";
> +			reg = <0 0x00800000 0 0x60000>;
> +			interrupts = <GIC_SPI 244 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 245 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 246 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 247 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 248 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 249 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 251 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 252 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 253 IRQ_TYPE_LEVEL_HIGH>;

Please align the '<'s


> +			dma-channels = <10>;
> +			dma-channel-mask = <0x1f>;
> +			iommus = <&apps_smmu 0x56 0x0>;
> +			#dma-cells = <3>;
> +			status = "disabled";

You can keep it globally enabled

otherwise looks good

Konrad
