Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335279;
	b=QQy4m8VumhzQx5yW1judYJ1Qifaq22T6mX8Hkcuk4/2bQvo6GVG5s+GW6G5tIxP4kZPj
	 KEvd+yl3UfnR1On4q01bf87rZPcv+Ixfnl7/L9/Qr5vWHKDwdlWlOh6IFjKnGPTQnNkSO
	 BZSwWyi9OmmBdJGDvw84ChiAZbE7JqJF3gR/sHVSCJFw3qMs0RdTNH+aCN5gmwHq1gAv8
	 EpsOUHtTVsIPGmrJOhJ14aagWEfs5sdeOAC5plCfWTpz7Xh2PLlVZRDUs2CWAbVUDnZHn
	 fDi6bKfeylRMPrOrZRbtsVulU2uWKSsGtHHi1/X4hiNLBOCPmls+0cc8jddwa/mL2+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IXhHB7F9hdaW9a2JUpwc5NUaVQ9S+uopSAL/kaWu8fE=;
	b=U9wEdJa8QmRa4+qt7tTD73V7e1zGK7GcJ7OIqHYZ8uDKXGxwXJr8sS0LkGFZurqvzhl0
	 TSIZskvC41Zj0Zwhkq6NHy5TeR+z5tUSh0/CHoNCicoPds6UkjlRYZ7K7ViHtv/lECDAq
	 g17nQDbF7ocIatv83ei7nuRlrXvyK55VSJbdjeF+Eewm8hWRoQfQPTCtdlSAsPdCaGj+y
	 QGmYV6O5ctsx59yL073+oY/CjKy+Ib7d2r38H9EoB4Y3Z4fI56EJnTjzluCfBbMOV3jch
	 21p1vwM1PjN+ur+nVcOlfR5HvGJevy79+UTIOVAtZOWlNyLmh/ppUqPrtPMc0NwOE4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K8XXg3FM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gD/k9t4N";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD027606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD027606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K8XXg3FM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gD/k9t4N
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nDvr1748462
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:47:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IXhHB7F9hdaW9a2JUpwc5NUa
	VQ9S+uopSAL/kaWu8fE=; b=K8XXg3FM4fE1ia4Ak0n2nggeF7bwXsxQny0cCWiB
	EwOflH3YiK9hTGANEQrztfsG7qRTxD3gqAB1Kv7xlhlExQk7eF83qwL0vt0Zm3Pi
	pgAx/Io//aYrQ37OkiBlR29yZzEXcPbyhzbe8biGD5861CBccFwgSfJtNpnBQHw8
	S4RSpUjAzDPki5+mWfoOvgN5yJduAI4dEZt6t4i53AVEzNWf3w5hEvwTONS4ddW0
	q/0uki9pyaAW/cXk/XgrEQ3ATDjvYxzZs2kJP2YQcKzeSRcNO4+Ahq0JpVZZU6lk
	9MdE1tkU7JB6Ki0Fmlu8mUU8pICDJowM0BO7U77inmcVxA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1b82-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:47:57 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53639e47be2so9495351cf.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335277; x=1797940077; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IXhHB7F9hdaW9a2JUpwc5NUaVQ9S+uopSAL/kaWu8fE=;
        b=gD/k9t4NZ1B0Ha3mu1y6va/HOZgNywyB4cQt98Vu2+shBdvcah5TgfTAb3Qmo4gMtz
         cPFxOMuqMVUXNA4vRI44gfj/diNhZj2aFUGE9Nsh0/GlFdYWGbKjrzn4nZuLPpa0y5Re
         Q3Mvku5wo5/TyFDjqlvKJB13tHQq/+uJJk8ziyQFe1h3NzHFpghX23eYLIuUV7UQrT2k
         Qrx9RqQJrxZ7UjzPkFbVmqW0336CzoyqQHqQzsyqpI4MLyZnqiN6NKoXvOud3PZVLBu+
         2gkn63Y33TauY6Ov2KCmVdde1ZJA6LnP7L9I5y8m0TLbBnqsdJARaSncS59VIXgH5SA2
         4sPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335277; x=1797940077;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IXhHB7F9hdaW9a2JUpwc5NUaVQ9S+uopSAL/kaWu8fE=;
        b=WQ7JFsMpb0gsNGPFmtTvnA/VHdrS8yGpBvtbE9W7oW9G4pdzHYG/Bm4/JRt6N9plQI
         p+sD0nTIibNysTmiKPqOb+ls5txIk+KXmeVWwjVOamn7594rsEXALC8uhg0ra67Ucasa
         nkZFWM7OF8vwHJ9E/SeGbzykjcGOC9cCIaxtZsLae9GQ2nVMl7LwNsbOd6BXYZNSpXXS
         tj6pUJx2oeUgD5P93Y1apAxjdRFpcltb0H2Q2BNkW88T7CgIlZLIVuZZRP2jYagA1/0u
         fRJ76FhC/Pad4RaFQ060zz4Eh2d8ZjRalw4UcMzmfXI5zaDO9T+buX7fet/pw6SwJ4DN
         Ffkg==
X-Forwarded-Encrypted: i=1; AL+hErE79zSWqeGi8sEh2u7B04tjx5CaAZnlmaV23DyAml0UNuxCVB7u3+BjQkG3FUK/xCGj0ShHcuZyR3my@vger.kernel.org
X-Gm-Message-State: AB4q+uGgoxmfF1xHDVyP01c5oozVzZDcJM9Ageq+cBKtimEdtcAHml84
	CMdSwFPDTYsOGLu8wcIYk7LInQcBHu1ul8/7cKfSPyXdJQNWuoncYDKKmDna8VrAVVQaMf5uZaO
	1FDiymU8baaA+jRkz8+qoMdvTvefir1E3lsKoLq6u1jIZGPnkbvbmTtftRIt6nPOz
X-Gm-Gg: AZFdTZfqyc19VYdGUx6O+Tr6yJI1LlcYSf0v+UXJnFnO1H0zjc2Mh78/USVBRbCZaBP
	XmB6PCigwxvRDh6gaCL1GRe1Sg7HTXKkvUkB8C/Mvwvfvrb/tjM2cPxkLjHkQqNy/P2wh59kS36
	8P9pI7yJoqnDotpjYqLIHx+HNHUaHecLePzASXFMPsLbr6e/Oc70hx6EqjfPyyEf7VYbU4pif+F
	fxNhTXgtjRfoQTR0MGh3ZViPYzzXHePFkjvr7IYCYB1GhhpaXFUp0BP9WAPDb7tegqoBEQ34GSZ
	63Yzh4nwOW5bf0KeLeyg5ajhb5Iw5cTc4d4Crlvo1PNLiogd+hLYPClcjGqevRpc4bgAgjkvZwP
	nAv1FD7+gGcKyBPDtklOWYA3IwghHxsb6Ijof1rnyxiR/QF5ExyGk5AxrfbgC6nQNzIzz6F9a0A
	==
X-Received: by 2002:ac8:5e13:0:b0:55d:32ed:38be with SMTP id d75a77b69052e-55eab5aab78mr167612481cf.56.1797335277032;
        Tue, 15 Dec 2026 03:47:57 -0800 (PST)
X-Received: by 2002:ac8:5e13:0:b0:55d:32ed:38be with SMTP id d75a77b69052e-55eab5aab78mr167612141cf.56.1797335276434;
        Tue, 15 Dec 2026 03:47:56 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5807sm3330996f8f.22.2026.12.15.03.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:47:55 -0800 (PST)
Date: Tue, 15 Dec 2026 13:47:53 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: glymur-crd: Enable HDMI output
 via PS195
Message-ID: <dyhar67m7zriasguncxqk7bkye6so4tksqryzhbuve6snyslhf@effujdhz4ggg>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
 <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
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
In-Reply-To: <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2128ed cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=PNVNQbLzPbY7xtuZYiAA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX6uaRnOQ45QF7
 qeXKVlOvrwN2RP6fRT5lKqE9i6RO7HJv7wIBW9QzT5+1MqXpXhF6h2xv1QYYskzUR1i0Ek25xbO
 Nfi6FjUB2NaXwOK3xyq4dr7vjMCrd1V4yv+Re1fwAs4NHWE9Bq7/OmO14STeCyW/vrp0aouTyke
 8LZrgfghKQij9KmKgkL/3GnspzMT0Ll8qOXnslrGBtmZ42CXza/itfbzvVWV1QPPDGVPRJpkFIT
 1MtS8Qx2IAsCXYQ9mvasqNFYKQG6br+BTyPt0QZfjf2Uy0oqoe3iSs3XcSMQGmvwjC7SGoxx7Il
 pT2HtvHzV8NvPgEL+67XQDuyMEmrmy3EBp+ztxvaFSixr+gcRbjJeDISdWQLad1Se7idm8rmg+C
 jMWmKoZVvHWYNqkZ6vHh46QjHiYzuw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX//3K4yWELSHm
 J8bp6astoC9PTw6IwtllPJqZc10/5L4XzUUfsGrhpOQrre3OWvmaxkfi20k2X8wJJhd+szv8k4p
 4055jn+cAzCs2Cc8x/hrQYJ73npw3fo=
X-Proofpoint-GUID: isvxYqNLTgCw-LYYK7dGoYB2il4FHgED
X-Proofpoint-ORIG-GUID: isvxYqNLTgCw-LYYK7dGoYB2il4FHgED
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 adultscore=0 bulkscore=0
 spamscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150046

On 26-12-15 12:42:46, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Enable HDMI output on Glymur CoB/SiP, Mahua and Kalambo CRDs through
> their shared glymur-crd.dtsi.
> 
> Describe the PS195 on i2c13 (qup1_se5, GPIO52=SDA GPIO53=SCL). The
> PS195 GPIO11 is pulled high on this board, selecting I2C slave address
> 0x48. Add the three HDMI power supplies with their regulator-enable
> GPIOs and pinctrl states.
> 
> Connect the four-lane DP2 path through the USB2 QMP combo PHY to the
> PS195 DisplayPort input, and wire the PS195 HDMI output to the HDMI
> connector. Add the GPIO126 HPD pinctrl state to glymur.dtsi.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
