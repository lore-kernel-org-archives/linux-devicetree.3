Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310593;
	b=u9IMoGauyIKHKOxYc7CFiPK/mLBOuiLZoAf/5JkO8zP2k+DLRXvc43v4KaEyTPJhi89f
	 4UozEXSOIqgcA4DgtN4Oelzj4FkvWj4LSxRrYiADDOLR0PdJs4kJkOmsdQDK6il+Jg1x1
	 WkA0TVIU58HsZ6kFkdM0Dp4x5EMV6qoUlQtsOxxwxMOpL/+1DQzUlgxolxOzNGg52Ko6y
	 QEqANZIMCxao1YSYRoRyI6AC4Qnwb3E9YWNuJo/b8XH4RHNnWSLFSEk84988FrcPXXpLB
	 RoNd/HgjsQarXJIMBDqXC1ywj9s7BeG7O+uNCK66HpyXIWzAg0q43IaieR/aECJk4aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310593;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GGElu0ZV2aeV6LusmJeiAwQuybskI4Yn3iFeIemuobU=;
	b=4cWNkprB5EPdEVu/z4Z45Wjca7JPAacDJpYyyT9LdXE0RBLcF8j54ZXz/4gOmZLZ7npK
	 Zbpi0TC2nxfH4GDkQnIGxPlmpensBtAifIktFbzGzj0brnXJ5DxzViP60DMDRHYfTwfop
	 KDGRixmS+QlY8CIAGZ6JYxTagf/rjWEpmTIaOlY7zMp5JsDLywfsirm6qD2a+PNbpbzCP
	 hn/rV+txEU6lk1SolK79fBd9uUHJIbX2wfc3H48FQiCklMM9YLD77Tb7ARHeLgiaAvuk1
	 f4FZi8DHzg6iSe8PPHPmCBKqLK2ep+hT+Yqc+yGON9hlhIBcdPH51rL9kXppFq2pa+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pCmvQS2j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aPWdAcue;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F2B606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F2B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pCmvQS2j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aPWdAcue
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Etqkm046828
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 15:09:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=GGElu0ZV2aeV6LusmJeiAwQu
	ybskI4Yn3iFeIemuobU=; b=pCmvQS2jONpY78geQ+/5dOXa6FBqqMmaitKMm4Bd
	LeO285aqVp6tW1PZvdL/2zB37TvMR/NOjSrWr4nNBW8kcYWQCNNrKFv9qxxzwGLM
	KfGjmS+OzKrwavCVsnzv9WYpy/xUENFXby8sOwBvwqKcvCbzkHhW+S3c8xFwWP5i
	77qIW6haocSP0RXBG3u2L8xr9YhZ7iaKLJTAcFoQMNqOIctC0EwzQCyAusZKRPhP
	jwc5Ugpksy7yVBckSpsfjVO+mb5CLldWLSqXdwMumYX3NIIQXZ92tmrdMkfqNXJp
	BLkYjQKEqq4+/8WtoSO6Y+mUXlJw4lbDIVy+SGmtHIp4mA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c99w5f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 15:09:51 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so19662140eec.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796310591; x=1796915391; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GGElu0ZV2aeV6LusmJeiAwQuybskI4Yn3iFeIemuobU=;
        b=aPWdAcueL6p6VRUzpwjxK0PgK3hz0JsSeqnpmasm3qHIIjGw3ztjq/H7YcOK1ilnWa
         VwGyGvU0686Op2Prdo0p3DnrnvxgtZtkmPb2t5F6Fd5234CmLXcRtgqwRJWKC6j5Ed5B
         2eOC5CNgmorkVRziuuT3V4BWa1NPS1NCTFll7jsCcN3zyg9185V3mRnz0nBuwdJ2TlXL
         FgDxyzv4j/B63f8o2mE5yF+nPP/EUTchOqGAbLM+HiWLrlPY3pZKTYIt1Qv4rCTu21VT
         HlsyG8+iJn3WlM+LuuG7aPvAUyjg/J4Tc595NTnaxkKWg8cyoIqMttKpL7vKqxDDJ/e9
         2k7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310591; x=1796915391;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGElu0ZV2aeV6LusmJeiAwQuybskI4Yn3iFeIemuobU=;
        b=gjW+xPpF2OC/G4J1+N3uYZezswjQMkZznyBIpbjnFwz/L8vNmcRZbLaW7HGAvMrgDd
         lpPGUJKHHAHQYtFTu53i+v7E7vl2IoUZXYEVV8fJzAbLydG6kx4DkkhKCZAVs/GEMdD2
         jrv0o6EDJqP8WRUXVECdCfrIRpzY4NsAo5sZF4eblCR6+mfTrIH1JtdLq6zGvODtTDFM
         cF5AcrsMZhbcKrOLsbvv5YcgP1/kNuIY649D8loFDYh7mFyqLXPGX6HwAOU62XtrN640
         C+CicW9Fm/ZMrPFamIjkmpywuvfEeK4/OeHiVWFkuqzctxz8x6zaCrgigyktt5MIACeD
         qXlA==
X-Forwarded-Encrypted: i=1; AL+hErHDodA9ol7/orrKCWP1mgvCWigqV9BQ0IXiYHpOdrRp9pjxcTBuqmN/uqgXbtDdrxmskmi6hSy0QIlK@vger.kernel.org
X-Gm-Message-State: APuU4Z8vFJNj8sQ6JwSkCNqBCcRpgMjsQIdxQEYvcbCaDc7fL+abFijK
	ScRmbR2UJfaBwheG3fOdYKwvrSyK/SAzmBkkIWA2zPhFQVzDwvYmFwo7k1wATFNTVKUaj20avzp
	o8zXpv9R6Tg+35gyy/H0O0RMITl43PBGbXai5+xiaq+FZ2oyBlmMQNN/bOf0q2mR2
X-Gm-Gg: AZFdTZeQc/D/fr17KDLJnbWPYmkaxrcXENanOCGqXyhN80+BeMPj+laP4GvW6xcHclw
	g/pNaUb9TAjC2u3Nh7c+xfdpqWejA+0dvsFxvKXnYIaWODCHRNWdAHzy9vtTHkAWoxWuwctyRmx
	lUzb/A3/gBTaQvDrVjBHw6K9p+A8qd3rodQJXFU+Iw0mfpqQEq/9Z9noNwsP1ePPLeVMBPHyTzi
	56V1LBPXo2oxRLPPYH/yUIDSGKjGR66r1ImF7uS7YZulV6DUoYzFZZQ0nn/q2W2TcDrqVS5RzYg
	70+TGRJvDkcmY/T7pSJQaPq5nkP8I4DNxFUhRjd3BtX/XZdxEcco1RH9KKFA6FIk5aMV9mdOYWT
	PBEltkc4qFPWjcMB8ig3ilwflUNcBQeMIiXux3S3qJXoPPI5jf7gAKxeh5kLfOpvy9SmzuUwns1
	aVrC1A6BE3NMllsQ==
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-386bc42b660mr30984780eec.25.1796310590888;
        Thu, 03 Dec 2026 07:09:50 -0800 (PST)
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-386bc42b660mr30984766eec.25.1796310590387;
        Thu, 03 Dec 2026 07:09:50 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3874af8e2b5sm2808618eec.7.2026.12.03.07.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:09:50 -0800 (PST)
Date: Thu, 3 Dec 2026 23:09:42 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: Fix GPI DMA wiring of QUP SPI
 engines
Message-ID: <axGGNnLGwPEIruEy@QCOM-aGQu4IUr3Y>
References: <20261118112407.103412-1-shengchao.guo@oss.qualcomm.com>
 <axDifvgQfaRaZ2Qk@zenbook>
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
In-Reply-To: <axDifvgQfaRaZ2Qk@zenbook>
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b11863f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=8tT0v00q7022L14De_MA:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 4k0oQc4qpHUU7q3AW38FIOQUfkg3Bk7S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfXxPjiNYO7XrcR
 u/En0mAQhbgN67LAlnfMJok7BRHCtyWxd0rbIBZWNZo4AI4inrSnbitNpfNPoYZYdMK+JBiqvIW
 P4V0UCIpP0rmiv/YWenXpSLEJzlvU8pM2PV/OGC+z2rDR24Pn2CITncFtMZOu3K6dlMl2d2UYCC
 SHIy44AEmV9tfMggeRkVRi84SVUGtvxqIstBEe76wJeAICjP2prky/xGgPY5OLuTbVsg9vJgVgG
 Qfmz1rnPdDXpsAV0MZf3c+IEBrwBkk1oAHxMICz+0xjoiii805E8x/2g/4ciTO/ZbM76XkeDzVe
 HuxMqHkNlFM6xvv6PhfICuRWbNNL5krIZPR0bwszPpbiZyOLYuldCiQZUtdW+34GNlmyNKtnwLG
 0C+4m30yl4fhfZbUWWuZBTDPdvXCEfJ9yU93czfWdAnErY/6EUe8VZ3zLVDZXBwfdMDbUBZn6kn
 ZbP9YzSfc7pSJl/BxNQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfX33Ra0IsGZtaw
 O5lRDgso+5LZJ7wmqjWC0vtYzAxYcNOgUOGQrlV19msO/ecy4LTxWWbRhKFYVhA8US0o6rYwfA9
 Uyb7dJVvt20h1JInfwOZ+EPy4PiCJ6Q=
X-Proofpoint-GUID: 4k0oQc4qpHUU7q3AW38FIOQUfkg3Bk7S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030060

On Wed, Dec 02, 2026 at 09:31:57PM -0600, Bjorn Andersson wrote:
> On Wed, Nov 18, 2026 at 12:24:07PM +0100, Shawn Guo wrote:
> [..]
> > @@ -1229,6 +1241,10 @@ spi17: spi@88c000 {
> >  				reg = <0x0 0x0088c000 0x0 0x4000>;
> >  				interrupts = <GIC_SPI 585 IRQ_TYPE_LEVEL_HIGH>;
> >  
> > +				dmas = <&gpi_dma2 0 3 QCOM_GPI_SPI>,
> > +				       <&gpi_dma2 1 3 QCOM_GPI_SPI>;
> > +				dma-names = "tx", "rx";
> 
> arch/arm64/boot/dts/qcom/nord-ride-embedded.dtb: geniqup@8c0000 (qcom,geni-se-qup): serial@88c000: Unevaluated properties are not allowed ('dma-names', 'dmas' were unexpected)

Hi Bjorn,

I just reproduced the problem by applying the patch to your branch
arm64-for-7.5. I think we are running into an interesting problem
with the patch applying, due to that the patch was generated against
a different base.

As you can see, the diff above adds dmas/dma-names for node spi@88c000.
But if you look at the tree where you applied the patch, the hunk gets
applied to serial@88c000. I think this happens because the patch has
hunks whose context lines are identical for two sibling nodes.

I will rebase it on arm64-for-7.5 and resend.

Shawn
