Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489749;
	b=bJezKmpPLyRWMhU/jiVXAhjlXUrmvfOWDWA5CbW6kgJEYzhd0M9UUcEadw/4+Qa18RtT
	 mVvN/1uvydcpAHIBNqTmAWBHjyGj3oCCn/zfkzITLoTW0I+Y98aRgJJTzW6O2bI7TF7Di
	 Tt6Xw936zQ3pJlgWZsekAQojY6ZR0jZT0VPpg7AJf9ItWuLPOWkrLDYnqmDl38gYl+x+5
	 F0r7cVT5bPuZ5NN7H6qRevq6PAouaqbUB23aN2DP8qjT4lh7JYxCl1hGQ8A6X8AHLN9/H
	 kS5hAuGxb+aVvQt0fgswxudNZK39KBFhNn6H35R8tISkZ4ZJiW0pVS228L5cRCwm1aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
	b=43IR+viKvPsadQ60hcyu6g+x/MKZc0r/9Q5K9jeOeNwJJWv9YYb+51e2e9i7cesK/m1+
	 8ca7FOt5zEJgeJOvgknp+9svarR7lrN0JhLnc7Po/kLdn3CZZU1lzt1cDRh/i4P0N9R+m
	 Pg+UZZtp62p8Zhh1KstTzqJcnSSi8u3Kf8qCM+sXqvEHSfZJrEZgERIiYd3C8Xxps82Wj
	 Rj487BSKAwkHFGUNeB9Zun4JiqbajVDZT4pe8p6TVpXFYLzX3HKAbecFVwygIkBsb28Kw
	 DUU7TBusMBF7bd8Zy8SzQCH4smNj+2fhDiGNJ+tnjehv/YgvpDZgU/yPNU5PMSapnrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AAbOci2R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fBIgs/si";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F5E606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AAbOci2R;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBIgs/si
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bIEl4158257
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:42:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=9q7oc+1RkrLFopK155+sMwig
	WSAN8lZTwWxRyGMh24c=; b=AAbOci2R1027bxU72PXvB4QsRcsR+Mb6zhZxXz/A
	VTiVzLqpdmxjqWDARsCSA8lN5u+CsYFoeSa3by8R1IP4i+pHkBZKcZ/jnwhV2D03
	LohRBLDxRDSsQNyXACC4EztowteShcCGO3XiBiO7UzrHc3h3xulxRWcGJggBjnTA
	p6rC95uK14TWXAFjCKdDwGJSq9DNFsqsDJ6wlV8V6AcQz26woPs3V4JVWjMPK7L4
	IQZP1YUjjlPZCg2adFJ3RUDD41i1hW0g2eo9zh+vWaV7pzhD3uJWe0Qgbr/OQ6tr
	KWuS9NRVeIHnka3TIlCp5Mjd/US1AF+PSfqA8VrZrRNb9Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2abx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:42:27 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so332633a91.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 22:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489747; x=1798094547; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
        b=fBIgs/sisbrfuPPvG0ob4CGCUznKvI9xQF2I3exVgQJmiyATchhBL0Q/84eMBIFffk
         h1ZB+czqgsVSA42DHyxbmjbfvUJCvz9gaYlLb3an9rX8SzaUCJTw9lcK2I6hwP0M6t8s
         cN+J6zZJbwhbudRCwCVxOo11Ty/Ia31jxuECMkTnhYQ29uv8r/FxuIl+t7VmrEg6AVZq
         KmpSxhKJ29Lf0tcccXSi/OyxhBgKKph++4hdM8RtD0VUqljxRtkycP84dvWn9+REsw3m
         Txbd/QgcvHqdp3iPazI68QmsRUn1qlx/dpfJZGmHio+I0MLJxWCmZcVHfgXwQksDl9IA
         El4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489747; x=1798094547;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
        b=O0SexYVajfm3puD0ikuyPjviQNohhwqTNi7gM1uNI8hkKo2Q95hPuhnjP9ytNvRp9S
         1X1xU7A8oQqXwyq6CqMljZC33r25OtPxYn40mNZ6cFapsxZ3s4fEQ32Tmq8LGSQ5d7SX
         RrRLvo/AAc6CjJPLjHP9bnWJjnlScjX5sU4Y+ZrqkQK8Iva++0JCwpn9RzvTydWCVkR6
         HnSmXWAvUXHLxkaBCJZpsmA6rg14D41H4KrqhUpLh3vWbeydsT7WBspGgW8vkGViUZZb
         SLdrNrkpPVyVKVF1nYocLS8Z2VidOjUJIRWBjDtmKtW7NJH5TPynlIWw9ujaP67aG9LG
         +Hnw==
X-Forwarded-Encrypted: i=1; AL+hErEj8kAwaKecllTU+0MOHu8p3lB2kTSZlwmrsti6Huj2B1B7EGShxaOLB6fI+wTl93G2N8jwKGKa1KXm@vger.kernel.org
X-Gm-Message-State: AB4q+uEX8r4RBU2GNTWKopPl+yJy6MoQf8XI7GyKJlTf5barjb6SaGL+
	e9RhdExnGVKVv+Tyb36JsNaoaVQafSvIBp3Dku9tk94QPKdmogk8K/Iyzk1an6jJpDzrojwvt9H
	RsfnjhnLI8OkexYJiMlXLNamHIOPGGr2IroPHiP12W5OHsYgNP+0u1I1cpOtiu4oj
X-Gm-Gg: AZFdTZc8U/SE1oEj1rdT4sDKX/erOIGAF0vuFIfN7iRKfH4dPoc5fl/LsPZXteyPI0l
	GHekG+r6YzhndVBFWZeJtO7S9WXqfqyWUxSdpjxPLkhCur1fh0drArQ4OnzmRIx4lTtwP3QCKlf
	ZN4C/WKtacOhe4ToD3IGTh576K/yuSvWbc43a5Tc9KWs8e1+/RJ68W3eOVJwuSK50/Xr+rWihwr
	UN8ofjGaUMTJ2j+MlDuNwYYfKstYbMk8xclcGN1IEL2JHArwzTNC5Knm2eno6RhJbGxEoNa/tlZ
	mNIF4faWzwRGmxekZA/YuZR8o0A+rhmz6hjwDhl3hZip487AJh42b/73yhR4Q5nCFxTOr2wfxL0
	z4oIuR9NN4Kb8j8kzudVzeqX5Bsnm+5D0S/i/E+b73Y8pVv9dcZv54yC01DSwHE+rJLiBaxRpdQ
	==
X-Received: by 2002:a17:90b:540c:b0:3b9:47d5:4c41 with SMTP id 98e67ed59e1d1-3b96f55a249mr636293a91.6.1797489747127;
        Wed, 16 Dec 2026 22:42:27 -0800 (PST)
X-Received: by 2002:a17:90b:540c:b0:3b9:47d5:4c41 with SMTP id 98e67ed59e1d1-3b96f55a249mr636266a91.6.1797489746583;
        Wed, 16 Dec 2026 22:42:26 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm14555464a91.15.2026.12.16.22.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:42:26 -0800 (PST)
Date: Thu, 17 Dec 2026 12:12:16 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
Message-ID: <ayOESFhBoDzuULDw@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
 <3f400afe-e157-480c-a08f-e77e979d590a@lunn.ch>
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
In-Reply-To: <3f400afe-e157-480c-a08f-e77e979d590a@lunn.ch>
X-Proofpoint-ORIG-GUID: Ta6j1td_f2KYCwFRRdh5Tmg2qJTnmPYq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX1vulN6Z9Ppth
 vBNGWMu74N+vW3gxaARe0R8kFWmtPn53kZEaoGzbJagaShAHjoniRFtWPihggAH0LyV5Y3oReFI
 dEVX0IgJFIsl57lUi5rYXL95a8WNcM8CCDfSRQbnIj7mU67QN5L/PgHf+E32i/pBRBIEKwo71YG
 oaU56GdO8RqZHUKdkSfUvf52qqQTHZvwP8Z4Lsbx21XhfQUAZmMvJQc1bVjCp1J6etecdLnaScn
 Hxi7/UcLWvgWgdpZrAIAHhpld+ewWNh9vDiSu+Ed2Av91MwFNkOLhMskbAwKOWkscvY+DDfPz6o
 AvdQTFV8ByVW5c3wF9kAHE0BwGFs+4q4J4YkGlsqCx1AIG8/WRqfZpH4SL9OY46QB0b8QeqNaV8
 k6L7/ItruG+gd6fYccfMXwpK/YOm7aB4oSZ1YbuQ0O72K55ot9rRsRqsdwZPbjnWOL9RGavKMyU
 fZxXQp8ywKHnyd2EA0A==
X-Proofpoint-GUID: Ta6j1td_f2KYCwFRRdh5Tmg2qJTnmPYq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXz/RdDI4DWIlx
 7It7l6HViMexLG/91gby9c5UUY3EFmsvMgEeWgdSdYFB3qKyEKVLkZJwMWFGi4qD+NdItje4IVq
 6ep1pNRWsQPGP7GSxzu802iG5NcU7ZI=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b238454 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=2_h2fYecv1F4Ojg9QoMA:9 a=CjuIK1q_8ugA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

On Wed, Dec 16, 2026 at 09:18:06PM +0100, Andrew Lunn wrote:
> On Mon, Dec 14, 2026 at 08:23:12PM +0530, Mohd Ayaan Anwar wrote:
> > When "rgmii-id" is selected the PHY supplies both TX and RX delays, so
> > the MAC must not add its own. The driver currently falls through to the
> > generic DLL initialisation path which programs it to add a delay.
> 
> This is only part of the story.
> 
> "rgmii-rx" and "rgmii-tx" mean the PCB provides some of the delays,
> and the MAC/PHY combination needs to provide the other deal. "rgmii"
> means the PCB provides both delays, and so the MAC/PHY should not
> provide any delays.
> 
> > +	if (!ethqos->data->phy_managed_delays ||
> > +	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID ||
> 
> So this is not fully correct. The value of ethqos->phy_mode should not
> matter. Just don't do delays at all if phy_managed_delays is true,
> pass ethqos->phy_mode as is to the PHY and it should do the correct
> thing.
> 

My bad, I got too tunnel-visioned on ensuring that all boards use
rgmii-id with PHY-managed delays going forward. I will do what you
suggested and just check phy_managed_delays to determine if the MAC
should be in no-MAC-delay mode.

This also means that I will probably remove the following warning (based
on a Sashiko suggestion) in the next version:

+	if (data->phy_managed_delays &&
+	    phy_interface_mode_is_rgmii(ethqos->phy_mode) &&
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID)
+		dev_warn(dev, "Only rgmii-id is supported with
PHY-managed delays; configured %s\n",
+			 phy_modes(ethqos->phy_mode));
+

	Ayaan
