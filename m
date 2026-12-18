Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590214;
	b=D+7GLkwDAaaA4wQ5AHBb3hT0rsrr/lK2wSSSRpGgG9N52eA589DATg1L4+1MxHdl9B5P
	 Hjn2YcR01JVFMe6NVikkLdxbUJg4jQhnszjP52Fv+oXg51cwzmoJYVrabbfkuWVK5xJg/
	 5ueUTfg+BEBeCbMgQsmM6SsCCw+KH20PWCW9kD/sG9pHOQA4M7ZLSfoQVZe2bJPMXRbHq
	 SvwBK1rEr56yb+3H6dfAIZobE0CMciFO83jkfMEgjaxZCWNjOBLzYRHb5QKUOaTMbE4Kw
	 ajSOklW3q8BsIoZCAVP1XOBOA1pMMBmYDuqXEQZcWdUTGn01SjdySbHruImv3AyvbGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=;
	b=x2/FNkE4QJHbtgC5p8NN7k2hBMTjbAs4fpRAZDXk/jV44Wppl74umNHjVTTzAncROMj0
	 bSSabKX8wRdsJLlkberTXaGxXN0Hk2RcSmWd/vbgVu+1EUsJO0taM7/663XtbW/poG873
	 k07msdDvuthTP2cvVNUpgpO3+Mb51873ygSfNVT+cM3NCKHYb0O+GZ5BdM93rtOTetO3x
	 /mZ8ZLLUcv6rIMwCodTYSXU1/mfi2sGHLr1ussXGI4McTeHezJDfTy7JBHe+IhqRzzFi3
	 rweU9xOBGxN1JBewz65FRFktvHFt+RUg46B4HIUuE514Zr4S9mF8vyM8cEeZ7opOc8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gL6ii1Wr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQqFRNhW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E44606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E44606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gL6ii1Wr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQqFRNhW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q52X2852272
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:36:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=; b=gL6ii1Wrjvpa1uJ1
	42ZufLphdJ6YUoik71NUMHTOcCyNaAYdbNFhhktL/uaougB5I+IyiQnaAAOlHEGd
	J83fzLGNutPwoz4F+K2DKAGkfZdl/aQZgIkXZOffnJ9vts6JdOmtJyxEW5zby4wE
	KZFTq+EXqygg7zXjiZq07DB8hEyytEFtg480Aon3ZfyM/vr758tsY4VuUmbaiGat
	pFUNVn0Go9SsmjIqwabiWQc7zieN6MfWYNnWsG2eqhYW+4aL2zSXQkVt9G8+60+q
	Y3xgrEN2dPqLIIXInPw+PUAJrdyskfnpd7kZBImzs5lK3Bf6rLr4Qh9JJMnvIVOP
	AP1sGA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb90mx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:36:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5360b8cf8f5so4186841cf.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590210; x=1798195010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=;
        b=aQqFRNhWzpuYjsuVFmoy5qp1WnlwpTqArJhmp/joPyijnamF1+N9UWLo0Yo+Ubjn5M
         keCPotWpRURK1LNiVfm9HjbzgOI2q1X/ot9c4C23TaHIYCHhK1I6TFbDTm+DcjB/0lQV
         GMuQZuu69XKdHOVGiPMI0ittB7nm0pg1YJAnNDkZFX2AKzSftBByXg2Rp6l9Y23YRFk3
         nhO0sIVRoYFzCN/Z3z6ukxxf80VIcrs49nL5/iLkIGCftRTFfNY+Dyr29uK/Xrq+Smjo
         uUnM7WcWqn4x4/x6FEPKCYTp4bUQidKQCDPCMX/1ON4Z+x3j74lHF8jWVuiESbRBCb16
         1Glg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590210; x=1798195010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=;
        b=Jo70i6/y7yrDg+ljDm+y0WLpEsLp2kODRhS29P6fGLLrq1XVYHqbIVUZZ66ZVhpQJj
         qyB5xJAJ/xoc8P6ZTm5y3HUNzEUwFECUte0xDYWYp82mMlyFAgXQPVEwzw2fXbvoX7ap
         7KpBT9lbiZ592mj/GPcLOOETOvUuxAwuXPgzBsNJ3jrrRyzBnm8euzcXaneKKioY3p25
         Ja70cBkhDG13U2SR8oeTKB1UkcGBIV46atGKgFCx4rkuUJjl3HtIwlUDGPmWInpg84s7
         cXosLL8w/lCnNfHRSr8LyNPexbWeZI1lcwuORgh99EWEFP8pV9zjTlw/uo/Eh/8pbfa4
         atsA==
X-Forwarded-Encrypted: i=1; AL+hErHSzT6GhJXCRbhdhEXNvyrxh6yCs1oG9xcpsyBU3gTe3duv0VC6VCos3vHbYxmLEgqZLYSU7H8KvPfF@vger.kernel.org
X-Gm-Message-State: AB4q+uHvA0keVLzoWyGi+cC7mNC/KH/KCRmgPnrYUV+X1BKX1J2PULUl
	eRB+J5xyMXJEyGCYh8sniLdlUFyHCXWPeVAsywxBjA9qIh9W1arYIZK48J8H1YGvZWgGbM1tUZW
	eOoOcNS2CQ4XzUZg4aK9lTPZfY3ovVEsPoVf5mbHud6kJ4GCZVcGkZ6+7NJWnxXJj
X-Gm-Gg: AZFdTZfiExGy0kgIhPNdtka9HXDeRNLK6SsPPgslPszgWl4xtAzOa6oGe5NNn57V3qd
	Oc9B8couWuxX+eakAo8Rbo2vz3dWOVvJRkisXxXoTvwQ4SdNrc6ZETiBBy77O3BkO3nYXG+Fz7I
	VzHvV5AsvaZDgz3ttTW6G0HA9OFKkVzEuXRPzuQ8n3CeM+3CKwnZluTroXPy5pO1tPpagcY/XQL
	GGoJEC5k9advS7f0LC8aTES6h2ZhqxSIuXY8OxqKBrjF4C2PWd2P9UergpgKKijIyV4D3Vk4Ibt
	33AIAjeSFSdq/qCbREv5HjkZgtJ5rmsd5KGC7DMynoAeJEUIbVr5gQrS1q6v0KtbvhoE7hGaJN2
	fnnMi78W09CCnUgR3DZfNlFlYdV5bAPPLnCEMB2lOVqE18bld12b+hbcE/YYZOjuIDOkgwlZPxZ
	AaWD2qnH/tAEGVw43GkQ==
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr76403071cf.2.1797590210621;
        Fri, 18 Dec 2026 02:36:50 -0800 (PST)
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr76402741cf.2.1797590210163;
        Fri, 18 Dec 2026 02:36:50 -0800 (PST)
Received: from [192.168.0.242] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e9083esm259616766b.18.2026.12.18.02.36.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:36:49 -0800 (PST)
Message-ID: <2d891a52-5092-464f-8edc-d32e3ccd2228@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:36:47 +0100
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
Subject: Re: [PATCH 2/2] pinctrl: qcom: Add Netrani TLMM support
To: SignKirigami <prcups@krgm.moe>, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-netrani-tlmm-v1-0-17d3fa056367@krgm.moe>
 <20261218-netrani-tlmm-v1-2-17d3fa056367@krgm.moe>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-netrani-tlmm-v1-2-17d3fa056367@krgm.moe>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: f0kpGRAiXhpvltxXCB4myASXChE9JHGo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX816OQSa/TJkn
 3ZcJEGDlEVht1uCid1+D/zSnHNStZKe7EiNTTosWOhPAhb17erId5TtrZh6PHB8Xuclo9bZmt35
 zA353KkrQlrFXAwOg7B6y9cWr4J09lk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX9qk4nl8SjuZ/
 JzyBOJs044r891nNNpFijxadcNtk+ufA7C9PTbLYBF1CZwauJc6fFZ0N6m8bouyuQmrpixkfzef
 Y7J4t7L+L7csdIxB4sqyKdlemlOwhdkxHykNtS3bLFsXEwd7oZKOaEXDaif7BhwWnSvPHMdyHyS
 jjnG7wN5goCtT/83+y4e4oO9mtT+cEfHXKatZ+iOP9i9uvMKCbJKt3KzdlTKIY0wS0L7OL+GIsF
 BceJRSh59oNMiCa4yd38KKyDP4AJ0VDtipSucmhm2ea4fn0uxv/Vp13+bq2qLcXI95SEdKM7Hym
 cJqgTFQj/qYeZ8asYMbBH2Bh8dfWg6jvFxFgqWplr1ouMUF2X2sxB9UUe9cVO0ySH3Mu+orPXkM
 jEqa9EL9H9Rt21AsONYaLFPhZLHLIX9gT7jYUJUNVuJra/N7SB4FEkGelj9aQgitUDN2YFHzDF2
 O74LpyXdmdOzZw1PaiQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250cc4 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=1w543XZNT9zSpPk5rH8A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: f0kpGRAiXhpvltxXCB4myASXChE9JHGo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180042



On 18-Dec-26 10:23, SignKirigami wrote:
> Add build support and the driver for the Netrani TLMM controller, which
> provides 142 GPIOs, pin configuration, eGPIO and dedicated SDC/UFS pins.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---

[...]


> +	[44] = PINGROUP(44, cci, cci_async_in0, _, phase_flag, cri_trng,
> +			qdss_gpio, _, _, _, _, _),
> +	[45] = PINGROUP(45, cci, _, gcc_gp1_clk, cri_trng, qdss_gpio, _,
> +			_, _, _, _, _),
> +	[46] = PINGROUP(46, cci, dbg_out_clk, cri_trng, qdss_gpio, _, _, _,
> +			_, _, _, _),
> +	[47] = PINGROUP(47, cci, _, phase_flag, atest_char, _, _, _, _, _,
> +			_, _),

These should be "cci_timer"

Konrad
