Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261419;
	b=nKPlVw9na+zDzHFRQ5tjOrgbhSSRt5nofch5Ugf66dLpacafBEDfySQV+k8iYtkSz7je
	 MwuMOa8+4to0zyke9A57dd5BKv/Cmv/wS+H6Vw3u9LTRh/GOu/ubi1KbPtuvM76SNkIZ7
	 W5uMQzlpTYSj7Ot9I0O95O0jj95vMSEqfp2zLHcZLCU+sNKvkDehhEDoy7NVQChjxYYgJ
	 Vg1ubEQRe8UGRV5z1xzeKAw7uxXC9C4o3irBHcPNfdBq7Z4iTIZ5FGBJUiMG9yjEoftkq
	 KfBSogwr6A8Qw1+XXg4ipXs4LS4pV0E+SjFfqwg+2qTp+Y5y5OhWEQwtWGqETpL6thQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uIsw/Pr/NsvIhQ2/ZQO3VYDShx67ElPS95oOjISi1Kc=;
	b=NWP2nxIY3F3SHXJMv9hTu6p+SzBYN+KYTXzB2wLpo1pHUxc+E3181h8FxgwjXkPhCqLO
	 jMiHeWZ5DvRvRgrMG17I8dwJ5XLrbr3+P9qf0qlubW6DRNSwRJOCAaOysQbO26EEg/1J0
	 MtHaZiHb+PtU7OoA/7TYI8xFXq13nwoontk6hgn81gdPfAMuDHUMN0Sfkwy5CrgsVCNXT
	 Q4wOu1DtXwk9R8mVn1QEs7OkC3wkmj3RMUmNk2ui5+CIeTPq9LnRHRsSPbSEoCu1Yg2Wo
	 2b3MEN+8jwy0jdqEmvWAY8pelStjF8qOKT9CXldpHddW4XP8sxE14BMuR+ACWEu1WlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQCGUKIV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jRkk3d7O;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BA4606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BA4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQCGUKIV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jRkk3d7O
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkJgg1531235
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uIsw/Pr/NsvIhQ2/ZQO3VYDShx67ElPS95oOjISi1Kc=; b=AQCGUKIVDV7ab8ON
	ZA47O3Y3ejaAT4zv810IR1uEaZHpy9ZcK9kSLhBgqZtxulXM9rk4H4eAm7M6ND2o
	MlEaz6nyKVR3muafEuLPt2E9vp2aaMLrL3xi8LF+RP4vkNeX+QIeJshHLykG7moQ
	gwNW5xTPTF/cz1oe3TpZvDY5f++UYAQh1YFh2v6B86QifzzWlFkGGyN3v+EqDK1z
	d/XjWq6YgAsw/RsTRas1g9kuxnNo562kLRSk5+Y3J+p/6cmXNqTQaoLL6BXMDdIe
	9frMHtpxFpjA38h700iIbK+1D2YvD1sDw2sQ2HxY0p3HkhVeOaWIMnfVYRzgI42O
	piCFAA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8wv6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:16:57 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso137395137.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261417; x=1797866217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uIsw/Pr/NsvIhQ2/ZQO3VYDShx67ElPS95oOjISi1Kc=;
        b=jRkk3d7OQjGpEsf+1Pvkbk3dJIFtkPVk0EZBTgvY6C3+oFWoC7bv8ZnuYBOaxpLr2u
         0PjGc0GoMNV3iIqCeqw//GCqqEHTwEgpq7TgnpL2gAOMpMWqU1QMImKuH8IVT5BUCalN
         /5b5Bm44KtLdjlj3uzwoOwfjofv5czdgBUivf6oIk7K6KpLpTJ+xbu+Q1IBI3F8b/X2G
         tagOuWvoJLoYVejY9jJ+cK9U4IGJgxN6nWjV68xJpAvP2suVuSpDMnU3MwiOiqlh66eg
         4A0TdzmMWDTyrLVj+PfsdFHcVriMdBvcPY0Yk+tHhpcH60YIoghz/xRRM3fEEKPJYKZr
         MS7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261417; x=1797866217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uIsw/Pr/NsvIhQ2/ZQO3VYDShx67ElPS95oOjISi1Kc=;
        b=fIaVjgOzF4TGPnIbl27lyB2HTB/AWY01XesRzRNrnl/Q8MwibOnftCVk+zOoci6MbC
         708WvZJr06RsmG1crRBBWE0GlRHjwYy2KoWX8hjW8/B/AfL9hMkiN17bqpchkGaXRFdx
         0CSBwrJ08xUlP5UvWDdadS4YmzD78uroShVSi3919Tw+Y9zGk6A0Czf2Xe8ma+PWl0lT
         TidVkTcP0rixNOegj2SzGbumgz0GztsNR+v+NAJwcKXAnHcXSvRqEKxjLs9KET1zZmQX
         n1lvTwxxiChiez4Q1dkFigdWKx1mVA0/k9p017ZY0ac2SAI+3A9CLVlzuqXlC6OVqsao
         pHcg==
X-Forwarded-Encrypted: i=1; AL+hErGuzuIUTp3sv9NAhaQ21fe7jICOPKlxl1dl+ONLo4tZRnl8LX14f/T/8UhIuxRMS5fN0R3y8ziBI0oZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHM0B18KwHc5ofX3KFmbh2NFjktDsmj1fUNYNREEQXuQmSKHC/B
	u2Sub/6UAkHI7quil0oPOzJt3DzqzpfyfORTEsf5gSVs5f5RcAeIJRRWnXSgTGifU3/nMRSr7j3
	IBl3nXi1fdLRL2zenJCoxTOBdDaSVt50dQ3kMF0ec6yX+RGvmHPDbt3q5EROWV3Ry
X-Gm-Gg: AZFdTZdILyjc/PH8FhlmO2TSqtYlEQhAAtJbYs0FizassgqMaI1T9vRPqcR5xquz7in
	vghYPR2Q/6+hDnuftekA7E1pc2lNG9KIHf0zLqleDw3L8lpiVKZpb85Sku5rWMNar299f11Mfb9
	7M79WQzh50CZfKEqyHYzGX1zONT8+ZqZH9Ac9GvJGGHoLW7yTqCq4f9XO3HvQ2EGfpFAfPRYh1F
	Dn8PnCpoKjzudtES49O709QwG6Ag0IdmH+Wu47K/2TcQolRWR3ovHStDi3Wc0T0fJsmOg3OX5RQ
	QdG31X49ub5z8AJacWY7fb39vTX5fxpe3ok1YgF2cOqiHmLZEbKbFgE/6G4U+vLAvOg/l8LO+VR
	+UVYgG6c/re8UKKxbClDvyM6fczCRH2at3qrX4TEROFtZqpMjX8NmmQmL/U8d9QnCdGsfrvY=
X-Received: by 2002:a05:6102:8659:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db8728481dmr2932591137.3.1797261417105;
        Mon, 14 Dec 2026 07:16:57 -0800 (PST)
X-Received: by 2002:a05:6102:8659:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db8728481dmr2932535137.3.1797261416535;
        Mon, 14 Dec 2026 07:16:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0fa309sm2308782a12.31.2026.12.14.07.16.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:16:55 -0800 (PST)
Message-ID: <9db844fe-d5e5-4536-8414-2a3026008a8c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:16:51 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: mahua: Extend GPU SKUs
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX9Wa4lysVQyvu
 OGCCeZTgrBD5z1PsdbA3YXomrsUObd71hdCaEXLBTHzE30bYJCkPSbnZcqZ9e7nbOl0iRkQw2+s
 EPVr4lcP2x6vfoRFi4bS4FkFfzcHn3qQT2FOtbINIOlbODKxSsruyWbZrnQBlSZbB93KC1XZJ08
 6GOJkrQy7gY+mt0NGnpp1fLuTBUBvOWZhvoKdrUOD459syqluV1VUET+5F5zWfADDSytNIOunzU
 p/c9QoPhesYI/B+ydgDe9LReBTm2eeCUIZToGAliis13BMrq/kDLmBFgPbknatM0NmCtfO8BQSu
 Jv+GthCdhWmE8Xe3nSAcZbr5RJ6AiUuE258haxFlz/pJruP/YeCJMhI5gppFh+vgn1aUW6wXvBO
 VeI/Q417xv0eBUfa/DOyupK+PSm69g+04wznMpZrfKHmTyfLkUPLFAVQypHEudAXxMsqSrw3dRD
 bea1/1exIr207C+2JiA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXxqj/E33oBC6A
 2mYxNho49EfBhOdRdgVHWuKwcunrCBC4O08dFpZLCXjijEQ2KfaR0VXU/uhAO3h1eeaLsIuhk1y
 /ng8KWHOtybVhvvhYGffQUwdZSuFV4E=
X-Proofpoint-ORIG-GUID: zWMuDhEDC1xJMfsR6SWRvizA9AZuhgTF
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b200869 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=urIq071cp555GTyFKW0A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: zWMuDhEDC1xJMfsR6SWRvizA9AZuhgTF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060

On 12/14/26 3:37 PM, Akhil P Oommen wrote:
> From: Jie Zhang <jie.zhang@oss.qualcomm.com>
> 
> Extend GPU OPP table of Mahua with additional SKUs to support Kalambo
> variants.
> 
> Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
