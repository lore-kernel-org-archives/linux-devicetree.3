Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570773;
	b=TOwr1CZ5uUhDuRjVvhAfyp4H2rnRO0N6vN1KBG9Isswa8DXWLYxmArApTjWoWn2qWa1B
	 u+mtk0qtn4rr1xKAmOgLke0Q4m3sEy7OJDVsH54LAH3eloFmLFUBJIg4l0+Ke3nxl2SFc
	 U/oAa+zNZn3Oc1Vql6dVsnmZw8GqNM/6imDS5M4SD1GnLzCHkK0Dldp9zXK1xGANKzaiD
	 nFOnI02sR2y5W0FPFLzpZKpTwYlui2/hFMhjgEFRybvLyeVKvHEZOpDI3QzbZkFIHQ8ii
	 hxx1KHNze58Tz1EgqTAqzwtVaQzJZwKoxa75oFWRG2JTVYOmWs8EpfRm+gef7/2nm5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
	b=AfUQaV6NILYxM2aWkUCnX64xQmkjgVD/+ECLvhbSiZtufrmiAyKbSUp5y1CpEsSsuMFh
	 YibT6/10Cym1pQI3p9dy+ZJfd287gDlQWdUTvPJBK/wAiOwU6w8i0K7zrPEZgQ+KVsR6L
	 3kVVusn5z6ZjegDQg9Qt3PZLCbRO0OcHOsg6XvlP8X60KXRN3wP+zaXch8hSvE8LkivwP
	 vkAAMyI+I28T7A+XkfBMPSvE5KpdY33MC5Gv6dILQQDgGgh4Kejfs/ro7Og3Qbl+0OABr
	 4Q23Peim7bP51gFJmGz58xaiKHeQi7XkP5zU682WVH0fP0t8FQEupIoBVj7dXq1fJVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSAMHeDY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MwTbs3pT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197CB606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 18:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 197CB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSAMHeDY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MwTbs3pT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTIlTRs1764767
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 18:59:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=; b=YSAMHeDYyN1F/dnK
	NJIxAa2pY2WqnIAUSsZoKg5wS+YPzAnRCUUL1xeFllbJkFk9kh2qgyEFJ1omF3y8
	VSicHODU+3zO+8LxgLlHEc8CHckKW5bRReyF/cN+p7YfhsF9HLwvvVs5TEAABkhI
	7bE0ygmtty7yAzV8YCRYmmcwhFBZa1X0ZIylowN9w6XauSmIq+gLZXNSE+PW6F4p
	lYw9BxnoxwpaekABSxU3xJm5FDKl5joB5pXIDan/uGeqwT7Wjb5QXjGzYOBRa850
	R+b3gh9UUPbaub89uhoo/2iOByPZmJwfGljKR75cBIycdUh5BYklgkq8BhoebCZM
	UHz+KQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevr0xr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 18:59:32 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953c4593936so1293913285a.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798570771; x=1799175571; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
        b=MwTbs3pTLg/KOclpkiktpHhmzKMhoPcM8sTndtfjPdO2cffHOCaLr9PSMh79M11pIW
         W0tXBfpZ74YIHhnJVmZg19MdPkZF/86R3txgB5j/S542Kt0A93//5sEjQuJKFUatsvJR
         iDlGu+5PtgPieOfvLRmTRmxjJihxq1zh73MM6vtEWdaqSS6o2p/bQJnvv/XUFlJ6anbp
         ekx2G/OO1n1EyBJYYw81yWOxzTvDggGMQdPhQuzkyhzK549JMPp9Zh+gFlTRceU5lWHc
         7VDf8mkl1eR7yEJLcG9xEskl9GXzlrzvBwNAKztw3OAqigpVVQOXGp4PkvAG3OBv5MHe
         SIgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570771; x=1799175571;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
        b=DvUZoHfkcflTO9MfyUCUvorPk0iYARO2TFSu8zi6oF6pIS0njT80/9FwviFfDjxspE
         Kmlk6yI06gorFVpQCctDQ7dlhVAcJe9i6n0j2PIE+okTUTqVV+dPaXreJDsuDQRF0bTP
         hQ/Zr4og6hMc/uerxljhVmPWLJXacwOllQEs2cxrDcrAaCEwPkQe8JMiCacNOyFd0kKt
         e4EK4kQnoraan8OUFeQ0SAqrnHksI0XusklMehoUbZ6S959mJK2R0dNqp4bHSlkRwEgK
         lYJMXKH67kywQ31CQvdFAzwG/SmzPgcJrtkzfo3kBNEbXb3N+nPmsvBrFnHVmKClzqmv
         XfUA==
X-Forwarded-Encrypted: i=1; AL+hErFGNGIykAhQPIvCdxHP0fyiHKesD3JwKNabAmf8DVVC1YjRJir1iJYSLffcDHAANzsTX2iD9Nq5MAAd@vger.kernel.org
X-Gm-Message-State: AB4q+uEZqgebd+3BTzWLShDHzEkmrjHrxVd1td07lXUDOFv8pMBoxQYK
	TCLyz0oR1CjO6eHeIRzPkcxsEcFK6KQDdLekhy6fGo+xe4rprk7/YPxhDTG0Pc43HQ8AX+k1fV8
	p6/Df6H/5BxmXu+soKmQ4dG7A9CHRj8YmIxIBGQNmiG/pmSlAfnr89YuOI9wUMAWH
X-Gm-Gg: AZFdTZdJsKy0T+M2kPw3AcfYU0Z5xUkSIyUsO6a6sreKB7stQliWRBj1I5wrURxw8eZ
	N6BrUQRJCVpPmaZ2+M3WSAFfdIBi4yHvpzGd3oSXCYwqrhn4aqdn1YqrLD4ODwSVhy2tgM8Vinp
	CLa7uxSvDdEf/7EPDhk6YubP5OVIiOPGbmwjn2aH41/J8dIdwL3wBhGyySiiR3T+mBxMaZ1no6l
	xnHaulWGkkFaWlxeQ/10oTKS+6lFjMeV8SWkr5AJP+i65DZ1jSt3f23sKfNQm9aLm49dkBMJeM9
	GcIJoAOg5AvkNJljmaj1vpEBmFA7tJ5MvEBSdhoIdhElrKAjnfqmKx59EYeaNsvRlj5A22O/3Jz
	rVD5lN0s/3dKp0b+CgiC61MsCtoEJ5TbjCgvDh8dKUO09UlMwBTcVQAF/UJsjaWP1arJpDVZ+7g
	o9zo4zjHTCAyEgvBnJqnLN9fLTNUOq9q0TmmFo8tHHmaTgB1OcuDBZSHhKvqrHU4iost8FJxCu
X-Received: by 2002:a05:620a:4150:b0:95c:5f1f:88b7 with SMTP id af79cd13be357-95c5f1f8a41mr2649075385a.20.1798570771197;
        Tue, 29 Dec 2026 10:59:31 -0800 (PST)
X-Received: by 2002:a05:620a:4150:b0:95c:5f1f:88b7 with SMTP id af79cd13be357-95c5f1f8a41mr2649070085a.20.1798570770611;
        Tue, 29 Dec 2026 10:59:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5f8815ae7sm1709533e87.15.2026.12.29.10.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:59:28 -0800 (PST)
Date: Tue, 29 Dec 2026 20:59:26 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Yijie Yang <yijie.yang@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>,
        iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?Q?Micha=C5=82?= Szczepaniak <m.szczepaniak.000@gmail.com>
Subject: Re: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
Message-ID: <gyrskvh5zu45h3w7qdmdlkm5qjyv3osmgmrdknmbq6lwljhdt3@z37bk52my4b4>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
 <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX++GtrieS6hVZ
 0btfHB6Dp8nE28ZrRk1nBsFkrggZdiFcTpex1vyq2gJHMLrj0ajILMPSnMuPMUKSXvlPzw67Vde
 OuyoHIKgZ+gVkXIt3eXSSdU1QeiUYTs=
X-Proofpoint-ORIG-GUID: hIrjHNYQCn3oDae0cMcBw00_6BGGgb-B
X-Proofpoint-GUID: hIrjHNYQCn3oDae0cMcBw00_6BGGgb-B
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b340314 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=YoQQDMMg8GFRObDApBQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfXxFCPii1U+mSg
 9CHAWqpwt8mlnEzE1jBTanAa+lp/Ag40mfZh6a47B5Kti3srJ9T2GMZMmJIYDE/hvN2oG6zhZ5g
 6wUZZwcyQnrbcQieLcf4As67hfMqbkvOGHQ7hXBQkZicrTMZQ+mZlsGqL+FDOYrm3tF5QrxLQ+j
 ljiPLjoWuzsp6A5WPMsWqPp2zNPR/Cn0QTXmwZV38bFLa5qBr8g9L9jCp7P4eIalFQ25hqsSkFc
 ccTVrQOBcPSCXxSUxIS0pFMQxVbcehSAdJWQMIzlmuwxqk1L5GkXRTQS+4iMap9VTpxeKHkfom2
 h4CwI1CxICvH6K8tbMYH1zBFHxSf8Jv6+WpSM1eefrWKczAp55tzFTQqvd0N7/GQgz1K9ACuAbx
 x4IrBzvKaeCNZk6chvsD2Bv25t2VizhYsNrTKx1yOejLRUXCGouO2qtTf6DHe38eemOHVtOVP2f
 TrExLt4vHvFA83NYWNA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290075

On Wed, Dec 23, 2026 at 04:50:06PM +0800, Yijie Yang wrote:
> 
> 
> On 12/23/2026 8:17 AM, Dmitry Baryshkov wrote:
> > Since the switch to DRM_GPUVM the drm/msm driver can't work without the
> > IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).
> > 
> > Describe the IOMMU instances and point the GPU and the MDP at theirs.
> > The display and Venus IOMMUs are TZ-secured and follow the MSM8916
> > qcom_iommu convention: ranges points at the context bank array
> > (base + 0x8000) so that context node offsets equal the context bank
> > indices. The GPU SMMU is OS-managed and is described as an arm-smmu
> > instance.
> > 
> > Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >   arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
> >   1 file changed, 73 insertions(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> > index e405cf754c57..6b50782b22d6 100644
> > --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> > +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> 
> [...]
> 
> > +		gpu_iommu: iommu@fdb10000 {
> > +			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
> > +			reg = <0xfdb10000 0x10000>;
> > +			#iommu-cells = <1>;
> > +			#global-interrupts = <2>;
> > +			/* context faults are signalled on context interrupt 1 only */
> > +			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;
> 
> Context interrupt index 0 and 1 are both <GIC_SPI 241> here; shouldn't index
> 0 be SPI 240?

Yes! Thanks for catching. I'll correct it for the enxt revision.

-- 
With best wishes
Dmitry
