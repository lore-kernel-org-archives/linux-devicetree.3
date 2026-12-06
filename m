Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551861;
	b=AZKGJyCU6DoR5RTwvpTE5vgTMLxt4Q18lLSUT5S43iP7ABsviLLyXc2Vs5NLUSUfJ5ZX
	 FAag/JiaCi3NncWeKoH5GyhVQxVg11QZI0+Acu968iWVKoa0TmhF0IGtmkKxDCMz3In6k
	 sDBOm2ockog77yEowug54IagpW9O/2WnQot1mTKQSQkBGcMuIa5mx/Sf3xkQr8rpYfwup
	 VhWbOBu6CCT5wuU3i0RvwqnrUZoPRXrIXjtqoSKMPmO+G1tzJSv270OoYHnvYwxU0utUf
	 hhqop+0i4/xk8E/gGpcgapykdk0tPIC6yrbxFAPI4kIEKfOoleBOgJj8bzz6kW3ZTYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mDF3CKoP623bYAW2w0hflHZiwca00YCK+7Dk+MVVcqs=;
	b=YEoTfuQuL5Wh/Sh8bEe0tO5kfLLZWmoTkbHk+1Jh3XWe6Ai6VlTSsoE6WUGVjc5zUn6v
	 /+7Rl3h7aQHaaXrhmy5Ek+X6yLJVdOVD+unfJZDn5/PLaFzFHSGt4n4F5Ysti95e3svMD
	 wyu2pECNK5rNFqkupWDCzcKjC7COt5aBpKZC6o6xMf3CyhzOBYXIYpU+KpAG/Ts/xqYZh
	 zzmdwW/kf6nMblFHiIQzxujWsrrRSZQenaSdXq2vZ4Z+dAa4O9qQbm3z/OkTEc6tGKvYv
	 7HdzyHQDi2cYc2pascA6kYuHTvzt/CmpF+uQpoGS9mMlEkp/4oRoIjQ6k8+IpSwkc2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=in19SQRt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="I1/LYYZN";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32266606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 10:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32266606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=in19SQRt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I1/LYYZN
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66a9mq4079805
	for <devicetree@vger.kernel.org>; Sun, 6 Dec 2026 10:11:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=mDF3CKoP623bYAW2w0hflHZi
	wca00YCK+7Dk+MVVcqs=; b=in19SQRtiwmZgf+9qFS2LLrY2Fg5zrqe7+1+FijN
	9ULevhUbn/Ntslr5u9BDHKlbHRdfbbVFRKewyPYgWgwJCbWFPGNerpW9m93QIOAL
	LocAMGNBjWYOeIwrse77zVvmz4cj4DxtpR4IoVK4wBu83nsl1B8kdtQEz7Z3HBde
	xD0LlnPntXQ7R8mSFv87X11vTE1sU6F6hon49lIhAnherluqfGmUeH8D5gUdbd1o
	t5d4J70Yg+NS7RVr8GtQLnq5ZL1F7E6qRGO2zmgFc5H4R2bwEq1FBQV3nCIie1ZU
	7qkP1Gl/YIFgSzMwr5TCyeWzp/WoRouoHmUU9+W2tqsw7A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3a8g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 10:10:59 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d414ff1e9so41904461cf.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 02:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551859; x=1797156659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mDF3CKoP623bYAW2w0hflHZiwca00YCK+7Dk+MVVcqs=;
        b=I1/LYYZNTrmRUBtgTej0xdRjF8ehkK9uoBiN0ZSkqr02L8mFqJnq/bj94xMYYrdimo
         UQgrotd7K24Rk6gI3LBQlJ0iebvnJFd6kEvH3k5+zmSS1NVyaf4mnxfrY2gpmkj2HBj6
         I64CWnAg1qKIp9Vt6nKcQ28mZ5N7ncPSjSorua3jfGkDl1e2JGQtFa0jaWNoLiIPqCdt
         etBpWrygVCI+PcQ6otVUhz4mcolM9STGVEhGXzveh4hm89inQu1H52k5R95IAel2yBw7
         p8RxRCznNZiWDpfTbMGiiNDInL3wFEanQWIkiT5PqL+CV0lENwr8O9EW1AUtjcX35XAC
         d4JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551859; x=1797156659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDF3CKoP623bYAW2w0hflHZiwca00YCK+7Dk+MVVcqs=;
        b=wWAlTi1Na8UFBI/4mCzXSO9fil4ATBQUMeJPnLmPBPhztMMZcFnlPV7m9gtefE59EK
         0Qwf53jVZN5BX9jVUhr+DYwYFF7HHfW5GuGtVwRVQjUAfDZJsuEVFPluLY24KZHShOPF
         2PwxF8Pg6tDWj94s0qE/sSDUa7arW3HDIJoX0XV04jQq+jI0I2By2FqLMpvgenx0EowJ
         qPvOMkJNre3dL8c0wsWO/vRBb8syReHkFHJf58OPOue1a5E3bvidSBrgijrej9F4OhD7
         S0itDFSty5SVm+m3SUQrnfreI8m31zrwOQgRYyHsll5E80ysWMbYSZn/5Zct49YUpzYH
         GE9A==
X-Forwarded-Encrypted: i=1; AL+hErH6WLibfp0lCqmJrV1lU/EuSNzcQy/+bvwT2nbJElufR1R6aDwMq8CKJ0v3JfQfupwE2MoBm8apJEsc@vger.kernel.org
X-Gm-Message-State: APuU4Z+9mR9UQslrx/8l19igJMYkdcmhR/g8pIBfo4k4Ub5T0VyDP+RY
	qtVum4xB6wNVZwBKWGhQHemZnqkRIthTYGamz5yU0+XzXrinCDQqd4+hOkR67uuKiIsoPZdikh8
	oobvpU9S6hqhRqd5vrzk2Vpd5LiXCBqf4BW8cAVhqx8lRlu1Eu4Ud+fmn/z0IiIGb
X-Gm-Gg: AZFdTZepujcGfMMzCLA15SRs+IkpcfpxsD2rmbZnIP8EEO4sIxE2VDWFpp3aO2btCkD
	+WFxIiky5hwD0VJsx+Z1ME4GXmXPp9M9uisQP0PR0+53N/J3U8d4rUUn6seWg4kIsx7xr79x3Fq
	KQvYyLJy7cGvMMNFOk+/IbqUf9Ag+TI294RM9w+8qx1RsaGWmh41zrYk8OyncS9LKEwhMx7fLqj
	qpjTzMJdsncVTwxiMUwQ73O42ZFEdRQsLCk4vXa+MVZtJNK23dM6C1DDplfpoXgiOb5PI3HfkyJ
	5/NraMyoVQ5xsHF8yv4cuCHrx5GK8OtNetWKkLlOOCpl54AnZx0Xb+2BrYksRmuFPoOhz69Dgy4
	Y9gElnhGZ/uhXAY0AwZNrUohdovoX6zM1FbjyekpulMP5LSRZyhZKmTnV9gj/iYwPJzpjlr6A3l
	4SabdtEVJguEiYeUshh5L2aCKbEanFWLOjlSknFVJLf/EMRTS48Osvh8bGmmmn
X-Received: by 2002:ac8:5752:0:b0:55b:a8ca:b468 with SMTP id d75a77b69052e-55e38d66470mr102836921cf.52.1796551859310;
        Sun, 06 Dec 2026 02:10:59 -0800 (PST)
X-Received: by 2002:ac8:5752:0:b0:55b:a8ca:b468 with SMTP id d75a77b69052e-55e38d66470mr102836811cf.52.1796551858911;
        Sun, 06 Dec 2026 02:10:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39dac32f5sm45640e87.3.2026.12.06.02.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:10:57 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
Message-ID: <qz5ku4sw6tqmqigwcwohk7roajrcwbugo33eummvno2r4tnts7@aap5czd2um6p>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX15j3hj81rVL1
 nYGrMAe6jidjjh+IAfpFcwQ1A6N+HEqwxVBS7Qkax5/rzJoVkYTjxL25O5y/qQ/keKMpI0pzcEx
 bEIIa3zgkTCxOw3SCHkNjnt7M7dMiUo=
X-Proofpoint-ORIG-GUID: 7qnaUqAWZK5kXDIrLNGWFubIVkick1ZV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX+ghgK+Id0k3M
 gQ3SI6pDH37NlBSEghjbrJOAzheCPPQzqTFV2ceOUgAeSmhph49rKY9JMTN0NqKKUc5OEYN12za
 EU1cpseQxsuL+Q2oQTCaJ+Ju7dU3bD7y4HFaCVEki2/CaGEe/4bLc1uTdHJcRhkk7a+4hY0g3hm
 XiPF9f06mxC3NP9CDwlXbxsI69QxN3uePWuLmrSUrmJ6N8gJaGX8xRziQV4YRnR2EDgd6pgNCqb
 YA3onh6I/T4LG+1Jfhi/oWk6IXnqF7lHRgBwUybEaaJHVtAQXpuMOzoMXXEmxgUB9L9Cwx5LlXX
 Kar73IRplyvE29Qp3UhXeAcSTFQbKzTN7uILgDXeXaT2Hs7kH3UwIcMmbhysywhDfrtop+qCgvy
 7m5SFGQLHED13g5aLuCn+dWqKQhBDx7kis9fra1xK4QzDdB1nqk6zAfTWKt7ge3+iuPFlswlDho
 7EbnduvIKoZ4pb5pwVw==
X-Proofpoint-GUID: 7qnaUqAWZK5kXDIrLNGWFubIVkick1ZV
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b1534b3 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=mroxFQsm661iMlEVpzsA:9 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

On Thu, Dec 03, 2026 at 04:06:18PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Nord has two MDSS instances, each with two DP controllers. The IO
> start addresses for the first MDSS instance's DP controllers are
> already covered by the existing SA8775P descriptor table. Add the
> IO start addresses for the second MDSS instance's DP controller.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> index bc646d172abe..8b1b01af11cf 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -108,6 +108,8 @@ static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
>  	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
>  	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
>  	{ .io_start = 0x2215c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
> +	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
> +	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },

Keep it sorted, please.

>  	{}
>  };
>  
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
