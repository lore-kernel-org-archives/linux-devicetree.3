Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349360;
	b=hcRPN2cheI1g0WhK7ppIsjA6fzVrGW+k+LTIgN90DQ7bz7ueErrjPJmyv8z+auHr9ULp
	 ofZcTFVsGnYrqjQC5Gg/XHUvVB5uQqlMGaw/u12v+b+V9sTgP1H4Gd5UYV3ALyQhEYfK+
	 iAp7ms6z1NEIYdU2yVgrjKsJyic5NUICnh6YaaH4bAq+dF1Wh0x7DyyYQwRDGws9Wc7qE
	 SRWk8Zq2wOa5VckDFHscWDsjqk7WG4IWOzzSnQ9gxsLDIPiCL0L5dHeSnuOJKjhSKGxp7
	 iHCsJFpq/mh09ctHXPYlIquwV8iP8EpA5+wJVAshgG/NQGUmaY38XGq5+pggHvnkW8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
	b=UyicgOUyizX228etF/ZysOXY20fRAsAbmgkhcqefJFmbelGo2FHVOGntCdpiLifT32Ie
	 TiOF/iULrfomKT7W+bxzUdQUET0XI4+k72TQ9WzB9ytYumQ17N/bo64xvdvI3blJYs5ol
	 CdRHLLkolmR4uD863pRtzDyR3IKL8AS7fOZ+a4dJBDrNh47T91RmZxMc9RIqcuDsd7fl2
	 wZ9p7iRg3UIkfCpj7Zku0B8jyHPHC8SxJ3fVFH1qa9nJDw8qKmz4kNrHN3yv3bPeqwmen
	 q/O3ePItPB6XUAv3g7fi28DdTrUAEcVoG+1Yz5plfxKZdLvDJPwapLODkxjKmFY6XPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J31iz1hI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cpohncGD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548D4606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J31iz1hI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cpohncGD
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1A7G1238340
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:42:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=; b=J31iz1hItGzccXpO
	oF27UsPerLzqS6I6S2KgqifM3Yd96IRdeG1VoN35XKt32fEjidzUAfjR4tJRpEsf
	r9/FyYA+CZ5tkC1uoLIEIZQCsuK1fl0MpL51xz0PSDhvSkZOtrLecvtEJpWhGZT/
	J3pfJPRStNgO5mLIUQ6ak6TV/BMoxKGIJTgPWithUzfx+VuROrg006ckaYQhydSJ
	WZ2dITu23kZF4IdDT6IAdXAadMn7Ckr2bKCqnpiFZzX/uiqBiLqD0uMGP3C4NNLC
	l5bI0ilTPoyq3K7bL9jXvc/OsWghCumC9ZRERlt1kL/H7yxfQn9R6aiOGqCNOMsi
	EY999w==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjpw3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:42:39 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db02f5350aso16033137.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349359; x=1797954159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=cpohncGDnw+FNkC8Hlx1ungwL+CdvfQ85p8OJavt5dUDTYZ/TZnBGVkQBOQeyS89UD
         ilpOo3rfP5C1GtjXdMZdu6NYbQaDYQyUYizF6sHXhXT4wSTnDCaiYXRw8U9UF+pMQszM
         Cp/iLGRjeISAQVQITj/IF2POoiHuWUOp9ksnwCFdlSb4L/kakr/6DM/hd3vL/TDDAfLx
         thReHf1T+eoC/ZDdIAfdM8ule1k7jl8OzOyxZ+K88ll1uWllDc5i6dK1pBP5K+4MHiYL
         8Uick3Mzo4sENprSoynKTTOr+4JvIG3SQPlnNjOqB7COrKLbw7HLD9K2FOQO0Y55U5bz
         cEtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349359; x=1797954159;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=YjHSgLPsnR/KRgDregRjNGPkpdMHpG648WFiAdEm2iWqsoYAezxbVFmRBLqHA6M5i6
         8d4mMahAykfJwl0ndXb0YJOW//tR2x3meRY41BOnlwlOq8EUzV7ednF1j+KNylBahwlm
         Hx7b4jBPIG1MSTw8+frYC4giU3xbcbZ8ukgpVyuumPQcNuAN/Xm8bNWKc2iOstz7J+BJ
         K6hNkKP1D6t+5u5/27WvHM9oaq4iEsZjbt1JHj/j2HocTR4nDPjphxWn8k5Qh5VoiCil
         z3BxZ175nvtbArV32hIdhgnYbads37bwpzMhv79LjzPUilGqBZR97N17ldy+mojrdAkm
         jCQw==
X-Forwarded-Encrypted: i=1; AL+hErGUvjrRAlRkD9EQ/0VC/p6VKHzMjfeG2HYYVW+WqGkJ90SLmAE8tiApQWQV36lBvw7rGQLnVlPGiEJx@vger.kernel.org
X-Gm-Message-State: AB4q+uFqPI8gCnknrQc4uLOaD/XpLvz2cD73zqBp5yzR4hLVmWIynmb0
	mv+gvspGxkEEBTIH1odhNyA1v1h0K4IU1AQZ0+gaLLs/3Lb0WIOWwei5ykZn+3UbIKuDrRWF4Jy
	JkoSV4k1rQFWIXmwzxMoxWYX14bgU+103ZU0IytcZGroQ/jbvjnlWOebZY2JFrXPX
X-Gm-Gg: AZFdTZf/TiPMf1MLYz95otbLdNAdgJhmCae5b4RZz7W74SAs+GRxvzdAYEA1lE4Xt+Y
	+sa7ywqcMX6U82SNcQrf598bjfWDG6SjicGos7+lOrhYjoKmsb/MifTbL3696KnopRs+IggiF4D
	XVX6E7H9QZfB4kJcme77pLsSQsi7A7+8cdxqXO+imIXBaOJz3p0gM3pJrYlfYzaf9FMq10aHbqm
	aXv8MdmQ8ULDPKYSzMQYKdjHGb5iyfSXEfw0Yj64Mvlaq0HeoQsKf1yAYMXv4qnhqANOo826bli
	+Rn4MpuX8d0o52zRjFYU0H71MJgu50xIPkiAEUsWLcyJIWymZhdVRhl3yzdsMwQ0LwcKvquNulP
	PykDva34xJAsHljHe0pxX1LIyBUJ0d2m//j7/cCtNPHmsHqejaT1IufGCIw7ytqkFSuAc9EQ=
X-Received: by 2002:a05:6102:818d:10b0:7db:bbe5:8ec0 with SMTP id ada2fe7eead31-7dbbf31d6famr1102390137.3.1797349358646;
        Tue, 15 Dec 2026 07:42:38 -0800 (PST)
X-Received: by 2002:a05:6102:818d:10b0:7db:bbe5:8ec0 with SMTP id ada2fe7eead31-7dbbf31d6famr1102364137.3.1797349358136;
        Tue, 15 Dec 2026 07:42:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e85sm794696a12.6.2026.12.15.07.42.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:42:37 -0800 (PST)
Message-ID: <33c75507-a34c-445e-ac41-5159305151cb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:42:31 +0100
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
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: xZIvmfURrn9z0rB1XO9qLvCEtvKo2eXh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfXwvc3Zw3+XdxG
 dC7SATh30UOAnAU9qoIAw9jSzW5D+HU0F0rjc7uQo6VsaxYNw8Y+BZ/I1vUYb3g3PuJZisLQGGC
 8nsvk/KSHP6VwNEuWA1Rxlnj3oxwynlxbS8mdHnVOiwZv3hIZVwA4wsoxViQ+Yi6QbUd4dgYbWh
 ra0+WpQxkvKZz5sltpZCPcspNUoWFNsODYHiFkkajFv3gzuWlKl79IvBWjHplY5A+c2a1yjTMCr
 6oshDPG1gv4sd0p/yUHavHRCr8BWTe57ImEAjM3q5Yt4AzjJE07q5FuVTwAy+e9L2SGczu4WwlC
 aEziCHOsdQ5H2ccshvj6A17JtuAI+GrpjOkWp1R7JhhFBA5p9WXjiBbA56s333xLyjPuwGuVlfO
 FkGUj5SCkDcTUAGNwovi31Ip7Ipf3uyZqbNi1qr3wtyKtATQMHteYyJKzQBEBMmSOz23CAt6hq+
 RfmLqSNOf9eLrR1STTw==
X-Proofpoint-ORIG-GUID: xZIvmfURrn9z0rB1XO9qLvCEtvKo2eXh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX9NODvlLZ6WCI
 GH3QQi6twsCC0g/NgPH05eG1KaaC7qVBYTwyrbaVp/WpR9H2hLBXChq6MzIQ0ozcEzLX8Jjz2J9
 CHzp6gs63+o8uEmojJ9O1i63ONwbG1s=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b215fef cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150062

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
