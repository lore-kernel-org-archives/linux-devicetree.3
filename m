Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360065;
	b=sxMx/tWguNfBcRhXl1tjJsXYeeqlSrgwgimI6hsDob6xhJeWlLpfPwn240YL81nD63xF
	 hOgP+jkutGAVLt6U6peoJDaBN4lTws5oKBnS6bk+3qIIOujyOeH4AItUtsbnCU2GABTrG
	 psTDVR4WSKoA6Z1cWRWvUdQk78dfrXvzifDpS45d18SmH2M+LvqiOfdIMNO9Gad+iqfHY
	 QcdVVuD0fPRQ35cYcMh0vqdUFFQAMrgnkgOrbQQzJYQeeI4CFsrsAV0+kcShkMRiWsWRU
	 poDU67Gsg5xXzvkuvJmcIaCLwLKAYSJ0nrtTrjMyrb9rlPvzjtYijEvY3uS4NvqXqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
	b=aXzFLqt1M23sRmsG0J2X19GQ13HSuMUeCIaHlvxAxSpf2CAxp3NZAWifeK1FlS0fHMR6
	 iuWt4J9Mi8MlruzDoASl2Ut1FAGO3WGgjdQT2GiBQwN2S5/cocwvU+o0Xmqm/8usMrOMU
	 ZQ7GQzT9bTS3g5B6pKH2w7JDTZBnOSl5lgMyAifZLpkb3qkIoAXLZma2J8BwrWz0NriHp
	 Yf3OniTZlEjxQ4vSB/IXg8qAinb8RYdZjAIpYKP0Qq1t8w5pMm65ZdRcF9LaG86gkhVvk
	 4pU3weW5LzuhEJD/d1u7+LCkPxIVLIRytkwnyrNtqE3Vuogx7HqiOSswQf7DK40T+nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1Ozfe9g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jf6j38mW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACD6606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ACD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1Ozfe9g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jf6j38mW
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwNl44031818
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:41:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=y1v5t/Qc0UqSGA/siIaJ6KBf
	aS0NBfEAKtL7001KKPM=; b=e1Ozfe9gVoOe14IZC1AjmIVc5oYnsx3AQ5xb/RY7
	4/X9Jj2XhIxeO0I03FxQxULB7kCkPZo+F+unylcslqRM8xWg0HfJigxI3SPfM1cD
	hMQ8gxYc+VMlanqOwglOWzOWLwpa5Gd+K0Zf8AJdj4oQyGtZaVSNHrZRe24lCHrV
	w3gR2IZIStSNRBXgM4vSiPILxfi10Anvb4uAIM1YPtJUmRQykQquwBYy1xo3ZBDJ
	ZuNJj/rXm2yFV2ih8mRk7tPYjXHWmToCgeYLbHOzhRhGdHke/dMj+LNOwfcbuRf3
	dlK+ZRZZ5BEwBY5sKejKbgVsdjFXAwjvJDRjvapyd9rnlw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabya2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:41:04 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so170474241.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360063; x=1797964863; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
        b=Jf6j38mWpzQpwfDsacTsNHOWftqX9KFbtygintvjRtTC5sRhRSy1BBHe5EijhMkzG4
         0xKa68RoJy5Re5y60ToUhu06AkW9Jfa5MKjin9aktKs6OAzFY3fTto+Ic7e++GaoYQ/5
         2CxYGD+v2oV/t4F8zwHgyE/z/JffJQJ5l1piJtUWY2+pd7pUplIvTlKy5qx9vAcg/iBz
         swnXiDVCD1Jvl2Dq8bLKsRJLTUbSFjUBitZe2OvGlOKxJky/q/zDFWiZ8dZ8RHTOP/B8
         XjijjLfrkuxbsHwOXWOfTxYVH/RWALkxiLAPo3wUIufOLuWa/+X4U9+33pr7ZmpRPOCF
         eudw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360063; x=1797964863;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
        b=gSTZRUhnWH/AXNoIUl5eodKRwUjP9avk6hRYuVVQzzsf7VvVbAdxaKFMsl7rBGqCtc
         ACFpc8YMAMg2f0UNss/sDLdnnzmQZo47DxHzyaMf4BveiTeeHVKIX9yf19juF9/hgply
         DwwgIaBCqkPxGiNkwi62fOQKXE3PW6U4yDBzD8+yA/OqDcK0Zk6LtGDCvEKHkdWFqDB3
         cjKXmtFCORGEP2a6/1dBDFXVP9xyDE5dctIJdfk1ytVnPj+v4J5JU2FIQnu7dS5PVefW
         QAUAX9priSgmRkb0qzmRyl8//kPAfxIh8p04U8M2mPb+kk/WPrEr9KsqBS4F7Txgb2GH
         4kdQ==
X-Forwarded-Encrypted: i=1; AL+hErHNgab9G7ppiN5T+/yhs8E7hKxvzKQ3oQiEwWPFo1rAztaY4awN1iYt1LSL1mTYggGDeHeNC+loHhz+@vger.kernel.org
X-Gm-Message-State: AB4q+uHa1wpBBC0A4PQYETnENdcn7SD+uYe0fjRiLSX2wvMDXKKDAEMO
	dOOC9eXXyq6MoJplLHk0hpeDAhIDe3GXTGArjUevfGcMoGS44hzfIKETV62eiFbiyka2uGkku06
	2fUSts56v8kSsUnJ6Xz0lKaCFV3XAkIWFv/rnKWajJxEQFwIRipVA9vPD6zkA15Be+jiBcu2G
X-Gm-Gg: AZFdTZcTKmSP7w5OBjc840i2W3UNaQmt3/Gtha5JGSRK8W+UzX2iOyH1COtmmzbUDa7
	h4AoJUkDPLYnaOnnccjkcbUTAktAFSF2U0K9sKs33uzi/x1N64d3ihm1mJ6ZCbnVoMofxXMe2B7
	Od0idu6mbXUSNIid0gbT2yL5AaxIZNmd2MBALNMpdUzoh5OzWukny/KAjlJRd9Z243v+lRR+xdO
	XmexzgKdO7QXRx7XL6rWt944StkEQSu48hVXRKiykQJGPPFbBhHRwQrrJc5pIp45o+7oAbW9oqU
	IzAYVmIvm5VsD+37iSmAqW9zLwFwH/he7WstTaudU5t5Ukwpb0mGN7GdmAv38ZgdCW0h0/RP4ip
	ctB48u56qWpNXXpVmaau9bx2OlCno/gIHdjIuXob0icgDZDPOrFk/pWIB0AZ9Mi+cV4GgHBkd//
	hZxN+AheH7Ih0P0ad0LNEPECpEdpeOqZ88SngkTtXxwckqHNl55Luc8xIjHuSmdv/2OKQBJZQt
X-Received: by 2002:a67:e70d:0:b0:7db:32a8:63bc with SMTP id ada2fe7eead31-7dbcfe53452mr307890137.3.1797360063283;
        Tue, 15 Dec 2026 10:41:03 -0800 (PST)
X-Received: by 2002:a67:e70d:0:b0:7db:32a8:63bc with SMTP id ada2fe7eead31-7dbcfe53452mr307881137.3.1797360062738;
        Tue, 15 Dec 2026 10:41:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c80bsm646737e87.57.2026.12.15.10.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:41:01 -0800 (PST)
Date: Tue, 15 Dec 2026 20:40:59 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Peter Chen <peter.chen@kernel.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 03/10] phy: qcom-usb-hsic: do not run the sleep
 calibration clock
Message-ID: <2ruutrmjmwqnc6rau4wkyaocynro4kp4xfzaf3kwgj2psturz7@46ncjpnfxql3>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-3-e5f93ea76ffa@oss.qualcomm.com>
 <23470e04-eea2-413d-b055-7451fdfa65e9@oss.qualcomm.com>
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
In-Reply-To: <23470e04-eea2-413d-b055-7451fdfa65e9@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX6DX4GXiV649R
 s646sNLh2XxDFPMDr7zTuUJEJbUSl5BeG5cqgbnf1ibMCGBUuQEq5FbfCAnFoLxPHFU0uOjPDqE
 rwubb2gBlMhmXB0B1oGlGmTyDdgICdo=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2189c0 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=6nj3s22b6mMzZfExMwUA:9 a=CjuIK1q_8ugA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: S9oKB0VI6vzMo3vzHhXy7cEGV5tdoTIF
X-Proofpoint-GUID: S9oKB0VI6vzMo3vzHhXy7cEGV5tdoTIF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXwcZGJ0t98i+A
 a7yOEukbnS9YGTTUWAxeTzm0imItGLvTLYrjV6oTpRqCMEKgEepKmb2d56JOlDx04Puw/WFVAda
 eJlWlKtOdc4ggj8Whz4oRJo9sZUJuWdNaMNpCgViTo/Psbd+NwQeIqa7NE7LHUxKqWwuWf3JT/a
 DdZ2j/yxItykgZQDZ/0ntOKgsIdnUU7JEGUptGTXqLJ1Xp6aobIEHMZpEAOdBuhDMkGLi63Q/S5
 6ltEMFqpqFbaSMSdp9HNu/SXONS+Lr4OYl5myDWxbNeJ0mcMHWu0+UGHFTSmZjqjHlfGvCBZj/o
 VfWvp9xDgpeMdrYpUJ7zIlVVK+luxs2PNWzU80ofQRCDc8AP74xZaD3lW+tZAU5cuDtRFE2w6D+
 2a7cHzuukEkUq19EglA5Hk6UN8kfJg0sR0YwhzrOz46vW0n054C5Ckr3ogak3zmZSeVYYtVgWa4
 iJnk8rbws5TKIEMws/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:55:06AM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > With the cal_sleep (32 kHz IO calibration sleep) clock running, the
> > HSIC PHY engages its sleep calibration: the strobe/data pad
> > calibration converges to different values than with the active
> > calibration alone, HSIC_CFG reports the sleep calibration state, and
> > the port no longer detects a device connect - an onboard HSIC hub
> > signalling its attach after reset is never seen (observed on the
> > APQ8074 Dragonboard against its USB4604 hub, by comparing the ULPI
> > register state against the vendor kernel, which never enables this
> > clock: with cal_sleep enabled ULPI HSIC_CFG reads 0xab and the pad
> > registers 0x0f/0x0d, without it 0xa9 and 0x10/0x10, matching the
> > working vendor configuration).
> > 
> > Stop requesting and enabling the cal_sleep clock.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> it seems to be used by the slightly different xhci-hsic driver for 8084 

Yes, the 8084 xhci-msm-hsic driver enables its phy_sleep_clk, but that's
a different (DWC3/xHCI) controller and PHY, not handled by this driver.
The msm8974 vendor kernels (ehci-msm-hsic in 3.4 and 3.10) never enable
the cal_sleep clock, and the HSIC connect doesn't work with it running.

> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

-- 
With best wishes
Dmitry
