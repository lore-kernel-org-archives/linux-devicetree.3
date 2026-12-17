Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493789;
	b=4F/H92gMnUgG7SpEnEVw79bAPIwqak58Js/Gp5i2G02t5K4Ulo4w3zKOZO6aa4QSRgHn
	 HkWr8xUmnYkUtaez2e/HMvac11SPL/76gIIbzjP2cIrhWmeEFN8/a9NEdeRM7Y6gpMCxr
	 SbySQRm4hMPxRZPDlMYSURDxKZSEo9Ma1Suv6GBQK8JMlADcRrK7/XzVxPaVP41XPU72+
	 akek0W6KgFRN3ljZL3LGww1xI7fUqHCqWKSceiTtO70kI7vbcx66d+A7x9SjP64SsmY69
	 xHXmi6mJ3HRf70Wx8UDIR2VXiCJ3pbqkHxYG7sZYC7eWIwbLa6Mp1BtAKk5X/c3TYaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=;
	b=Iah+7l5LcwQz/5RT17QZSeKNLEdiYliwlbdGNDC6ZuGZB9lWg77Mr9V4a0h2wOD6khH8
	 8BX2tCVu2QxV732YkJFv7BBBcLBtUEqOuZpDRzm0XdzQvC+CkeKFxukyCAu8eaDRY4eSP
	 AIgBzW5NjXXuXlADhfXiwrox27l82GCxA3p/zxx58Wha2xv58qjmG4hPd4wkIln0kqyKP
	 KK424/DngtB0yBoKUGmLQxGQ9O1tq2UVBSqBSCYJ8EuC/hO47WmshXstFe+Kr/TFhKqWD
	 4rc0TVK6663daHTivVE+NKjBpD/eNE/D1DZOXeZ1jq4Uv+aOzsPLKzvPXeR+eFgakCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnmlsXrY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsbHA2Ml;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6934F606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6934F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnmlsXrY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsbHA2Ml
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c4XO1996324
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:49:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=; b=lnmlsXrYElaebmhO
	4h9ntSpcJ8Mp7ZSD/V8/eVyt66VdW8DWI1WjthW0H75GFb21Vy/td17DlMga21YB
	83e1eoou22eC6LNxXI7YuVczuZQIsn9mmSlNXryTUxVM3zWxNN8Lk7aJYUolxCn5
	jZhU1PHZPQ5nBhQJAIb7Eytgp4+wNWlkVbhMXpCkurgxA+wksiVkLqdaEdicAd+5
	TG8tIBE2Rws5YUYYR7c54PZ3WchBnA+jwcjdSKCF6Mb7qANNoCtWFaTJFyxFX07f
	x6qR8a3R4qjQxOezJwRCpxJIXe80ebJD2deBamf1R2HO7zEOby1n6UE2p6hyKE+G
	xoUGmQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbk5sv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:49:48 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso367429b3a.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 23:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797493787; x=1798098587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=;
        b=JsbHA2MlWeaOp5bFZLhhmQEgpgYNK3c4TUUrB/dnDDBew/wI4tDyPt3xiH6Srv9Ze2
         F7spzMt8kGxS7WJMpu8id7b7uG400ubvaqvjlIyLWl83ujUKmdCXFPUQbpPHkHaHy0d1
         zYIqPqGkkMmTE5+stYTnmNo5ujxo1jVHjBqhfRfCvWl1bJSYhYHq6GHKyk5togaoiybR
         QmK2h2Qz17GO1AZcSTnfwH1a6hLtjaiRkEdEazNFseroXiBPVjvR9lDCSbZLFo5JZph6
         MG/c3N+NDeQLu+5pa5i7kA0mVKU1oLI7/A96GcorefkK6MrWpsX4dAJEr5C8TwSpUL6S
         +Q3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493787; x=1798098587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=;
        b=a0iBCmFdB0fWsS916GYCH7giQz24zl2cfCozKRjF5auIZjcmC12BoY9X/ucCLkuugu
         ztMaXzmbYzAZEOPifBDS8TsP7KtELfkBpYZf5UrY7vcc6cJtE4mjZAqPGZ0AoqRyAnTF
         QvE/7hDXenuOPZUQ3XrUJcgxWIVMzz8+HZ8hq27bo9hWIKOwh65LSXTvlmtGbWDlV9qB
         MQtiB+D5dnCb2TQ2AqQxAXkaZpYTH5Y4FD29M9x7jWP5bdGZSLdufX8V0EQZl0sgsecr
         uhY4XXMBxTsz5h41VHq6GdYI/D4uMkjiZnPgdZE37o0OAM/T/+9lSU0L8Qq8QJHgxpvH
         A/BA==
X-Forwarded-Encrypted: i=1; AL+hErHrHWg1e7KOSIQepkROuzvBB/FOcyvxaApj+v3On/SYez2ytsxOYXFnOrup/r30soDQQl/NrPl5FKml@vger.kernel.org
X-Gm-Message-State: AB4q+uH3HiPfoFulk8lPaYIaBICv/SnwT20cRuHO6ioJ/B7JqdVqhnlY
	oMf1eSKMSH2OyunBPhaO7v6VaPTWBXtq4o5IjQcD/wPMf+Hg7GoFBslssuLHLR8us8mHDkmbUw2
	pmvd6zu8tNJHUJ8a6xUHQZQtFtOsComSzEmDX25E+fgmykF/Dp/WjG4vd4Xn9sEcy
X-Gm-Gg: AZFdTZdkq7jTb9CA1Tz7cVn45deZki8mXvnddvXAaqXTmuYfSLlsqLwT3sABij7Su/Q
	T1ymtjzSNlDynTUruSNbfGtoIJcwiVhuhFi+MgpXUjbYKBPyShlg556RoouJKSMOaJiCSPn8mbH
	hn8gVtHAixb791Wi2yl35rkWJbGkPFK/2FXR5ctF0vOGC90TkP9B6+Hf2U+vigbEIPZKm7UvmL9
	9VP0h86UqoRoDOF5mwnMKefC5ahuTCob4OJCtDilt4nIZ7UOHVQL9wIss7Y3q4Tb4zmMLbygf52
	trSMFo1+OqXAOVt7Ccdcb8msMELcywydf99ivmNN+ow/1ozzf8yaIrxrVyIO4QsHQHWm3dBEk+J
	EutXLV/N4shleQvFqylTJH6pK/YfgW2bwEtKdqrfLlC2qDZk7x5bMXdjorb/ehJgBF/ViGWqWOB
	k+WXNRawBZLSstt4XjQNVHNtqLk6pP6y2WG5IznRQbRH4yjv6HXn719A==
X-Received: by 2002:a17:90b:28c4:b0:3b9:5a5a:89cd with SMTP id 98e67ed59e1d1-3b9701dee27mr793140a91.52.1797493786744;
        Wed, 16 Dec 2026 23:49:46 -0800 (PST)
X-Received: by 2002:a17:90b:28c4:b0:3b9:5a5a:89cd with SMTP id 98e67ed59e1d1-3b9701dee27mr793109a91.52.1797493786263;
        Wed, 16 Dec 2026 23:49:46 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6? ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f8b5esm5375588a91.0.2026.12.16.23.49.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:49:45 -0800 (PST)
Message-ID: <025c01b0-7b22-4b85-9ea5-57b2c84f2061@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 08:49:35 +0100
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
 <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Content-Language: en-US
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: X84OC-LYrSv9RnfMLwdl67ckNHdJ_RA4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfX0YcwrTN62F+L
 kNFxeyfqdXsvXM0wJOO4OBmaClgqqsVeyKqsOP4NIA1Q2cwMqOh+SuNZstCX/oEmi5wxUgvJk9m
 WgUL87UuAYIyu7Jspq1POUYx6Wpc0zc=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b23941c cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=5dHLMf0y6Tj-fdnmM_MA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: X84OC-LYrSv9RnfMLwdl67ckNHdJ_RA4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfXw8E0Xrtv5keM
 z/qifICr9MGGj6w7/e1c416HWbjC70v2DpoIE8iXoTqwpO/8Vc+1a4Mo43WJO6hu3F8N396w0bo
 enF1/TV7mYdamlsYx//iFOxthgyNe0+fMbITuxmlwYnf9lJ7bquMPo/kWaZ0UI11pnP0GbNXzSO
 0kHVxzCrXY+c4nmoc/riifi51YA+a2teH0kOgZI9ATM3geW6NcsoGRZT4Jx0bTNeUaldS/S8n+0
 8t9VsuOb+3u1UtGfj4SoHvZpxPRgf0yIJo2yyeMKs7d0KjlKGGNnHP/y45arhYuQwZD50UQRzgX
 r4SRWpbNavpwLeFM5ncCgPQgx2xcuJVQaEmLcZR+nZ1/QNq+vBjfjYTQKZz5StUgGX04q4jh1t3
 6bQFTCgO354/Koa+8xp2OFHLyMuCnf/q/bllV8QvWgku0+xlt9d6rrWuSQz4+ZcQIrM6FBSA/We
 4wLahJZLp5eruPzqrZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170030

On 14/12/2026 14:39, Konrad Dybcio wrote:
>> +	if (hdmi->extp_clk) {
>> +		ret = devm_pm_opp_set_clkname(dev, "extp");
>> +		if (ret)
>> +			goto err_put_bridge;
>> +	}
>> +
>> +	ret = devm_pm_opp_of_add_table(dev);
>> +	if (ret && ret != -ENODEV) {
>> +		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
> 
> ret =

ack

> 
> [...]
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
> If this fails, we shouldn't continue

ack

> 
>>  
>>  		ret = clk_prepare_enable(hdmi->extp_clk);
>>  		if (ret) {
>> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>>  
>> -	if (hdmi->extp_clk)
>> +	if (hdmi->extp_clk) {
>>  		clk_disable_unprepare(hdmi->extp_clk);
>> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
>> +	}
> 
> Can we keep the clock lifetimes bound to the runtime pm state?

Is there even runtime PM for the bridge? The struct hdmi_bridge does not
have runtime PM as it is not a device. Or you suggest to move all clock
handling to hdmi.c and its HDMI TX struct device runtime PM?


Best regards,
Krzysztof
