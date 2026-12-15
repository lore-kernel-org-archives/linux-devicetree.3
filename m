Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332803;
	b=LSfFvKkDsSukoKGIYmirmMAwd+RESSn98ilW40wdN7ghQJZPB741+lyDtj1We3gCYBui
	 D6adqauodXzHCpZ14s2irunoU/MRgbuWu/+PIi2yt2ts3lcpON37OnI/tAymmQtANoWjP
	 8DB8T1XT2eQVKp9z9o+16Nhk1O5feJI10rQmuQPXVmlhEzVSRyvnQHp9dNPfJ2CmTs8Al
	 L60McRZ95+pP/jeVE99rERrHgKYVhWrfOvI+6eG9zDPKUdNU0d0GT+dbBTKsspuNSMO3J
	 tKSmUiFSY8ZRNLpDJUphiIRPQyysnsZFK8H9O+papk+REvWJV3t1rXjRqGQ/1LhxB3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=;
	b=dz8mAK7aF/jodwUARcJ/qdM9BFnHyNijLWLhAjEVxUvpFW/fWg3O6BE5wi7FUZT4Wl9f
	 AVHfeva57zFTiPBVgB3nldIHV0P9QG1/MXkyl9215yeiS/p/9XpOGThIq22ClikZqKI1X
	 9E2+9KdRri5+kfn8oboxvK/zQE4VFZJL0K66iqpcYqFpD8PNr6Wn2PHkxDpX2MyXVIf9X
	 ZtQjp0/ntEl87LWCRKsfzvWho3xmpf8bUM8+sNs2YOcx0qduJJuQgw+RcUIRV9/6fiQyS
	 KOKZpyFA9OshI1ncXLKvf3yDqhlRYX96kHAyxBCqvfdFiAG7hdYGVtF2MIOdmwZBMcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cR7ZzYnY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=On52hCAy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D853606A683
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D853606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cR7ZzYnY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=On52hCAy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF98pYY2170187
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:06:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=; b=cR7ZzYnYTKDbC4ZP
	sfCk8S8t39kthjYqGNzr4fl3uOjtj7+S22sVDCLeBLfJKPSlvqMPu4pV6wkjkeNm
	tiajTav5tuie9+5y/s7P3e9X+Oz5LjNbPFkI/Ze1hKchBDLb9mSC+04fApHqFgy/
	d0TnbtUu87wAZuQhD/Pucl0EmQGqeIVJBahPYgwMcpF3G4L67cgEOQTnNvHhK+jg
	HGrD//n4WwqlUskEughrDZdqncT7CfalN9HM7GN1/Lyn/U5LYf7PnYBGzi45WTU1
	mIbDpa+odF8gtKxx+m9f3oPR3c/XEl4hd9Qvt81PKe+5ClOaeqkIykYtS8+5/W24
	NognNw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaa0ge-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:06:42 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f01e2352aeso13718e0c.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332801; x=1797937601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=;
        b=On52hCAyOQYCfpZMhsjf/85PvCd1mN/tuk1JnvnL7nXhhlWT+CbUhTL3CT/5FDMWJh
         LItFik9N+iC+yaQQe+Y0mO9kWgz1LjG1CJLWm/QNqSTIatPoWdqDQ66eqyFDKOLuEhSL
         V52LMV6yzl/sr9AlEcr8Zn2vC8Arapi6cyx66hPLkVBzuLRyT9LgFyMbTnyiGHn9tZkL
         Bg/BbYgTR5pQwvi17P8AF66+MQpIWyO1Fw4TCeqpVKRvKIHxV7JT+XGijKjUhmgWbxrX
         +iH8kzx8H9twWIFMYCHX9YpJdpt8K8KS1kKjhEYsBjrBavqTFWGY0lvtNhPQZyR7x5C6
         4RHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332801; x=1797937601;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=;
        b=uePCNfySfnOwm/5hD1DBjeCZLc9cp67vxvPFN4SSe9la1sguMgO5hQ9Mpg0RPlDdQy
         o+GIwc54N4mNC+k1FonEGq8VVq95dWcMLmGd8+dbkc3eBfze4/GbttZyoXfWrozveQrl
         HClDia/XojJ7yo85SQxXdQxxM8fmZFeiBbRknmnU7pfrr3+m/ChDsD6U4hJX/V1skrOM
         npUbbibUkH7DWUDZDH1iCl4zBYEawM4rsv2O39O5s0VXSq2UPxyjNwNPAeYzOI5Tr0su
         anbyXEuh9SmeQQ1UEvW5clI6kRo15cI4em8VEVnCYrIsw/QMqHT14+OcKY8gLI9d0OGM
         kctA==
X-Forwarded-Encrypted: i=1; AL+hErFJBgbbx36bPNHxx6I1u++iMkz6zIOfiy9+wHBQsNsT1wiyohSgW1yaS0u2fGj3dixEUhH1efHm/fr7@vger.kernel.org
X-Gm-Message-State: AB4q+uEWQHphCWGciKDsmBMYCfmFnJthcLTs0dUWqzSNWCNzluv0ZMVz
	sD+MJtFzYf2uFlQAln5mdDhNRVuItE+YvWQ0j4mx5eAEtL4bdSBmvyQgHms3s31SguZ2iS6756L
	7LLvOmF2jMaT+4u0DBMe5uDYtTsAh6iWkBr+vAUZlbWnDShhdqWgpKdNR3bkK+JTD
X-Gm-Gg: AZFdTZc77t0VvT2d+maAUAkZ6oMSiUPTgPJQGYgw2dArlpVWKypfZTousvICD4rfGwX
	CkBDl/6Zp+YhBYVcMm9zPkygqSCfyp1ly7C9ewoudKdyFUKJy2Hxy8kdyxNn32tUBGTQEfvwGKU
	d0qHgJUZjc2D+Zfjbg0clUotY6i8ML/wxzSxvXpuQqqjpIVQVEl0a1Tc/vYISJlNDdI3oO5g8HP
	iNNorlV7N7c96QE5ZuqgFzRbBYG9PsThCngmkwUt03Djx5WrZar1tmxikkPTnZCgQongezqNNt4
	uMBUgkVn5yTat4QH5QKJtvD9PGsSt6cmiydCFS9eR/gE6DvUFvZOBH4vU25H0s6E70SqqoRPZJZ
	qnA4t6GrEehiIR6n0gZHqd8g0hqiwOUR7bFQfRX2x9AbPyHHGT+6sSaeZvpdWNaW5UgE6HL8=
X-Received: by 2002:a05:6122:d24:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1a17b3b70mr712268e0c.5.1797332801495;
        Tue, 15 Dec 2026 03:06:41 -0800 (PST)
X-Received: by 2002:a05:6122:d24:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1a17b3b70mr712258e0c.5.1797332801014;
        Tue, 15 Dec 2026 03:06:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892532sm46768066b.49.2026.12.15.03.06.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:06:40 -0800 (PST)
Message-ID: <0efd9e47-2573-4d3b-a8a6-d111eeddab53@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:06:36 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
To: Roman Linev <admin@mswin.me>, andersson@kernel.org, konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        lumag@kernel.org, jonathan@marek.ca, freedreno@lists.freedesktop.org,
        robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org,
        abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com,
        mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
        simona@ffwll.ch
References: <20261213102549.870390-1-admin@mswin.me>
 <20261213102549.870390-3-admin@mswin.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213102549.870390-3-admin@mswin.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX39N4Z5VrDn4I
 Pt2r5gyaLAaJ7wqnxE1vF6qloTu6LlzQ4ojdHaBYu3tfD8UgDPOT0xbMEwVhOCIuNaqEo8AtQJH
 vp/swCbZh6EkFeoir9yysS0DBKUNtOQ=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b211f42 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=ib7fw8dQ3y1x-VwMORYA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: fSL3Pvy71grS1-SgoHq4Me2FywGMxkFc
X-Proofpoint-GUID: fSL3Pvy71grS1-SgoHq4Me2FywGMxkFc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX5zM2aVQVkfG4
 NhnZrc3DwhvaxeyGqd/VN8bI/4NkzeM/QwYxCUiKQsgSwNHUuly9aTo8DP1Ir+wxGCKc6uuvDka
 TYewPU4q5eGTHXQM3z/fPpuzZHRLv014+dzjzqNEOHWCbQkYz5os1ahyyj0IFDkqz1/+VyjDW54
 WmdWweVlk5K3DNO/t/m+cvhLhxRNVP36uHHLiIrehI//qbLMdZbegKnbZsxkYnu0fuiwQ3n1qVS
 MadqkwqF3fnCGSWL5g2g+B8/+G17MfSFeaTt4LEBcmJ4ht2HUi3oHI98zFizAhHDzvMhoJGqZT4
 44vDg2dDLk5RGQywrWUZxOcmolwMTZSfHZJGImQxcvN4RRrzmT0S7fCYdnYk5s6CA05Rcb4YIUU
 tH6c7sTdo4DzPb/p1FQ2YiHFLjRP2R5o0ggRzw5FGOtKEOLIgPtTlZJEd1z4qRsrJB1L4X3ioQb
 FJk0OUA37cbW655XYug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044

On 12/13/26 11:25 AM, Roman Linev wrote:
> The SC8180X DSI PHYs at 0xae94400 and 0xae96400 are described as
> qcom,dsi-phy-7nm. This selects the v4.1 configuration in the MSM DSI
> PHY driver. The downstream SDMshrike description identifies both
> blocks at these addresses as v4.0.
> 
> On the Huawei MateBook E Go LTE (gaokun2), both DSI hosts bound and
> the CRTC was active, but the panel displayed noise. Selecting the
> existing SM8150 v4.0 configuration for both PHYs restored readable
> 1600x2560 scanout at 60 Hz. A probe-time PLL lock warning remained.
> 
> Use the v4.0 compatible on both instances. Leave enablement, supplies
> and the panel description to the board.
> 
> The visual comparison used an out-of-tree board DT on v7.4-rc3.
> A follow-up RAM boot used this patch unchanged on linux-qclaptops
> b46f2b89ca3d with both board PHY overrides removed. Both PHY nodes
> matched the patched Qualcomm tree byte for byte. The live DT showed
> qcom,dsi-phy-7nm-8150 on both PHYs and DRM reported DSI-1 connected
> and enabled at 1600x2560, 60 Hz. The second run did not independently
> verify the image on the panel.
> 
> An OpenAI coding assistant compared the sources, prepared this patch
> and message, and ran the automated follow-up test.

Please rewrite the commit message, starting with imperatively
stating that the DSI PHY version on SC8180X is v4.0 and then
follow from there.

Move the AI notice under the --- line so it doesn't get pulled
into the git log

Konrad
