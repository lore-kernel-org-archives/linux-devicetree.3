Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951215;
	b=LeKGG6eFqn9PMbjzuiwXxoVvaPz63siRf7sHlEiuD8i+/Rx18Squ21F+BxK1+/RUTV6E
	 oSCvhHUHWYLPBlvDQsuHp8MaIopHiwrD12nkz9OeM/bMoHSdVz8EQ5BwDDVM5QZTQavHO
	 DXlIk2md0B0YjcYchSO2obqFyg866uUSogc+GfWzYdOgA9sNf+zFs41vwKsVPkfpdmY1E
	 881Wh4uGmBZ5bHEj4kyj/WEumiOzm1nrKrW5stMGAFWnjBPE1QBaniHkueTaPYs4bZG7w
	 UC3G4li8ta+5hFgwIwjZT8N/sYIctN2yniurLulSmMW7EnyVE+PFJe4Qc9nKa6aCb5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
	b=XXmICbOLZkV1LJmJgmEnZDHgBUxIgQAPBmb5ZfJweLtuwGerrCS+xn/7QK9/OIrmHyuC
	 C5IybzuYTi4Uhab+yFT98ttcYPZrVT9H9cefkZgUFM1hou9W+Kg7jxxd5Qb8EtA/knPEQ
	 fMQGgvjIUyJMtSrQIe2/UsmRGgnQ4UX4YrxU0JsN5IBf4U0HZ6keqPlER54kwm91a40SB
	 Wc9/0focWz3XDE+2T565hWI+ITcbx5Y9uqb1iJVSJQQyR0+mfAHKPnftfn6UnsUeDCy59
	 5rvzaGzLDpS325ZbhUvkv/6hqc75mjWQvK6XdeNBpbLw07FNpnTfkFWB830xF5gzLvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T50sZ8qK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAZ5YdHo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566A3606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 566A3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T50sZ8qK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAZ5YdHo
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELRd52350562
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:53:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tuvlMJs6APm6eJWNh6dqYduw
	HHku7MR9K63QZGqdbnA=; b=T50sZ8qK3ICdv2NttM3vSp4CpNFvvJszV8lEI6e5
	DitHt1F1bDN38LC/+iNDufkMaoWA6PpRDbLEP1QxGrvDMkyapQdHXfdCJLpQf2Sy
	c/AxwFhZNoeG0Qlly0o9/nlFkkGUWCZXIv4b6xJVbdO2yQ5+ccOr2SA2y5JQvg7D
	rgEVWIhYncyPCfjyoM7gAn6OusgEf1FFvg1uy/1osdAxHfBHgQkNS5AkFpB4ceOD
	gMZxwNbI7Abqaj88pyLKxIvk0+l6zWrZdKkRo4T9NrcIBW0waw5+c9eeLghBhYje
	KX0nSbE+cRiuFxsEurgJ2GwznyZ9QkxS/FdVhxE5dd0lBg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnk756-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:53:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e82c0d587so119929685a.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951214; x=1798556014; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
        b=KAZ5YdHoSJbbp13hCBrcud4/UJlBH2u8MYsWB2W1jCJ66eDhSkgp1v5mp/ALbEaXog
         MNAVe1lIY6iRIGmGd4Rjw1p0NYyEtB4eDO707MnIo9M6BvzT3OIQ5JBOeH2cyIxlfxmB
         R8OY+PwibYUjNH3vZH0sv29Ye7ySyadCP+aRZ7MSKo4o4HA3reGucXAjmSFM+D8hVXPB
         Q8R/joRyhg4SrxSnvPW+W9U7XNOMMz9untriOfjZ2BmCps/YLQDmXuw3HjxWpWEQL5fc
         tZQbHnMFSc0ikk9RvTck6Uz2AGGaTrEp7n+24oo4C70pSVKkznuVrdQkZ4PbfNHYFrz2
         BQLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951214; x=1798556014;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
        b=ceZQzmcUaHRoLIzm5CwaUXIo4+OMBYrb1jO5RtBB7wEiLfxnFRDOhwbhMcSzWdqMOg
         KW2Y42ArJHr4milVPoXwqFCk/Nl69/ZpMTRmkib8Z3PNB+d/sxHIGUY7Vo6vS7LNfhAA
         uE2rcgL3GyB7w2CQRB107Wjlc98VsbmADD5vqFobsZnxmwCbzaAH4PhVyvRdpyBZarDB
         +lKq1rfU3tqaLKkbc4NAKAOuZqoLFfVobbQwdMRSQhWHcru8fB7aU1dHfmfFfI0GBnUU
         ui1Ki6Ryu1nweucnqrRuWy4QRLGSbkC5/tMVAOAF12ndVOMOgiqggEvkry6FnCJpftIH
         hgUw==
X-Forwarded-Encrypted: i=1; AL+hErFyLgY8/qHoc1bH1l/eW+V/rVcrz4AIlovav2PWZlhtXCWSdQ4J4J7MEXF3dCoMKcoA8whjKU+kEGof@vger.kernel.org
X-Gm-Message-State: AB4q+uHWe0jmAT5uUSYq0p9Q38kKM+b4I+dyyS5L5DDvL8Nbr52b4WX6
	hx9JO3o+8TvV2cwhFAEGYkUL1dSzl8MoHELTppEdo8CMlStWyjBv6p27QuRuzKK8jn4nFyUs/Os
	Y4H1+xYBNJccCOtEWwWe4gxeFFqjlH5LEe7wJ3ZiDe+0Gp1P9bgScmq4iTB8Kd63c
X-Gm-Gg: AZFdTZevIpK1L6jMAXTsAAUQs8lLFSAI/DtegN+M52Ldx6GmbhjvENS/xlPzeKYhDIH
	OS0T9S11JDaSytp62+at3B9+5kI4ZieoaKIuu2YpNY5UEOkS1EIplfFLA0TiqgbhfnDn2sF1X4c
	pqDcb5QyzNfUdMvKDERVgt2FOhJ3Q6wGveN5TC9C364+fedYrRYB21lDJOe4uaqIaqcJJI0szIe
	5gxnYsBoomR6tWGAOeZu45Bfz6AtoS0b+W1ECzlqtOsGf5UQBEh0x2ReYnb2Sda7YjJuqmyPWmw
	Orj7jdgvGO/k2Gc7aO234vgDQGfWCCh42zZlh2V5Kcc2bk6w1t9N7IeMFriZBh0ONVuyricAOhG
	dcjQ+k/doFKWLtUh7XC3NH1lyaktxt/T8cN1UCqnH6xBpf0Z9RrkFBNz5jRLRvsNR8igIfEPw9B
	5uhEaTYSXMyQoqpDnMSBH5T/T+d+vMMRJqW1H1qcSfjnBpslU2JVWKkmGJye2QgL/amjHAcUbw
X-Received: by 2002:a05:620a:400f:b0:94a:7a0f:e844 with SMTP id af79cd13be357-9562926436amr356092185a.1.1797951213658;
        Tue, 22 Dec 2026 06:53:33 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:7a0f:e844 with SMTP id af79cd13be357-9562926436amr356084885a.1.1797951213087;
        Tue, 22 Dec 2026 06:53:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm26247811fa.16.2026.12.22.06.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:31 -0800 (PST)
Date: Tue, 22 Dec 2026 16:53:30 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
 Pixelworks PX8618 bridge
Message-ID: <hjn2pom3t2vw2tz54y5tdu7bozft7ixfrsaiqtibwbi3v2qjus@pbynwr3j2xco>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
X-Proofpoint-ORIG-GUID: sVzf_qFO3Z-XW3w80yANGJrnS0zI81Vh
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a8eee cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=09Yf6ZCghIuzbm9d4P8A:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX8/qAQBZq454x
 kQNp1exGH3f5Kv6Df8iLAnOdt8iV2xRqLbQOvhvcnCQulf9+dueagoF/79bsRqiktuimxYFu0RT
 F3AS+28tw7BilWKDLogoAM1CnvNQR60=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfXwlHrVv2LxcbY
 Aou+o5UXHsneqix4GACGLdbHM2zOLY4IKn/Z3b0NnCCjEN8AJJDdueomLzhHO4lk/nNaXoU/ofq
 grGNnbpgEgcemJsFrLk3Y8eRz4nNB7f8z0wEnm4plIWMjxIBECu2xzsjhDObQAsb0cLf41Dzeqx
 srZ9Ss1+e7hRzmnFsNMqPsqI0Q706CVCgxLM9DLG6SFBcb5bi5xVWeCg0136CkfHvoXqXDgVJSb
 D1S7K09x1d7RaVZS9rZsAHTkwmjvEsZ3U/vVrn71UpXY8rJyk5TqBeFr2hT63izWVxlZbkytkya
 ALAF4dXuWU+p2hoIF2Pw9W0hbrLWlVda5NYGtEV3pBu2IOyYo4vEi/fni9l7lanqQBtl8iqQ8Ek
 lRCsk18RAmvIDwyUGck3S2wqecXE7WMixEsrCBN1l9hGN28vzT+nz3h/XDvoQSmFRuSAXXx9xkX
 qFSNyfFtqCcCEVUrYrw==
X-Proofpoint-GUID: sVzf_qFO3Z-XW3w80yANGJrnS0zI81Vh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220043

On Tue, Dec 22, 2026 at 03:32:22PM +0100, Luca Weiss wrote:
> Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
> and hook up the Pixelworks PX8618 bridge, which sits between the SoC
> and the display panel.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++++++++++++++-
>  1 file changed, 100 insertions(+), 3 deletions(-)

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
