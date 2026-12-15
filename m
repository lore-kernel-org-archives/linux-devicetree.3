Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338150;
	b=qoZx5cgK94O/EhckWxphV+iUDomIKuW25Ku9ZQ3xg/Uj8avY0hN2nb0OO3jjH3sFf2tc
	 4kWe4fsqUJjofTzg506Y34yenDAddJJnpxVhgrz+QL/eEXuudfR5nFe8RtHtdp+WivuXG
	 S96Vns2xFDYweXLXW6208ojp1ZJuzvC5pzMgTx/ms5ASuODTIRdR7ky1FOGv7cchWGjex
	 UWNx3fAPI50mni5VFtQHGWW0S1BZjUCyO+SY24ho63z4/65HKq5NkNWUZ0lYWX2Iqkxio
	 NvdoEbV9pbBkZkyh7W6qxO4E+cZZt6/ohDVO+xuwlr8fBBYDiELBWmRaAlH9laXt+9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
	b=z2IW1P9tSdIV5FJYt9aS4yPfTwK7eet70AnRNPcdF/POoD2DcF4ll3bUn8925MrM5dm6
	 lHEXfoFo0wZPVHV2MEsQWJFe5OvBmmY1Izk5UGEKQ+l9BYZ9iEHI43Ls4lrWb57DMLki+
	 PwTN88VcZ9xZm/xVwA1GHW7bvyKVRFFoY79eMUDwYitOUlNsTRlcP1PkYnfAwYu8uMJhC
	 znBl0c6Vfn6Q5txApwwm5JTj2uHUyZDYcJRovGokMzXoQDuaTUeS20WYKndVA9BCy05yJ
	 s2fDL+i1c2NrhDOu7kkbWaDQDndvzEFFDah4YmnjPSh3eof6bFbs8tBYM6ub6Ilha3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEzDVorB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6F5606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC6F5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEzDVorB
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF98pnR2170187
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:35:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=69l6DqigmS05FxVgit+kjl4k
	Ze9qfeDJMhQ1Uj1GAKM=; b=Be5rt1CtA0GllWlsko9JePV8HkTrEJFutFRxb4Iv
	UUwxKC8K4eAtYL/9TkL7UzZUcngBdVQiodAg91AtnULqbVm6xRgJvX3+PTQGtNh8
	yg5xL5IoSF/9Mf5ZP5YbovRh00OZFhk4t1ql3Km2ISoxITLEl7Kka7jsfimtuI03
	teG+qcDMCeRrgiaTWrgSTLpcNthdIl260YLiAjjMVrOOFanzke8jfyVblwREo0S2
	kS6W5JkRTO7zZs7xrL63ZRHGdxD4xZ0Y93S+DmEVTMh8Qe1YKBdLUNlTdyQMRnof
	rSALzUr7118wUjsdLOHt/C7M33LVBDqK85EMk7l0AW/vlQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaae5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:35:49 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a103a1c9caso291857241.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338148; x=1797942948; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=AEzDVorBMF61E/DJGXo2fDu6rBg/4NwGR72O43wYyI2/0fheRqOWW6h/w0oq6lfQyB
         hAb5A23habomfLGjspeq7Bvay6r36qnw6XNE1cLvpNPpNdZzqsPzyGEtsrl4ZOFTwmzy
         mWJ8nEo2fTL/vD19istU3W1wqGnR5A+0c4IdUdDmD41jdexu0kmejjohPCe4UGY4fgyj
         kqqfOdg6I8qsmELl72kAR4KS4+xhS2ll9Yqfw6zS7o9vulVQ+wm+YyMcJociY34nFm+P
         IifTy4TxApHdjA7J27jeM8MVIVwOGT+kTR+xKn6En+r0G4kx+otQhWHWVT2xEld8CgVW
         7JCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338148; x=1797942948;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=YJz82C/HCtwia5Qyrq2iEK9o3XGC2IF9hkT7AAeGpKYPn93JLUc6shu4boYekHyMCK
         bebK0fv81vQCIQTtrL8oBEUkIqkyAbyyDCqzCDRhMGr8ASkOml/tAjE9J6W2C+h+yb+M
         OG564bSNY0Ivdn6lMgCHTN9UEGL9vBc4SadeWB9TMMp3bcjOWGj+5VFa/iqkCqahOdnl
         3vdGwjiARm1AgJOsBF9I/6VDQYH+gvL6Buvg7ZKnxniz+Em8IwgOTFLtMQb1AGV42SR7
         mfJCVGWEA/VckdC0CKxUB7KtU3qAZEKAjVyG9TFsfny97GgFjpDemIOcyqpbPBRnMQvI
         G6Dg==
X-Forwarded-Encrypted: i=1; AL+hErHq7XYcq6vV9qRB9/OKyiWoWIijP4FwBailztzwtSY+pJPOM9bx8sGKgZi3XLziXNUYLRuSYUu0JwYH@vger.kernel.org
X-Gm-Message-State: AB4q+uH6AvtBqm0uKZB7jcA5ToES4haklOU66v/uZAZw5ha+hBHeErGP
	AF81Ceg95Zb/ELsbdqvp+Z/+YFzhFBoTvq5+o05Tc6lkbs/qaRwmIhw2VT9lIRW2YfYnh1mOK31
	eGoaRWsQ6V1hJ2qcfvdj3rKBSy/whTjOmas1XeFPoMqb7RCcuc5AXIhGI9D5sFfff
X-Gm-Gg: AZFdTZfVNmJ0kh9mg5lx94aFmgxJSHKqJslMI1N695S9afWspldnfDpLw/ZuS/VABIw
	85gtm2On3/EbFUq0ZR8d2N4aRP6bsVZa2Px0XFLOAiybFunhAltwD+f+nYQ9o2ASux5Y8Xi2kFO
	XLT9K9dXCcvFkXEK8tQPmvWE0pMwz8i2OyrpdKDorwCsIX3C1pb/VRIVCOOC6EFnNGCmJ6bpBGs
	qtN+IGNg5Syi3ijdKLTDCIei42uSZcX7oYAOvVdI1BLdQWZ6MT9SfEvxb/niKOU8GbGq0bEdhxE
	+eq+eZU1hkMyhVqWdjOtsstCKPHA58ycWzlFeVz0KOERU5W0EG9/9H/pG423fLrPHfA9imKsrhy
	mXkMC/0rPb7bufh6ourwckm1YwCABMqoHNJ9WY0pKLB+v8HSMyL3nOZPP6S2B7XNfXK2Puq/LDA
	==
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104047137.11.1797338148181;
        Tue, 15 Dec 2026 04:35:48 -0800 (PST)
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104019137.11.1797338147577;
        Tue, 15 Dec 2026 04:35:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f66ccb7sm4189165f8f.58.2026.12.15.04.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:46 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:44 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
Message-ID: <msearr3ly5nobukljigwyhpfkl4umx5fwkusj3gcfd47l3skx4@kr24gczyivrc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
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
In-Reply-To: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfX3NpUsfBRvgAS
 wQcRf+HzIFZSp//ZCn5JNe2G1OMODqTWRcy/075SEk8ieRA7d6bDRaYPC1kk8SdxWQwihAPIG6V
 X/fq+lmUPiSYWb6nnXaCTrzDEkLjgpo=
X-Proofpoint-GUID: bEus67zbPv1ObrtmVhENwbdk17ZVnT0c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfXwrew337A8El+
 N7x1F3Aat70wzEkW1M5uToX8p/TcBKskSi29eCTAIoJ5XfA9fXjO9j+0gf03O4tb8LfShXPHQ+A
 /7deDgcRIsqjdl8zw3t1YrEzRkYfa07nBYhq2NEeqaozM87JTBu+KfAorDZwn0yEw49Mm1K3eS6
 RwiN5TZJNQ3Xl2SEIAfRHf4lI0QC88pEgPmpaJjzbkLRpfSEo9MRPwcGlKKU6kWiHpvSJJ60z3F
 l51hEPvCDlvFz7haRVL47MMtMd8PLV2ywUa+JiwanEO1agZ2qcAr+2ACN7xO86VRXxPCVny76Wp
 F0uXG6Aad9c73ImbTsOaa4Ek5vMlUmwQw6hhbvrmjHDdoHxqj3kNDZZR65duwMxXoEyk7Qp34Yp
 WfeOnYBvuQKZJjFTOiKkMu7IflGpjA==
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b213425 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: bEus67zbPv1ObrtmVhENwbdk17ZVnT0c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0 suspectscore=0
 bulkscore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150050

On 26-12-10 14:20:48, Stanislav Aleksandrov wrote:
> Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
