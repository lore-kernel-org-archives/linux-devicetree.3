Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803388;
	b=LOENj4afZ1a9MtxiPMTHvgvwClKFnRFih6py8YT47t9n+Ob7trCsHIs++2YQoeueKGrW
	 ub13H9Wd6bcs1psl5+KUR19pVXQ1pj4HdQoD7cUgmlHCfl9It4d1+/sutttyUphd2/cDY
	 T9qsA3oGavlwo7F21Cx2yufOZL+RXZEbm+WxQ2zE6aKLSCsfwQPUQoqZmks1SXKshFCgE
	 zrtW/kuxZtOICfYgPszYVMApk9a46QJyw1WfEbfb8k1/JR36oWeIGkRQyZoIp4oB726GF
	 Thyn0E/pdebVPZccsP7xMy3cl7xfzDjBIBADvfJKatO9dhxGthsR0pqo80GPvmIKj7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803388;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ReDVKMaqNlzON/FRTu7x5a9Uzg20ajdL0BwWsX85qIQ=;
	b=R1kK17YiWCWzF0PI1Pu1DoyBR0keMOFDGlLn77YOVBQLtMjASgZQkNnxo6LgVwANfc5c
	 DeK65kVMKLgnrD93t/vGeeaUT1sI0kAK3GXdjRb2cP7+jVlvOu0HJmDjFWQ4PdYs8VwWY
	 Et/ew/tYNKJyUH+cfIirbXbIipxWWNjKIpPFa638C/63aG+SO9CPNlGcJCRgwZ3QUlG4s
	 htW61HyLLT4USKzZ4lOi5CuYfEK6lOjKyM9uEUO6UhJTxjaff4ETigGKH/QUgKOe1qyyo
	 4joiSZ1C4B90Er6fzNUM1G367wqSPJk/hdYh1Agxiy4M/ph/Fwq5rQqflr9w3XQvBaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FaU6qOD4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ti3fIR9u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3A4606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3A4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FaU6qOD4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ti3fIR9u
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97ab6Z1842678
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 08:03:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ReDVKMaqNlzON/FRTu7x5a9Uzg20ajdL0BwWsX85qIQ=; b=FaU6qOD4iDjQGk1j
	LLSl/vi53km7onWQp3ECzbJrV/7K8zwvUWJhdUYlIouVIJ320lOyVMri/Q2MWFFy
	2JkbWZMGRSEY4KINcogZICmc6BJnEsSO89bZ7zXjrtA34TaxXwi4buhxaBP4nlBE
	DtJPW6OTdJVizmcQDmXXIZr1NCM1Kuo5dBTgW3bGJ3y8SmR4qiM7WhTLK0MO2VIj
	Usecv6QUT9xLy7v4fmCHjDKjdDYfFOsmpA58w7KLR07LYayfuoWTOFhPM+lqXN1O
	8SKmcDxikb6P7ApAYPJkvDI5k4FwqPl88NjgRf9Fzd1+2vb7g+jaGz89XS5lF6Vc
	psz/qQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtch5hs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:03:05 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1291571cf.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803385; x=1797408185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ReDVKMaqNlzON/FRTu7x5a9Uzg20ajdL0BwWsX85qIQ=;
        b=Ti3fIR9uBM7z7rpcy8HG2+lf03uPV6NqWYfbK4wm5In1T628+3kGZ11sGP01+ynct9
         AliADmTcGnNf9R9Nzw4FxHH2hJ6Vf3YK6qxJ6SQ4Hzvgws1iRgAtvK6YGCFTj/PiWdQX
         RCtp/DK7CrNtYnvSESTNZtockedicZqPJsT6uKzFw3M1ol9ekNCiwYApsgAfCv7WYS02
         mH6wXUWuszPZgS5weuukXQRpcaJ+x4cf0/G3GNXBPj2IcZmcueIx7ztOo/e8BhpJzJIE
         7iu6xYKG10Z9dFNlylevXuv8SMcAekX+xY3qnXXM9IArmnXpl1TxS/9T6+uhr2YATUDQ
         sD4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803385; x=1797408185;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ReDVKMaqNlzON/FRTu7x5a9Uzg20ajdL0BwWsX85qIQ=;
        b=Y81bfVvTi4LCUlRJEGh7tPlokswW0nODnkkI6oJsdFV2UwAwyGlwo5lP7iQgQ91ghW
         UVbysIhQmo5uXt3awrp4QpXUoNSwHxasAIZmqBmyVDTig6YUPxn+6/jkEosN07cVsxSR
         fI7TLfcKm64QzQSCNqhmCbqckBwWqFbYTcuLr4tOxGIxxao/6HXp2GmbTivq1mHmPV5e
         Z2p09a0BkRB2zjAd5YA9+6O6Pi27GvyfCQcMzlMuF7ExeLZUhv7xDJRQLF/8DbC03Dhp
         aHKH1l+BmuDtBq8PoKbhpsR0hvzF3AKV8RnLp6xBh7QJxuqbjp0Af9YSJ+yGsKCLfp2n
         lgVg==
X-Forwarded-Encrypted: i=1; AL+hErEgQNMaIzPbZLBB8ikkNA6tad/V4UUDh6DuhAPQqXUlxYKc+suvb2f/Q+thYrUh2qhvAHgN16EVFddE@vger.kernel.org
X-Gm-Message-State: APuU4Z8dssdHgGr/KKxCpQFskDGxWCCfbCMgfkhNK7DtDdRCvu9H1BBL
	swCZbKMOVqXMXHjyVR6ALscKStb8eDsV6qbGNMESfn8ep3YmgD1r8+zCELfp/dPcwGFQfFSci7K
	0kHZhq677iQRTpF1JtiWkrY62VAPl55gHYidxdmNZ5pCaV5M//XRuIZ5ebFOU4mLA
X-Gm-Gg: AZFdTZdOxBCscCWLZKBYXOEYP10UJ7oLMs0tu6va0t6zbd8O9HJqDE6ACNcjDTaDsBG
	hH4uz8rhZqrbJoVj8E1MhdRoWcWFmT0ESWVFc7EjOmCMjEd/0L3wTywf7BbyvcwWIQ6IKsJtAAm
	NkdRhOPru5zFWbjoUaAg1X3ua97eVkL2urbUBPzkokE06IF8AIxoGySyWL7ZQC6BeEeD4yLe/N3
	68Dvqr+lySHBAkNCAd65EKfyV1UI3eyV3KdNaEiZQ+lqCIYkwi3XkC0GE2CPppNyR9wwoyZecvI
	2iv85q5IeFZJpzUQSsJoRelVTftLpsyPJKvbUVceze39HJHyNL95E7gU+vU2pyc055YE3TnqhbB
	UB/+f8u9gnwQ3A1oPA97+YjmOIWc/KAGV+WiORTlC+1izwbCB1blKpSIdbYt24HeWU928hg==
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr5070021cf.0.1796803385180;
        Wed, 09 Dec 2026 00:03:05 -0800 (PST)
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr5069601cf.0.1796803384603;
        Wed, 09 Dec 2026 00:03:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7a89sm56087366b.24.2026.12.09.00.03.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:03:03 -0800 (PST)
Message-ID: <fe275dc1-0d01-4432-b7a4-1c11a39fa689@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:03:01 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Maili SoC compatible
To: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Yijie Yang <yijie.yang@oss.qualcomm.com>
References: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
 <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: NMhzzlwRM-JSLrm-YYjhkYZIXeu0osYA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX0ha3rE8Rx4DL
 Cv/bVwdPEY3NuamoxeQNkprxbw/SQ93tG2x6iXiLJ2ffDbxzdbnn6HkOhnXDj6qKCskD/5yywzn
 5YOYbSDD6lfH0Vg8BFRuLe0RCWzpgTM=
X-Proofpoint-GUID: NMhzzlwRM-JSLrm-YYjhkYZIXeu0osYA
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b190b39 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=x5ie7dV9r_8UB0p3nUcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX1wmMXtAKIz/Z
 XeA8vqHA9jR9Fztaf3UGDnT+8Q/iGhgIv4tsPso9vMolrpN+cFNMrdh2I0KJrnCKrr+ytdZur0r
 6ARG8tXC6ZgjbT63jMDAfQfhogCNwQSZj4CaR1xnRACJnnXAjby/sd/N/1XK6cZY6ERAPcd7jii
 MXlR3uPYJJLs3VIhhX1SzNQQKYs4lF0BH7rFHsSbxTiVuo/Mzk/h76gf5JnSM/BwP9tR5M4Vvzb
 CxWlY2qtBCm+O+VXf2eMc30ZhSDEOwF8g+XfO/pCx/X7ta4+xtrkzrWLOU8oNqgkJxk9xapIUHS
 YX4+a7Ya8l/xNubcvyJxAPZ3ALdwCt6pUNHrq+J+QD6Wh8+i0RjZvibeD6AAYZT3cst+Pogs9vW
 lITw8jeaNLYYF/xcZEJHt6PKKwBwBcnH9hpxe5Zxg2yrgp+9nbOPuXs37wZ1aqYM51Vjx2YAHTu
 ZUH/z1u7+S9u+CLQJpQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090028

On 12/8/26 7:41 PM, Prasad Kumpatla wrote:
> From: Yijie Yang <yijie.yang@oss.qualcomm.com>
> 
> Add the qcom,maili SoC compatible string to the QCOM SoC bindings.
> 
> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
> ---

But why if this commit has been in -next for a while:

e36a49b011bf ("dt-bindings: arm: qcom: Document Maili SoC and its reference board")

Konrad
