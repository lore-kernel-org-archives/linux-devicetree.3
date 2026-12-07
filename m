Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635240;
	b=QvepTm2uhqcDNSoHmgT24wouFzHznYYWjN490fdFpreh5JjQDrJfMaXuIl2G0cwIM31c
	 uYrjsVz7vDx4q0BgKxef9EiCuAlqmRR3bv7aqVSHRX2kydh2wsz0QgubfwqRBKgUnycvF
	 +o06HrdFfBT4v5OgVi/m7zF0Sl4Br587ROEXa/gcS9Vy9IPLB8hJTJjbDfXmhqXf7LnYD
	 4oAmimcZwblGE4kCUvZZ6kITQvUJ2RzFXLlfd9BgSLGIRRkHg9ha5Mtsli5y03tzl0DXh
	 LK3cFnmJyAbxew/hohJRqMUlMU4bPJ6GbvakrUHqcTXzvSCgr9KksQ4gL+W2eTcoWew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=;
	b=gXB+637lQri+XDw/TSWo2o+ZGxgjUYrBgFdSA+xTZ5mmxTrUZwqTN/8Z+WHGqL7ei87O
	 AWIH+vF0rom1QBv87/BGxlO+fA/zoUri4UY1/oi9pUA4Dt/xAIjYqOZdfbDiLLRwhvgMa
	 TYEE6PMJdwb8pD/XT8bj6AnjWH02aoXdBtMFg8pRhwT/6rJVjZ5wAUwJpwliUf0bmnBj+
	 RA91kfeSO8m/vXI/kT6moQu4sveKL28PDL53Jd6T7r1NBBeLMOmFuWKUN+8O8j2wo6JBr
	 wCsKh0aC+XYIEZJLQtpWjXz79luzjS2cardVFpCa3ei5KDkKZKDxm7OSwkMEoR3Uokg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DZNqX9Rq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bN2on+E3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B8EC606A324
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B8EC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DZNqX9Rq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bN2on+E3
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jsiS1900631
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 09:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=; b=DZNqX9RqN5mx1iha
	WDuaJN6f5CgQdiZGftms8zOrJr/ekj6jSMYhC6idHpEHntAn3jQW2tASjD+gWR8U
	LjmAH1I1Nob4oifk1t2EAzqgrV13/XvSoIjPmD5J+NcNguW+lEYAAMWC2ifCAYKj
	EPYqTnAqDeilobeMBUZcpSNIWOipUsjPe/L5g1ZwdsTREFatsdHmKfgqPU6Xp5d5
	9W0qle/X1nDliPfQklZU+M4IqP8WxByrC6jqa+KVi2QbYNyhYr/kDNNXo9M+bBWy
	3gFPevfYt909CxLB2sRGTm5W1Z4ehpWf57TB3lU73W0nLlJBmnatRKPfVVa82g8Y
	P1pztg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0s0n7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 09:20:39 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05b674e3eso30791135ad.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635239; x=1797240039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=;
        b=bN2on+E3vOCTS7dgrWGzoJtW6iQC1g8IjqN142GEUIU24sKDQp+u2PnlxQpijwlBJU
         /1MTwdTEYdVJEYAMc6HRLNSJw8OBP1bTbkxXpuAQQOkFFQRgdsMkUY+yYX5Nj8wX9Fdn
         qO9DNmx455VNEQkmJkTDMA+ZC0/7ruYnryFG9VlOd2o+9j8ZqEGXDOdJXqugcSRSapAc
         apkVfqdAPl1WrkaL62z/cN1JRMFQs7dn2NYELa+rj7WkN/UJ2kVDrdB0BD9LEyg24zK0
         1bzOHVqU0pL+lWwmJHdbCFhJNXV7mBhcU1nN6uO4PTF6v0vRjlFeBu9FdeYmp+ETqZ7p
         S3LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635239; x=1797240039;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=;
        b=gGdG6AhMuSHeo3erhe+b6vJyR7bU5nZpah9EiXWTR0iI2NM0o2CU6bJOgXNlcpLVPm
         3mE5PH3L1w6/f+PFgCnN1XNR4J15Qhci+oY9XBFwsXxLR5Ptd7nOq00dWp2oPPWm65X4
         XqxBTF3npVCyKexO97SWbf8rOBqbIJGsFBh+YZ0cLYencF1nF3lwwrT9MkB92fLUBtTD
         Q60o2sdyu0cQpacdpOWR3llpsN7sJfPdrlGY5dqC9gLPsLGLWaDxxdf8O6nMfbrHVULB
         xmeWdPpkUBsXgQlqalc9+DEayn3niMdioofLskQaalsAfk7EUapQDlbE0LjEHfZT5D5O
         2F4Q==
X-Forwarded-Encrypted: i=1; AL+hErHEYuYtaDxAFL8VtrdZPkBiCCbSGil/w6KHkQzpKE+2ZYbLJDkfvtGz9om3iYDFqiMsDDv03a9V6C/l@vger.kernel.org
X-Gm-Message-State: AB4q+uHAkB4QntPo6OXHCaIfnWHUOLbv/reLzoIALRtTYkxw2KzMhPYI
	vg8WWLOqPMtoMptc71VI6dlEK0owucuPvGbQEtz+ZmvvuskCLHs3468hDK/hP2yILuVRqGd7qST
	fj0YkB3mLA5Idy9siGdF36HFWTOtpPUKwAD3PpBWpnzKehZtCtYpDNis1DuHvXLkC
X-Gm-Gg: AZFdTZeQ3xL3RE6WSFDmBRcus4Rh5syf2Yo5YKfF3JWI/JylwFqtarbkwLfKymZjXUY
	mDOWIFt6m83kK0TrQ9OUPaf9mUU32qMFQSpi8qzPN54UHV2QoPaRLYizO7qtRdzmKLPJJDBtLqf
	sgtkP72vHnzVZZpgCTDtC9ugdpxpRWcGIMx8Or3jdVPP36yAYecJRW60sMHZLfF9xVZCM12E5r/
	UP86te3eABb9SZp8Qj+QvligOJn5N9F/XQ23otdLTqleixsmWE/SxmS1ZxCJH42ThaN9N5USspA
	Qskc114VBsAGd1GY7LILug0bHVAnlFQADq0xVjqyYh8MN0hOFHSeeoYri1FebbZfBYsFOBBcAyl
	n9Lqt2x+9AixaLoFl6jPk0VXOJL6T4LIZYHSYgIptGASAdfYlmwmpYhvxQSdD4fQMgrfgAT3QyG
	zyhP1Snkd6z4bYr/4qtYH/vP+u9n2r7/mffA==
X-Received: by 2002:a17:902:ec8c:b0:2f0:4fa1:9661 with SMTP id d9443c01a7336-2f1ba12d51dmr96575505ad.18.1796635238805;
        Mon, 07 Dec 2026 01:20:38 -0800 (PST)
X-Received: by 2002:a17:902:ec8c:b0:2f0:4fa1:9661 with SMTP id d9443c01a7336-2f1ba12d51dmr96575345ad.18.1796635238384;
        Mon, 07 Dec 2026 01:20:38 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798d2efsm45468345ad.73.2026.12.07.01.20.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:20:38 -0800 (PST)
Message-ID: <a0118a44-b1c3-4539-9107-6cd8247c4c4b@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:20:33 +0100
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
Subject: Re: [PATCH v2 5/8] drm/msm/hdmi: Add HDMI for Eliza SoC
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253356@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253356@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX/1d62rm3xm2E
 fseUHeYM9DU+1Pslh0pp3caHOOz65xOa74Sb5eCbi7Ja9vlkv6F4xIE30xUkhtAYj4dqt+Cr+7v
 H7eevhyL3PucevKZEU/+7Cgr5czUSPPsMB37LYvrd07tYoUtETv6IMbVtmKjhWuvvbso9vbFs5n
 RVrHsX/SWhVUP8Rb8I6qA+LVC8X6z3UHBfxt+a5IG8dboQv0k0eO2WD5JTmyWzOAZeF0sAmbN6R
 UYJhFh1eVeFxTdEE7z4agejZcP5OYyDJmrCfLqIirXwnjUaxaiDwXFWFV5ZzNofBOhMZGgB0oxO
 Yjv/dYz0U2zJU+7AFr7Zb0kpEFFbtYqA+bz6zBokaGdyNFtX2QjEr5vgx7puR6U5oiK8AdtAzhs
 Z5IcyH+H7ePOBH90vzbWC5dn09sE7jFJPxnzKQ5iVMM0+dE7kogWnf3ZFMAgrBuGy/jUKZ1S5oZ
 gdUgsl2r768Na6KNu5A==
X-Proofpoint-ORIG-GUID: 2I8vmENpjQeIXmM3Q7JurYW8h5sxayDJ
X-Proofpoint-GUID: 2I8vmENpjQeIXmM3Q7JurYW8h5sxayDJ
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b167a67 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=bnVPhv4hEBaIJJHQna8A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX6sftOJBwtIRL
 3iECOuNEv7OC+rIwTxnb2C3W9IKQT1Yl0gWNfswDibHuaubX4v5fxEqFAZQDX5O9ftiRitU0PVt
 vDs145RZUtvg/4yepkViqYDNDPj8yOY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070027

On 07/12/2026 06:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [High] drm/msm/hdmi: phy_iface_clk rate conflicts with read-only Eliza
>   divider
> - [Medium] drm/msm/hdmi: mishandled negative dev_pm_opp_get_opp_count()
>   return
> - [Medium] drm/msm/hdmi: unlocked hdmi->power_on read and PHY/clk race
>   in mode check
> - [Medium] drm/msm/hdmi: clk_round_rate() skipped when hdmi->power_on is
>   false
> - [Medium] drm/msm/hdmi: OPP vote leaked on clk_prepare_enable() failure
> - [Medium] drm/msm/hdmi: unbalanced clk_disable_unprepare() in
>   atomic_post_disable()
> - [Low] drm/msm/hdmi: incomplete commit message and mixed DPU1/HDMI
>   changes
> - [Low] drm/msm/hdmi: unused pll field added to struct hdmi_phy
> --

Ack on all, except pre-existing lack of return value for
msm_hdmi_bridge_atomic_pre_enable().


Best regards,
Krzysztof
