Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222677;
	b=RsguB3aJml2ZhEm8AbnW1EEkAqciTgP8eB1lnAkhlfWkr1wzLqhBYEU0/qnccLeK0OfY
	 tSk/8LJxL8Aw5R7oQRLZEcvYhtjyNW1q5q3xeuoFYhD+wahnMm9fS+k+URSXJI5amOfZp
	 LG3qvFeJRm1AX18hi2s69bn9eSvCrnzzpyawuUTlWT6340fbJCDEsKHWdibCslW7JZkAO
	 16oSANEvOF3kfFNPtylnouZ3KZMIT024ZLNV0h76aTuJH7G/j610mIyJhuY66KY0wJfwi
	 VzHthFeK4kqdHHwiTL6UYesnIxkPQSWVJWZZrfocv3lPRTm29KcTtjL4DwEJ0NAIQkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
	b=Ch89Pt4DgbiD1rfWwsDT1SLaPL31HtzjUrCqzzzjVnDwLIYHmGi4ubNbRjLiXMeM2fxp
	 0RZIB5CBSaZpekiKwDA4+3Sb8wsoqleva4TFu1m9vsC7pZQP3neypRtuoszrLYCnBcTAq
	 TsyaqL+edXMz6Xwq0d3IW+kTEXLivcXDAXza8Twq1CaMJLUwtwmijASVVfbCtksiwYIdx
	 V9uEd9NNtTvUvs5S3+uGH+JGpyLzLvAiZ2nrgfUOeP5yIg2IalkBWD/LQhOTHSPPFclfV
	 yMVGKzoAyTUAGsds2oofk8yHMhHYJ2t5nTmukju5Zqv1GD76VCQVSBFgWeVvDj1FBNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Swxv6dkA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJ6f3ZLU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B1A606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9B1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Swxv6dkA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJ6f3ZLU
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1KLG776942
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:17:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ibGUq7MGpMtF7CYpm+tlt7Fg
	vrizsWQrS+6b8Mti7Ps=; b=Swxv6dkAF3nwDd2MMIahxYpm57JLa2Ziz+cnsxhu
	b6yIY6Q0BqOYw/LHh17vydhYzung3PUvv3gqKdsUdbZmXKfDD395C5pUb7Gjg72c
	2QVg+mBY0mMSL2VXOXYWcyBqdUvI+IM7p3VF18z4pIRtu3JPtNemcYhDDp08+hal
	vv8+Dtif2R6ZHLhVWP5KoWuLBrJgMTrIomzIp7iYB/y41g4YL8pf2ha6/yW3LsCl
	arcMyfP4pu8h3Aq9vv1gbg+aA3SXXLl0cDIM62S7HAJpagmOM8XDlJkwEHeEZm5g
	aV95mGrUWjPodYT71l06I2QZIbWGlGI87GbhanzpDnyX2A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v9a7e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:17:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso878182285a.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 10:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222675; x=1798827475; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
        b=CJ6f3ZLUdl/Zsf1aqYx+9C2suwFCHR6AegYzw+NH5aTvtTZhEb+SOdtzzLEUG6UFVm
         0RJeDIfEbNOKgON+XVaP88XzGp6NCmOtGibDtrFxXVl1s/clcc9XbwisFMt1vRAAvw58
         bFfkO3eP1k367/zBAmkOP9EyfrgVcwdrNquP0CbzEw1TlrHv91RRW1lI1HYRcb1ehXBc
         +gzIWgExz/2BZX1CCZGLPc1NRNJwqUxOInXQAt2KRAuZtoi8WifWF/QfKx2eg+r9MEab
         t3RDjinT+5SCMbHIe3CPCXWs6U105K8Ao8/Hl6rpi80p8J/Q7jtQHKETSQpzRZMF+DtD
         4YjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222675; x=1798827475;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
        b=SNweVYO4dHFLy3yPL19i5EUWamTfs2ZMcGFERZLpSQWscFlJ2V9t7KpREtRANpXFrP
         aNAxILsS00nbxJ6NzoZysbc0J97YgL3xSteU2Dxung3zdYVXCo9zfK1/YWhwhDFCJ9TL
         LmsZ+mkTB/a2HsbOEaJ/CO66AUPXt666dM7WSVMuF6rFFtheZ9e4HrEXvbuZi7RGpaP0
         7RrEyt6NfpZHRp8VVoiXu+JQPES15Aalz4QZ5NxnOTu5D/c00oauipcBuRr5aMKSJFY3
         B4UF23tZMUyph35ZZACGrSmKHTgppd7+gbv+u/xfGHfZXuTul5PDmF0UaBrZLM8m7vc9
         H5Qg==
X-Forwarded-Encrypted: i=1; AL+hErGkpChsJ7qMByGvr/14vD1AX2k24Mnb7vj+lB0usUDWnRkwJkszwNSsHQ7MzflNQh6cssxVbIKI6BG6@vger.kernel.org
X-Gm-Message-State: AB4q+uEVVxFlvFiTi8AV6fH01DGjcT7OhQcU53w4NE/JV//ZLHv8zb8l
	Q4hQkRTA96NZlU1arlGD33s5iRp4gREIC2VfhGL13zwE1+Ps5kR1pMNoPnoNOZHT8aHRAz8c9dc
	TDXAYHSjhvR8ftSQNRlPH3+njVsS6w2z2UfaJ8R5WVAnhTPQPDj3EC7U87MDJ8OUj
X-Gm-Gg: AZFdTZf8YDvhoihtPnVVM9h6rU6twfqBxXJm4/Ov1pLTTGhBt2zQaFSCZj8/0vT7E92
	Kvc4lixixRySAvOI8rCWxpIQMs2/M7w9AwBN0ITX2SllixeFqxZmF6SO5EbOgVVmctaSRswLZC5
	r3xnf3NnJJ4VGEmPZ42pR4nBxx2XJr3OLQjJiZuIvZHoflwXqdcGLYUbnAaqfckf9/3l/iRbFew
	wB36Aw1nlHbbu86E2gOrOqWel/Xkr5e8rAEVJ6y3zdelOE9mP6n4nuIWzJYjKo7/bGUkSTgXWPg
	c1xY7tac5PueQuwqQuDXIiRE/0VuMZ7OagmbD0J+sxGJrlnuiYRZ0961JCyi2pdaHA81vDoxr0M
	99OkMtuOaQE2XwUrtzDbanTHoOlgefXnDazv1zoLQolrKg+Xj1CeLLuNDoWMTRnL8pizytFl7+b
	ll8GaXokbVar5tOK7Xj0jfMfsq0MsCSHY9EKMASODhR9zQG7x3mQR2j2A/71W+e6hiWklHB532
X-Received: by 2002:a05:620a:430b:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9562d36e0b7mr1790303985a.76.1798222675147;
        Fri, 25 Dec 2026 10:17:55 -0800 (PST)
X-Received: by 2002:a05:620a:430b:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9562d36e0b7mr1790299385a.76.1798222674680;
        Fri, 25 Dec 2026 10:17:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm46779461fa.16.2026.12.25.10.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:17:52 -0800 (PST)
Date: Fri, 25 Dec 2026 20:17:50 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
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
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
Message-ID: <4lut2jhxecojshrkaxqzwpgzvwsdvapz5k2hetikxl5l3rn5ly@uhnwpw7iqsla>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
 <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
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
In-Reply-To: <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX0r/xiETbhJDH
 zJT1TbN7DGUHHWpXGeSqMRjkat0vJ07VtbKK+GeL//o1Mmj23eZIx9ucVxBIHR9jymERM15LzGL
 ffS7Qp0Ve/7EVQvl8uwgSfjmXHF/07A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX6CYHJd+GZrbK
 UaxSgPvAM0Stq0P6yK01OaCA64Aozt9mr7lmB25+WvUVAOb+Xpvhx7hEbKebDb4JLeP9tfdcvfR
 z9R3f3ft/qcYYw2bJxUM4scKzlDJCLM+yN6auO2Bhy6xd8JDejWBMF38pWMvJhQ1O1DPumY+eyJ
 NwJ54a2f8X4LjgU70QOsvrKfmozvxG9+A18PobqPT2qYdi6mKdVFW/wpuWfTwSEPbu6HzBBCeR3
 UOH6coVYtpRDEd6F/kATaH9/JNj0Ye/zvZRA/xCrbhqCUDznBoCBU7v3OY8U4agCXiXTD8PiQlD
 EZUgu9+5LIr5/+LfF3PNV7yD5ts5rnWJHASorgjkbz4MI2ND6nrzLHw6hDHWsKjCSOS1pCr0ql/
 nN0WLPKmXl6Eo9CD3Bqn2FuaMbZFc3oijZMllKHAmoSQSngpqIquk4/HI1zrH8DPR6netmfNf5i
 14DRsGPeyrDIXWPtxwg==
X-Proofpoint-GUID: Tog7_OiqWGrd3JTUneeh5iOxEQ7a0DWo
X-Authority-Analysis: v=2.4 cv=AsV7T+9P c=1 sm=1 tr=0 ts=6b2eb353 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=JtnVyXTW4uUqAZC1aK8A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: Tog7_OiqWGrd3JTUneeh5iOxEQ7a0DWo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Mon, Dec 21, 2026 at 10:21:54AM +0100, Konrad Dybcio wrote:
> On 12/21/26 10:21 AM, Konrad Dybcio wrote:
> > On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> >> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >>
> >> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> >> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> >> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> >> scales the rail, the top corner can ask for more than the regulator
> >> allows.
> >>
> >> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> >>
> >> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >> ---
> > 
> > This belongs in pro.dtsi instead
> 
> Oh hmm this is a spmi regulator.. perhaps we should just create
> msm8996-pm8996.dtsi like with glymur..

Or like msm8916-pm8916.

-- 
With best wishes
Dmitry
