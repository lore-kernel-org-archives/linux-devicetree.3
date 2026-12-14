Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255589;
	b=36dhr7xF1V06q7VyZS1KE2C7dGuOlLHOj2xQXes9sq9p1IidIUZp5tagl8yiSQYnR0nH
	 Zdsh/cYgBZJoiPbNxtoLaukCg0V9sPOWTVNx5qyrgLd4r6FdzAYz2hmjVOOxJuURqH54r
	 mBlC8Qmv64KMP1527VMyJPOHMeqg9jW+kAvILsHZrICpvBZaBzqzefrV0VGfFei+NBYtk
	 Lq5AZ5bWHDCgc1KTiCF2Im34s6v+kuSMmuC6UC4LO89vJpBEOHce01q1BkoJMy19GaLdk
	 abqb2hcPuUeQH9QYTcel2BAUGKllW5ECvzBiDoq2lf4flAqIZdCeqaJS39L/qiIgl7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=;
	b=bdK19V/O8xlCzBNsb/R2B8PjuN+l6pRyJ1p5A2yDynEvH84qUscS3L2KdZZS6ZC2o11h
	 LxuscbDpiS+flrw/Utco3wQOOIAKJvtMFsqRxrewtO0k0m5zDB0l1eR7I+a6RP0ATpJF/
	 iPPq0kwQ9iq+5nGsReXf+MYUOKmLu9Pa2F1YJXGvonzl/0T6q28meFtQunV1hWKSqySKD
	 kt0+iHUEnh1ZoiQtkZdmQKVcwTihk5Z6PGXbwFWLoQZrzPoU7v5teRVBn96ghF4cxpEYq
	 BqT8v/CWCQnpKgscThM5p9vi5CyIMP89INF4XhEid6rFbR4PZf9itD+CIn0sfl1zkDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBhSqA0X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZuV32mi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D37606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D37606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBhSqA0X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZuV32mi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHHsk039039
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:39:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=; b=hBhSqA0XIWXY2KHd
	R/Yt0mhzbF8sf3mDWoFMDZvHhy9TBsbustk00gCLjsAb+syDdG9rSwjWP+pbhu/C
	ns58hhul/b2f0fpE4/c3I78aKtQ/BMmVxzRPeAexiiBLbjUUEESfFRMhYSKPJEUy
	FTUXpy/si1qr7Zkwl9i0LLpxTZXH+G2SPLwifX5+3p49H+1KuJtiPey81fuiO+Om
	pIaeKkqfnuqnnCOX5TAe4zAr2+ULO8foKp5VPTWGgzwPRJBsW02BjlxdhnumQcNR
	DaeMfRw7xPOz0MVLyZ7qbFUwo7XINoYzkM++mSpmmVDZwcJnMdULRXXQg5dGmyCm
	1z8Zow==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2h1dg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:39:47 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso5358991cf.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255587; x=1797860387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=;
        b=KZuV32min0pAKdZkgya9Kn1+zMHctO7AkF+c8EIDQk3nle38HzcHHScevoNkXfmRW4
         A3skFHEdUUJvPEBOZmuj6tCAyJS/pFukdjidLkWgHop1y/UWis9OllnDDKFZS8LqquHE
         KKVY1pE/0fnvDHH0wFl+VuPJSslU9Q9Clz30lHdqyqa9flxKm4VJNbWGamfjHKdztYSF
         bO2lD39rDNwD5XfWRm/5S+0QZwyyqnR79Q3VPL/Qpik9DX9dUoz7xZb6jRgCrMmed/aE
         0TojWJLOqLGqiZ69oqj7Z4Uv8pExoik1NXDiEZrTl9dGaaquJ419RbQfEI7dCpPLq/oZ
         VzNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255587; x=1797860387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=;
        b=DCZdsnKzCRCpCLnuwRk6BipUY1k6ioNodRPBHnoSl6Lnc42EVxmeyd4O1susQYKqp5
         x/MbOn4Yfhy9AUqij9yAExUtUpUExfsQlSBo5vgBS0ZDkt1kLg5pb86rO53AiirOn1kL
         dyFt+X3DMDbsdNNkAQfXX1sr1NXn+88iUxjI9LG+Rdmv8IoV3VF4Sg3OJ1Bj7U7/HIMo
         aymE/+wr2YrIp3Exy61N8HFVXxtvHmNJZ9xEqhEAXzmNPZg0MIBn4AuJA5F0NlATrhnJ
         cadqi+mgrmNAE9xDaUWxpsWQTcarn6QEsSHIyh01I54kgcADVpeU1MrC+UELP9sWqhRL
         9jww==
X-Forwarded-Encrypted: i=1; AL+hErFMsn3XKGUIheElzv1SXsSnZ2siGzLo2+0hR1V//9gjhCPf0JKsNL54LeCxGnBP8O08u5YYmIrX2+v8@vger.kernel.org
X-Gm-Message-State: APuU4Z9+uC66XZlrQaY4/D/90SdhmUuV566esWpJj6z4HqPyvHfa8FrL
	XDozlv/qWHmc/zkTMBR9KyI9pNISbn3uCJaCZOiT9j/hEDkDhccyuVdTj1ugyEWslKVg9lsP0wb
	Hn4aUgnMvpRCJhIuDIcV8wL68a/ZHl69DT4WHeuHBsozqGqB24EfoWiFpvTFHxSch
X-Gm-Gg: AZFdTZcCurthcL4rji/GuHagHV8PMq3qwDhh1zGmw6JSoe/DAbZX0aClfGtkGgZs5ud
	4IkrIBsCnQcY4d3SC5QdD0XDX90mR8fbmTWf9QHl2yMdF2dEBt/zpeZTVEW2ueYZjBGbGUg048J
	ZXqegNsyswYjjAmGTrSibiFlSJggVoxBfbrTtkb6lbcSZ0iHUHGZ7FLBi7sdchZmScLKLkiEWg+
	iUG63s3HtIb8ce/8a5tt5URzzioKL7xdBXLZFIxKQyL0/yd6qj1edwMDelirXEt35NXbbfJTYax
	M8W+7HdGIBaej7k2GWGKJ456qv8RYMRYlIM4Tt8UoytfzrN7lKGw5pbv4I5CltNc8kQu+hW7sPb
	oetaEgUhXU/MQI5Ma5sjBYQ/zv+guElGErOwvPqq7g2/Kpk20fJpgbyBT7evCtn0uN+H70ag=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr176523311cf.4.1797255586889;
        Mon, 14 Dec 2026 05:39:46 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr176522691cf.4.1797255586191;
        Mon, 14 Dec 2026 05:39:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9e0csm2054431a12.5.2026.12.14.05.39.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:39:45 -0800 (PST)
Message-ID: <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:39:41 +0100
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
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1ff1a3 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ILMF8DMdDITuNzN3PyAA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: Zv6eceXmVvF8UBl8dNoY6B3xb5erAGTJ
X-Proofpoint-GUID: Zv6eceXmVvF8UBl8dNoY6B3xb5erAGTJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfXyokrgCo1rBtt
 c7aLxOFJvqCuxgIWgJhh9YnsnoRIvjjoKIs/K4uxIV9hXidmUP3zpv9/mvlMTHPMMuSkEuVBAVa
 TZCWTnwA/qsvgb7r36cpookzkqqj8D9T9UoBQ3uq8xkSJX86Q9NR3Jx7sapspMEbNmQxsbKvjN+
 yIyS4TjfRdaQl26jf2Li0eAgN+5nxGykeRXgaUHhQNGPDf8mtCo23Xh4VpmIEqzaatnDDvnK1zb
 gHVqAPH7YOhWQQI60T1LBOrQGDPdzKHycAKoaTDlnhAXlqB4+TVxP4O35RByYB3aAOSKHN8bOtw
 YRl94UPJYen0Ib8J5L8L0zas5LUJzOrsLoIvCE8pT8jX8Tya2Jv9klCV+ICKQfPPHEDp8BYtaJM
 GOIasivu4ciWM+OadJDrEF9qTsNNAI8PV19+yeZVg/MGzYDQdnjQuLZZbjzFNgARq1pDaVHzKzs
 vhpfQPVgQQSuk065WmA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX3nop7o5swrGD
 mlPgdNZM+99+xy6iuqSq/m3+xRKh01PZ9tBWwqnxUBnPw8qz9sXzRZmWfo9hpVxDyHvv9a65Jdw
 8pm+DiZjt8StG+pSX/7keiWd7Df7bjQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053

On 12/7/26 6:00 AM, Krzysztof Kozlowski wrote:
> Allow scaling the domain rails with PM OPP, which uses the pixclock
> ("extp").  This allows proper votes depending on requested HDMI pixel
> rate.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/hdmi/hdmi.c        | 12 ++++++++++++
>  drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 10 +++++++---
>  2 files changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
> index 6c41d064b440..ca3966b17a53 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
> @@ -366,6 +366,18 @@ static int msm_hdmi_dev_probe(struct platform_device *pdev)
>  		goto err_put_bridge;
>  	}
>  
> +	if (hdmi->extp_clk) {
> +		ret = devm_pm_opp_set_clkname(dev, "extp");
> +		if (ret)
> +			goto err_put_bridge;
> +	}
> +
> +	ret = devm_pm_opp_of_add_table(dev);
> +	if (ret && ret != -ENODEV) {
> +		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");

ret =

[...]

> @@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
>  
>  	if (hdmi->extp_clk) {
>  		DBG("pixclock: %lu", hdmi->pixclock);
> -		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
> +
> +		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>  		if (ret)
> -			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
> +			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);

If this fails, we shouldn't continue

>  
>  		ret = clk_prepare_enable(hdmi->extp_clk);
>  		if (ret) {
> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>  
> -	if (hdmi->extp_clk)
> +	if (hdmi->extp_clk) {
>  		clk_disable_unprepare(hdmi->extp_clk);
> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
> +	}

Can we keep the clock lifetimes bound to the runtime pm state?

Konrad
