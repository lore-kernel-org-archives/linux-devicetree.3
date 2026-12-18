Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582366;
	b=I977RKp0Jz+XoaOOAXReWdHSe0g3ApJFZOxzTsjU1ZI9hPWDdXku//EH4SYKzJic6Lgm
	 qdCtO+ruRl/EoVreKV+SvDWyDNdf0L5FBQtSPYL4L6Paaa1Wo2wCPjNHupF/4KEDGB4SV
	 iPpPnJfBRE5v4A1rL0QoSTKG0uUyvGlSNHll+bW1n4faye+8diiPoEFmR4PSeV96MfoGA
	 kHzL71vIxapSeHBgIOZCIifTL3pCDzlklo0KpV2u3rIyzpZHH63GedHj1gFjjKuZXTUkR
	 HHjdlTLIcbB9m0MvTrlpiq5zbc6OA9krE4j4aW3fFxvirSctWvwhlM0cF5/xbKk8COA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
	b=kiOFK4HPtiwdmnzFtjXw2I5Vs06fiPOsSvwDqrJt6y2x26FQnrePh+qwUajc0Th1s1Ym
	 jaDIZTCTxjxG8MeTD92EF9+3YUftt3PNqm0zyShl75VLKcINCPSESY33fPNeLX4PPC8bz
	 Ik87aHRyCDYVcfwskr6KlY492lCZzhwkzh5QS4PSiflYeQVGF4r4aMq07gBOVrv6Sp0R1
	 JF36GnjPwOibfPm/kIAo5SRck3+UHwOzJ4CXy9URA8oUNycnkCxf+NdVCAepaDyz2qi/a
	 Ltvhkyl7FTNjeTVtw+5pzHOKpq+uvThW/7UqkYUCG6iTLUJHE/auTD8Y2Dz+LvNoSTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQoYqcaL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Sl+/a9Bz";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CBFF606A332
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CBFF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQoYqcaL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sl+/a9Bz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0YF1844612
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:26:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8U7sijvimKSZNuYE3loLXi5r
	56GmCyY3Pooeuco2u4E=; b=AQoYqcaLsiYLuS1wXSQ7Q39Gfzpe/3x2ULEJpsqh
	GzVOxBWs09OBKVlY+SGptEhFFvdIsG7qjdDVvx5sM0qit6pDD+LIvK71nMcGS2/9
	qz42v2oEZCsjM3CgdGmYcRZhiorGjdDQ0Cnga++VOVSHn2WmyL10rBjw19ZqhD38
	Wv9qZz+MXfkbl5FWFc5F1db5fZa4/31uB/skFFmJwX1XbztdX4lMAcBPEJhqoFFf
	bzYE8Nr6PahBzAwve+lmnTxVoBD/bqNhSilzoRVJbs2oaUTMbvgpnjjGsoeSo0Iw
	Qcf71BmDTJYQlQ+0wFBbspLoPOQf3B2VMd8Sl7ACRriiLA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0gnq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:26:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so296412585a.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582364; x=1798187164; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
        b=Sl+/a9BzT7K5S5IUAv5PxKSA1wB2RiWH6krOwe6bJe0xHozt5sXcCKOEGx3IzGcuoy
         nbju6t2JnKg7V/QVAyMlpiK48W1M6uYWJQp0j91owwadT/bl9lrbZHscFKK7+eJCIvSo
         L/IXrfzUgvBnS15HCJjXebXisyQZyisIn08IRpAMxeFNFJareKdFE73GDnh2sTvXLNNZ
         eRPV5PNa1RNFF1BFIPZ9SqrUjNPuPCL1fatu3wEJ/HPPTvglM17dq6YN+4BuQbKyvyT6
         7V6w9hKyQT/gQtYGk+IcuThj9Nf2A8gkQyMIevORrMdTtHOxooOYJDSVsMJmV9c8yDPr
         deNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582364; x=1798187164;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
        b=D/R1XCzElumQVvo3H0A2fK0tiidY5XDD7w2/S1TG6WWnmvzFAaPgoso+k/bIZGJjLG
         Bna7zkmtjeYYZ3gZ302R3XRIB2dPblnlLh2b0b97m86eaC3VUmGh+SKY2y+OOubwaf2F
         dvQNmICTPv7gZoQKMOvehlErz7pK0Fy41cEv2maQXoPzsqFpPqv2o+UvF1FfTnblBIjk
         lTgvjN59x2ws/fcxlUhtG84Yl9FnubK82G0YQM/ChpH3zeFPi6otdXWyldNfft9fnCJG
         aWUIHtczU5b8XPGBzCY8XaJeuLe/6HADTbcZpq2IQ9jdB9G/BBgti8+lRwYO6W05JpCR
         1jag==
X-Forwarded-Encrypted: i=1; AL+hErG3iUqX5JiVZN9IKkib6LHDpcA/zDnEkr8tHxue7GdFDBBLBN40Tt6Psc5+MNLOMRDARCiA1xADxaSv@vger.kernel.org
X-Gm-Message-State: AB4q+uGR0RFjpwKUPoyQ9G5my99L5jfUzExCzN0akkm1U3L6j7VmhZzT
	EjoB5gpJk1CPBrUUqu79EJSI6vpV+M2dojRoM77TksqkTErvek8f9R/k0dW8Hz8ToI9HBaUxOoe
	9ZmLQAqSbZv1oMkEXwwGMwdN8+Xu0BLNkaXP6G+WBqD4fgARiqDXy6VOPyRkKhiHR
X-Gm-Gg: AZFdTZcsis5Hn98lOA1Gf5AiecwTW+0PyORhrL40v1SEbPhGPpP1hxUTJvJSbpOgv3N
	bqHrPok5hol7iDD53ZCYFq9t/m+jMsFy35RjVaTSf/NHj22kIx9Tlnh/RvDOcubM6uZHl0p1liM
	FDMUJgsj9X3DrBvYyWT7O11mTeYBSGs1Vq59D91NTiJJPmiCbE7H0Dd1TfQYxq1xoLJ7VmZ6KJI
	BcYtoqRhLtBFyDgDiuSip83kF2o81df9TN8CtZeoKDW6Zc6mc4adem8T1PuoHxiM97lh1mmVHqH
	q9Cy6nAZZQ8pqwaqSa6omHtZRPifxTxbte123P1L0QBg8JGgLmCWSeZHERjFKJNlXZvFtAOhUdS
	rMMp2Oyx+n7bXYttDPLyXXQ9ad2MQEYlzEV5pmi37wvAtBuAK2RY6Qx1MhiejzA7Chdb0NCwTVH
	0=
X-Received: by 2002:a05:620a:a214:b0:949:b8b0:1b11 with SMTP id af79cd13be357-94f126ca18fmr751403785a.44.1797582363567;
        Fri, 18 Dec 2026 00:26:03 -0800 (PST)
X-Received: by 2002:a05:620a:a214:b0:949:b8b0:1b11 with SMTP id af79cd13be357-94f126ca18fmr751398985a.44.1797582362816;
        Fri, 18 Dec 2026 00:26:02 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm8976396f8f.56.2026.12.18.00.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:26:02 -0800 (PST)
Date: Fri, 18 Dec 2026 10:26:00 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
Message-ID: <2bheqahdj6libs43vgdbh5jiwn2hxjhbaggytceaahr7ujforx@ugvsinyphbov>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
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
In-Reply-To: <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
X-Proofpoint-GUID: dPRvdKbbrIM8MpgH3QHjXisx2gfvTGyv
X-Proofpoint-ORIG-GUID: dPRvdKbbrIM8MpgH3QHjXisx2gfvTGyv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX2nUDEkLbHdFm
 zbf7ZVHuBQYKijYsE79KrKWvj8e1CVLY61pkSscSA4zU6ai7J7q3DklQpoMKl55+LP3ayKr7w7R
 kS0Ep1FHe9m1jVXx/mB2OzFfz7YOPPccvsbl+OhraiNGK4wDVx0Y92jLK/tcr+b7TmTHsSmvUwE
 MSp0vCpQCese9OpilZDtxmJjFo5T2iu7+avMhQB6rvGK0cGM9RxWVZikFTs6zigzXmKwqR4b2jt
 2XpW176/OWkpY+Vh1SWnFbiHmuhtsbriBEYm4rxMJKVRHrUhKHcw0TDK498+FkrghOfQnI+p9VT
 yWIjyoqb+vzPjvv05yqTcdyNYOe9bN0J6+vlEDQaaUmF0fFZksLbbSFBFaHpEBRWi6kJo0jSgZ2
 nFDkCz2l966LAwMJ6SecNyiL73Q/f7tbMgrd1ubVqY3lq7XL8YY2JaJKTwAI2plm+FppLLLZoW7
 FXt06zJEj/5EYFdN55w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX2E3pQHMoyI9s
 DE8keZu1rpPyiqbQSJaF3H/Aih5k8SJgtc9g8UFcx5Z/L8auNKpDbhZ/F7YYOcer/UNtXmCRJZ2
 Dzv6KHByTSR/8CXsnjedebqtqiaSWDg=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24ee1c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=ziSroituFVS_UdLWyC0A:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

On 26-12-17 21:45:29, Dmitry Baryshkov wrote:
> On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
> from address bits 32-33, like the other DSPs, but unlike them it doesn't
> strip those bits from the address it emits. The fastrpc driver maps the
> session buffers below 4G and hands them to the DSP with the session ID
> in bits 32 and up, so the SMMU looks them up at an address that has no
> mapping, and every access from a translated SLPI session faults.
> 
> Give the domains of those streams an IOVA offset matching the bits the
> SLPI leaves in place, and apply it whenever the page tables are used.
> The DMA API keeps allocating ordinary IOVAs, while the mappings land at
> the addresses the SLPI actually emits.
> 
> SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
> the plain SMMU-500 data.
> 
> Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
