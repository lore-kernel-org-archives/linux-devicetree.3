Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515175;
	b=i+gTMPT374hOHwPzu67pQ0nDOZ7nDYRH+zwvGfNY8OuM2oamQ2pbFGV5pjIJmJEC0UHG
	 TTbhr6dlbBQH0EXZT9b++w8PNHc8Fqcb6tXgspwykEl3p5/NX89l3FRGURnoNXK6GVhsW
	 gAD6cYd5oRmC272VzdQjT1HiAHzCOMgjJxP3H0KLI5egw/WLi9xsu719GqHlp6HvM6Olo
	 20ZFO9+jh9n3xzuGeGL+GYne+KqftK1FDhA8nDq/ZHD8Vw8P2+9Ez7iEoA+OMlAeq4MhC
	 IDGo9c6PW+w3jy6Dgc3dmI4JTkYz+Lm7raQ3lrMVIy5dfDgRPFNgvWEK7xGAqnHeIKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515175;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J7AbIdEfh/OW1tLa30hB3V6aWPHXwROIpXt5FnTk2MA=;
	b=vXahsSr4N3l9+uIec6Y2QFIWXEOHrcm7MQirrgdfkxDsDH5FQGKS7pjf5JNMCYwnyyBg
	 IkVtyG5qIZ3lk+rkFNDMnZp7XArQUHi7aWvQwcWksuWy3XddDNg8JdfDLy/hE5b26J8MZ
	 HIAEJLAl0JlW3vyYebYNfAShHFPHYeSkDsoKdIMyTdWMg89syKSqei1GRUcQuJjYEWmXi
	 RKuKi19tPavHYDXsoieyiOMtujK3hVjdoe77GmigZioXlKgQCKMFRi2FFyHWbxjlv6xoJ
	 QIOhkhMfv2XnoHNVP9wa+J0Uj4pQiYq/nILz3u/udCv/rHLefkKFS5BrWzvoSu2H0IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3gC8syz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ep5nHc5r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78280606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78280606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3gC8syz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ep5nHc5r
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQc4P2376197
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:46:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J7AbIdEfh/OW1tLa30hB3V6a
	WPHXwROIpXt5FnTk2MA=; b=n3gC8syzIWHFxI+7ETJFYE+GzCR4MCnOvxIieyJZ
	0i4XwsxRBRdRH4veEVqqspO1Cn9Ti5iViLqwnJC5Zf+GNVbtGRvDnK2gA1jQ2cal
	H1eks58qIdolX9MHoNiujMfXk+djjXl7ANpqp4UVp7mDYS03xaJ31haGtrgiRkxf
	es9LDYhqHgP4TayuRTKrN9q6es3/PCgDUM9w8dWTmvET9C0CNJKxy35wDbvN3T3e
	froVKcUomM0+aAbpPqvdH3j6SH/YJopWXRG0VGIBKYfm569kgFktyJDptQ/Lvxh1
	26kxMwjcogCAsblQlWO/q9r0TaLvg4tbAqrG5JnNIeruUw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjvg3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:46:13 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f042b48870so514791e0c.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515173; x=1798119973; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J7AbIdEfh/OW1tLa30hB3V6aWPHXwROIpXt5FnTk2MA=;
        b=Ep5nHc5rjHdIPCZmoOJpuCZsB6qVoD1etzEMtpIF4bKO9lR4upY8QfQVrfHxqy7cEx
         wI7ra26PRq2b0e6y2WPla7r5IWFooT1g+iW8aNHFejAhEwcFY1I49KCoYBoQl8VhtU1X
         M2b580FxQTNo+hfsLVhX/YO6dTwa1k1kWO91vRqn8E+6oPI+PUv/FsgBDitVde8Up77u
         AE95oyuaPUOsXtZpfyhTMQvq4kvIwzo6PDgR2TZjXeRL2xNTbYAq+xQuk7ZNujGsRDD2
         CYLgsihfZ7Yq3j1scvhmvJoQI5Ckj0Fj1Z/RiPRWXDqVoYsFugKWwztG5Rave6vP2Wm1
         TbKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515173; x=1798119973;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J7AbIdEfh/OW1tLa30hB3V6aWPHXwROIpXt5FnTk2MA=;
        b=CJFCxI3Zh4+BfJiUff9bbbmx/nhG9HEZVXFurrGG1dN1f0NkXsvAD09+z77LkzgAK6
         7CgEwtztTdreZBOwxYR67ht+UvS9h25HXuVYKIQ+GGRO4HgQ9mQ2IsHvlb8GjHDq9jUH
         60PXXX9+HROofwfG2lqYXhpkrNA5CUNUm9TFDRbFTe6a0tsSdIRn0x2gudirpdY0RYvS
         5eLHlL9EAzogOCtJi5f73NSkZXLlbLid0PmnqViZywC2bEN6etbUDILfyI9qSxXcPZqB
         y5+16uQheFW6F2fK4Tdop6P/48QLKJKA6APoc+HQ1la0Mec+SXGhAW8ylxfpoxpcHN8g
         nTXA==
X-Forwarded-Encrypted: i=1; AL+hErGNdkVDtV204mguM1MYqjAu2eTvvPC3M5BroOuYoYrlIeBLqrFJ18TEMDoS/lRWYmoNqmND2iPhTBBa@vger.kernel.org
X-Gm-Message-State: AB4q+uErZOfY+JlwiouWmMQpSlXVhjzgO/UmAETatm+xfVZheFEYvB6m
	yjwGUB19kWvutVZr2N4bY3Pt1Tj3WHtwr/upjQm+GSVTgThPSJWGDDD/FRXOZUF1kreUsZomSsh
	ApbpzZzDDZZMotRwnfRnxG60xO4M2GsvdGWS828VmLhHf4wqmk6cGxW+NTcgzNdZp
X-Gm-Gg: AZFdTZcUda9GwD/N4mRD0kJvvDnGa0Dt9TUdYao5S/zQcicm1SPGqM5A9u+fhpzldiD
	YfprkrEaCMynfqWNYxGIGM+Wxi64+42reRlYvPtHzCK+NNO8N9gT3hHPiUTDhqUNBq9ctvp1ERi
	vfS1DLBFZ0NUuJNMa7hgLzNJYOln6oGeyEAaSj2D/Ya3zO746A+aN5kc3+WEUQRqdVkIbMlPKxX
	tANA7TCsTr/oqLLa8Boz4l8E7osC76PyS3tzHOdJQt4T5KtT1xcU8kbrQGhIPwKTmCeXEvAJmfx
	loCB6dhrag9byruozsGJaA5vYanO3K2dCRDt3MuNzbw0WzCuPstYPkgWRb/x7/U7swF5gYVx5Ez
	D2FIfHj0VSW6GIW3hCSv0jl+bKldJBnrLinfY/pn9ZLGZSRMyfOZ3tI15bynWmQSLOmkTzYZuOK
	9t
X-Received: by 2002:a05:6122:e46e:b0:5f0:875:15fe with SMTP id 71dfb90a1353d-5f1bfb7d0dcmr714544e0c.18.1797515172605;
        Thu, 17 Dec 2026 05:46:12 -0800 (PST)
X-Received: by 2002:a05:6122:e46e:b0:5f0:875:15fe with SMTP id 71dfb90a1353d-5f1bfb7d0dcmr714478e0c.18.1797515171984;
        Thu, 17 Dec 2026 05:46:11 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm12569109f8f.31.2026.12.17.05.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:46:11 -0800 (PST)
Date: Thu, 17 Dec 2026 15:46:09 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 10/12] clk: qcom: videocc-glymur: Add support for Seca
Message-ID: <jcnaegmnnbq7wjuafhi2fafykpj3ugfjrnbbetklrz62yxmdet@szupchvxner7>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX2hzzSDLBfoKD
 Am+7y+W/rCPQV41xBaV9jVxMoeNkZBAc67ukdumW05vsjbkJU4f9fdHTTn4v70CthgJVTwejPED
 yoqlB48++LTbHwyb4tbSlE7XH1YRv+k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX7Rmf9yzueSns
 40x0wOGkap08liVUqz/CBcAEvzE0/kfLlGoTXgcHvuXI1A/PATT/yvQpXFY2pVXCxOgtxYUN/4y
 IbUxXLJy3rp0amv8jskMwIuKFmfG8xslVEx0ygfS1rzBLlVymuC+22F8wl3sqMg463fzMfpyxKo
 5jax0KNATOgU/ucEVf2UIZA4TSBTdE1k4tg6s+1K7wi2+fOvyhXkTFSAzMsUSk64jIa9oNl04M6
 IqXlR3VMAv7Gr2I6mGxAjbPy+BU78E/UjX8LF2ZmnCmGXlOvevZMmjyEHBwNUucuRbbGhgBzxNW
 tc6V4o7z+a+E3YAkQyCVFqRmvvM1aDN4s50w2zN2YxwIu2i+uZQBaC3djAOpqBo156QDDhBgEKg
 WL/IAl8UEYEioRwicjh7UWOEaO14RaReHKMF1soAplSSUlQfCouOg8C3LcETvFQ2oW1hs2DLAJk
 3ueQUZdxW1dppXENacQ==
X-Proofpoint-ORIG-GUID: gt3cGLpTLrN9z0gJcvvWI4lb0UR99Rxa
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23e7a5 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=uSIwgPZ6QGnc4qaO15YA:9 a=CjuIK1q_8ugA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: gt3cGLpTLrN9z0gJcvvWI4lb0UR99Rxa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 09:26:12, Taniya Das wrote:
> The Qualcomm video clock controller on Seca shares the Glymur video clock
> controller register layout but drops the MVS1 path and drives PLL0 as a
> Lucid OLE PLL. Reuse the Glymur driver and apply the Seca differences at
> probe time, selecting a dedicated descriptor.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/Kconfig          | 11 -------
>  drivers/clk/qcom/videocc-glymur.c | 60 ++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 59 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index b728ade0e3edbd65feb42d9c7bdc6a58dabd8c60..0db68115a9ff45f4818be10693f5d53a71363ffb 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -363,17 +363,6 @@ config CLK_SECA_TCSRCC
>  	  eUSB2 PHYs and votes the QREF supplies of each path.
>  	  Say Y or M if you want to use any of these PHYs.
>  
> -config CLK_SECA_VIDEOCC
> -	tristate "Seca VIDEO Clock Controller"
> -	depends on ARM64 || COMPILE_TEST
> -	select CLK_GLYMUR_VIDEOCC
> -	default m if ARCH_QCOM
> -	help
> -	  Support for the video clock controller on Qualcomm Seca
> -	  devices.
> -	  Say Y if you want to support video devices and functionality such as
> -	  video encode/decode.
> -

And then you remove it here. Why?

