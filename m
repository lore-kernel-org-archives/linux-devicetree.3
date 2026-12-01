Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140006;
	b=T1y5kLXOWpI3jJYl1xd/zXRJW2kyQCSlS4GlN8HHsu+4APWIUR5L6mzr7Veue3zRzzrg
	 2o7i9XRzG2YbwnSh4d7SfzQsGSpOSPg8hiN5LO25+9OWU1dgwGoH5DUOWAtvukmO94v82
	 xSh0CZetf9oxey7imjvwj2yMFWLGOpC2KQkXF8HuvK9v55AxcJfrzuHekJyx7eDkv4+wv
	 YYYWdBBMnDciPA0F30oZQfuY/gPPDSJySd/zKXvUZVmomaXIfRPatsYpBT5gCc6lLKxL0
	 EREx/vnErRVklek7ISnoKUyV5hvuUcQQnqYbOKQDb34wQXMOcx6bg77xE1T/qY2aKrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
	b=hRzyyueXktmTLY08igwUw7/j2pOrWAQEQB9fb+UhxotZlypdyiCo3f+qpE5i3oNoqsLy
	 r+RBLhngqmVqH1ZLmexpaztKIg+m//fVnNuCm0SVA6oCr75dAr1Jj/rMJuRHdYMGbA9jd
	 Cgdao+srXAGoslY/6nipckTlQKkVVUEWUBzUFbCte03OCgR44MVxOdJ558rVJXuTW5/nU
	 EisbaiCbzBiD4+UIH53XBMGJESxRX2SA0YZZo6F/wLlDvmXqP89zKhgnCnvPTTnvPSdUA
	 5hjz6WUL/1N5pOMuNhHgFAaFxZUKf8jxJcWu3w3vbXcIbOkE/CcB8Ax6Uhk/zVPIl2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnqKvYWY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6N3b9Ur;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1F9606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1F9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnqKvYWY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6N3b9Ur
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6iHS085338
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:46:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=; b=hnqKvYWYrCG+TYS9
	wzhaTAP6Z5tvlBFw3v95vUyHo3p0HE/JewtPGBW5t949+35qDCdKmenCJJQiI+M4
	bOxnzGMev/5XEPsk47MGBruiZGkLOP9DjDTZEaYs/bmxFfgHVubwkJr7Nvd5CVCC
	oxmubjsKg0+lVhpbHk2s/eXy/PKx57V84kIcWGsJ+vZsrU8s5jSrN0scFOG4ZS8v
	97yZqKUTa0cVbVvO/eg/V04KoXKDavdwhiDeUSTcy2iYFonJ4eO57U7C5RlHfCyu
	PbV+zAlZVmzryBssC8YXdhoZ4ehwNRedjcfFWKr7/q22QRi1mA8PNjEZVK75/gE1
	Sv3Xuw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79527-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:46:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-945e8a244bfso125734985a.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140004; x=1796744804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=e6N3b9UrS2x7sEOaTAtIJ3bvaiSEYvf9dxGbmsK7irvuh0epg/EY8Zx7ttL4ioSWq+
         1MaZ+K1pJFzIamVsrziLqMboXwf/hT3h/ebvjiBLlBuyMO09pp2NujEHgGH6IdsH8y25
         UhyvMKyx1TEbEll3KEcB37ZIKQyXA1sv2lXWhApU6ZaVau7/Isz72eGHPuWtz9ACrirc
         zfyxfuL8UZ48wpb6lQkaQs88IGQkNSdr4N5qnxB73+bEAolOyih35op8s0OPqUliYQyQ
         X5GrT8KhY+EaX2CAaD0516AfIyprnXzEMvUnIFEkyC5RYMdACuFuTEZTPlQ22ZXESQFV
         Ox1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140004; x=1796744804;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=jmsg565kluEk2ZseBTHMnQHK/r0hPxDgdl/GHS3kaO4CbFUYSQ9ul3cO+OvrMghbLe
         BHUxSKfCNGXrktLdBCaDPfwo2zvNUVU9qBFfED3uvTpcxiJJr//3d6uIqGIj8KgiUl5M
         BC9ZGsUFfbbWIdcMw7DgTzhRAD2jEN4ADShTsOndUvVddCildUAdJG5YBhr3um0Zoi70
         40HXN2Pr2EXKfRwENCj3Sb3UAlw3x74EBU/ChyzfM8V6ZXcafovTrTdUsvhaGvhRUQRS
         ruKmKLJHFYkiDLAE81BzyUM4eu5NpPnX0vvlvE0wOnv4iYrRxk4O/iOu/O6IIQbTvnw4
         HSCg==
X-Forwarded-Encrypted: i=1; AL+hErH1UA8R3Qb6kYQPlK08pkKvFQocJQbda85qw1jQytuEmrH6jurWRhm5W2d7zB0M+18tq/2DRxBLyDiu@vger.kernel.org
X-Gm-Message-State: APuU4Z9WdIRHguaeCbY6KASzTxyY9TvJX9K1NeFjw1mIcG88XiiFj/n6
	lzcVeRFzP0GpW7M0Dd0VyJ222m7LTPDoMxjRMqcTZXDR00IOyasGURXNf6Xs7dYjLSA8bK/C04b
	XjjyNy0NzkLFFqFJpqrXVPQ3tTEb8pTHnu8ltjUWN0Ag6zmISPH4GrstmP7OnQwBH
X-Gm-Gg: AZFdTZeXmsDmvsP08LJX/nX5nvACo8jZE7w4Z/tc/1/t5BRNq9E2+hrvi5v2KIVIM0U
	jrJplQs401K7F721jbD1HN3us1FpZN8fNdVlsWx5NkO6I0QpfieJkzjDEUj3B/rinQwnbzI7p7B
	+FMJci5/htOWdenAbyFb6xmfEQMp+feHi6vUDGHGWwBC86sSyyiqB6z2BMZoQVnPPDEEW99QMSG
	wXoq/YsJR48epILxOGm04EBcnquvy1kii4Ow6aPIE3mWW996nEQyO91SoJx7Cc1ORH+PudGR0Zq
	nyjZqUIcqt41QCrmrXhL6NsZDp3fklmi9HRN7LUVmM5sE4Dr9uIJWI6xjm4u+E7L0wcSIviQ4co
	vD5fx7q9Q+mxzYVIhrGKy5q5cNsOPs0vUndDNuSkSHNnR3XWZ33nWRndh0ptZpw4rdzX1zQ==
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr6238164685a.3.1796140004094;
        Tue, 01 Dec 2026 07:46:44 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr6238160085a.3.1796140003467;
        Tue, 01 Dec 2026 07:46:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb34386705sm7735535a12.35.2026.12.01.07.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:46:42 -0800 (PST)
Message-ID: <68645a6b-c394-4f0a-abb1-b130ba858fe3@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:46:38 +0100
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
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX0V8wmfEKRQV/
 NMU3g7+vQFjKtLKux/NFidYKFoL69mgDrdYg4wwoPBFi5+mSALWwJQksBFKBShUz/5g6cXs8SHq
 50XEAxf2o2uAGxTos8dbdnYB2yogApeVHTYT/AWr908aONnW0KLG2wvnbqHMcuyZuQmY3d29oLy
 LEZbasm/EN18BgGBMANbYxkZiw4nafHC/FlEbf272hDNsgz+QCsjqWPtOyP+2VwetltnQplZuoi
 gZBYhLoWEwmjbE8kDRuHDLwFyyToaUHA1avbVKBnAgaSdHmMXS8z1/sx3amnCgjr4vQ+5Jx54o8
 qp+oQE11H1siKppcQSvhtCZwd3zRsv8TjLL+aswbuGKAVs57w/dYVCQACESrX2939NiQzzWoZxi
 8BlvIy74OBIbJXwDRw1+PDtmffhXcMHRIpz6vZxhzDMQFGinqzZab+JQMzUo2/+tUIGFfBhmKF0
 ga6jIQrqzr3EUnXYZZg==
X-Proofpoint-ORIG-GUID: I0_Pz7qj9G5j5DYXz4km4suU7B9iIvXz
X-Proofpoint-GUID: I0_Pz7qj9G5j5DYXz4km4suU7B9iIvXz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX8iH+S+VkPsy6
 +tcf5+p7UBOhFXl4977rh7Pfchq0Mz5uOPRHbr6eIhvRpsaRPsv8A6l4CLlTH7MybB7dDWK+hao
 X6LVVTMpL31PFMw/1dsOT4CVtaavxpA=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0eebe4 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

On 12/1/26 4:31 PM, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
