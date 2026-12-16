Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423367;
	b=rYzoNG8IJrCBr9y5zefocObwaYrdxnr1vQyWcBc6tJFB5nRN8BNiAMiPKx9xKwz8Tq+F
	 j6RKcUHlqesnmV3BfD/XcgERXIhIHgMV1yms8HQd7Gwv+oqU30rNNxdKl7R0/kml5L67s
	 p4j2iuMV7ObdJCgwWdTrV3FdB0n7ip3l0hLSHHNz3as8Be1whkI5riIne+4wi+uL+vJDO
	 iztHbweXcbkAwg2sUkwMtMQ7YfBYrr/vzH9WyNAXAYMWBv2YwQ8VlNVGrg2heQJuv5q2N
	 xBkeP3FdJuxeM4Vi7HTAsHSGMsEKo6Zh67ENO+thT3b9jM5zKB4NYhJrkGGfzk6spSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423367;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hMmISWTymQwQbEoXInxW9QwaKx6dS2scKys/auEEWuQ=;
	b=laIkPUrOffttIsffRtYP3ZHA2Rp8wKHChzDJa/TezvpaaP9CzZpi1O9ep8aThyXnNpX4
	 DVULPgVDBwwKUnOw2/LBOyUZR5UrYoJszEFwodRwHDAs7Jm5M6jABVEeQ/07JTSIuIOOP
	 j8ZdCWCz+1RYEgEWhQmzbr+uNZswxRn1kUPkWG67VYFyzKgTeUcd9t0bB62US1ZPm98gW
	 Z4Pj7hXi8OHjj70irmvmUZ8RtQTEM/NSRuNQaquqsFKgF5hlMSvlmU4766oPa65gVqoTC
	 8ZEackyvn0BGQU4eesju8+T8cdTwcJitEy+cnBHc2HLGSd21K90D6vn+DF2fhCqE56g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="e5/D8ykI";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=exUbbYLZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE39606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE39606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5/D8ykI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=exUbbYLZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb35Y102206
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:16:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=hMmISWTymQwQbEoXInxW9Qwa
	Kx6dS2scKys/auEEWuQ=; b=e5/D8ykIlID14cSJOHDu1OeUUWgW7ED0U8h55LYQ
	AxD3DiKnazKYZdihR9mBpsUaVJV9SzBo0RIKpFZx+l9coyTGmj+8wEsjxValA4yY
	IhB+kdwcR8KgrC//yZW+LPLUaXqzcD8gpEiqL6PQG47C5XGli26aCv694i2sknjA
	adm9oeTzBpbtXQ33/FxVxjq9ay6dr3qblQv0SzcY2Bx7nbmVRYIUftEIqfNzMYSt
	PQQeKXJuLMMrcK49eIb+cdl9jiZGhfI7rHvsRXNAPYP9K2AzZpOsc3ju0mbPxFkr
	7i23iBYMkfIXfXGDwBIrcX2kpVzYmH/gWsIyPoChqq0MGw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsr9vr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:16:05 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so2308282eec.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423365; x=1798028165; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hMmISWTymQwQbEoXInxW9QwaKx6dS2scKys/auEEWuQ=;
        b=exUbbYLZiXeVQnnsFSBLiNbzDA/i4MNmoShl5uJdPWJwbh/lkjMlRSt7TLWi321MKM
         lOrgttgUvJ8CB26bKsbIY8baQt0s3FNkq5GMUyWzVCzs4td95fnykBkCaCj6qP95Uvq2
         nXDCUhU3kz263bTwjNFF/R/B47QaigV5oy+PGHIwgDC8Wt0V1bgn4oW780AOwwRxkCy9
         MCTCYSd01t0dIISeiXhh0Ce2DzxNueks6PQGnnmrjIYczd+FxzY8mLr4oqiySSh37rKp
         yZJhqHpz5+79wX0kLc4ZhqHfwVl/74PyOqZAFjsxihmiqv7xaFDZyVY55KcavdbaFygw
         6jDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423365; x=1798028165;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMmISWTymQwQbEoXInxW9QwaKx6dS2scKys/auEEWuQ=;
        b=jfqrWETqnAshcB7P9ey2kAxK/Z545P/OIxi9UwuEIk1Tyr4htCMg14ITwqWQtyuHaa
         Y9ozJuvgej2EjoUy3VT6q9DPX2mZ8BzH56DujICPHHO0vg1xtCfgTZjzmrdj13UqhS4K
         9L+4M6z8IgjIlS7ukj5xh4XMcPlBBlVXRy4W9h92TPZUgOg5wBWSggOnJZZMz3YIXtJs
         LmVdnhsfOaVrKVlc9Q+I8RpkRLfuxAq7YQGj+E5+wT3aCM1c55G6mtTmCHEfTDIUBOVP
         atdI2+J0b2rt6MQMo0i55Ny9XLC5Kh94l5bedFRclpuqzZbJ3HLMqVsIN1EI4pXEgyyd
         NwNA==
X-Forwarded-Encrypted: i=1; AL+hErG00YSgdoMptN1OoS42a8RyELbq6ytPTRp326MywxuEeswuQVdNMD1p+KIGRtUYF2YNc1V6r2RTEAtM@vger.kernel.org
X-Gm-Message-State: AB4q+uHWlQp5roWTjUjpSHTD+DwZ46ZKxNwEyEXxY5FVric+OiT/YkNj
	IRRSjMK0wYKcw7z0Q/e2qhAZ7+LE2Z5Xu/iw/niJCSYMaORxQdOSv9mibfhXSSZhANwTiEGhHyu
	eDiBjm0SstkrhgO6cZsciViCq1QYCNdEGpbQhM5ZrFivnnksBSyurodqZw+bIAgXU
X-Gm-Gg: AZFdTZfqrP4DQXF9LVZ6FAudDwGaoavKYMTAmv+HKkk3HZKKN5zkEJvxhxvcD6x6OSz
	Bf77G1pMDVrxK+NxkLuOc2sxOMOA/WnAenjFO/VDXIOX0NwSvB3G0QwkHx7NhTcxclmQE27smCh
	4vhSumzW45EPEYAoMdV+pWHRGlc76tnezbz/Tmrk6+gnjvWtY3UxUSaC8hLscb0zC+RaKwLuUzt
	g6aWyvq6vP0maRFjkEDiXRqqZxkiONjP+Ah0jTX2Bv776oJtbPDmDGV0xw+chduxY/opuAXNRJN
	A1e7dFw98l07kqWTB9RSsnqVYIGXYvu+dnj7H8UrSYIvw6SpRZNTZcivHpFKn4jdlG1W/ca4adX
	6J6ilVqsd41lmoIEEyQMXH0wGoV26KozRRAKTa7BMCcvdlx15xIi8rN2+uIktG4uauHU7qhSFnx
	OpDgUqSkkViuFsS8F6DqodBPuxSQ==
X-Received: by 2002:a05:693c:a78b:20b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a542e9231mr2640740eec.23.1797423365314;
        Wed, 16 Dec 2026 04:16:05 -0800 (PST)
X-Received: by 2002:a05:693c:a78b:20b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a542e9231mr2640711eec.23.1797423364778;
        Wed, 16 Dec 2026 04:16:04 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm12678579eec.10.2026.12.16.04.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:16:04 -0800 (PST)
Date: Wed, 16 Dec 2026 20:15:59 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for
 "AD" SKUs
Message-ID: <ayKA_1-zCMHNL8PP@QCOM-aGQu4IUr3Y>
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <94a186ba-748e-4956-b60d-fc0c552148f5@kernel.org>
 <ayJj2uBsgEmGMKYB@QCOM-aGQu4IUr3Y>
 <6cd551a6-080f-42f8-950f-19076a405585@kernel.org>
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
In-Reply-To: <6cd551a6-080f-42f8-950f-19076a405585@kernel.org>
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b228106 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=7WYD7J2WsRJLVHhlOrwA:9 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: R8FfidrJ5X8z439KhY5M-RNeF7I6RBuq
X-Proofpoint-ORIG-GUID: R8FfidrJ5X8z439KhY5M-RNeF7I6RBuq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX0npusJRgptek
 kF5SnnUoPcUIAHob3Rsv9FIgCL+ZU/PPxgeUGyzXy/3sK341LCwQ7IWnkByyE9klzZBrqh5tUyt
 9UDTnGXCZZEpl2mAkERTiuB5xKAmFCw/3EiE/1c6dAiuq2dydruFYry3dicV5f1aa+1C8gsf4ln
 nk4HuiUHt8n0U0+qFg/PQF8bkG+vEkL1MHfVn9cJbtZxzL9RHnqLmWZQo9Ti22Ue6wnbVDTpGie
 Bk3XycqN+fwFCRwuHe9VNSfE6tGWQZ3IoJLVYZD7KkAs/bywhD0/5LI42N0/q8PSuQSvGrvBS/A
 zvOKplhUwDYXWAxVnsJnJNGDrE6ioXlpl8203BoCgzvsnQKq4XJkwqUAR3waMzts5U6EfVVt8dW
 r9CtqletQ9QT3Xg9frnFdfmzBonUEu9bcqqaJ48eOVZ6PXQ8IWQMPYjDKHHHVE0TOCpbsKYjfPT
 XwR30vrdvkjHj7TdGDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX2ZMWsSzT+7aI
 vyIKs2H7pMY8G+ANwSOjHXfzpWn4G6EYe04bi55/0R+emuHHwzfemlNrBSDinmI9X/Ky4ohA+2e
 64WGszSLYmBBKAW976EPqcGWBI0MOmw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On Wed, Dec 16, 2026 at 11:43:10AM +0100, Krzysztof Kozlowski wrote:
> On 16/12/2026 11:11, Shawn Guo wrote:
> > On Wed, Dec 16, 2026 at 09:34:28AM +0100, Krzysztof Kozlowski wrote:
> >> On 11/12/2026 08:43, Shawn Guo wrote:
> >>> +/dts-v1/;
> >>> +/plugin/;
> >>> +
> >>> +&remoteproc_adsp {
> >>> +	iommus = <&apps_smmu_0 0x09e0 0x0>;
> >>> +};
> >>> +
> >>> +&remoteproc_cdsp0 {
> >>> +	iommus = <&apps_smmu_2 0x0360 0x0>;
> >>> +};
> >>> +
> >>> +&remoteproc_cdsp1 {
> >>> +	iommus = <&apps_smmu_2 0x0760 0x0>;
> >>> +};
> >>
> >> I don't understand what does this overlay represent.
> > 
> > To boot Linux at EL2 on SKU-AA (full version), we apply nord-el2.dtso
> > to add SMMU mapping for those remoteprocs. To do the same boot on SKU-AD,
> > we cannot apply this full version overlay but a reduced one with SMMU
> > mapping for remoteprocs present on SKU-AD only.
> > 
> 
> Ah, my bad, I missed the el2 suffix. It's obvious now, but then
> follow-up, why can't we apply existing Nord overlay?

Because the existing overlay has fragments that target device nodes
which have been deleted by SKU-AD DTSI, e.g. cdsp2/3. So fdtoverlay
fails to apply the overlay with FDT_ERR_NOTFOUND.

  Failed to apply 'arch/arm64/boot/dts/qcom/nord-el2.dtbo': FDT_ERR_NOTFOUND

Shawn
