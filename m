Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825867;
	b=wmm7woSxyAqrEh1c4fKjZbHdJcZoEtZQKxJIjrEIJzyjlPPtAnJlAHZYriU4TLXt1Bg/
	 rM5u20gndhsdZkejavX5YsjnSCLHS4LwymYPcfTD3c4kLEZyqXlgjQ83q3vsaen2yPai4
	 v7234CCXCd7EYE32BO5JWYRVwRB+b/UNva2OQux9D/MMFT3hW33Nm+lkuSNVYfdjgChCk
	 SALGhuUBVFuvK4NEG4cgx43TN12Rzf4GOO7z2L5IFAfbKGupoAPJx7GQttXfYKcjqTDQw
	 u3tQJTLzu2oC8j01FTCDasiKon+Y0ppJpL1zxLgWfrqMtXAUAXdEYua2gCzlEeeYdLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
	b=VNkSWiQj28Itt7MCKIzk3SDqpl0CKtrqhNejWoScZIE6xOmLdHG2nbW8f8SFVCMV4Gk3
	 CbdJgBowqAZ4npbhMDPyfEnTLEM87ZF6Kz21xJF6icrSH8EqKpz6Qo/kqwbOuWfBrKb0V
	 uSXpxVs8EHBF3QARXghF3eF/HlEgDH7P8TQwaYdPImtXUrWwuxrMAM2YgDipGzEKDsf/2
	 s17EUCO/MBCbhX98Ob8CXnufqdB8QMN2Wg0lfUe9eSj+eQSb1TLjMocITeyKm8G5v/oTA
	 gfZAw0AJ9G9GkYG/QvnN8mMITCJOY1/FF+THUaUKN9ynycSM93rH0RvehOaSmwJDcjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkB45cax;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDAB606A33B
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFDAB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkB45cax
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhZl1062886
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:17:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=; b=XreYaFUoZo2nTUE2
	X6CQhW3Na7l42QQBltiyUlmLJP1lsnfoJyHeGTmkgo4Aw6KPAyNZ5hjJY/cxyL4S
	zSWPo/tvl2DddmRInwBb2ELOTO3N+525GRjTthxlAYKDwm7FE0zu84IPa/VDrh2a
	KDoewPdrwY69BtX+d/vyCvew0WD7L5665nLBHfn32WDV9IvoApIPgSWjJPMV6pFu
	NJVwf9lgi/WakASlyW+lhq0vxyqAl9mw4+mQKyA76mN7nWR5hNqDN0cu6nRsHvi4
	4ke6vv3GWco2v3qR7k5AQy5BLLd+C+y2mbFJE6eeYA80KJJVTDJd00D6VKJMzeUc
	IVkH9w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqrt8g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:17:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949664eec1fso24300585a.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825864; x=1797430664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=PkB45caxPY+bALIZ3uEALEqWyexUPjg5dkF1zVJZ7DZJE29PJ+EOhBg+QXYEV+CLoM
         XAC9JmjrT7+opjXE27jHZIjUQkxQSymfcA1DyecUz/exyJAwaVgSn8+1+eOABqI4AG8Y
         7pdR3DPVQ98bxqeSmmQOLkaq1B3TLI5hAx/xywYnBI9SwtC/mcxlV3tMbWwmeP0sNfsW
         wHJIiBbiLKVDbXN6A8S2Lr6e+1ZkK/AffEZr6cGSq5wgDNLHnYLcVwaLixg11GblvMe1
         CQWnnABeGj2qd0Pb9dKmS/XVahfK7coVNs4xsZ7x2CAxNoWp48FoWQVS31kHJGn1xf7c
         PzYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825864; x=1797430664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=SX9CudkNWC700GimvTj2ajjlh2Pd2SUKUC6RqdJlFs6Lh/RAGw7311hj5eB9H4zqTE
         9LHqCftkhWI4HoqzsQNFiRgMfAdW9buqUiQC9GK0VLGhBzjABQ66rAsMXzNdye/n+DnX
         RK8ouVgJy9Gu4YotRz8mOh64Nmpx8oCa3dtyiGcfURdvSPXtK+cxvTt0lK0WU9HAEAR+
         kqfRSXGEeShcBtfIV9jHiW+pZn7IjB8tAGTaBh4UImxRMDzYkxgWVpXFyxhHwH30k3sZ
         rU2XK6lmroEi5RcMrmVJF49CMaTDgrtvFf2UiKyZHscu0m5tFiQQxd8DZn5SLCW36SuR
         pROA==
X-Forwarded-Encrypted: i=1; AL+hErEwq1nukU5zQCQ6RxE/s0aiXKQzM/yNW6Pv+vWGmsOnEiZsvsUPs0XnL1X/uGItFtdNkvWJ89NR4q0g@vger.kernel.org
X-Gm-Message-State: APuU4Z+Js1jLJNtVDF/eZgA09CIWl2sbg8fHACdBLAoWxJfZA94cC3F8
	yRtg8r4wAERAg6cQq/nIs+AstIHZALbti9g2vmEV6J4GocF4X2haCdH322ZWb2BvPCmO1fQHrcX
	OX15AdAHTmnIEboWG/xNnUM7T/ZCBbr2vpjUQKC4mrbrsv8ApZxLmLZdQ2zoJCO7f
X-Gm-Gg: AZFdTZfQe7Wp0M5Dui0tjj+DzEZYTWAEBY5mspPpVQPPTI3jr8T9cAf6UXD/zHtaHSu
	aZjv/roIAy03i9fTCIMGMBDrNTnqbTyFJje2TGTlQVjx9BPROW/O4mRgXuBfU0WrY3zjzH98LTp
	QitjZAsTbcyS//b9ObkiOtE0UkGpXGTVN4VZKGXaWYHq4JvxzGWoFE0QsxdUVZK0cPNL6oI47yM
	HRG6cT4fI7iA8rGy6nitdhucgH+clI1Tdgm6DXWbEGN5/c+1roilmJTAsQub/LdTasqtAl5QFo6
	rqrUojx7IlXMJ01giwV4hb2xiuVNnGqmLmyWiXylk8nTmLCs4x2LU/s2yORFPA45Ua36kNRHoFz
	DuMVqt9q/B+FwCSnhvDYeuroyXZZqo0+KHPNob0bBM69lN+cB9rHZNfc2KN18NaSQ4eiKjg==
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213748885a.2.1796825863716;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213741085a.2.1796825863013;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643cb3sm753076a12.19.2026.12.09.06.17.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <c582ba72-ba2d-42ff-b490-14307bf7ef9b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:17:37 +0100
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
Subject: Re: [PATCH v4 12/12] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b196309 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=G_JuVXCT-qYIM7piWUEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX7i7+0v0rDuyg
 sf4FkFrvirTl9Z2wGVkqgQOo2qt45c4Qrb1WheBZ3aeRpc22DNJOL/kpEuqRvAy7GzFF0ftb/TX
 3eSy4BzfXhCH69OVjvYvHE7r7CKofDE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX98qeEUA+ojFG
 FnXF8I32IAzN4oM8qyFIKMYT+rE4Q1JRUS0DMDT73bE/cysr5Syo+p187r/ka8Ev7/kc7ulX2x+
 AOaK0lViW7wd6YaTjqaZMLh0dE1kRYXzKZSH7OZ4G7w9duh2nPyRHp8dujAjbHqI1IJvCY4joTM
 dvaqtrZz5GdRE/7NNagpq6Y6CtSsOntyb1EwxvyPhyJAuqwWkNU6KS2w8gErT7QaGSBByllXne4
 24WmtbEJLH4wemCwhutg8QcsQxgmiID3EOYWAVRyC3NkHaRzGJdzoqL76Uar5s2M9xaUT4pMnlg
 7Sch6vZYpauBeKrgGe7qoXebsVsPm/hVHzJpG3i2CXgEsDIx/MpjytE/dBPx8GRhA6o5aFqRvWL
 ESfWdPRni84HNS1bRELhByfR6KGhdp534lfjsnUnshU6INzjYaSnBVRoVzfVcDWRGSOSn/DvPla
 u3IKQnn6750BfJCevZA==
X-Proofpoint-ORIG-GUID: F8L93G-GmlxgVMLCheMsRLezK13K1p8S
X-Proofpoint-GUID: F8L93G-GmlxgVMLCheMsRLezK13K1p8S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053

On 11/30/26 2:46 PM, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the compatible for now, and the rest is in
> halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---
> +++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
> @@ -0,0 +1,12 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "halliday-samsung-xrvst2.dtsi"
> +
> +/ {
> +	compatible = "samsung,xrvst2-rev22", "samsung,xrvst2", "qcom,halliday";

In case you need to resend for other reasons, 'model' is usually
kept together with compatible in the ultimate .dts file, as a
convention. Perhaps sticking a "(rev 22)" at the end could be
useful, up to you

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
