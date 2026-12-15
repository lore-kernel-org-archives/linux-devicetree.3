Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347920;
	b=W/xpgsVFEEsv0eIb71wBKm38CUMlkeWMwIUL6GNhIcbQtBMbKiQSVfov1hTlQH02jn+G
	 ZgXdsOuI9BUslKRQxTzaQnjKE7EyYZAIvXepHjKGI+i+ze8qoMIXEk2bCLBq35/DUvJW7
	 PY12VpCCsyJfSv33fbodQ9mYX8lFp5URpzT8UcohJykxBdRiJfS4pyzjpHUvqOVAyVgDe
	 69vvHPUDgdfTQ3Rygbkv5oxIapBoh5HtSizVXQUmD2zY5tCsa4YzNJJ0eCXfAsuhvH4Ll
	 0Lm2B/W/OfXsv76QFfD5z79QAb++5z8FnnbBiUmeh3WChQLAwBMlTMPPxO8FTd1xDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
	b=ZWh6r+QCe7QYRQqPkRKfY5sCN5PQrA0CXfFntZODiY/SxsW7Cbtuy9xgV/jxzXuLv96T
	 uM3uzdFuY8hjh0oF3C5NuPM4lwCF6C8SSxOP4sBFMeob5PXzGYuKJEKicgukvQwrMmFQE
	 VfB4nfRFEG8UyAPkEorPIxskxodHopmXdXraidKrq7Ii/db1ShAyoXcApOTIn/JA3WmmK
	 2b5G+TWHG8AHlyfvXOVAXY9Bkbare+hQZg4OQIHY9B/yOXTjWFC+Q8fkuJGGcOmpbwBL9
	 JtLdlgMt4ejlBbLfFbCd7YaVqYsroMVF+Hl5lQGfPkCRuPHy4AR9oxhI6OkBoTZ45Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mr39ML/X";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OShhJNF0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBE4606AE00
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DBE4606AE00
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mr39ML/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OShhJNF0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1oCt469209
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=; b=mr39ML/XSHDQMhSf
	eADw0O44OH1/su86ZY2BNhXrNBNIkj2xUaAZZif/9K/vdDl5Z3SHzdT68J2yKqpP
	96RM2dvJmojB2WbVTHr13H90FxdmP+DR8uphCym7nrl1oOUGnI/6XpfbUJVmpqp1
	Um+VuNlD+Q+9+hHF470lYnKVGRX+7E3z7GNaqvOJc9VUvU2djhpMezcLsBHHuGCV
	b5X/4n/sMQ0Or7Ep9zLEdpSEIXpl1YVzi/5JxToUlj2O8iDpsQJwmenz5omR+a9D
	RDZ2gRWT+lGJ9VbkQG1IPwgkypXNU1qrPw2cgpRpc74uhm7QiLpD53ibgSRSF3oH
	nJpOSg==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt2h8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:18:39 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71ac732da3eso91665eaf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347918; x=1797952718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
        b=OShhJNF02m73R9UXx8Si15GdGXlKRxeq32trSnsuMdQv9AclBDIzoMq+DczcM2z7Ko
         K0RGgCEURVFAVfRmti8KNSg3gmQgrUMa3K2bb8+BousWoY+H/l0KrBb4jzPN/3iarG1Y
         MTMHe9qvYHMy4MtkaQG5rFRl7yN4ZyGnkjgphx9FW/GXTPvx6N8W6vB/RaAxlgeT4uhf
         UaJwKxuU2Cq/xbI2qX+GY/5UwIQes9ZA8UYJ5xMXu9Ug+mGaoEhb/AwXN5ezwAMoTMJm
         sg2Ei8399RUOOcqs+h3DgicdUfhUrlifUuI8GRVDewG+xgt2ANAmUp3VxRJZwnaRdqry
         41LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347918; x=1797952718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
        b=vhJgHWxeiFyd70vdDeb0t4QwGHpAnOtKzL1MGxaBOy5xH8vNjVELj28orBgZpyIKyZ
         Vob65knXGVaV35VRANX0FBlC8+ztSbP7bKGHnqy2VzxX95paMhTKI0ui1Naw0bnPlRYS
         W0Au65+CivaFYR+PuU+3FxioUA2PgfnWpV7GdYrTAjnmcFfTQ2IpBIUEVIspTf8UDXNr
         2NSWPCGSNI9darbWzlhxsV2/FZwGD/7FDTCljamD8eCFrjdEQWnOfNlCzy1qx2+RBriM
         XLeXLprRaz1r5BQTIbChnKM63IQnJNzJ5cOkjnhb75BmsdKxW21NMdHCm5zkIZ0cUND4
         iJ/g==
X-Forwarded-Encrypted: i=1; AL+hErHkQrfbM3yLQXn6b73mtemVjHSl+NzXjbGiglhJqNJCe7OdBHMuQm/0l8rK5CDSrCbzXWeEBmNOJLzJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHNyeOwOD6qUUBcpRXfpRd0bHYTw2qI1dhm3AkoMbpfPGUxwo1H
	Wl7fxbTXgWU3G99/TLSQYR7+0BjHt+Ples4zDWWbI94xlpyY2To+6O+iCSBKpU2BzH01c8RN2WV
	q+7qIeMW/OtRyuPS3O11o5lx0LZe7RyhKBG8J+sTPyGyDOfhUd0MiZJzrFfOhkDq4
X-Gm-Gg: AZFdTZfwswmD47QVCjiABkUwEx3QIt+Ql/6B1PdQji4GGZ3QbDJl7U9Revjcaws/FYk
	b5eS2KUwYJPm+mc0xN3weUcGGJkIwBlEIbJQitu/EJeuk0kn+gs6nT7fRtjvzJVyP5csf67ncHH
	osz1XYNnGy7ZkVh+GST1P7MP0vTUaNyIPttm6/IphwnhgR7jngonQCx+Bwh7xWO+JmptxORvhGA
	T2ROIIF3u03Z/WqT+v9OWIsd13XhtWaudYcWI3kPeuqFsfS5T+VhrV/b1dz06y2MCQ203Ig22gy
	ul+poA5j17E0JJmpqHtTj1tXc8TP62w/LKh4EwH+LCH9lbYKANuAOgaXKXWAzNuyJw29qxaf8F+
	FK5mV/usPF3TnDO9vbCx3IgzmcPx9AtLVgCYvcVVZd5uI8Rm6j0rSEbHjdjH7ny83iw9+KkE=
X-Received: by 2002:a05:6820:a1c8:b0:71a:ee8a:5d26 with SMTP id 006d021491bc7-71c52873cfdmr16434175eaf.0.1797347918304;
        Tue, 15 Dec 2026 07:18:38 -0800 (PST)
X-Received: by 2002:a05:6820:a1c8:b0:71a:ee8a:5d26 with SMTP id 006d021491bc7-71c52873cfdmr16434095eaf.0.1797347917621;
        Tue, 15 Dec 2026 07:18:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578919fasm72347066b.51.2026.12.15.07.18.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:18:36 -0800 (PST)
Message-ID: <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:18:31 +0100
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
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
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
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: aKh_EDh_RSUYrWoyldOC3wLWju7fPm_0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX/WSST228HpVB
 ohvTH5vVazHeumpw17i7HtQF9hfAtdPP0UNCC8ArJ0f2TLkjjwFxDBVGk5wihNKb7/TwkS0Olbe
 Rsf3Yn2fTtG/xNH4cOofLWErm9Joz/0=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215a4f cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Ga9M1qVIIShf2dQ37SIA:9 a=QEXdDO2ut3YA:10
 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXyirF9zixirM0
 rE3dd6krN65l0l1Fzbh8vEyw5S2TGZaGiVJZgom1votgn9s+qny1BfGcU6N1bUGxjgA1ZshaxjH
 /fAT7lpkvnb8vCXfoHHPP4reTvyLm943uF3m2rSn3J947nCK6PJVzmzp6O926tKG+JpgOymNK+k
 5sQiuKuxIGZSwnuwLgaxW8nWgVyA1n/rgrGUEANjIcHb1o8ZFPpYUMPrYO2uTaOofkJXuwnsZ2x
 t+SV1xdAjeu8PURwI9Cv3JymG/pPF6HjZv4ALdpeu7M0KnD5AMYTL2cc8Ti5E3/V8J5b9CZxagh
 BTDeqDvQykLSyGKNjCWZ2oIT2rWfLi77p2vHvkFmAa5NfL1LcZI9zVK/YdNPR8R7h5JF7HP2caR
 rZPsJ0pbjUDgOWr8kUUbOhY2xNqMb6Tpf9vU6cLLUgidNMtxbc+CHHGb0d3S/ivkB33dUiErXYJ
 2a0Y3kQ5MlNaAsGWa+g==
X-Proofpoint-ORIG-GUID: aKh_EDh_RSUYrWoyldOC3wLWju7fPm_0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Hawi GXCLKCTL has an additional GX Malu power domain at a different
> register offset from the Kaanapali controller. Select the Hawi-specific
> descriptor for its compatible and register both of its power domains so
> consumers can control GX and GX Malu independently.
> 
> Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

[...]


>  static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
>  {
> +	const struct qcom_cc_desc *desc;
>  	int ret;
>  
> -	ret = qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
> +	desc = of_device_get_match_data(&pdev->dev);

Since it looks like a v3 is coming, please add a 

if (!desc)
	return dev_err_probe(&pdev->dev, -EINVAL, "Missing match data\n");

below

Konrad
