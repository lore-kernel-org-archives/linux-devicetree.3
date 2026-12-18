Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609864;
	b=Jh/fUTgQTfPyuU+U/q+QSqwyK9ekhqeyqDK/PAvRoTQnor7VzgcU+Ik6ha8FjdNdpAZr
	 1u3m3e1ablnvYFFTHEH2JAfyFOXbbDQF4opKfnTgrzTfKusFsWqXGgkJlT8M/n5fndBGP
	 WvrpDjZYSk0+FJumKexg7zW5PpVqyDMR7v/3VTMskcpgn9fymHY4KIflE9oqm3r6RXuj7
	 LeH8UpgSZzImQGY5VlBZiMwWBRNHmNQ+u2f20s8ADS/jO71aSZ57eDGVFquLALA03fnr3
	 Hi89nv/fPgPO5veTPq4VZE2Z63X2DzA+699EkqK1Lfnf/HnTTAVfhFcvtEhbu8EIWBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OS3RaUChrOUs/v5hdmNPmaPCamWJjcVqzaDE0SfgK2A=;
	b=dhWQBFcuPdFlSNzhDBuTWzNog3vMz4bi/ca1HwXYdOcI4YBiqcIBSOctb7RadJ3223lQ
	 ANrqzmauUV9nc93/AUKsym4Grzgtw1JHarNHeE1eJeyoX0YupSB7IakJEiAz3nQyfv0kf
	 12b+gAtSyvh7XstIy/UIjKttJpmJCOuwOdey8D+jR32ufONU4hUoD3UIrFMX6Tmkhm5WD
	 JUIRZBW/MbyF3tZ5/Vb+RLPIQ/s4PVyimAdy0FdTeVpTE39PwIDUgWjc9nQU+CVNzPwfG
	 f2OKqZ8VDN0g6yfp8yUonqDsjtrE44Q1IbRIIqFkQEmm9WJpBXso0SizDDUWtgTl4TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="laikPO/C";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcEQxR5V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE61C606A684
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE61C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=laikPO/C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcEQxR5V
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtuLI755489
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:04:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OS3RaUChrOUs/v5hdmNPmaPC
	amWJjcVqzaDE0SfgK2A=; b=laikPO/CYr939XTt931PzGfwzGBKmRzF8j0qcxIY
	/6zJ7x0S3bi0G4il4FxTi1IzdsX8B9Vej56CzcIcSvvKbq62Q31scLZQoWVIghbS
	KSl/NkxhDAIUobWSMxgB28Ah5DN+bZjSmMv/Atcqw5dDZ5i6Bnl5YU2d7ncRjSIi
	DNBEbCGibpgIutKZQxOz++PYGfbM5Q+UBr26BDP4qfOaxBkpwH8zdEMUDm43SY4a
	QJet0yeepttN8Xtaw0o8h+nGOgMXOeEYxYhCJdhT9QGSSw/D4/fBt/pL/qtqJc2U
	8B/Ikk06S5suaRM36pWRnbU2nMWOfJ8hV9YNR4iTPdmljg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0rgp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:04:22 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f55dc6138cso8215285ad.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797609862; x=1798214662; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OS3RaUChrOUs/v5hdmNPmaPCamWJjcVqzaDE0SfgK2A=;
        b=DcEQxR5VPlLSxiUzLcA5n62v5CrCkY2rf7aC4UH3UoG12sgT8YS0/dCEftnk6YHPeN
         fJt4Nu5UDbWWpadV+vbHOvMGH2tGG4ebvIwpb1UpmTagVoCE31qoQPeuLrnM1QWqHmz0
         CPA8W1UFNcgGfuCouTTURGXVGSvuqYObYeej2J5n3bMs4VG8SAUHsxURFfcwSZzZnLCj
         WLym36DZG5m3Y9LOpqyMhbFrfjuIMA85lpC5VRy+KmK9GM7Vv/3825aMmPl5Cvm3GZBe
         NsBeI2R151pZJ8TBHeHvBiIP6Z5Zb76Y1QcuomH6eXjp1Cxt+cvUP6eMEMbBa8IFihIb
         GPPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609862; x=1798214662;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OS3RaUChrOUs/v5hdmNPmaPCamWJjcVqzaDE0SfgK2A=;
        b=sVFeA5fw1neGHyDlsSurBVE4X4y1X27ebuc3+ufTjEDFCjBWXfOsG2S8tfskYy/+Su
         5xWxYXdnc6TMDJwRWmoeATMUDPXyVx8uFyCr3f4fTo1NoEwPeENXGqaAA6xhhMWuG1j4
         DjNQttUPtp7rtrLoJXGbszODI/zZwIVWlJAV/CqLtUGDsej8TeMmX69Odi4QmP9dDwCP
         1Lui7KUEf27ks+UinWEW/mhgUddbkLB56axOV8ZvFmCdUlGPgsdbNcmH79dljnCHdw8Q
         R0wzLDNfBXxpCyklZwGu+wgV2E+6gdEGQu+gryteqUb++i+peaAfEmNacHlwJqqQdLvW
         JzMw==
X-Forwarded-Encrypted: i=1; AL+hErHC3l4nbwgNYYEG58r4r+5qVIeFrx23SwCiaWpbKqXifsZtWpLLAFezvngc04eAvqgdLokhAoU/9lnx@vger.kernel.org
X-Gm-Message-State: AB4q+uGdvc2olfWF1YgFUs/Jppv8LpUitL+6NdKjYdRTpq/rLK5avIk0
	f6i+1N2lGz2zMA8NRWM5oDnMjj0iz/wkQGfkA+Xd5xs/nnEcx2oPlQgD9JeVaShAZbZ4vZVnrBy
	yeKrAZXwsKlha/ZTIqXuSP0QXSzm9T4m+pqJlQBm33jETwPZAeU56o522ysz+zw+7
X-Gm-Gg: AZFdTZfQSrzgCciJEg7j3sTCGOwzIsuxcgHf4cHR8VHtcHta0g1wOWAL0afGFF+sN68
	9WdTlzmm0savpPcOB0i4AgNpEAr7jinLTIgkHRbmXYSW8rQfsVmcgZC1pyAl+4CunAtbeCQjSwF
	f8AkYGHJJlBmMV6Ul42hTx137qKrGIz7UFB/0HjsOHTNxTNikSsfVvbgH4yzBirjDGktHQ0EpTV
	VSX4Og0SRYfjcLrJlU1/o59Y8TGMj67wdSURE/LPikVLXQdoDS+4rvQKM40sWFyTmqe/HlrGVBt
	xMPdNy16OhAD2pHYnMGYLGrpaZDQGM35JF0AxnpmqcoSXDzFmTaXHYoAxX8vJxQhvp6nPLJ9JDw
	6YJu2xNo5L8/z9JcN6Mb+tVsZeMmbC4mJUANAs+svAYWJfCjL1jmI7enerLSOZ32OWPSDOBkf
X-Received: by 2002:a17:902:e014:b0:2f5:3937:e5b1 with SMTP id d9443c01a7336-2f58079f21fmr2048945ad.24.1797609862210;
        Fri, 18 Dec 2026 08:04:22 -0800 (PST)
X-Received: by 2002:a17:902:e014:b0:2f5:3937:e5b1 with SMTP id d9443c01a7336-2f58079f21fmr2048545ad.24.1797609861646;
        Fri, 18 Dec 2026 08:04:21 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e389csm103835045ad.6.2026.12.18.08.04.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:04:21 -0800 (PST)
Date: Fri, 18 Dec 2026 21:34:14 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
Subject: Re: [PATCH v5 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
Message-ID: <ayVZfgkJGkwC8Cg+@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
 <a1894d6f-d310-42cf-9860-703ddbd60133@oss.qualcomm.com>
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
In-Reply-To: <a1894d6f-d310-42cf-9860-703ddbd60133@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b255986 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=fivwWKC0vpiR4hN2evgA:9 a=CjuIK1q_8ugA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: 5g66sSwt-wZfdIWpYy-ObXETWJ8f0IKH
X-Proofpoint-ORIG-GUID: 5g66sSwt-wZfdIWpYy-ObXETWJ8f0IKH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX0UL/76tzvbDO
 dHzqye5RsF5t78Zxa68Vxw9nn0CuDWwZVc4hkgbs1bzBNFyTKkQym2Wa+vgYS32Izn0u7C465UB
 +H5gVhAVgWaB/TcwekHfCHJV1uutCEAJIgjrs5uwByTDNfhfexyZz5c4pIwzkOSDJnpgUYlqCXJ
 WnnopwDfXm8XB6CNKR2qYQkmmynyntRYIFUYqnFrHQsxX+tVMeK+iwkcxxHdoInN5ZgVVMmd9aZ
 f88QHFrIiyVOERuSfuzwyJDWO3MfspcLjnrjrDRfFtyH8hOIukJnaIF2O8KGLKCyCsNCE2rk1ZQ
 MkD+vl0Hzp8Ww8oiP2tRXZa7itC5No84P17vufPPku4qM5moygQCcEBWAHFqVPGQnvOyHYAxg9T
 L7J0Dk8+nLvfwPlT/47iiqVvST4opquvLDTeykeJ9UVmxLdj8HJsfFnwRR3jXiwEkLB5TFcedEo
 r4v67iPcZH1xm/AV2Rw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX2uJpKRCulf2B
 w+egHYsZEyjM5wckTOUk/8f4QJKyINfjJyl9qoLx0ly/98v04PIsF98C0n1q9kjVTiBpoMwF6q8
 nSxRsCdHEjolEsGbnhs2pGLxuhXkcvw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180063

On Tue, Dec 15, 2026 at 11:57:34AM +0100, Konrad Dybcio wrote:
> On 12/15/26 7:23 AM, Mohd Ayaan Anwar wrote:
> > From: Yijie Yang <quic_yijiyang@quicinc.com>
> > 
> > Enable the Ethernet node on the QCS615 Ride board.
> > Configure the RGMII PHY and the board-specific interrupt, reset and PPS
> > pins.
> > 
> > Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> > ---
> > Changes since v4:
> >  - Use level-low PHY interrupt rather than edge-falling.
> >  - Removed MTL config and pinctrl states already defined by talos.dtsi.
> > ---
> >  arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 ++++++++++++++++++++++++++++++++
> >  1 file changed, 48 insertions(+)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> > index 142dafb04324..56a226906b6d 100644
> > --- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> > +++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> > @@ -346,6 +346,33 @@ vreg_l17a: ldo17 {
> >  	};
> >  };
> >  
> > +&ethernet {
> > +	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
> > +		    <&ethernet_phy_reset>, <&ethernet_pps>;
> 
> Wouldn't it make more sense to bind the PHY pin states to the
> PHY node below?

I agree. For v6, I will move these to the PHY node, and also use the
ethernet-phy-id compatible in it (Sashiko suggested and its something we
already do on other QCOM boards).

	Ayaan
