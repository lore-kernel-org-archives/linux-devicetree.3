Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974163;
	b=a1MLpfpmXl5kPlcZO/rD7lZBi38mhJTjRTq05Ow6ug9ijFUtS4jUJT2CUJgmFwl0IoUe
	 QYypWSA3XdIQ2CQxyfn+L9iam3GH75GUUdAd7ZqVp5QjR2NBpEai+mHO4Sbwz/XcOIIob
	 ybFq20ROBEv/rB8Y/zwEGxDF9eVmtS4IldwPH902gdJwiRcYpnBFJnYshqId2sOrPGoNH
	 rYaFYaNvx9AmVSTxdSXO2Ti1fynmaBCtEjDqcTQMUzqSmkHrWEDmUL4HQPZiQsTnfDNyU
	 6uqllAbD3bdRMxelJacaygXi9kOXu6QBWkqG5tPdTUV6OVW2capVK42iKUvD88VgSng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IAyFuUiGFeCL/sj1LrZ1V6xdrofmgYNF/avVUXb2E9Q=;
	b=f4/AbX8r/3UcpB3NLD0eH6sYESBDd8NCUYduOuUyshYxlVeUm4cUaOGTZCBWK8hOv77o
	 a7S8kL0+6aYKdWb8iIDf1yu4Mi8sX1U8lW270MwricxyilsUEvPbgbhNco+Ij/hVoOmTx
	 cZahHCaTloUnzBLGppQz33SYn61ZsE1AkEi9fNp4ZUGfw1IDXPam1oT8FJzKca71lNSG+
	 B2xmMgEO4+RRuvYoBrbwquXQLctOJZ8PS05TeKw6mEjAm5+rH1cCEZG4hYZ4WHkzVLWUF
	 iUxHrTKsmGIVmrPVjaRTV0OpHYkWO08j5KlMVmZb5ix8X1SKA6jO6iqdLZmdDh527vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MCXLHPwp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hh7NnVUF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E2A606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E2A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MCXLHPwp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hh7NnVUF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u4mI1847333
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:29:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IAyFuUiGFeCL/sj1LrZ1V6xd
	rofmgYNF/avVUXb2E9Q=; b=MCXLHPwpD+C7DJCW5lRiXa823iR4b5Xj7ru8gZ6c
	J4rLTlTOOlJp+lX+wRHdOXmhG8wR/2QNw3dJoaSaPoRwBdXwRp0IFTQcitaiou5V
	tc46ilEd6wAV4d1u07m4X5XBcRnYsO40xYYAGy7bvfaoiw3lRYLumhDrIGwWsPeM
	7tM1L3fd1RqDnZgnVnjQDd8iQv/uI33WX23KkxWTXsB/1c0hH8+wQA0V3WHf7oKW
	yiVOxSc/9RKDHs+7n06ldIqh84A+tAkf5yKzH5kpVjbsHXmU4x8PsrYb1Xm6Ccb1
	QZECrzoT7Dy6EgIbJ+M+ceOhDxxoE5/UWx7VgCouYfeXZw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb9b76-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:29:21 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17334f36fso5657555ad.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 23:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796974160; x=1797578960; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IAyFuUiGFeCL/sj1LrZ1V6xdrofmgYNF/avVUXb2E9Q=;
        b=Hh7NnVUFM+G5u6iq18jc0UT0WP5r8qQvI6kT0WhXfCNhRjRVB63b5oL9EPvYW4q0Xl
         0dnnZCvNXtRZxuEKIiewXZVPLqLJ2L4JhXeCQTXdT/kVpYxT5RikJPMduhq2CP00s2TZ
         wwxu4AEuQDO90UcoDRPZvP61xzif1AYteStSNW3thjlo6pQ6kVGjfi/gXHu3/56U4hdU
         GchvWMlgLdLd92I1WKLxcTsW2QbkwN3jbyca/G9RG1Aaj0lfCKYHt3lGqrvltTGLKlpg
         lz3fpolJjAf2HLNawHxuqXPW69cQmLzDPc89QhsJPc14gv/1PorVrOcsD7DP8pprr9+a
         S/WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974160; x=1797578960;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAyFuUiGFeCL/sj1LrZ1V6xdrofmgYNF/avVUXb2E9Q=;
        b=a0bKHu2Edc4nNZl5NxkTIA332gZg8LfKpcGIMprk7TadNu8t22/u6cxCj2bOx6ohMp
         7Pl8JCOWD3OuOQ+FjXuNrXRWvzLvvz8pQMyccmhu+FF6z2aTBm0krYMYrmkw+rJ/E6Fl
         CwGL6fxNZQ1UvqDJUvB2FfCW2Vx3xVvedSPI7vwOGxeFdXcrUBEbvpp5BvWPaCqx+ClS
         G1OHeg+xnhcAimyLK+NNW2DWuxg9nhvzsOQtTQR+hpZQ8tuLUIrmuyvWsIRZONnYA5GV
         cxwxr1NUWoCgnB9Tbe3EvJpukonh+LBYukIWyyH9Irr73FCjCFNeUKfcx9S3v3NrFfLU
         3MwA==
X-Forwarded-Encrypted: i=1; AL+hErGDrcfa8fknpMjEjSfNx155I1ABkbM6F8PORhykDh3O0WJ8Ehkep3W4jknz/i9yMKvSmPWSpYUOhMr9@vger.kernel.org
X-Gm-Message-State: AB4q+uGAQWR8ul+x/h6lOTGRcFYCSMldvoqLY+BM6USXqUVEysCrHU4b
	V0u4DGud66hixUgTyjIWeRT2HDQBJXfgzDWNgjz8Y/x0PCDFaayYAC7+flAGWzQgMsfR7eYbPsf
	ObS49oMzTvD8ORFn2yp6ShihQKchAXU8MdPqq73L/5a05TJx/9DqZCA4rvUzmaz0L
X-Gm-Gg: AZFdTZcQOlE2uxpz1XixLrFGhjogXeu+FwAIi0VNrT0usqUmHty3npZ8l07CaCuvnMK
	gR87bbPeIkPLtSkpWUOxxjLmKxOqdv4BqprCk/dz42MfS+gSTZQpq34f4L1WEJ+XXUHhlHVlHB1
	sE/38AQtIY27zoSApEUcqd5ahWBFB2TGbmjg3YXxUf7tWqLtPoeV4WfMiJCZ2tOlgR8NkYMlENS
	BLKSzkkNynJR1MyDKSl/Uij0xPzTkUX+cKBx6A0NHKy9qn6K29+xa93cp3ciuuggRZR9+lSH2fr
	hbn3CouLfKS64fCmD9uv8BTbKtgj5r75Hva6FBlQ8zOgnJ2aSGkWGoQOzsEJWr5Lp3Oj+tcxbDx
	omghNZ7jEVTFkqNOR207HJYwpaIRCEJZSOA6Ee6eqgbscIJ16TiC2COQwdKmlh0B/n+01TmJKJE
	x5+nDmsF1qlBgGENhwyWIRBFyVsA==
X-Received: by 2002:a17:902:e541:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f47b8fb994mr17170665ad.29.1796974159745;
        Thu, 10 Dec 2026 23:29:19 -0800 (PST)
X-Received: by 2002:a17:902:e541:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f47b8fb994mr17170465ad.29.1796974159250;
        Thu, 10 Dec 2026 23:29:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990e57sm10223305ad.33.2026.12.10.23.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:29:18 -0800 (PST)
Date: Fri, 11 Dec 2026 15:29:12 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Subject: Re: [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
Message-ID: <axumSG_gloR8IES-@QCOM-aGQu4IUr3Y>
References: <20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com>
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
In-Reply-To: <20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfX/DNudh6V6mpf
 1w0eeBZfeLUTyo5peQkJL2TcWLFXMHP0ZujAzBRzBKJIBRF4UW6MkBijZPZc4iq6u3wAMwI8/a+
 57JWQMPj6Fwt2IMbswmQraJ0CkR3xvY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfX8zLM6zZb62RN
 jNQ5Y6Mfpz5/xHN9gjEWg7ghQTYLNajwgAlaGzbj7SMw5uCih8VphiOw2JBeNTeNAhHkS5dZhK6
 L6v2qRuT45E+Zr77ln8ulbguqE7JKuSWAphWBF5kvH9cRztgrJAtsOSY6/DrMJEwQdfZxD8ol8v
 Wc6+YjK+PFxtpIq3XpSJ4MGBgJGfJLwEYsgc6E9C7myTSl4NIG8P6HgEu23q7krlTomyAlJEdqa
 iTFynCNVXTS+Xsi72YI0z0rm5lPc/0mYTc4xQ3AqNZLyggyLh8xKg4ajL/oZmPlEmuQ+VU9T76V
 b76wTrfxV1t1xNZk3pvt3C60UXgRNfs37SmpDb/ojzy3dPxZDtUc9iKbzzceaZG70hLGeMZnBUU
 ntvsVcIerK/GlEKsovBlayrIg9Rl3MdwlvMsk32Z7c6x1+UYNPwk/0I5N9y6gaSv/kxFXilMdEi
 dtXpx6b/MilHuH1mCsg==
X-Proofpoint-ORIG-GUID: t2Pf25spmeihUQxwqH5tNsHzV2WIWWXW
X-Proofpoint-GUID: t2Pf25spmeihUQxwqH5tNsHzV2WIWWXW
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1ba651 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=EbmjFad9-Y56oQMUvNUA:9 a=CjuIK1q_8ugA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110029

On Thu, Dec 10, 2026 at 05:49:13PM +0530, Anurag Pateriya wrote:
> Nord boards currently boot Linux under a hypervisor that manages the
> IOMMU streams of the remote processor firmware. When Linux boots
> directly at EL2 without the hypervisor, it owns the SMMU and must
> describe the remoteproc firmware streams itself.
> 
> Add nord-el2.dtso carrying the iommus of the ADSP, and CDSPs
> and apply it to nord-ride-embedded and nord-rrd to build
> the -el2.dtb variants.
> 
> The base DTBs are unchanged, so the existing hypervisor boot flow
> is unaffected.
> 
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

[...]

> diff --git a/arch/arm64/boot/dts/qcom/nord-el2.dtso b/arch/arm64/boot/dts/qcom/nord-el2.dtso
> new file mode 100644
> index 000000000000..2bd816ef8703
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/nord-el2.dtso
> @@ -0,0 +1,28 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +&remoteproc_adsp {
> +	iommus = <&apps_smmu_0 0x09e0 0x0>;
> +};
> +
> +&remoteproc_cdsp0 {
> +	iommus = <&apps_smmu_2 0x0360 0x0>;
> +};
> +
> +&remoteproc_cdsp1 {
> +	iommus = <&apps_smmu_2 0x0760 0x0>;
> +};
> +
> +&remoteproc_cdsp2 {
> +	iommus = <&apps_smmu_2 0x0b60 0x0>;
> +};
> +
> +&remoteproc_cdsp3 {
> +	iommus = <&apps_smmu_2 0x0f60 0x0>;
> +};
> +

.git/rebase-apply/patch:94: new blank line at EOF.
+
warning: 1 line adds whitespace errors.

Otherwise,

Reviewed-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
