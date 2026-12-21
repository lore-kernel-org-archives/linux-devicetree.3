Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844164;
	b=TxdcG4nHbuSzIkVVzepo1YtfzYQ3ESkuTpfj7CBSNsBaAZtW1CjWP6BJ6svKd+phvcKf
	 zhnYaIigU34zPjIGcN/znQM2gFclTm6+wtSZhfKEq6t4cSJOV4V8FFuD0JIExYEAxbSPj
	 XrOWbK3JFlZPfta0J8gmyysUNWkCRQ1lU6qHqDdHjiZXva9ZcGROav7dQ1Y0M3rjysdrB
	 I1grSqyNloxOJKYwpB+Zmf4NzrtKeFSf4kJJxGxRkohXh3f52rejVYtHJGLBai5bl5HoP
	 EQoj8M8punTDZUtw6mZDWIfxUAWNcX5EgTZ6IlvIV2UDz5x0734uNl+VC1koHZxVP8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
	b=mZ1vE2WDLO3m9+gOTkUcvKh3BXMBQJ2OwRUPtZ5ZVWsDvbIzXOU93Meu1xBn3AUi51Sm
	 G955bWxTImslEIbWcp4v3vhifIcUdNx7Imks/bxRy936NFzxflVbs8MQZrO1psvx2p98c
	 /A3xbOJ6RlpphwQrmUB+ivIAMI1QQY3RvSQZuMWNmUS9t1rSSKOphv1VaUblCI5pqi1a8
	 1QEbZ8sizbiHXHhwc8Jjqb5BxhDzUwz2+cs6zUd9HYmV9rJke1eac2jT7T2aAHzFC2Xlu
	 e+WoHE+IDg78DoLPMC5pqyq2hcDUy9xiuvahvAICLNEgy8WmmYMRQY2q9xsu9nh/iuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADvooeaI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqtgWMEd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6568D606A337
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6568D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADvooeaI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqtgWMEd
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pAFd3784780
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:09:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=; b=ADvooeaIWAIgOsOm
	C5yJppd5HWqlwrxvkVr2ylIHOjW7pa7MjMTUjE++3juP67fR3YbugDJ9Xrgmcrgi
	gOgIJ2vZdOazQ4LcHbb2jX2dUQTNgW3PgAZHX5tyfnkj8/2ke6THJFklB2gYVDMo
	D6mXWRZpnAuUqNtghRjV8MEPagzjhGARyVmsYIy9wxPDfng7X7q2P/rVyZsdvgHL
	TamBnxFqmYmpwvSzN4Q2vnAVX1/sH9+85xZHTDTovrNEs1qbxsLIBIKsYFhLzcnO
	u60dxCChtty8+QhlzA71EZrvaWXaUMO8rzvlT/XnHLHGVIDYZRSVUV36Ih9g1NPb
	NGWoBw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2agh6b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:09:22 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5608667b2e2so689231cf.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844162; x=1798448962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
        b=kqtgWMEds4IsStQT3SMoZUjffmiZGJYFcSsWg42vx/DD4L1Uwh0EPTlA3Ie6x13dl6
         owR306bejx06D5dfWQDw/3+OvanfFrM4/5C5smVCp+QlLa4R5jan14QZiLA82I93y9J+
         S6kC+iJGgFCkCoixvXrlQ7LbfIwy7s7+pUWQRHnsFlgXDc1D+x550ONHGmj31b+J5UZZ
         byu//bGw6mJhTWhu/oYdex/xzY/tiWd0V6jEu9YN9HjyPEkgSI34V/6apfSL7g9HHFPY
         b6k2zhF1YZmDa1bYmWX7ml0M5n4VuDfHoZ4A5ggIKgMAiUfyVJ+YAbj1XVK3ma69rXfk
         4Uag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844162; x=1798448962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
        b=ruNwqoabubRdiC51ZEvC8c+ZrEYapPAOBgIWYGFikVHN4nZYm418dlBAWqaILJc2OJ
         nBFRmA/6gZlV2WwHHNNOX541/R76zZZpWEFz59GN9EPIAKnil3MHeQXdy2a6wBoxHGfJ
         UgR3+4MHocKD06D2jX2XZmM7fqHbBemHhSgCEbDW9vdZufJQmeZBu3L34lrlTxV3WqB7
         VzbMGon0z1foVhdMvX8mBgXXKeUStkC1C2EdJM8DRAA7fQ+B8SjmOrwlxeUjp4W313+0
         +SIpTsQCWwd3Nm3mxVvC/k6XPLQ+gvlbivCq5uGt7zQuVXdz0PADGxfiHAc5Rl6sqqHB
         oqag==
X-Forwarded-Encrypted: i=1; AL+hErGOVv6Nd+SkhfCAIfVkwcCljcWtOnXugWH0ogmtrZEnetgvVvVVM+/Uq93+LXgsmYh1EnWYz55rEuon@vger.kernel.org
X-Gm-Message-State: AB4q+uFTGQNDG9AetjpjarpPukThyLyjghjtbRX39gpL6azsEy+sJkic
	jyXT8yGcqAIhPghLEDT8CtHXaUxG8B8S+L7ieseRRxigC+md9fjEKedsQsqxWLZR9KWjmVq2Kxp
	tbnWqpZZngobN0eJmgWwRhMGrYp48qVSuE7rVb1VQb5oShVM0mRdaoAqjjpbtaPZp
X-Gm-Gg: AZFdTZfFeqYNwJ78hucAsXj36iVBrNwwADtfkhCGZddkxdVPPEADlz36zglp/pP4phQ
	eh0tV9UIyObt+pHthGeJoHl1Lnsvq3arN6bzpkyEwgiKdfA4knGj5Tg3wmMu550STlY//vtSBZQ
	TXpDxeeNtl5DL7qVemUdnG29vaBc1qf+SqrfXmESBEgp7gkQzHdU8p9qu8SxaoPpsszDphNJWc4
	nmIW0ZJ+sTfFKXRViOimAZwUPEtyKS3Y2Ih80oKwNoEVMGwHpI7aV4O7kIBbeHse/3dp/zygsi0
	1miBuny8ncXF3PDkhVoEK+gj8sU4DmcAn2/qQUSBTCdZxNPkDmWiAFSv1vLuZ6qhyBNBFpAsS79
	dMiY2v+Dz3lXP8AfdM1d3tcgCwyGeJYY/PMaucef/AJIm1LbYxuyDW9kbTDfARstZXV3Ar40SBq
	KADyrVBA==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123433531cf.0.1797844161757;
        Mon, 21 Dec 2026 01:09:21 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123432831cf.0.1797844161120;
        Mon, 21 Dec 2026 01:09:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm159221366b.1.2026.12.21.01.09.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:09:20 -0800 (PST)
Message-ID: <6ee4d8fe-b45e-44c1-83d3-98859ba63ead@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:09:14 +0100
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
Subject: Re: [PATCH v16 55/70] arm64: dts: qcom: msm8996pro: read the GPU
 speed bin from its own fuse
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX+NFO3AJvM5VD
 RCJHVrT462xhrgCHNNQjRH19GJ9QscetJSvlM4Ul+FkXiJAxcGnhgRCHp/Z7AOfXha0Sag7X6EN
 pIQj/wuMzRR9/Spobqm2HXyrybK8HtE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX0x2fB7ynY0Qj
 RCT/eBOHKZpVVScx4ptodonZVStlAhs/5mVtR5yRn6kugwcDZmp/ISn5gxxVJmtI/ZiWxfxwLnr
 xXXY22rU9jVrvHd8q7XVgHcdPWrjv9RoieLSI8A18bNkEhtJHWR70koNJRkMebpTktwYx/bufJh
 iITNkq6aBSDztKq4yWVXNnL2q4s/mlMziloAW0Ij0V0MVcQBy7MCiZLyKgNRQeplpjkCcEHIF34
 0IiIZIWaWrx4O89xhuO0C3v/XW6fSltJNjaI5xoCqCDY+bBbiMTYCx8dRtiWbWBhrB7HPCjUF4z
 CiEn4uLl1KxcC9P0FdruwXZUYB6FEHDQrEpzP4OQWgMltsk/jNxxj8kXBfbUzy2EyBRhIH9RanT
 cXQ+2iff2ToOVI+6GDVWqLMo75CM+Q3ZcU7uHRe2OmnU9TM2d8tF0gtpqVFRifrXdY5N2xTZ+8r
 zI9G4pahtuEH7n46mlQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28ecc2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ZBW92e6TXgLlkU1uR4kA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: H6Szk8PcvTN6iy7XIfzzJLVCehoNdXvj
X-Proofpoint-ORIG-GUID: H6Szk8PcvTN6iy7XIfzzJLVCehoNdXvj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The MSM8996 Pro GPU OPP table is filtered by the speed bin read from
> the MSM8996 GPU fuse at 0x133, but MSM8996 Pro fuses the GPU speed bin
> separately, in bits 4 and 5 of 0x13f, which is where the vendor kernel
> reads it from. The value at 0x133 is the CPU speed bin, so a part whose
> CPU and GPU bins differ gets the wrong set of GPU frequencies.
> 
> Describe the MSM8996 Pro GPU speed bin fuse and use it for the GPU.
> 
> Fixes: 1ae55caf9e93 ("arm64: dts: qcom: msm8996pro: expand Adreno OPP table")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
