Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797677548;
	b=zP1DWgMrZoj2v+Quztwpx2Ry8dcqwehKlIlFe5DtS/Zt9ZtQRSH6mzIjNIUlxwRzajB/
	 SWePJQMkzdIXHp8xum/C9aFxgeKmYBvb1SCdOJ7tkWng+LCjI0hGOTzMLKbXh8gl/USs6
	 vUgpX94IEj1Iu7DPq+qChnatPkq+8UvqQKSsV4IuVHL8V11kQ3wZzMdxayNwY7xIc/ygj
	 Le5CK7YuO2jUAo82Py2B+3TuH1Ym/QJtBjMtXk0/aglMccmulWczz4h6zy6R7VjeRaSnt
	 FcYIoB8kbUPcIiLufPbRqdpryqf3Z6rxm2CynlXO7NNc3qKRxwp3W+aEGTVC6SsXZDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
	b=nJ8a/loxUwSh8NVmUE+Ds0RqZY87adovUEkYsjHxhKRXGbd8VRbFkDjE+jcOMGCmVrIF
	 ngQ9peQvxvsQaadymdRK+bBXpaB6tllKTkpRJFdaIyKOrlpdUBAmN8GaOAPZFAYBVKL5p
	 t/587INYAfZ4utkNl4JvxvTbwf+IUGJXcjbvSL+OaDbzRNC9m71rxUHaP8sC8aBY4UbxC
	 5v+Uu29h7XL6PDnGDEN59fVF3b++AOjrTyF7JlrhNFTTpRgI0v+H3Bm7Hb4bmrSdMD7K3
	 kojHuolVoyVVnUb8Ah4k8wEzhj5Ap/uPN7hD9HcpZArbWJdElO6/uOQJR7diFWtJduQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvtHtfob;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irb2hpBF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EFE606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 10:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EFE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvtHtfob;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irb2hpBF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6udHY2075663
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 10:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=; b=TvtHtfobMutwfuY3
	yJZqf5XV4v7XxyXHl58ULoHgRTgl04OJrXb8rjiIjfClpm+oyRjeOovdSFfzxwFy
	C+P198dKC1RWDbgjwoLNZz2M1oTVpGiDZSDnEUVEebtG7OAIgd0h3LJPZijXNHW9
	0sNDoOb4M6xqRRPVPf0bmk4L6s6PKeKqr2RrVOuNErJM/wRl+tI2qpVkWT8b8PM1
	ssjNmw7aV4Mba4ki/WzCHVn25LbqO31srY8OxgCxps185XA5tejgm7EnvSWinzH5
	xt3cCe5h1zdm95AxyxaO7oBWBDXvr25EQ1Q9ZNxfQntxBmupUyUXj/R5LxOT9M6D
	5vZHPw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0kjq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 10:52:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94cb06009daso55524785a.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 02:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797677546; x=1798282346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
        b=irb2hpBF+mfsu1afInCDYdqigX58FXL+T8sAE29CO5DCjPcpMZrLTLh8X45CTOJEfz
         8TfjscAUt5PuVi1tWtePcA84onVCrgJF9SnkfK1liazaLGIlbW8fyMpw+HV++joeokFu
         niz2xAqPyYc8+W5ojjgV85DwTIL/udA9OTVXxIa+E3wCbsVq/xSl2IniAS1gBF5fBV/F
         wgkWTcvGngUTvRMSB8A2b2h4MnQ/Gx+CD4Em2E1iyX5yf86oDty3BGvTJZI/CZsgdzxm
         V8QNcm49uxU9vNlmiCJcPXi8EmCtybPQtkpzehX+tBwPJl9MSMstAZHsqRgICJifIFFp
         gtAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677546; x=1798282346;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
        b=0/7HYaEEUrN48QIw1tyzlNCRBRpvS0oHchQ3kDqMXkSRQeUAXs6SmctHKbGwyc6IQK
         sVQSArfMb6O54mgnO+jPkkdCjCSj8bVf+IP71HzWKVQOlQiBZOfy5NFISdTnzRcfuAWU
         WpxoJiRhFhGmluZzWdqZ/HnoDbsc0CabEn9aKlI6rwderssj3rnO+oxtvMiuGPqnxXnq
         tbzb2enalG8LI6Nf7IL4nFVxsPhT91K4x1QkZvs5NE0JWRo9ggSUu2pZ1JJ6zwiicgzL
         eVfqEGC2iJhgpBgsbc+yL2gcgomhsUAPidq2StLKuZePeFr6t+6p9cyKaz3ebTr2TMDT
         e/vA==
X-Forwarded-Encrypted: i=1; AL+hErGq9ppa2W1ZLWTv2ufdk4gO/48E3vAM7/GD80zQp3VFVjgvuWBsEWnL/kn+WYf/KVF+MPWZhHKxMqOn@vger.kernel.org
X-Gm-Message-State: AB4q+uGE+YFxWfzuhGb4xRtR9Pe++4M640tnRFuqLlt4uQCl2vBdSlwg
	W4EgzQIKc5kBPZWwhVMAbaB9GFSSXmGAltNKwnq9vwPTvqrPvzmgtTuMctQhKeDRoKn7qpwg/Zo
	rQVTw6KwXHH52pmwj3/xBp+cCD0l+A3G/ALRgdYhcMa5E2fjtm7JgmgTa0TEmxaRx
X-Gm-Gg: AZFdTZftJvxr8pl//wb8iWjkp4BfYllz2s1fpeZRH/Fd6E0ewfFdJkzqzP4oVFdAN+L
	ZAW7ubbQK2Ulwh2O5kn1CUJyPj44MELoWTwzwirzft04Oa0asi3Rvkj018VMcowDK1FK0uBBtm+
	xNJWv86y2xuHLlluYe0Z6i2kmUgB/yQdZzA2YvFkOcYB9IGr5pVEfcYl8OSlU8mUsPqSosjwMPl
	nlHxVvG2/SP6EHiVvbe7Wae88ERQT3DQCgDH7BuM5sWKZSeC4XgEdDaoiZbNSIITJ2YrwxvMi34
	DySkAuuFRqdOVo7AiCwzDdp/FRSqTC7L+hLJL85iIW9pogr2NWymyO4+mIzXDXmoo79u/RRmuz/
	lfnu9S2vRauqF3fqD++6UnKzuE+UWTP0dZLNX65fWno+XHubhkXTGklJCiecS4EG7bPc9tilUJI
	qEe3MnQA==
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr25098371cf.2.1797677546100;
        Sat, 19 Dec 2026 02:52:26 -0800 (PST)
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr25098051cf.2.1797677545713;
        Sat, 19 Dec 2026 02:52:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65cfdcsm31976166b.69.2026.12.19.02.52.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 02:52:24 -0800 (PST)
Message-ID: <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 11:52:18 +0100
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
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0MyBTYWx0ZWRfX1enrP4Ud7+ar
 EJ+JfmjMparkv5GvJ6jWu0NXJoi42d4VOMcnvBdbeC8Jeg1bnBkQ9ZgKv+nIXyM5sPXijvp/PC5
 90wmtrxn1okivhZE4CFJmU9GFyVa1Js=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b2661eb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: h-_BdT6o4O8yBfJtBfHDkevpEGyo5z2O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0MyBTYWx0ZWRfX4OwE6FM5lDrN
 B9pLj76TrvjdAqlvs1KWMh5nHcnynjK9+aV6tlHN6GdjDY1DcVWKHtMON5MdUfe3fMpeGQYNG0C
 5IdeWmMXOqMmphzEIpPJ46uk5Sl+sEwFuOqDCXaHAQnxVMmKD6W4+Qq62LS0k+mF33bBfCfOhgI
 czpBT2ZihuikevDp8kPcHMStUvvfnK492OnStQTEtEocrVOXR64ya2hvWe4DOHTDG5PeXzG3GEw
 BHLCIp3jDWbFuwWpbq5LvuqqO1q8KexIkRXQHy3Znh4X4FS/zLZx5yr7WnW5VTva8gtonpMnDuy
 aKR4jtni/mrnFbYVKuOutHFm8RFXb05uO/pCWKqgxp0ytgk4+SBhWjpA/YhEBBsE+oHlaB33OlP
 u7YNCx7++TxcejZmWitAAvnb0PEptV5Vr6lq32eWAooxPEqPxC9BeqttmaI9ItdvZg75boSCdtO
 EnVpIrfBGaq6EiWandg==
X-Proofpoint-GUID: h-_BdT6o4O8yBfJtBfHDkevpEGyo5z2O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190043

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Drivers can read the SoC ID from SMEM, but not its version, even though
> some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1

I believe 3.0 is pre-relase and we can drop this

Konrad
