Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640182;
	b=Yfw+F9/TB3yZXsCzJvQop+ckMrQP4Fyv4wgY5JPSvYT4k1sDb+fRJAPXe+tpoh3J/Z58
	 0MLqq56ma6OKy88nF2mVKRaq10OYqftUWAGA2rHpODLvwi6wepNGS6S28Wdsu4WgKL8le
	 GRBjLdGbewh6y7EcjjX/X64eP0hkRGOsJA6V2ZkE16NX3UJziEYDSMRTiwReo91FPGPYv
	 RYC4KkSFhKlBVjfl7N+nz3SCKsJYBr5jhsDpZUbSjtYw62e/PC8pfKYhIcWd78m0h3Ydn
	 oiQ/nYrRwx/QEG6doAPrEF6NC0pNq8wWI1QIQWI4WuEbcpjTkQIu1SX5+4ajqYx0NaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
	b=hexCnonIRgRi0TSXar8d252A4qrc8dQJQmwHd7q1nxmquP5qCezjGO9mTRZRhL2S0Gl/
	 iC+RcHG5yD8nVJasUwC9VAcm9vGZ+JJRa9gOXsKa47UW7+Z0L8tV5IUJIrvdhjExL7IGU
	 nBDp1u4cUbK76zUshr3BEy4z5aU0dMLcxa6/YD8RwHT0N3OqxAZ4ru3SoMwWCmz4wmgyc
	 cDHcOToW+c/PoU/BGk2MyS7pOy6e2+z653ll7YXiTpCWZWEFiYos7qj4DWpofCiJBH9Lx
	 BKnDe4bpiGnCcRCQGIiurkrSI+UJfd2cYfLALax5vMUI4C0GPbIv/BQBAJjSYXcSeRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fQh66bkZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4vrfr7x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CEC606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21CEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fQh66bkZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4vrfr7x
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBhN1408788
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=; b=fQh66bkZ1P8oE7EA
	8xvE1q+FE5gj+pXrr1Tg/C4V+LHNHQhDQP0VOjMMzkzH5ESwv6K13arnR9sJnb2x
	H02EzOTMNVjhRqv7SnO6vb3+uq8LE6p/dhH8+ieCxk68KCm6jFJ79rGSkRo+lIDq
	9OeQUxNtl2dvDWCoveydnLm4gtkE4mPUbGUGOMKufjgrrxsDJK9Xu0W3hBgrbWdn
	mRcERvPjAW3729OGvRjXL+diqT/LRTDqntW/go8NS8TPKPcSo1HQedb6c+ueZL+C
	ofEbbz+Uf7ss/3go2IE4+vRj+MjeZJWoRSUL2II1L73Ng7WpAKZPP0RazrWfD4Hn
	R/zxfw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvy2jh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:43:01 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536540909e5so5908751cf.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640180; x=1797244980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
        b=B4vrfr7xQa/t/hywQlUe3aJXTUjB2htf2hOHf/O/PLmybSjI3YhZc9PXyJeET4wZa/
         OfW4WbupJrGm64XehZlRlT8KGg6V6A+lKjyotw43Ly9LP/YYOiZIwDpNthkBa7p4v0iS
         0/HRD0sCVL2zNNsB64L4C+UcAYGujNYJvDSuaz518659T/icxFq7vzRh9vFy7SekTT8Q
         RzzD5e6lYV3pQkCH+SXCDpp4AOy3IRolZvsjKLkGtbVXFidQUfhalhM+nDDL+mWIqXfG
         GaxYBDbZ1ku0uNRytAFg6F8EthUrE4njHaMh5XY0eXI3N3c8W0kbViEaW8LEP3X6x/4S
         gKxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640180; x=1797244980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
        b=gG1iDHPtxHeo6jeHo+JowplYdUQ8K8+3LTELOYuKWUyLj1STpuPTcQfWYvw1erGWpT
         zYDh/GWaDBWLt8CNuQE+P+DmXmjOwH7raanH3LMV5dORYzRHZXmBhNtzfKNx/6qOmc8h
         6MDjgiIeUWC1uvRzvpYi5q1yiglymMCU0Ln61yCr6NSKlXtBRwbgP5eOThkO0kdTSiSo
         WVAXGwltKNfmo7yw8fcXLF0pqqK8n6Bl6CmED+jozyXmd6+hNQHv00GR51P5plSwX944
         SqXxrB3bMvnhMS8PNkZ2htPbVvyjyX5ezbe6IBoyXh7KdG74esgKjKfaRIVFy+f0RE54
         yAlA==
X-Forwarded-Encrypted: i=1; AL+hErFrE9XHPlRUGuxH5Nmt7berUo4OxchnVjwFiNYbZsVp+g4oRY1+Z8hh6hXFJQGG4h2EXF1axD1+2xvn@vger.kernel.org
X-Gm-Message-State: APuU4Z/3a3GgkH0Kz+HkazlbVE/djZ3/AkhoJBMtu8LWL8i2GDhCzVbH
	H18ixmz47M+obFWVOc7xilWe1/ys1WoXr2eUqF7a2aLm4oN6T/9bRECqVRbYXBXWwoBEbIsuh/w
	XI1Ip0gIs7KNgbZkn5Bg4h1X3dhC+R8uF1VlgmSo2BDQd8KZ2Pj0SSQ24/Zf4eWYP
X-Gm-Gg: AZFdTZcmZib7ORykfnSQ4Eq8rsiQgkqfVG39bw53c9+/v0m4o2rPJsYvijtj4s5O2m7
	DovUjUrBXeTTlJlA7adSdUt4fPYdZsN5PDC5DZlFrYSTLlLkTB9OUFyDuKaHdeJxLnKlmHEh52k
	FtFKeJpo8cCM6JdQI+1uWbXJg50fRNiGNb9lnDHfpWQR33pmjCZoyasFEtGWl0GDFrBCoN+YO3K
	fukj+5pnP1XQr5HceePNb5PzXoq0zsxYwb3YJG8zL3ZH1fKMizlBwCkHRv1F/ya1rhp4tKyQSd/
	sdd37DAcwjU46zdsPbI6QFUjP3NWVtrmbeddbG9UDNmrFVhAv4CbuhamhL5oqKx2Q6fWw8fq1ck
	e1HqBCzMotGkIVP9qiR0laYziDLnph6xoVAmTsqQV69dDP8I4mT2wrTobj9rbhyV/Tu3W8g==
X-Received: by 2002:ac8:1193:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e464b28edmr112724091cf.4.1796640180401;
        Mon, 07 Dec 2026 02:43:00 -0800 (PST)
X-Received: by 2002:ac8:1193:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e464b28edmr112723891cf.4.1796640179947;
        Mon, 07 Dec 2026 02:42:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55157e3a1csm208494166b.4.2026.12.07.02.42.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:42:59 -0800 (PST)
Message-ID: <5942b3ee-3607-42cb-b34e-947f884c147a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:42:57 +0100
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
Subject: Re: [PATCH v2 3/4] arm64: dts: qcom: sm8750: Add interconnects to
 camcc
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: fj_9Yjwf_UJjkqozI1uSTgzqsDAX-Vc1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX+7m/B+8gQXEy
 HJbZ/EFjEDtcAhz5D7/6yMPPNcXG/lrWfZ1xx/t+QP7rr1E4wU46T2QMwTX7h4DZjTx2JuOfx/n
 D9qtd60vSqffLFt69sd4avKPFuVKj66sTlOmHvP0CGeidTHLRuP0utX9WBaadcEo3P4pAcNy4YA
 /BePkIHS/RkAYdtWY0bdNv+anXME4GWsaW2Qw0VT+7dPfloC34nJDkBqHyNm915GRpNo9GfZ5bA
 RueX9oBPHpbyNHYdb9dppg/8vqy7KL71VskZ7Si8sdkU0Q2Ptw8uXGYqPlJ4ptmhMZsNoYy1o+N
 nKBGBJLZ+vZpEW8fMpu8LXE9jLL3MNjQUM3NKwBklErFL4fLlSFeuDs/doDgFY3qtZIxFqpGXDZ
 f8LfT2c7wTnqvWIXaT7qZCUGK5FooiBluIYSUHw0Aj9el99p72MU4GFfDs02LU7282tnZd4uxgK
 R94xNOiYIHeU9vRQu0w==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b168db5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=e_6ESMNieJVN7PYDpIEA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: fj_9Yjwf_UJjkqozI1uSTgzqsDAX-Vc1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX5tHapLEcuFpB
 mugHf4197rH/Mdy1B5g6AYTrbA1uDc/pVPkeh7K13JzXuUdcNvWqfKRCDPCO7tjVDhTWA7WxGkP
 B7o7QRrIVwjuIRtud9/ERO1Ia2QhrHQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070032

On 12/3/26 10:03 AM, Wenmeng Liu wrote:
> Add the interconnect path for the camera clock controller, which is
> needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
