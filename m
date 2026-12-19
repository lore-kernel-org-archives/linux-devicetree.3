Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679154;
	b=pv07A4UspjL7hDneytBbk1jFDLonYHSzI2j9GpgG8+ZZ8FtzzkcOV806KzzLsiGmxxkE
	 IJR6fSxp/brgZiUxJz0NIQQfEtIoBpyL4GqyQBPF8kn+Qxx4GkAwtW7WJRpRcUiJVyJzr
	 7/pnS1/qaI/VQ34OgVjEaGk4ee8gDj97F2mhpAs5zvTvYOK/Fo6/ysDUvWJKlJw5N+k0S
	 oYWZdgFlIdms4W0cZkP4FoiiVs8REZId2T5hIEXPy+b9kc1juGWSqAMWOPq0DCuxMGURD
	 1KCObpIYXARZTdr/kCKqAzU70F7Lh3CkUeVZ54hZqV2Bs2j8kSwnlhk4crj6DbeYqlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
	b=aA2uwNhNelPpe7f3cyKahdt26wQUnpLK6RHHfhewfHnUgp+hrnaLik+ZuJLcPxDqq1Wy
	 U7aa3waKK26/Yjqha6COMLykP3GyOF98YE0+qrk7nKr118W1ETAOOGiDz9mv0S9W8UXNU
	 AcErS31OIokza/7zR3rv4fWBdvZLqHWKa/M+sO1t5WaL85hM4MKfMaRKMPzdnd1NKeunt
	 +ojonYdpVM9HGcoCTfjTraMEfBYqovJTlnxtczTiEff/RPLq5dYl2OLo22EAdesj3Z85P
	 WDwc+P5NSbyBRAOumlHVGMsWEnuNW3eokB5bR8yrivkexqqVO5jZJ8QT93IfRFpnuHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STXh0im+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3mg7f4T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6394D606A337
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6394D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STXh0im+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3mg7f4T
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uSOx3008051
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:19:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8zdYCNymRG8+csWuN/eiLPDS
	YNhymLaA5GxguSDXOMQ=; b=STXh0im+q1Ix2wdWKNcWXr5OMDTk7FEnVytRlABd
	VEyFEURDJL5TdRHnv2XlUBihYIGYyI7jaiXtwEDylhYnlhPgWQ+wY0bHhetf01r4
	gPqcXVbGyIIGGGXyrjiRMqhw4wAhiN9GeXAYkRMMB48WZIJ3jBAbXN8ZzsVbz8YU
	XAAKnLnEnVDazKYGM4HnriaaQyiOqfHieeK9mjZZhZy0B4VmTwTmWfFe+XDyLXCA
	GowS2RMWG5Ig86DrQ+qzNdrQki8YLe+b2dOArkGb4vIXt2EfhHqceCi4ViRMxuF7
	BDQ4Mw2P4zrQ0h0CsPI1OXFPz9fd/5tTFh+msfCCJFK0Rw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rjmq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:19:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c91069873so589226385a.2
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679152; x=1798283952; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
        b=N3mg7f4TB88Cr6Z7RZUv9EeE+U6hLiJX5x4oZDU2VdU/p4XyREMeAfQedGtCMHkdhX
         Ojp5an6DPMsWY6ZiEL5OzcTaKIXwwlOgCz9O7Vr8H4RUlgWnWsmVAT9Kg80U6wTS1S+G
         6VAKcaMWwF62H5KhglzcwFB4VQMgaG02HPX26KS+XTUTJT0Pr1YCKYCOMkvQw+bSiEUT
         W/W+WuNgpjEnA2jc5G05zBlBrFXUDeHdRECZ+Vo9yuNpwjCtOEKOy/lxidyAdikrQs8y
         vFSc5virL3lAvI9fYPT8pKWtKgWTwbja9CBclvmPkDe1Ma3nQZZlT678xlLPSss8PQNk
         E+BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679152; x=1798283952;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
        b=MoxnBei9O47uTvS5IbWQLKyUCVP2unftV2QpHCSebNsG3gaMCuvgx7mNjzJul9XERJ
         aODrSt/IJwwFJRha31UIRIDf7j5te5DQH5ifuU3JeO6tD26HVgtN8YC4bfmZTwmv860F
         qw1LfilYnuuV5Prrixo36mAp7y2T1vg9FhB/Ot63zrJnABOwgwQiJWgrrU+uIz04pIvW
         LHuRvt72RnLGlJ+HBShtco8EZm9rTVLm9FZkNcjXaXy0fXtLSny3h/IBdO/7Rxlirb1r
         3gaa+V97/Pgcz1CVRBM1UVR+hRhld8tNNXCC33DtbTtZ9wzoZEnCcRMEmbZAXn7Ojw6q
         gvvQ==
X-Forwarded-Encrypted: i=1; AL+hErG4uGmg3mENAn2yhCv2JWIPsovHuq1hT6kJFzjAzUyrq9qMG5o73hRcH7hzYcfBZjAdhcZg3MulhhTN@vger.kernel.org
X-Gm-Message-State: AB4q+uGrgdeEYxeZA1RnbuVxYEwRJfTAwrfCHsKGtWYbOLee1Fgsgsbi
	UqLRS1JjNuKPV4GH19JtOEZf82CsgBpXrU7E/4GiqIYHpNknah08+m6hjmnMnRaA9mdbGYJ28HP
	qd07QhKeMfoEFrVpUV9DEzyx6PH+Ic1l3dgaORCIm6xnQl00WHowLgj501LN1oeSk
X-Gm-Gg: AZFdTZdgiZwGSu0z5W8BEmvIqdrDDNvz2zXXZrc3r/5PqZoBAj66/ZG7wIWshj0Dfsj
	XhjvygM7kM95zZRAU2c5DrjdfKJatBleBEnt+7WoR0i0lwh4VP3qmcNAx+9+2+WhIrCe6pGDbmR
	xkC7FoYsHL1TG3R7tGrl72imPfXVJG3wmiZ6kfSVmLhTmZz3FSbPPhzHzEU+Hc6a1g5ViNPMbX+
	4OP+5KDdmvp0+vPRjRMOzMbuwezXAWHVXsaDldiVuhoSR0Bun56GqGQ7i2XvX0PrpD7E0DDnubI
	6913vTD7e/iNfzv4Y3GbTkR/8+zIpcyZoWDNRLQ8nbnqT1/4MQ4edfVg0MeepSUMUUR//v1Pd9B
	yqe2AhDSZDLpU3fd4pii8GrEPnNw52IGjOjS+HzKdGDhq3WrdN4b7CLXy36RsmJfBeoRf/WQ7mF
	Rr9ICJ0AFdSbRM8N+2+REhoXfet7S/qjNEViLhqoZnqSvADRmUyF6nvw3/Co+mJ1+vHla1pDUJ
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id af79cd13be357-951dc72b461mr242063485a.13.1797679152489;
        Sat, 19 Dec 2026 03:19:12 -0800 (PST)
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id af79cd13be357-951dc72b461mr242056285a.13.1797679151923;
        Sat, 19 Dec 2026 03:19:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm313327e87.6.2026.12.19.03.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:19:10 -0800 (PST)
Date: Sat, 19 Dec 2026 13:19:08 +0200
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
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
Message-ID: <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
 <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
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
In-Reply-To: <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXyMn/Kpi99wKb
 SbpNTYA76KgcX6Sx8nNI7Q3uUaIqUC9uw7RCoP9LmF+REHNgFEKLEaQc+lsik7p/OLxnPXADPcZ
 CisuPCQpZUrP0ZTQpARnABVbZSOsKkg=
X-Proofpoint-GUID: m5mQUvs6R9ZtXS5A7dz2-iFtoHSJif7L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX9mk4TOm/DUxL
 gjj0JV3iu5rHmjRpq/xVYEI6kOAnHC0KYSxYg4Y/X9lHuwb/TTwGTIUc6KnBbMb46YWe8d/VZpr
 x1FG9mZMNXN6qOSq1rZfbTn+OYFxN2/IWy0mwhhspOoDvoS4e0YwGeG2EZkxX4Q6Q1qsycdaN82
 wq9Hg+Y6UjRWvPfhE2S5//Z0f0eQ8SOub1er2JaV34NSWKObG1nc+WV2mCA1h4bzkzBsdvkHc+j
 Tk4BG1BzGmiVvnBeshHTCkenZLueQXbx8OFzIu/rLEK5WIuTwaaC3/UNVyN8U8YB55A2qwxM1us
 xRwXYCLxMzo2B5rtaHNrwT1Ye8Okcv5W9xnNbpq2ptNwPYwUpAi2WuP7wjJidESk7f18McPibpL
 4CRXPTk6iPI1AZQXC/a65guOUg+bjOkUKTBcQrEgW/4wiVx+5eEgkK1R3I9NjeH72GNfOZmDmeO
 itn0i7VHtPUd4GGsrWw==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266831 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=b6oOg5BEd1VyfTopL0gA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: m5mQUvs6R9ZtXS5A7dz2-iFtoHSJif7L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

On Sat, Dec 19, 2026 at 11:52:18AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > Drivers can read the SoC ID from SMEM, but not its version, even though
> > some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
> 
> I believe 3.0 is pre-relase and we can drop this

I didn't really care about v1/v2, but I don't remember if v3.0 was
something used in wild or not.

-- 
With best wishes
Dmitry
