Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640162;
	b=4wy1sj0vHp8Q+PmB9Jf2v9GIdhw3Hoymarv1BMAUBaTiiNI7hUcEiNEFiT1itfBQWL2J
	 GexS0yoWy9dLmwtVm3NAe7WIVZ+DaQC+rI6nagGAln9z0eVZA+eCJSwsnqe0G9PB7XLdj
	 r3uD7DO76XeMx7Lr5nsEf01uOW3kT3FT7P5pskGb9A1lU/yCaNLMyWs64ujpxPmYrGD6B
	 yp7nMArHNlZe8zymeEBgwt7CDM0KcbUvezbEm6KZBJp/k5o9RqE8b0nVRAILDOOqrjZp9
	 R3xmvZ3xDxk8XCwlju2MtQHTfe8Wzo1k65g+rnVGIYmegMOS0zeA7Wn2kRJthJ7fqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9ZfWM7eQd41eIExeTwjU9bVfL2uhU5451pP+GWDEySI=;
	b=J0qFPLHxI0OwSa7x6lekUM4Ka8JwmutHm+J1BPtRUaZA0Yec2DuatPvgjZSo50a/lXHk
	 78Awd8E/A1RRzVfSDoEM9cs6AcDS3tAcpoopZfE4b/+FeR2EI+cC7yNzZUuX05Qf6SjMB
	 dpDUF/SDD2wvshK8hfIFgDsZehV02e0GDCO3IAt1TiEAD76EEOBkxltFSmeov/DPwgSjT
	 5PEiiKSpAksT2epjfNs+q3UaEmQ5EFwrivYYmmRqc5jvIBufoJtnehJ9wvVaA5qVoQxTo
	 7duIe1OrJpnMY0MCjJgEDKiLIiO4ZtpCVzYlWkZ5R/LHIar0H0nrxebdSp7CedPJlsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5ezGntg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BghokcL8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF778606A322
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF778606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5ezGntg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BghokcL8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ2LE2876379
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ZfWM7eQd41eIExeTwjU9bVfL2uhU5451pP+GWDEySI=; b=J5ezGntgiimO3Ty0
	amLRa0DPxhrzNJC0VjloDh85Bd2cCISmpBIVJXpQtt+QPlLPIspWsn9mYr6CkZIi
	Hbt8vd4g9N2+wLHc8yni6K9ZgO/zu6P+5ghMh3dgSbDivaJIpBGQrCxVAcAgGpMy
	e70yRch79h/zMfjQOcvC2PJsaPiAILayDJtJF2c+sLy13jjcjx2yKyQDrMRd/gEM
	zLW7IEMlDgFjl+o7OxdLdPPAHpIyLAzfYIfwkZTODFyqugE853SGAnW7oNCoBklt
	2JB4D4f4Rc0S8idEYEOPWFtriCC3ckGJ6l5F79hePNvGHWGfVQcnXWLASGpVNzbD
	8RDV0A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8755-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:42:40 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55c4997063aso6201211cf.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640160; x=1797244960; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ZfWM7eQd41eIExeTwjU9bVfL2uhU5451pP+GWDEySI=;
        b=BghokcL8O6hhx0ua6DlJpa9l5ojJxoEPmFpTQLfof83rdjFadOojZmhKAW9QK2GUfC
         bgCL+w4tHrese3QRH99We74VWwip6krQbwgmLLfIiiDVK5x6e6mLwULWNfGupVaOM+We
         8FGKLD1ecqZQG2AkLumedIDYaLZDcEecvWM8WVqpvndP5Du3Rt+wFVX/tCNgqcGm+Ao4
         FDxB62GsHQm4DVzMueLXDSKKG+cMUDRROxdqWu1cBMK6Eb8BRL6Zhh5VjU0ErIt9GZLV
         1KedJDE9f3ir0yi8hj90yOe2ehAhfSKg5XrwMt8gtPeZqhVrdcU8+IZWuQ9yqecsxshU
         JNYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640160; x=1797244960;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ZfWM7eQd41eIExeTwjU9bVfL2uhU5451pP+GWDEySI=;
        b=lzoMxEWRqqw/746RNSM238RUs9DGUqtsOr8Ddgc1OPEGV/E/gzZBRYCDW0SZdHjzO3
         wpMqo4CGHvUnGl3GJ5DDiS5YDDdyVF0w2uU0fw+vXMTH/8h7ia8XI1ophArGRD+RhmAi
         KmJdw9rD2SYSkqd+79SNXqciIZr4QYx34xoIWzZ5k/ZUtfWtUdxdd28qc4r4ie+0lD2R
         5hJCvRG/EEbmWirq10vYLkLnlYAd9XMqjJ2GyVQDGrNRi/mjKGStDqmNB/h98kT0K6CP
         a9P6FM0uc3X398tCgmHgpTE2dtWTIjBHITHv8CGhF7fjb18Bf/+NX/fOyL8rmwtcp1uf
         BHXg==
X-Forwarded-Encrypted: i=1; AL+hErFLzdQ78vN/qifJKiwA+TMwi4HVH2Y2mghhdQtBDercNMiQ86Bnd07hpvvyygbl32PH3DpkyCqP1qAL@vger.kernel.org
X-Gm-Message-State: APuU4Z8bjHrzL8KlD78EoXuWL/WAxdc7EsTXzODw+RgZbvUQSJKPuqLH
	77sAbSkl1cryEgudQ7Hay+MgyxMCpsIf+wDydXj+l2GSs2TkMiYlNYzP6yGxoj2ZUeCiPozNXXz
	3ws8AOylJlFgJACbrqXRGoWtX8AZ1prSe4RIXastGeJZf2W4HtnJbU+RmHk3r0C64
X-Gm-Gg: AZFdTZeDrrDRJUJKdUjDGtKHXOHiyxAZVMapeoSfrSvdDPp602PDf3T96hBpjqIYyBd
	fyUOwT7qaiJxeMuLwHG8r7HD9d4lDnshoHMB/xXuu3mM3LG0bEnDwo4M8/oRdszFnvuSNuvyEif
	iyTufpJ1+Rbh05mgRrpRxguLGcT4HsjSf1i/YiweeVjQWd3bYoL+LbGGs0GZJLQuQ+OYa7avKY2
	ITIAEyrqYp3FtrOIzlYLOUPldr0SHtgaA5W8L1LEKi/JfByDky6RA5lUW4QOCHiXOc9btK9r9DP
	hKoPUkho9MWPwGW3dBQXIeBwLJtFrvfHG9Wz4Waof7IHHEO/9UoONDqbhrN9PJdmwz0a8hj3BD8
	p+m6FScSLxUT7s29Bwv5f8SaRMgI+kZaAMDyS/i9KzT2wSNwicjaaTK/41kRAHK5EOzlRkQ==
X-Received: by 2002:a05:622b:25c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e46005685mr109876841cf.2.1796640159890;
        Mon, 07 Dec 2026 02:42:39 -0800 (PST)
X-Received: by 2002:a05:622b:25c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e46005685mr109876701cf.2.1796640159473;
        Mon, 07 Dec 2026 02:42:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c556503e637sm57587166b.14.2026.12.07.02.42.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:42:38 -0800 (PST)
Message-ID: <f19246d7-da9a-46bd-b7c8-fa24082b7f16@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:42:36 +0100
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
Subject: Re: [PATCH v2 1/4] clk: qcom: camcc-sm8750: Declare icc path
 dependency for TITAN_TOP_GDSC
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-1-9c7616480ce9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-1-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXzr0guxdEyTmX
 j6IAZXw2BzwIJ+jZSUXVuLZIqFo1D4fhzRTqqRXdRGJN914MzNRsS98TysOKh3+f7aj/3Gm2BMR
 1CbZXfaDq8iE75b/TAra9v/s7UBD2oM=
X-Proofpoint-ORIG-GUID: RAa84oGc2ceGC1mExcP16Me0_2d-yLCg
X-Proofpoint-GUID: RAa84oGc2ceGC1mExcP16Me0_2d-yLCg
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b168da0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=eIcfODX2x5EmyAWHZnAA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXwO8HPCqM45ct
 8Kpq0KmRMIs8jJLYQbnKdbHssG1dBM+xgYtDPkaRxlYupW6XlhhJw/wquvD1RRfqf1q7hhB0Poo
 D2dn4xiPMftlO7YbVrJU5OJV6hBpuHj8cpwhjbkVf8Xav8l6AjfFVPFSmU7ZXMYgm2h7nPvhG9H
 mg0HEmFMXw4nOhcNSICCXVE20gmJAqdaM2bvStJ5YWxDd9yHye24uJebBjBU7CufOX88757ToHK
 LemUwkvxPb3UnpxqUD4lRzS+vgWwDFpF31GIS7FgJ9LvRUKWqH823fkYF5Oq6jBNLJRPKE7GwZ3
 4dBDsLE7uHpO3vxzDURFARGGA4uI9L6lXpMKNoZeIDFk6BYEcwNOql+IIiCxDD5ADdqXBSFoMH4
 cjv32HOi8xGBltXtlIWfDgsrHAg4P7sSCNkZCpl1Wr93WK2iNXKGmOuqnpABcmzLuMgbXvkwf5K
 h4RFUw2D1CtRaiq8NwQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

On 12/3/26 10:03 AM, Wenmeng Liu wrote:
> The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left
> without any client vote while TITAN_TOP is still on, MMNOC attempts a
> power collapse while camnoc may still be active (QACTIVE high). The
> power collapse then gets stuck, and so does the MMNOC BCM, so any later
> bandwidth request through it times out in RPMh:
> 
>   Error sending AMC RPMH requests (-110)
> 
> Declare the interconnect path for TITAN_TOP_GDSC, so that MMNOC is kept
> voted for as long as the GDSC is on.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

I have the bad feeling that this will concern even more SoCs..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
