Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679070;
	b=F754Kgp4tQ/Kz9ldCK05CfZVgfnvPNksUKUnlgxyPYa6SZbh5q7qDGefGJPxzpHS9LAe
	 zYhd60BbpIR9rqEouns+Rg4wPAyYbxNq1DP8l4rCyLMH9zPIaWLi14gAzLtKjQ2K4QDMo
	 UneKJFXDoqOu0ZvBUCl36GLF+f22mqlLC8D2DGYcQY1Df8HN/ZN4wUTmjIo4BsjwlVff4
	 4lvcZ1vMu8Omh8++zBAaxE0FRoFF6jwMwJgwCPmuBnhqAn5L0fspUrt8tZlnayMr3mGNY
	 I1BdFRJvXPs7zNb/HjkfN7wTZYQViHcRXLimv+r6M8i5yd1y/R5mVW0kvymAkFUyutQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
	b=D6U8UQC8OdRRZ3Ch5jUAHoia7VpbpF/cqJ5SuQOwCLtP6CltG9l1KJjSpVk8HsK1VvEH
	 D0YSptqA8YG/Nx4OB0+Q/gBualmGzOt/Gb+/rJsECyen+Yy36rD53zoqTxC8isgzxps69
	 dejN4LrqGl03Dk/jwsYfKi8rhkjvFTHVa2U2Suh3htj+GUGvD+STMBGWxHOKS6SoUE/w5
	 VCuthh7txlqWO4byadEpBVvjbVVn2LQyZzqDYsOY6eCxtjY1s3fd4d1t50BZ61v82rkpk
	 aP+ewQtwfC1V2mN87ntEKexvc//ki9b3FdrBBgdT9QH/egM/KVTVBGCzgEqrkqPp1LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohcA7jIn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlV+jpB0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0B1606A337
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D0B1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohcA7jIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlV+jpB0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uAOV3612671
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:17:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=; b=ohcA7jIngBc72mAx
	qmG0Y9GpZrPy5hOKkuO7J2Vxz+Ek9h7xSaaDjSe5zk8pd33csT/4WgFyfSJT5npl
	6Cze6fHB55j1fDI4hS1foTQacyED/rR/bU/lk0qn0g4zeQkR8bfav2E+NP4U2G8r
	BF486a4Xc7gzDBlEOJUu8NLZpNef0zUHQqSovOsa2bgkinbrc/mF/0tnFmaBVYkJ
	c3rvmavugUBcBtqsmg0soHtgdai9emAEqiujX15z6lEY5w7ozcZYRTXBeyyj1rv9
	T9ksIuVochMaDiFZJ141xhdJsTDqkdiAr00xW5ucoc5+nCXJguQ9aoepWxLdLheh
	yPIGtQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8grhs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:17:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-943fffbc5dbso66467485a.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679067; x=1798283867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
        b=PlV+jpB08DSIxbAc4yq+4WA1m6ft8Cf86jHO7/IBazBoO/biTslnw9QThfmmAxceTn
         UfscnY8wSjtd2O9bQg5AfhIEzakHQgzcIQJxCHe/5OE4dAZe/QrUGU9qkIIxpWiSN0JI
         MDMXFqRJ3bjKNqEaKlU6M0ftcgeIwazRR8/+qu0iJSTEe68GyLS5tamHOpYP6qjYOtcu
         FCeLloA36t27OGfQuafZ8lTs1mfYW8ZQV1gWqQ54vDnv+eihiOKe6HAHqaKKs5OdL0ON
         dsJUADOWfGU4EogLwPIiPs0RLcl/nnt46NErDSHYOjGZRne0LLY/ngWZRweZ5b+6Vyjl
         qEpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679067; x=1798283867;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
        b=sLxOVmO1Zg7/UWspBpShpHQQegr1QY8QbXj2Etb/swVCs+gSz8fHcxjZyWTgOB7xqd
         XWAErfnIT9xtlN5PcUcJi16jEY7o5XvMZEs9nDJWUVhlj3FF0tW6AgXhJQZetopPPWUz
         ZCC9jlzhz1Hqwsp9NMu4y7TicHXqV3eF14cf1S/pU6CQWFW024zhl04CzK2jMnAhV1V7
         YtbN4nKtlLkqF9wRrrGwZfAHFN/7rU8iQDSgHyUbgvod8ckzfkKR1J4VZkRCQkS4+gkj
         DC0HEn/ztW4WtW/EizyVpEv1obtflBGz4VCBCvm6swH1BuibBCEkZlLUCYnZTjdG/0OY
         ot2w==
X-Forwarded-Encrypted: i=1; AL+hErGXC6oFcx0GwHdznonYXCQRyIhmBUkYjYdJ7R0K9mS9gx84jv5XmrTcGX5eDDcNDN8w7PGFHyu38cqH@vger.kernel.org
X-Gm-Message-State: AB4q+uE5OdISKo4kq3GEOBMAFMeTzMlRXhL6WEoHoKj4nL4f30HsZqB3
	hx5yuFkcNlClwJtTDESMAZlFnSqIq5LukRYGlRd/P4lYOXKBCY1dA84IZHrcc3naTKFoC57MEuc
	bR799P5eDx4xKSxebv8kkT8HQIUD0V0tRR/eheel8g4tFvnfr8wOgDUcqvNi6ipZm
X-Gm-Gg: AZFdTZdGSqCxrSJHeVmQPbngGH4Ab8Joy7+AxQRSZoBiDrLqaUmC+3p5gw8Xx2AUmsA
	S+7CPtOdWcTxTyvLMmDuvit2cq7fQgNaotDf5A1cLuoOEYoabDWOiAgmVeU1deq+9db4IsEzdTW
	ZWhiZOAqC8qZe1S3D/k0zk4GquxwLKSi2UsfipnG53Tmf9gt9Xl0E6hHwCElZ1AJQJ2nqAX3BRh
	LgrCWz927JfdBR9gAu2I2c3/GuKGPeUmMh6IjwLk4oitsT6b8VM2UTL7iQyNsBCfx3/v2YBKYx0
	j7AboziP+FjvwmBhP1ZfbeOjyEoTzJ8feD6jxnfmHzMVO+9RfyieVkIgJaqgfhPLwTD6s6h4LxM
	Wu4UkpjQ1/QhtrzyynrDb7hhkr7xbivvKun48hSGGlcMEpfd6H92cZL1b90Ybv6pXzIWtnOoyWH
	GnEFyjHA==
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr222035385a.6.1797679066986;
        Sat, 19 Dec 2026 03:17:46 -0800 (PST)
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr222029685a.6.1797679066406;
        Sat, 19 Dec 2026 03:17:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm34087666b.5.2026.12.19.03.17.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:17:45 -0800 (PST)
Message-ID: <a53f0283-526b-4add-9309-b6a86f236a9d@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:17:40 +0100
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
Subject: Re: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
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
 <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 0_tU6OmRcLwR9tnoL5My_cRwfH16ur9y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXzVp8UzEXPqKg
 7Bn1eHi3XUXdxtjT2O1nulPo4E5i4kLJ8w8d3dO0bHORfEU1YIiUJ1AynqGl/r8iKgJZ8Y87Ppi
 +D+Apdc/nw9eAUbI1KBHfcbluM9clHc=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b2667db cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=dWMOtqYE5K2LGFHnKUcA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 0_tU6OmRcLwR9tnoL5My_cRwfH16ur9y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX+r/RM2l0SuKE
 k5/P8DY4/swXH3fNmGfJb1T7+MByNUkRdmNUZuN1fbBSbks/U+5R7e8eJeXxNuc5UwbO+DAnESH
 xoUisbGg0WxEs90/+QXNyCqLYEqQWJRnYAbyrI7lScnRjsWPAKsz9zZqqLvXobUG6QzvtWuKN3G
 MDSphA0ghO1S7jm8hI1R3p8VB9qeqod0AXxjjtIbBHD/wa0+LDvqMKrMZZFdZ4nfCausPyaZgkJ
 BfpD/b1l1lV0VHyOFdXaIjAUXMn/iGW1zv/pMYamroQQDuXaT1P+C/FPvsqkv7gujkDQJnCH8qd
 eai7mERRIJfPSUvwXB5y4f+1odjgCedrx6lvo+/E17PQkKR0BTW3mrEafEB/DtvF7+dmupc+3uy
 FM57tf+HccjP2hjvHKu0+NgRX+ZZnhPPB1OIlQdr47S8VygfE5EkoSNGvUVnyNWWfBQpZfz7a/W
 MNiS+DgQISWNqeHj3gg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
> returns an error with the core clocks and regulators still on. The
> runtime PM core then considers the GPU suspended and never calls the
> suspend callback, so they stay on for good.
> 
> Undo msm_gpu_pm_resume() on these errors.
> 
> Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko suggests we need to fix this harder

Konrad
