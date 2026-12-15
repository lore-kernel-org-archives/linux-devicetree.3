Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335918;
	b=Hp7cpbW+ud65j5aszqahCAh22GIzqFECyodjLru03Bk7qdt2h/zI2DI6sws6uXB/MloV
	 pIS6YkSwb0gDVvrxW37MtjQ0W8ASsVe8lBGWLy/WYxZqWzGP+5q2cEqtcRUAY/I0eZfBf
	 /FjIEWXAeIbGcdej51IIdrwcmCWDVOQ0JFlK1H3C8yaBeEXbUiPqyNmarPK4nikyREfNf
	 t8sXL2W3ZOcIKua6KDVVxgHyAGoCHyvAGgV0K+wqIdiT0PAuMh4/1XyLHvI1jICedZ+aJ
	 8JZY5ek7KnJGnB1UHulFx5O7rtwSFnvhgpAhoOG3BumKjojClm80DXmuNGAGSjhGhcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=n2zrFfiWPrRsFXjGbawHc2NbV517YWRELsN7t06QTNM=;
	b=ShmTuTXkbzoEVNH/FKfoBSHTJsmHQaoQIQlJoUfz0rckrDMwjTNgXqBNdl2MBm0xZ/qI
	 nes3vuW+mY9kqfXPttjF2OekNrQUg28yPPzWTQxQBKTIbIA5r9UHjEAbzSLFU+p2fh2Ko
	 LTeEHmNTXvu8dqb7ShQ/PzqTKl238MWf695W+ri65RkenwRp5yf6jay+8202tfBZHrdhx
	 MQRj1raktxXu2pCnuBDVnFTZgtBGiJjPfS4w9eNw0ubmLxlCKVMrTErWG17eIXgSa8hFe
	 m7K/D65hEsaf8x/vXzaueuw7kxRrI2myHcpaEKVQ/A64/c++UlDx2th1/J3RX4C3K1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hgPWHq6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aSd1GjZr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B245606A33E
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B245606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hgPWHq6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aSd1GjZr
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9x8e0144732
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:58:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=n2zrFfiWPrRsFXjGbawHc2Nb
	V517YWRELsN7t06QTNM=; b=hgPWHq6sU78e7tUaRX6OwL41i4VQRt4KyQBU+uwz
	ncr5k8hXnCquRPfZKpdS4rplVA5ERJjTT5OaKrM58ZL08yf2PX/j/NuSGTNYOqPL
	qY2XwdyIOI57qV0VRkydbAVe848takCFVuZ8WT6CjeQThKsguDYZdw+VkuOko2TR
	IBugKIgxNXjqvTYVza2vEeMMEzEb2d0BrXRNK8TWyh9d+qVeIQ9TeZpKIf3rzAA3
	K/E4A0bp+xPG6GbQ26p5eCAHMsJhQMCenFjyyeEtCkmj7X2RBK3cnkYmZCuYrZ8O
	9rU/5bJyd3yrbiQSLpv5aFfvB6tx7s9482QzBtLIWLXT3w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhs1p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:58:37 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536778a8137so11846651cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335916; x=1797940716; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n2zrFfiWPrRsFXjGbawHc2NbV517YWRELsN7t06QTNM=;
        b=aSd1GjZrSnVK5c/LIoldpzJOgTwi1iig5CPzrRVfdBdwgNR2fvHPixMrDfxDz5vXlQ
         OKJAkXDwjVfnkpRcWKEqDWsAy6racnGuWUTQaU77wxPaGJOauz3FRLq5XNgl90tOM8t4
         Q765a6VGa/ehVf0ef64IO0UjY8Me4DYtUCrrcuMRX5+DTXQ0bvgSUyDCWDETVWT7F1bQ
         BbYbusDWu8BiTjJ0zQq2zsazshYMGRpYLnhL5wP7H8XCvrIadPRZqU87ZCm7xb9PiNT2
         EX4CqpV4P51qjIpaEDdvUjZYRptAEUjH4tyQgGzPKYmEbR1fGYJeZaGjNBnp9LghuM29
         7Ddw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335916; x=1797940716;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n2zrFfiWPrRsFXjGbawHc2NbV517YWRELsN7t06QTNM=;
        b=CL2kppcELezfpv36TBcfA1hqXsCyrh4bCwD+SXy68FcUA21vY6LNcLTS3P3Mo5/wEG
         v6/IR53/CBVrioyo8N6EupQekM3YoJbJIagx5LX4f0dHALPXfNfHmLbhnRDD8Xh7+r9X
         mdA/Ymp+Co4t0UlXmqu3kt6MEzeZ8zIS/DA52wkzpeGQy/VxboDTdvu69fJJb104EuuE
         OMSX0Xsjr0xBDxm8ce5SafIUb5cg7tOvisr3OiLp+LRtqWF97KR94kmjfiPy0xGEzyWj
         OGiy4POUWQcfTBDeR/Z8F/EdYm1F9VMPr3pSM6EVTHCsXiLDksd1sqDY+ChjGbvoIXhV
         rS4Q==
X-Forwarded-Encrypted: i=1; AL+hErHK2T1WdYVnMuvFn40DamG7nSVBXeHi+/1/avrwIP7CHuwd+YmYvv2s+OVtlAExG61plPF8CsjvuKKR@vger.kernel.org
X-Gm-Message-State: AB4q+uGAZ0KFWEZswd+ArZpPV43EyordL8xoQOIAHTV8ckmc+gEt0mL5
	XG1OQHQavbjL0DzsKYLkD36mMm1vaBtdl1Ign1sYpfq+ltr57jvBRGAgUkPrjAWqyCD1zo3rYQy
	HKLGPyKmihfz80lQYuhw5cPzRPqj/5j2Luh+z3Iqv2o1UykEwo6afyGigTgPxKEG4
X-Gm-Gg: AZFdTZd3Qv3+Y9ni7SztzzHADLlFfKVfYgo6itTQ3JM/Cv1mkd1Zlxpsih77L7jNLGu
	njP6A8vPvEM2tB+YINgmkV+tH0vzw1OdvuAh4Ym8D2/TBNmxSUqSSASc5IhGEoGPjuXQVkRGNxk
	glMRFVcV4vAopkafvlQXrho4CnpeZ+MAlL2926prPyq5aXvMK0hSs+MbPDnf42xHtGBCgbozz3w
	xNgw2ACd5fSg9RgVC3728UGeRl191XFVNPXYEVzufjSaL+UVZFbbpmTcyMpd2Q5dEDCQg981mQA
	fWO8fXaKOzMQIRVCtFxWfpp/Mpt2RJAsh5uwTXNUd5jKn7ScAKTyjSspjxAV708BFx9jJkg7lWQ
	F33OYNYgrQpz1MmXmAUN0TnB+8gNdRNLfHD49r2byRdFTW4wovEW9f8Nd4eYLA0VCNwoFQ81p
X-Received: by 2002:a05:622a:14cf:b0:55f:b356:3c6e with SMTP id d75a77b69052e-55fb3563d95mr122061151cf.36.1797335916260;
        Tue, 15 Dec 2026 03:58:36 -0800 (PST)
X-Received: by 2002:a05:622a:14cf:b0:55f:b356:3c6e with SMTP id d75a77b69052e-55fb3563d95mr122060841cf.36.1797335915661;
        Tue, 15 Dec 2026 03:58:35 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29591fsm3291177f8f.54.2026.12.15.03.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:35 -0800 (PST)
Date: Tue, 15 Dec 2026 13:58:33 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] clk: qcom: tcsrcc-seca: rename the compatible to
 qcom,seca-tcsrcc
Message-ID: <5r2zeopwx3glovnc545g3wwk6uzch5omwom74ymjygavbsyrss@kq6tdam6bh6i>
References: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
 <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
X-Proofpoint-GUID: tsIBLX56RFWTOs4KXXmAK6t_N1UNMd6k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX61sO6bG7Hbs6
 yC+/u4V1qYzROiBw3bQjlvHC3E1iLoLfv1XiqLlNFFOO1VIPcgnTmRyD6YxuYRgNJo6zUhw15mh
 eMxhq9crX1u6DVYWMx4q519xQfTmHgxkfeu9KhST/9a41oNIowSvYolg2uVbLMupJgL0v+rL1YY
 x7t6WfeGPz30ERBVJ+rT3sPQnCRBJmeKFXrGkFdh/YcIcNV3ImVUUkUZmeJb2wyXfthXfHwzLGu
 lyc+nFU5LDg+ODQHgykrMyZK0lOOpgTBCaXgcJx1cqvxG1gUDmxB34+xZybn3qufQAZHnt6ESV+
 fA/+uOM7PFF4D9Dg0B6+c5yLtRGRwbAi+T2Pab56ct1GSJqxf2r//EDGx83VmevFxLWkJi6cIiV
 d7ryL8XVngwVpP6SOAufZGs+AXspYCySfz7606q/tnWp9ekVjmgFj1UhJddQ3biXs6FDJm8Nhci
 Wdq0xfPc83PTlAu7r1w==
X-Proofpoint-ORIG-GUID: tsIBLX56RFWTOs4KXXmAK6t_N1UNMd6k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXzA7tPKKEaojQ
 JI4oCmq5S4vXi+0DP37nlOhqfyCvnv/oCKtbEfzVcmmcQQlhuIGULfSvtYjFyIiwGuEr3WuAzUn
 VIpxAbvuHNhEUhlgcAnBVd2C9pWXAJA=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b212b6d cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=L4l6ovAdFBSSEn20aFIA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150047

On 26-12-15 09:47:00, Bartosz Golaszewski wrote:
> The binding now uses qcom,seca-tcsrcc for the TCSR clock controller,
> the same as qcom,nord-tcsrcc on Nord. Update the driver to match.
> 
> Fixes: a222eaf811c9 ("clk: qcom: add the TCSR Clock Controller for Seca")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
