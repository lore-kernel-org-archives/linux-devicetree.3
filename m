Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586390;
	b=iPOLIjIW2XlK/OJ4MnIAMq4omZmBk6qX1GSTOLDmLQ9IOqosDD+EAnhtBj9XtFF/IYQw
	 7q8qXw03RNyy2ECcLtSePKLKeh/O/fo9PGPwSRc552HMgNfEWFyRgBfH8v34jkpGgUcf8
	 YZ6tvU47FR6YzUwFBDmVQI2OModMN+efJlBST6Zz+fNwo8CABP1u4tkPxqEp5cAGDFVlL
	 pS90fMOq1osDcVWhJH2ShaA3DW1mN8dzG7L0zfKz6mGp718lFbvjNlbezuvpQgo7F1K/c
	 hpjHoxi3TbNsufwiGxA8Iezr4bRnLSj/jhdgCWjq29O9GnzdJnQE5vE7S2txL26gUsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586390;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q/ghSpO5u/BwVF2roiTQiYo9ZEt2+DNc5vUgKaWPUiU=;
	b=wzITMjZBWcLqegjGF00jyXa+FFhgj2CdNBA3LbSEcfZtqktvbq3E7xqZyJUKdTxkbYUX
	 Q7es2boJkOFlzBS3Yvn5bvC3bBhnlbbvdfgAQXv6JaiVoS5zolfOkr4eV37uBQr3isMn4
	 zkAY7nHFRQ1f4jiCQlv+aYnf25+aimyK7RDxmvFQ5tkXjwj7L9tMCxoP2+TPraEjmJ4UX
	 1cOGrgxY8baoGKZEhDrV59aanhryhVd9+kIzLzpa0cn5fjwkL7Xrsu7fgaSwklgq/AiyJ
	 SHB4X4+YGh/QLANJGOt2AQiR/yvYZpeLZGl0U9BTtol2ThRLOoFeeZYDFZIiXvW2K2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hrI01jBZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PesmNm7T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D926606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D926606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hrI01jBZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PesmNm7T
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QRGT926045
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:33:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q/ghSpO5u/BwVF2roiTQiYo9ZEt2+DNc5vUgKaWPUiU=; b=hrI01jBZ0T7bO9Wy
	iJy6111JKnqVzPUw4/L4lDPCVsX91BJcsRsIo+QEnY+r3LtZfC8Qh5gUTwAfgWaE
	d61oX6WvCvqmbiM2n1g1X5RezlbKA+mQ5I+A0/e12VbHkCWLSwjkFSAkrIRxv3qX
	RFrLp+OWVW2EdeeK5AvWM9rt+VmnF0NNXS/o0AG1wcRJLxyhxW0G+1lJr/oypnKd
	flFjx5aVjYi9dJZBYvPbgaBRGZ68zO697PN30iBcoEP1NDCkkN0oP0UPYYaLva3g
	pr0qa7FDSEFuquK8UwOj8dfwSeKHKaiWCtsyu5H/Z0tS5iPlmIKXxhbq8FuJkTTG
	zigh2Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5htx7h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:33:09 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f400b34631so23849205ad.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586389; x=1798191189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q/ghSpO5u/BwVF2roiTQiYo9ZEt2+DNc5vUgKaWPUiU=;
        b=PesmNm7TTKTASK8aqVLxpbYAv3jinzTYHBE0y/ALOoBOebA0Wb+UU8BQ2vtkmx8ZQ8
         atR9TBLYYYW7fpuhVVf4Vo1coCeB/frrYMr8FcrpZA07FYI5p6Iqud2zztVz3JrME30y
         u4HN36OOtOxvtKUez/+EKFx2s7uU0xtc0ZsJTSMyEzhFXDiodBzvSBKT8/9a5Z2oqnZ2
         QEJYdAAFoB28UHQVfAEXR6YdmLFWHBimCiG7z8jPnkl2H5JzSejaRqHiPUBV95Bq1Yig
         sCt7pn6Rytxr2coL7oPK4UfCI9wphSvBmCjk7Zz6CXk0vuEmfDlyXD9vHVNbf9GjCh9q
         L9Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586389; x=1798191189;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/ghSpO5u/BwVF2roiTQiYo9ZEt2+DNc5vUgKaWPUiU=;
        b=Iw8LsXrcW0kXQCz17vleoo32Cr/FZALa8XsddNq2BcPR6MMZeDpLfIj2DvNA5URLTx
         o32YtKD680hS6VNbyr/K16iCTnAlvWCcVRyDZpRHl4fr88Xl1rNr+Y7/w1Ml/Hyr5lFL
         GNXYJjdOleoW8AE36D74mFOr8SFRA1WzNx9KwIh4s0plBDQRn3PtKpg4obA0BS10yfSP
         KBcTDnY3LlNliqddP77OAeWy/WOK/EgthxILaCONSx8mH29cjp2euKJqq0q1STR53F0+
         uBU11EovYJumgcYCnMrKN6x8+xi86yH0LaTlEF6NUF2amTg3k/tcHgk6y6RtAzdptIAX
         1Pew==
X-Forwarded-Encrypted: i=1; AL+hErFP3I33YlsFXNjHCG4ommSvrygmSknRFKA0FXyBbed46agnNeg2ep5H4EdQtKUiC1nRSDMHJ7CAhg74@vger.kernel.org
X-Gm-Message-State: AB4q+uEdD44VGXlgyV4+ZPHslA7GhTbm5+vuAXHTYn7+nz1zHMulcTqr
	xB6iNBPwzM6d2j55DHDwDUgNHtN3dWkU8jGja158gGqr5qjp2pGgqTadPatEtcd6BOIrIVCNST9
	st4BOhg57J7j7r0MC5gy3Ou4x32tKXUwIbY5867kGu6hDV1eK2KLDhKJw6DtS8MZh
X-Gm-Gg: AZFdTZcTuNZuZ9QirrJ7DYY3q2WoMIQvCCmv6R+lR0TdjGwAOQKE7BKm/CrCjr/pS2V
	Yvs6nrBrifDElHfsDZsWPGxJ1OggtQTrve0JmZhKJbGIuvfKZdmGnOXgyhqftM8OV4UrsY1K9zU
	KOrYbXz4kQuESO7pGtkC294pzQlxPi5+wHKnqvblLtjafa8wiMPtwwZ40c8D+lyw1dO0Zm2SJSP
	Js9nud2nuQjxmRkswqvTKD4D/x7/GtgQ2KKaIqcfcuW0cepz1yuDorD+4WE2icsuX6jfc3M+lek
	BaIyQL4Wn75ECyJiD7i2p/GwhXfgGmzCQSMC8NItYzH+GfXjnR2/FWvMXynvD3gC0SvhVj5Emlb
	DUxKhDM1xxb4xgch5/8AsWgyHlOZP43mf7wjlbwsnAViqKsEDWL4oLLx7HUQlCYPb+hGoVkYZrf
	N9gYiJY+eiruCvSgrJ1zkKQl6IPhJV8SG+AcmCSOscDTEgpstE0JPmBznuttjQPyrclz13o0BfR
	+40
X-Received: by 2002:a17:902:e54d:b0:2f5:65d5:8030 with SMTP id d9443c01a7336-2f565d58182mr21596325ad.32.1797586388839;
        Fri, 18 Dec 2026 01:33:08 -0800 (PST)
X-Received: by 2002:a17:902:e54d:b0:2f5:65d5:8030 with SMTP id d9443c01a7336-2f565d58182mr21596085ad.32.1797586388356;
        Fri, 18 Dec 2026 01:33:08 -0800 (PST)
Received: from [10.79.117.70] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56697sm91256595ad.30.2026.12.18.01.33.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:33:08 -0800 (PST)
Message-ID: <7cd2f7bf-0fc4-4f72-b8c2-f92744721320@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:03:03 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: eliza-cqs-som: Add firmware-name to
 QUPv3 nodes
To: Xueyao An <xueyao.an@oss.qualcomm.com>, andersson@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, konradybcio@kernel.org,
        robh@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        abelvesa@kernel.org
References: <20261218-linux-next-v1-1-1dd685dfdd12@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261218-linux-next-v1-1-1dd685dfdd12@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24fdd5 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=p2Cfwfr0kbKsI_I96uAA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: NJhx2JPxhnwumt6tQ9w6RxcX4rhpu6Sz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX5hmyx0CxC3iq
 Xu8lR2I6LfDmESYJYATFc2MjTuACjs/zKBbequ4f3B3E2MVQNnEOBWHLu8GHBEMnSR7/XChJnwQ
 3zCXvNJWYrwV+p6F8fTYcte7+pUWmz6mUjQjxm3VisuEcHcuqskWhR13NrCbHN6/QK9wCBBkV42
 yA9XloDXx+zKv4TQeQ0zwFU6yxH/FoHbaBpaoHXw2JSWC0eRVYLpQgsbvSN2u4lTXBa2ukG5I3I
 A6Qo3D+qKZu0aTZHEifQXp4qGJQj9M/WwC8MhmpMngrEEKHJqLRRtLfHw/riI5c1FcFzaf4jxJn
 KzTTROH4N1fRPhuPujQrLuRAxyBnUZYqasARtXFwgAJiZpHVnN3hBfddpDF+r3lEzWqXijfZj8K
 mK4OCZ2EWWe/wy/GrkkBm61/Biiaw1HbZgYoNbUn4gixuGe13C6KWrSkFwTFhD3WjjqiLD2nGdV
 ivBd602ntxLbfdXsEhQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX0yrjy0Q4zvgA
 BEYE+R+4QZCTGb1W0uYJyGsRXhZu1gL2gGRVlA6O70v3KmfqlJukVoH4t4GRcarceS6cUcjNyOd
 LgZl5Ei0LAvQ2puAdZ7RPwsQZbl4x7g=
X-Proofpoint-GUID: NJhx2JPxhnwumt6tQ9w6RxcX4rhpu6Sz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1011 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037

On 12/18/2026 2:55 PM, Xueyao An wrote:
> Traditionally, firmware loading for Serial Engines (SE) in the QUP hardware
> of Qualcomm SoCs has been managed by TrustZone (TZ). While this approach
> ensures secure SE assignment and access control, it limits flexibility for
> developers who need to enable various protocols on different SEs.
> 
> Add the firmware-name property to QUPv3 nodes in the device tree to enable
> firmware loading from the Linux environment. Handle SE assignments and
> access control permissions directly within Linux, removing the dependency
> on TrustZone.
> 
> Signed-off-by: Xueyao An <xueyao.an@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi b/arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi
> index a378a500d9e0..e40250c5d071 100644
> --- a/arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi
> @@ -394,6 +394,18 @@ &remoteproc_cdsp {
>  	status = "okay";
>  };
>  
> +&qupv3_1 {
> +	firmware-name = "qcom/eliza/qupv3fw.elf";
> +
> +	status = "okay";
> +};
> +
> +&qupv3_2 {
> +	firmware-name = "qcom/eliza/qupv3fw.elf";
> +
> +	status = "okay";
> +};
> +
>  &tlmm {
>  	gpio-reserved-ranges = <20 4>,   /* NFC SPI */
>  			       <111 2>,  /* WCN UART1 */
> 
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261218-linux-next-a73a1a0ce925
> 
> Best regards,

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>

