Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679275;
	b=CELyaKDXSG8W6vgjR6g/SLMOjN70wVFU8n6I7fL8w13PdxCtgPsdQfO9qXk0DruiLAbh
	 74E57u4kVe+oQj2tbxeUfRNV1CXmPpeyw3Hw8vkIAQ9EK/ry+Y3N2fN7ltrbiE1RcHHQP
	 YPFlhCM58sLF1T5MxtJ+0Z+62fZ3ISGy/s2p883SB0ul6cAnkBqgUFYCi0LEpGPf1xxFc
	 GrMdORw162lEGyiasV3dae5df1StgCZ7Gt8jUkReALg8wP9hJagEqJEZnb0L0Yu2uWR0N
	 T9sI2CxbuA4KSiU4GFTEt+VG6PHsn8XTi+3DvbLoz+u0AulboFn4O//m9RJUrAOXyAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
	b=wAZQuUlcja5zcaMPSV7OJ2tYLQTx+JpLalAtAm3w8w4z+U/RtxNh+tNuyKZgiuTvwUDx
	 t9ZVOGFQ4KZ58ry+CGfikXU/Ho+0+P4Y5XpPlzJPlN03T8TpfgAzPc6f1TA/e/OeiOywF
	 qDr/zVIdwK/vL8xkFxti1ZETqEgCE8iX7yE0QoYBSQh1LPx+1xYPAwpBuPV+bGY0edPn/
	 DZZ/doHb82YLWJYXThkW4meCi1Z5L5MvPLJSuZJJZ6TBZRBh4Yeu5idj1DLT/eK+6O3RH
	 kIIGVjb4sIMGL6xzsbm2EzSFbrfj+I8OIj/m30sd7vgbdvaBtZi0q98jsva74sGa20Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lWtlPF1K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZlWYPJJW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03B9606A336
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E03B9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lWtlPF1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZlWYPJJW
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6vTRf3010514
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:21:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=; b=lWtlPF1KnCmW4w/m
	lqTVxvfMAl/yJOPvqNieLdCmHlRZcB0sCtVH0vyzx77ikkzCEOC5lB9uvoHUonvv
	9I/h0zZFYPTcTeKI/Rf5QCX3yMfyccAKvKcHG6TGTerSZeQfCSkTZqQvTqm2ul3u
	pxxT6PS7ce1WbqKX1ljBzDteiKPdwxeZnuESsieFYNdXAdkOhbQfe49KZlCTKaeP
	N/lbDfzsCtkpUvRVqX0g8rdiU0SAM6MeGWjfu+Af1ocRDxanOuqsa0ZcBoArGQFF
	CuJcx9Nke4iIr4yxOU2V0eBmFwPS0iBDSFnNRcBbsXGOSy+g6mAOTTGFK66kNBKc
	9oHmhw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rjqy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:21:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f1f2ecfso82319485a.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679273; x=1798284073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
        b=ZlWYPJJWDAQSDzffc/vsKQfAZpWHULA0YGmDwLpQxiXXG+194n3F5ybyfcPUxjGrpa
         LGVGoKwoc1kQR3kB6estcRPIasxrbroogCz57mBJiJG3a+AQyoz6oAfoS0Cka5ium5o3
         EZVKzA/yaSunWSzvyFWVH6g+oYr95gD/Fzg3TGKN7mNY9Ulmv/YlCSZ+40rRz9V4L8gh
         op6fuNcYNATU2imUvmd5ds57KotBhW1XKpsOReLWS+D5PdZHlwyC8W1QrpCWAzMS1Uje
         a7bnuWWmV3LArcn5shXzVi5Ujg9w4EcpEGVcIjuLbSz5Cz90h7p1cCE/IRIqAhbtd8oh
         /Ahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679273; x=1798284073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
        b=Bz/E8Wf74Fn6o5snPuo51JI0rfEu6gn3LuZEqFHk9Nyq7+cHr22zIINQIk3nHWrSC3
         FFEn/yuWSsKiVkz+s902WTaHfSbQZVRXONzEHdzsc1lTRVjCrDqUhm37n4NGBBlMjLiM
         UsU34jmO2rqDhRzqneEcycc0TKll9cHjDE7Yvb3Z0ZV7AOijaPIasaUcabYaAFHft1A+
         veoaKWlfgd2VRaVJZlONqm2x0CH5kikh1MX47Ejs4VTOMLbOlkdhjC3PtmCtktdj/D4V
         BRMAk3+u7TT+JJ6euuplhVcLbHZ99l3lJuC8DSgiPHFtKPtbtyOYNSM3qTAUN514dVqN
         7Xzg==
X-Forwarded-Encrypted: i=1; AL+hErEkDL51UsxT9hVs9av0Qz7yOIMaATMtFZQERn9Zigd8DBY8s3gUV54bhJZju6Uzl+fQ3GP77JWr8oZ2@vger.kernel.org
X-Gm-Message-State: AB4q+uEOHi4XkRKsGcYKi4+OKLVhjWcLf1p6leqkIWNvZONq6wtLqCTI
	sMIuE/DuSyim9Id+l2XY+a0aVnCr/tQ1HHxFEFyxgouxOJxVIDS5kmyH4UtxRQ8XUu4Umwpcqol
	Yj0Ye6Nm8m0KoKiGR23KfDGvf+qwd59pjDLtGJ1ZSdIku6ZM4adrM44XeKJsHcTFv
X-Gm-Gg: AZFdTZeOg6asUKbrTuPSM44nGzm5JxDgwmZWqi90nWT80xfT3ICZTjYwuyMO0H4bi7Q
	1Kt9KJ8PwyHY5o8ABZ+Z4nd9Elm7+d7loo2Ec0hPGlJe1FE7RVJVGhUJhabMkSRBZj6EStP+r8Z
	Do1RP/T1JFxyT8BGNN7PviRu9rpoyQ8o7sWkVwNnyo9h+ZCfGfem46WhPc4TNUtaTIJCOi4TPHS
	Ms0+TFMZeekB9MqfmCqph8+LT2h3L3eWp+froNOr/SE7JyuViEnHDnhAGyPh+rui3J8j1//ACoC
	93u8x/yGFou+k4MJCzTdxfOccdQxSSQW1+J6Zb5FFdJQrylWC2U1xwfy2PyZ3gZj4YnYXhIkGYp
	REr95Ysn3PWew0lnLp9nqCcTBXgncpxu45fJ1yECpXpoAL6oZ5juES899Abj9yRp7AJsE8oZqcU
	ORzuXPaw==
X-Received: by 2002:a05:620a:a996:10b0:94c:b6e3:da79 with SMTP id af79cd13be357-951d70c2667mr220961185a.0.1797679273109;
        Sat, 19 Dec 2026 03:21:13 -0800 (PST)
X-Received: by 2002:a05:620a:a996:10b0:94c:b6e3:da79 with SMTP id af79cd13be357-951d70c2667mr220951785a.0.1797679272370;
        Sat, 19 Dec 2026 03:21:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440391sm34062866b.3.2026.12.19.03.21.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:21:10 -0800 (PST)
Message-ID: <01330752-de5a-4a4a-80cc-eee784a79ada@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:21:06 +0100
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
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
 <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
 <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX3rCZpVWb0t+M
 fYHChc0Afwo7JyoJHxYXRU45UEaqhwvEl2QusvMJHYC81TqyxQPiL5PCjMVadEKftwyzzypMO7J
 62AcRACZh3HXVqOLie4/s165SNu7nW4=
X-Proofpoint-GUID: wvYwx6SEb8tfN-NumeZrf-K6Rsdwh493
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXzriEpc+YLlGh
 ci4JMKs8Ek92qQomAApMwOcSwMnCJZFD3K5i+0w2rGPLqCLA6FH3JNYYpuXPhwKiHIChE0Zri0x
 lMetO065PyA+fCvguG008McCC2Z+ihW7WpEU9u4FMnQIPlt8IA3sIvnHeNaiwunq15I26pjSWJO
 /Es5xS784lL/FUn9L5id0laQA2pg+wBk5ilLlnd1FQDH7E4lwGqMSqzpQ33SJJY0aOmSdrwQdpE
 D5nJiqlVQZgHpEUa7CTT8iNdakZzzVosyK/Wlhkgqs+dgEBOFmYP1BiseYt2HNf9mZjJdSbOp3h
 98fwLKvy2yAawl+9dzsA4m+2NmUmpXo/uhrL5/YHgx/duGLqx4yWt3ZkGp+k97Wp+PZHRetT8pv
 nsw5raBZKnh1qgvWVMt761VdCsbAEJ8rTanv4g7YXDPj9Cf+/as2abg2XnIDvfxUXSw5I6RjLN2
 9HS7iTZbAXvsoRI74qg==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b2668aa cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=hIxHOQqClWfih5GIPX0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: wvYwx6SEb8tfN-NumeZrf-K6Rsdwh493
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:19 PM, Dmitry Baryshkov wrote:
> On Sat, Dec 19, 2026 at 11:52:18AM +0100, Konrad Dybcio wrote:
>> On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
>>> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>>
>>> Drivers can read the SoC ID from SMEM, but not its version, even though
>>> some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
>>
>> I believe 3.0 is pre-relase and we can drop this
> 
> I didn't really care about v1/v2, but I don't remember if v3.0 was
> something used in wild or not.

I'm fairly sure it wasn't. Run through your devices and I'll run
through mine next week (or after Christmas?)

Konrad
