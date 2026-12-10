Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911382;
	b=IcKGVw9u5zOol9+BTmk6YBa3RQIRU3V8mkBqARHPp8fX9ggRRKzQvSz3ZYetwCpGdrar
	 z4RZlw/SLjVNtXI66gD52gaqKXsnRa9EOO0KWq4vRH/eIvx1divchxG3BKD7qFeoB2OBt
	 RG2oSu2TGrQYweAgI9kZvsNFzbl49QrRA3MKdulguv84sedO9+9PcLOhI/U3TKSu19Fbg
	 dBWp28EZxhVq2QifY3WvZE3ZT4/EQc6aJHItj+JqwzA34zK/EcfJRqVSonRVpCt94hM/E
	 clkETphf3M3MYFILpzjEJrT2gLg9oNUrdCS/CNc6ZLUOJYrOynIxnucYigP56yTox+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AsO+uTR0eSy8C3PnoF7OuuNo3bcwwO7KUuD9EsyK1cQ=;
	b=w97q+07u/CVSnbpkq/q0wXrHiDU1jFRYXknF2cpx47Bd37huktO5vxrc0gulroO4yE4w
	 dE5CQw4bkqcejGvVW3+GwHHOl+G2yuHV1XDy6eJEYEv/iQP9Fjr6K4AQDoz2jPaVpc/6P
	 71f6jd0+7qrVRIr9evY+Q1rYQ5yAPyV1jFaKEy0aA0FIqPzc1dwsPGcE+H2yBoWUVl7Ak
	 a/D0SvfE7g/262OnZ+8zLRyb6DmOAsayDC2CpJRDXB/DHmZ85ke81Ls8t42hMljh0qlZh
	 0quDWx/OhFD0sPSIWyz8mJCJ8noZ/+Yi84dUHclAgWXe0NHxaHskAfmjc3spN2eRXIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ODDbPcIN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X9CdYXcs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2458B606A33A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2458B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ODDbPcIN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X9CdYXcs
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADCR883900652
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:03:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=AsO+uTR0eSy8C3PnoF7OuuNo
	3bcwwO7KUuD9EsyK1cQ=; b=ODDbPcIN9urX40oFQMBImHNczwS8DM7WiJdXMVzG
	rHmsoDHDu4XpCjhlgTqAccyIUWEfZqAk7QLMA/HhYIB9lLKxJpcVmtCNGeOPDkYl
	0NrJPU0XdD/5xjwbvsLr9LLLaUq2FFnHCDFsM8ZYSW/AYFQGZIMEniH2+8si1DcF
	4tlE//MGXgZwdYHojEQ3oRAZFdXUCQe2vkl+CdCA90r4MHAfzmNXAWM8A89L7y6l
	e39XT4iwHIkf3SPoqEpsTAkUbCvsWRW2e/aadLqYqOF7NxnUoWOsRlXZDC3I+RH/
	E60zVGpuKBl2eqDAxaGAur3giQ6AOmP9qmxTZj7L4htuMA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjheku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:02:59 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so1094402a91.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796911378; x=1797516178; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AsO+uTR0eSy8C3PnoF7OuuNo3bcwwO7KUuD9EsyK1cQ=;
        b=X9CdYXcsOrS/vWbfipWJYuDm0c2M5bkSanjN1fWXXmpybiVNjH0SxqrPPGELXT2y+v
         +7pte9IXcu718zlih0Etb0xFEVF8b0D6iihx2q81/LWC6ewRp8V33r1ufGofn+KNSi5b
         PKwpx7a0yNPJmGBuQi39/0dkY7Q4VyAVGs1QyxxEKGdqPn8Z4p/nyj6F6ZWCt5u8C3+o
         j1I++Jn2iZi29bKyZ/kX0Kk9VzApeYCOrPkbuUd5hw6J4JpNrXN9ULYihUvLk9cn3odK
         zoc1V+KXYnq7cGFDTkUxeGuhfXsZ6mksb22ItZanmX+118b6lLJIoc+2JG8mY7n5nj0v
         ecbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911378; x=1797516178;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AsO+uTR0eSy8C3PnoF7OuuNo3bcwwO7KUuD9EsyK1cQ=;
        b=ZM1HJGwhYjpxNic/+wnEQwU64t6USHDu/8qt/nWXWN+qRCQLvg39U2urmXHctF65S0
         sfsccmEurN1xi650M+z1ytClX7StNPlYWLHQIHqzBwpgmHZuOb8ZCjuSuJQbVsq1TcsF
         G2/5eNwbVZR1fBgw2Wmc2a0rZHrFRgoyWa7tH9q7XmpysI+V0eQ6i1k+JKdr3i44nKEj
         vQZWGHF3ZOJy/Swj6PdHuZlInCjokqqync15/w2TZdkLE0iNeuTc1auMgYb6go/1tVp4
         xwf12RITrVKO8mMwW/347PCF8OcPI7nCy2ic0bY9OYdDInTDn8nucvDC8JgLGGnj8L8t
         PSZw==
X-Forwarded-Encrypted: i=1; AL+hErGnYXaDHbuPmsm0piNbeDBJLFyW3PiErrYRwJ3xJ+3awMV1lHcg3Rba+49DTk8PXMWHvtdWZoJ3NJ/G@vger.kernel.org
X-Gm-Message-State: AB4q+uHp9Yv41LGdXtvUJeQwD4vxcRNXSqZBj1nIf/6ZhvMaa01xAbWH
	clPyfzQgKnqUpko0I+ohnf0VpMKe6SVrjh3UNXz2QkWDk4G03mlywAyvn7wbwIyY3jB82Ihkj/S
	7DLWDXLH2z1C5akGhvo8/ONA7hdjVoJEzaJjhDjH0TwMbZvDsKC2D0/kfchAgFjWo
X-Gm-Gg: AZFdTZeR3zgFBzZUyd3eghX0+axsVAdIIFGR8tWkAE0O7m81y5VnPCBatiNZCdYPheX
	Ki93h1q8VM5NSODdUv0mS3wDs+yPPJ4XcXt+TXX51CX4wAbVLJR36lmFg9g2UIHIsz3CIrq6Htd
	cMzy6v2XFTVcu9Jg/0vwCBv47hci8eqFr+i8RQO6oHQghNU2w4om2F06B+OALNeiEYzjlEJ4KqF
	GlLeloKfeI2iXdtrFzKfvLsVAfD0731+TrowXLd5mhPVH3Zj1tWSduZheNvhxWRNWs3R5ftQTzp
	4dC16f8MpyTItBs7JNtvBuy6XOgjsm//NS+UxNShEJ0iTJ+jNYtRXYcm0HoEdkOpIHD7enfqs4K
	ko6LdxAXPbBfS77fxq+rFLGedfWm9YhmWNdUcHXn4Yx9/REsvcpbu70N3il3XOys=
X-Received: by 2002:a17:90b:2d8d:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b86f393c47mr6459112a91.36.1796911378287;
        Thu, 10 Dec 2026 06:02:58 -0800 (PST)
X-Received: by 2002:a17:90b:2d8d:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b86f393c47mr6459071a91.36.1796911377715;
        Thu, 10 Dec 2026 06:02:57 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b826sm4212060a91.13.2026.12.10.06.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:02:57 -0800 (PST)
Date: Thu, 10 Dec 2026 19:32:51 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v3 3/5] phy: qcom: sgmii-eth: select init functions
 through match data
Message-ID: <axqxCzW3F01IUn26@oss.qualcomm.com>
References: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
 <20261210-nord_ethernet_serdes-v3-3-ea7a25e2b89a@oss.qualcomm.com>
 <axqv_0fQC5YgAszJ@lore-desk>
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
In-Reply-To: <axqv_0fQC5YgAszJ@lore-desk>
X-Proofpoint-GUID: Ca234_4MnwsOhrLyT88Poquo2nE0v652
X-Proofpoint-ORIG-GUID: Ca234_4MnwsOhrLyT88Poquo2nE0v652
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX7IsPwjnEWX7X
 babpVZFk1fnIqdCSC7HZe6jh9SBlkOL71ZrGK6f72kawzRyGlM5OGNCHw9sR7MvCydz0ub9k+rd
 94sFjSDYecP/3T0buEiNEX8H+l6HP7I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX6YRjpyS8STKK
 X6vUt2+ahjxg79J9tohFthigjP5VWaC3tO2JJ3Wr/gxk4Djn4mORPp5hqlu/hbzgVLxhQZwqiAc
 rfZeMYfibVTSqiTW8DL3/h00dWXN49cfODL9nH/76VI/WYoxpPDvggBGq9gtuiDTBBfjzUUi6SX
 JgSzUXDlrX9HqChlFqV8j0bYRYKySSMZfmNICHfnt7BgqDsHN/L03MITrkIdtJ4fL5MOHOlCwS9
 MfITVPPyfy/sRgDlaAxqHMSTO9PwdWzZEAHK4zQ//guHBI/NKqwbdvFDan6lJAk+jgN9RqQOXtt
 yoTe1YXap0FzsTR9QachkAbsqMPnSV5IEJS6sJtKAK52RaG8J+zLOMDqM8b382heX+HS9Z86gul
 FCZ6O2CN7zTNXLRjlJJ0scvzzzZHW3DrAiRIBoMesq3jmWUqtt9OwTRtQi36qbk2IG7mFExPnNB
 wqMfaioLhJ1fygVhW9w==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1ab113 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=aHmkatGouPaHYk3_CM0A:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055

On Thu, Dec 10, 2026 at 02:58:23PM +0100, Lorenzo Bianconi wrote:
> Hi Mohd,
> 
> just a nit inline. Addressing it:
> 
> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> 
> > +static int qcom_dwmac_sgmii_phy_init(struct qcom_dwmac_sgmii_phy_data *data)
> > +{
> > +	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
> > +	void (*init)(struct regmap *regmap);
> > +
> > +	switch (data->interface) {
> > +	case PHY_INTERFACE_MODE_SGMII:
> > +	case PHY_INTERFACE_MODE_1000BASEX:
> > +		/* 1.25 Gbaud */
> > +		init = match_data->init_1g;
> 
> nit: I guess is more readable to just do:
> 
> 		if (!match_data->init_1g)
> 			return -EINVAL;
> 
> 		match_data->init_1g(data->regmap);
> 
> > +		break;

I had done this initially but I didn't like having an if statement below
a switch-case. But I don't really have a strong preference here, I will
update the patch to match what you have recommended.

Thank you for the review.

	Ayaan
