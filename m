Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633283;
	b=QIx0t55hsanKaBnVkRLFDU4QhQX69Au3TtKUFYhxT524M1ZQxwXd5YN6rsXMkggvNkJp
	 cUKq71npOv9EcrUa2esrQ64xDIO+hHcxQPaC639dqfmPhzDtF4E9hmYQGS9twdr1XDtaq
	 NuUAadz+G4JolagDkpOSkcwZroppQdlodoBgRjj6/6DhwTbHBqWYDBfYz+0+Qe3ROpxkf
	 D58WW2gFFc/08RQcMCNWGJrRq3psBuxzkK4WpIDcASPsYGJNIm6Y3AXMG2GLRfFIXC4Ld
	 8JLiUqPSWIQKHDa+R6n6ZzHe+KyiFq+zdDMyiychoGrp0Vf5If3rPLYDJU/Y+IvlByw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=;
	b=melLlgGJgbhzLIzSUlcIriodkgM82NHWKa84eFz2G4IQvd6Vp+ut4pbfdrWDbVZAwQg7
	 41HSQ7cowP4h3bzoJsc2/GYW14/e1Hnt+e/iyfRYCpt8UallP49e5E3M6XS+obMgYOV+B
	 5yAS+mz6eA+D2PYb7bpF0WfFQEN+lkKeAJmot5tp5nUmsFC/GpUg62vk4wDFymTyVmURS
	 7S26T4pq9yrOnLC7VkQeQ+74EKOEUwzSJ2w9yAseAmuzIRNqg7Bj8QtGFzgSjaE3NgaHH
	 M5SEEBh/5QkK2Q6eARPUuKeniKqaOwFXTz/fufEkjhMxUJGF6rcAIrKLHhWpkoTAoLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HZirtcz+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZxZ3y3l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5DA606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HZirtcz+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZxZ3y3l
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k7dp2322184
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 08:48:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=; b=HZirtcz+b1o4cjWr
	m2RPE6PVcbIKEnpAjKXRJf9x/e4GMHWZS35F7hzmBAlruhdwJcR0udaDQVMAJHl/
	Yf6Ng14pEp8AGWJHAqTNY1RPMklJR20qEndwmrnz/u/ppoDUpcJGePgTDTrQ7lb4
	LRzm7hLh+p+WQF19VhSks6DafcxZfm2nCeNGueqC9fP1726D+YcRKL3v6lMQKXQe
	2XYJ5akqC8yAAYX/iDNJxjBY1/EI1zHYZBkdoR1caIWnG/auGUnnJzbPquN7emAa
	44UQIpAzmImVmxvmxGcNky7tuPG9ma0nwkhVT/VbvRHKU6awAfpM7TUi/Dg/1j4g
	cFrI0A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs6k1m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:48:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso2723782a91.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796633281; x=1797238081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=;
        b=ZZxZ3y3l6KG3lrbvcYJTmWPYgXtg/N/hxg5q6Kq8jaE450rn1RR4F7IOZE59yjsbxo
         1bWt1lZ+xzIhVkR8N1n9Cp+ir7TXiU3F4keILlXakx9MTc7uLgXs6EiJjbQnfYD3JNBZ
         nWm4FdjVhtIVjrVFydTl1fzLCOCRa/GBfA/BhNSgUXAB53s9kmmxk1vwerxlep1HoYEu
         AC7A7C1JXqH4igmU6Zf9OnPwAGJzwcD9e9ZYpN0r/h8MC02ag9blikT8eJGIVSxwhP3l
         rTxaKAqEb7gvaQHlcfKam52Z6ziyQdCU/WGet5wgv84ft53A3EEgUDqo44744hoCsuWe
         X45w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633281; x=1797238081;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=;
        b=idzCInNGg3awiYE3V5w6wcO/1qXmhV2EP9kgW4LBBfvogd3nBSpNkQ7MY8lgPmcNc6
         2IQBxewp55WPTy0pcS3AlBE1NyZMS/63SNaJfdLhww7EwPVz8yL4yRxrT8Rw9oiEZlR6
         TbUrJq3WYK3esXsgpp7eDSBs7EH/cs4+09AwoBDt9FKl2PbVaH2lZ4i77jNb0fDEL8jQ
         HLiL6XYg6I193Vl4piO2ySM97aMj7hkigOc3lGLn+iQ54Jb+HoYrIg0QOrnqgNpgg4DG
         DhpZkt49EBfexB9UpgJ+i/t5hKCTgfzEIIZkeR3BKOLHdiYJ1Z7XLx2abc4iUct4ANCL
         EcBA==
X-Forwarded-Encrypted: i=1; AL+hErG1GH1YYB69sVrdheqXYNFwatUTb5PGSnbuyqlq+W4TaifNHWZ6pr/ywOmkBesKFH8T1vndU7JHMh3A@vger.kernel.org
X-Gm-Message-State: AB4q+uHo3nH3ilgCrHtHIWj2VKnwxJfyIvPwJJ3scpeeSJM1QHQfNC6y
	FFNOuqH+Xa2Q/M1idMg5wfnJy0I/V+DSuHC/lskOs5vtChXNCTpY209dobMV6+zA5gprObg8C0B
	/wT/2Sa3p5HfYxuMHaxCeLPDChdDjhPJWJN7UmknS24e+W46fhUU/uiZSEwMh2qsp
X-Gm-Gg: AZFdTZf5HnrMILG2PniI5CZlb7i8htR6Cz4+86qBrHnNwJXiqeInXSvUMr1T5Dga2PT
	6oRh+aNcp2QvLTrZlaw48m18LhNtvn8+oJPywh1JFq9G/vwdSnsKtJqlEVpiBm9Mifrhuzr7yKc
	JkmxRI0L3Ih2oSFCDBpP2KL5wSnkkx26nIodOg8XGJW7hT8RMTO7A9oAl69CbdYLrkuZP35lVo/
	H+FGCV0+mqVLEeff5rynL5stMMIpqf4ciM0Eci/oY1RAw/SMrhkRpJ8IiNM2cYeyOSTUaxgNQ26
	MOu2ZZDCbIHDVmxQXbMKPlzlaLzsUz1Lh/TMWASLmeP69m/gkLwDnfKI72LNk84h8bwTcRLsedK
	SXu2ryVnEBJZhrz161L5JtebYIAt0CGjOriVVnjT6yDEdxFIW+gGIHFyiVinlKFiuJu/xOXWDqR
	w2pt0GacwLg1YZ6FQTRXh9OSZkbT0v+8/PUw==
X-Received: by 2002:a17:90b:1844:b0:3b1:bf11:c65 with SMTP id 98e67ed59e1d1-3b5e0537a12mr8402746a91.1.1796633280876;
        Mon, 07 Dec 2026 00:48:00 -0800 (PST)
X-Received: by 2002:a17:90b:1844:b0:3b1:bf11:c65 with SMTP id 98e67ed59e1d1-3b5e0537a12mr8402723a91.1.1796633280404;
        Mon, 07 Dec 2026 00:48:00 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1341ef1d2sm1738085b3a.8.2026.12.07.00.47.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:48:00 -0800 (PST)
Message-ID: <81493247-8102-49fd-8e55-91a8d78cfec2@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:47:54 +0100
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
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253340@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253340@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX8vD2QPQ7A6dF
 a2m8s+v8i9G/YH1iJFm9Yz9LV0napIRCH4Fq1p5o+XE/b4T5e30TTKzAx7LXr5jGYctbJy/Uf+O
 yapnnWawjdeLojumcH0JIuysvZJg/OHQjC3ZEmxbKjNUgSFoyXn0NvxJWYoT0fClyFDSiXfBFVC
 HefIozxgAnF+dpXJbw5gSJ0QpF2IXmrdhXyqJLB48N0DUOeAt2dOVlQfjxjXLdqzSTnxAp010BE
 vM4Z5FYdcvw9X+98tomHE2HHdBqfmrUTP9VUieoINOmZTVZMVhRAiSfCJvDzvjY6H5x4pUGOOi4
 TAIO5dd1W34tWm+PJOvhpf82tTpqkQ7g/e2K3Y+KZ0RuStbri8zK3y9vbHutV+xAM5mkDIDoZRs
 lUChSYHqSNtHw2w3TMQZ81zCX3b5OyX9L1ndi3VgD+CTtjXMe+nKlbcpxLR/0nG+nO9elTUgFHw
 sZNHpsVOLScsxyo4exw==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b1672c1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CSO7eA40MHfkX17a4eQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfXyR8hx5zvS3rw
 dW4L9qaqLdv8F7s+duGIIvUQPG0ohFVKqnvqTLqSEjkwKqcFZmyp+Djb7yMHvbfMc8ZdnNHEZ4r
 o2CFgaEk9JtIbLE7gMOTJc14xan+0VE=
X-Proofpoint-ORIG-GUID: tPWfE8JLpLt21oTuHRVAYfHjU4a1WJeO
X-Proofpoint-GUID: tPWfE8JLpLt21oTuHRVAYfHjU4a1WJeO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070024

On 07/12/2026 06:18, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] drm/msm/hdmi: leak OPP vote on error in
>   msm_hdmi_clk_prepare()
> - [Medium] drm/msm/hdmi: ignored dev_pm_opp_set_rate() error in
>   msm_hdmi_clk_prepare()
> - [Medium] drm/msm/hdmi: unbalanced clk_disable_unprepare() in
>   atomic_post_disable()
> --
> 
> commit 9449dbb5b148ba1908675275afe1569fadbaf3aa
> Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> drm/msm/hdmi: Add support for PM OPP table
> 
> This commit wires up PM OPP table support for the MSM HDMI driver using
> the "extp" clock, replacing clk_set_rate() with dev_pm_opp_set_rate() in
> msm_hdmi_clk_prepare() and dropping the OPP vote in
> msm_hdmi_clk_unprepare().
> 
>> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> index 760d4721b2015..655ca0598eea9 100644
>> --- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
> 
> [ ... ]
> 
>> @@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
>>  
>>  	if (hdmi->extp_clk) {
>>  		DBG("pixclock: %lu", hdmi->pixclock);
>> -		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
>> +
>> +		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>>  		if (ret)
>> -			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
>> +			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
> 
> [Severity: Medium]
> Should msm_hdmi_clk_prepare() return ret here instead of falling through
> when dev_pm_opp_set_rate() fails?
> 
> If OPP lookup or required-opps scaling fails, ret is overwritten by
> clk_prepare_enable() and msm_hdmi_bridge_atomic_pre_enable() proceeds to
> power up the HDMI PHY and enable HDMI TX without the required domain
> voltage corner or pixel clock rate.
> 

No, that's not a fatal error.

>>  
>>  		ret = clk_prepare_enable(hdmi->extp_clk);
>>  		if (ret) {
> 
> [Severity: Medium]
> Does the error path for clk_prepare_enable() leak the OPP vote set by
> dev_pm_opp_set_rate()?
> 
> When clk_prepare_enable() fails, msm_hdmi_clk_prepare() returns without
> calling dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL), and the
> err_clk_prepare path in msm_hdmi_bridge_atomic_pre_enable() does not call
> msm_hdmi_clk_unprepare().
> 
> Because HPD holds a runtime PM reference (and genpd restores cached
> performance states on runtime resume anyway), the shared domain rail stays
> pinned at an elevated voltage corner while HDMI is off.

ack

> 
>> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>>  
>> -	if (hdmi->extp_clk)
>> +	if (hdmi->extp_clk) {
>>  		clk_disable_unprepare(hdmi->extp_clk);
>> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
>> +	}
>>  }
> 
> [Severity: Medium]
> Can this trigger an unbalanced clk_disable_unprepare() on hdmi->extp_clk?
> 
> msm_hdmi_bridge_atomic_post_disable() calls msm_hdmi_clk_unprepare()
> outside its if (hdmi->power_on) check:
> 

Pre-existing issue

Best regards,
Krzysztof
