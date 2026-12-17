Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515597;
	b=NuB6HhMtTK8skhkzFhTe7lh66uZDTRkJDSa8Ag/p/Fjfuc5+rSPwDhft9iK5SFjCjdKV
	 hbernlYuRLQfKEcwwdo9vCXdA11JJCUrHlfsJIWJIgi0TH8pj8/TQ2xWz+Sjm9SguLwJo
	 8o2k2BAA4lfMdH5Da5kKuN+YTmW58pAtVlHjT10x44htGN9JwtJhe6xf00QCpw8JOZs/N
	 BHQs/ydo/VDLb4VILXnTNps07df632tAyuW4Epv+aaLap6uOYrBbSgfOk03Y5NJqtTHud
	 JLJaTgwgO8QQISkvQQTayLInI6RyfIxfibcYyLB0Ly8AkQqVGHpoQ11TbDGOD7luI9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515597;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=;
	b=cuvVOTmhHf8OPoe86/dRWEzX8y83VM1KHwg+je/MOv71x7iD/w0yjg5aFBGdSuD8Ochc
	 nPfVtQTEbBvlGpBeoh4+7uryIaXeImLyUgPEOIjA++K6KGPHT1PS8ivy6j9v8knVjTz/R
	 SvBYNJKCr953oJ0CeKrGtzq9ztgewgJMp/xHptv0RtDgXj6fv3KJ0AVHy0Le5SWC5wCzP
	 83pS0Gw9J5ag/+IBQV3aBfjHspzfrZxrloqNv1cNp09MfY8A1LbtuapnDTtx7u2nmzZgD
	 FMwusXw0WXzCEm4FF6o0kAmYvXdgpKRfWFAoI0jw2FombNSDEI/J72RXcC3THoGIczA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTVG3+S5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBlfWpdc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42267606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42267606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTVG3+S5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBlfWpdc
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQXeM3289464
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:53:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=; b=fTVG3+S5/lNnfakA
	b2iqJe4bhTlcxnpGVn5hcA2JlEJGBaLq2c/2i+FQs7EWQghcOni18WlFx6yMMg+I
	b+/VevQkFsPk9Zsz8t2N7BdqQmHovlsmubbRdK/R1EZzB3lkPHGNTAjFFA8BUABO
	T6PVBVnrbG2aRATTa4GrWme2hYkqdP0OdnBfhPlB70KxhtjeZaEcxhmTXVQFJtYQ
	u0fYmfJS1UTU5xzIbUKEUjcCasM0ktGBwGdiREMmklpxMQ60BjXNiCR64ioh+Emi
	hPRTMCnFuuXoyTbGh4iNX3mQCCNykMXSvfsHEaaglsK96/4kEh7wSCPP7aHe5WbK
	vH1aQg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhfrc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:53:15 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a17ec1fadeso23045241.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515594; x=1798120394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=;
        b=CBlfWpdcghfzBkm+liCYHajDJRwjlEM9TUd5oO2RJRt1EgONo9Coo+sPbKtCK8sc4W
         cuR43dNLAF/UnIrd7yvwHCZaNNdMd6+MAr4VF1/OvKGlJLza+Tl7DqW6LokLI4u908MG
         nRlHnOK/PUiCC7GAG9GOPMWR5CGCEfkfaFmd3xLqCHzkzdc+CZp8oGqyo3/z4vZceswC
         sjT67u3KK7GwZJqJSc+ZISb4voWnDVooRrU2MwXN7Y8r57oVarH4XG8GHlIxVBT+5Pw5
         8TCDKrSO4p0otpLFZizrVe8Ia11abb+d9Uo6/qjSfnjsiO3ne6A7FATtW9r79N+Z3LdE
         CpyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515594; x=1798120394;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=;
        b=cN4m1tFnA7oj+LBMC4OUxjE3w6bxrwn1GxwqIhDw3xm1xoW8C9qEV3+1NBjkL3QKJc
         +vigcdpTjaPaT9ii728vPlbX6VgNRoMPnRG8M/jqVVaYya43VlXWOi/XteBjSE/2mvyc
         vz9m/IBQjK4LuQ4vNs3Rw/bbWIl8I+ZFq8VczliLLt4wtuox3waKNfurIejPajMT8Wz+
         vyYnR0j0fq+7yC6tIoc4tKQzgyFX9fI8edf7wa30OhtrMXCE2RjUAK4GtWlIsWBQvt7q
         vJp/TW6P4X518/uWBW5HNj9m/z22zGdrVkkgYXjaKLg5S7rbJzpCheMBvJkkSRtTT+Hv
         KgLg==
X-Forwarded-Encrypted: i=1; AL+hErGfzFGBg9bWIjia+q0zoaDk0h5jzWfv64WAzODp2pMoigf28WzcIAdXz4O4BpP+XL467dTIO8yQxlgb@vger.kernel.org
X-Gm-Message-State: AB4q+uFwD2Qdps77C5XZJFxK4eAou4fq+4AnRBJHGnIcStzm2e0eR+ya
	jv5V1WeStggJy5CxuUz4Gcgj/73iBPyQf3ayD6WbGiPKaiT2vlvNkvvc9rCOtiNKxhn0yl3g2FG
	D+0SWG0biDx6gsLl/1+WEwlBwods9hhRm/LgRZJL2dhvan4qF+ldf6Xwm/x6o79KM
X-Gm-Gg: AZFdTZegRbRnhbnqQ8olAhhhKJRR2+hM1ThACPASiqClS5Va5stsJyKjslvq7LVm5yv
	eMEN7opIPFd612VJlDMIMpA/9RMxFUc9n5EwADzYL2s/xtEzPA3o/pyc1XkQR6rehUYlvVeAUyh
	aCbv5AZ8KY+M0BLCZme3BMzbJBdNSS824DRPI9Gw4bJbz8hOdLe6/qa34zt4WQ0uUZVXqrko7V6
	fuvvjq43p7cam7qUN7V1crKtuwEDNp8cjQ5iqaDEniWVsFDXEB5/tR/sH+dxkaRMVZHKt9FvZyY
	8ZT6kAc/76WZFGl9pWmVshtuI8egRO7ft/mbtXfKpqgs7dMflVG199M35Dxbsd7Sh4EN1sU2oMt
	VivZc/0K+8TrDg9Q3eG6ilY+jjsnCdg/9DT3ALqWx5ecP9FXOoQ0uFH6sOq3/GMiUREm1RnPZ7y
	RRnkf16g==
X-Received: by 2002:a05:6122:4659:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1bfb53ad9mr529148e0c.4.1797515594311;
        Thu, 17 Dec 2026 05:53:14 -0800 (PST)
X-Received: by 2002:a05:6122:4659:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1bfb53ad9mr529114e0c.4.1797515593850;
        Thu, 17 Dec 2026 05:53:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dbesm177202766b.70.2026.12.17.05.53.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:53:13 -0800 (PST)
Message-ID: <064d7918-7cfc-4d28-a371-8981b47a4abf@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:53:09 +0100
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
Subject: Re: [PATCH 6/7] arm64: dts: qcom: msm8996: add CX voting for the
 video codec
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-6-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-6-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23e94b cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=vn6dB1LK_0rwgivJaFIA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfXxCtf4stjklBg
 eCYYy6USvYCWyLlCs4F149Aabt/GJ4rrg+4c3P4EuXI8Jx50oGYkYzajHjEDMEMl3Z2GHIr1gB5
 863h/13gismwcZa8w9nsLDMYr/rZf/4=
X-Proofpoint-ORIG-GUID: KYG0MH360szw6jU9RNB77mM1F5gR8VO7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX1D48Y7eqtK/Z
 BsTfK9uOSaL+NETd3hsbmthCyCpUR3KNKgo3Hn/rRP/moIj9uYEt5NwmEHyV8i7caWf2Mytvxf0
 RV1JunhpXCBAjf5bQcAu8VoWNbXeTGD77wLo6RUrHWAdsjfGK3iDyZPduFaMulvdwYhtBgp3U9w
 RxP4Odk46aTUuA/BtUr0LPZehsq8roJgfEQWqKe0sqcaTBMp7WVHHSRtcOev4247HMyN48NZM1g
 oHH/ech7Lv/o3mTqiJSuU4KaLnvhFRPt+7PLFwUHwBOtj/AjHO2+5s9vb7pTPIdrPlTlcsjHPIT
 mvwBvx1DS8oXfSvQZXpxLbGDwy5ga7U0Or3JwQexgRZTot23m75gCiKxdQflJR+WH1qqGg7K35L
 JcoBT8m7XOBwMvmlqnMsbPDSwHsgT9XyU4vc+MfrswbRIrA45Ypa7vm8BVBOA3O4sThXxz6HDwq
 3dXXcjQU+pdD802gGgg==
X-Proofpoint-GUID: KYG0MH360szw6jU9RNB77mM1F5gR8VO7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170055

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> The MMSS clock controller drives clocks whose rate requires a matching
> voltage corner on CX, but nothing on MSM8996 votes that corner: the venus
> core clock reaches 520 MHz for 4K decoding while CX is left wherever it
> happens to be.
> 
> Make the MMSS clock controller a consumer of the CX rail, which also
> makes its top-level GDSCs subdomains of CX so that performance states
> requested by the multimedia devices reach the rail, and give the video
> codec an operating-points-v2 table mapping its core clock rates to RPM
> corners.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
