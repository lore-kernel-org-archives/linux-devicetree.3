Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348392;
	b=Zwxt6DwEq4h4vNM8Dj4IJpoF2p7V3CIFQbFal7Whga4idVzNg6nL/MKIzqOW46WEjRZc
	 BoigIH2/AVocoTr05IlMlNss06tL6uGMnvu/AtVXcD1205QEBVIMoRdSP1RxbHry/YWML
	 7XJiawGoM4AN1pgM2pNmeYU4OGa+FteF10gsczWMLWBBnY7NV33hWUY9gQJUiOFOcD9ed
	 pUrhqD/OzRGVHFac8wN/mrWONm8cENM+RRm4Xo7sTxCGqhAlGnxKpo/qV9wfYrrqT4rOF
	 ZdG501QmTlAZYMq2PvSiTqtrN/vC6fMsPBmK/axNZnvTaGPgNHeCc2sM4Ip76WtGXIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kJeJO8WQohdTCLYgU4XsnloWlnYUDC9fzMwq4Zb1kIM=;
	b=ETIk9+SD9wVZ9ox+Dig70ajxy9PgoWih38tp0mwytTBm/eN8ngRN95MKHE/ue9wIeyok
	 aoDSbTPoCglVuVyum0lpJVX7bRRKOc8LvvSo/w3FSAbXQ2yZrbpvgYCemSt/c7KADWkdY
	 WYuSLMXbyVsCnRyywvLZWMqURj1uaiCKKQxKGVajcy3fLL/tY48LLoMGw5VviPZBQd0Y9
	 SjKYX7ukgaGgAdxF3QcAWFoUU6kksqfcNy+NZDrrLfsBOrMzIBDURaQbLw7fLnQnEHhwQ
	 O+nPuZJhC9/aYZ6YpdvHUB1OKwXIyn3HqbscQx/IDnxMGgYqdRQu1zw2fcKtalGnN2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aBfWsHCZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hseDVAoA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55213606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 05:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55213606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aBfWsHCZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hseDVAoA
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4Qvka137918
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 05:13:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kJeJO8WQohdTCLYgU4XsnloW
	lnYUDC9fzMwq4Zb1kIM=; b=aBfWsHCZr9g3D9Yftl2H7UzUOCczkISa+P+SWFhG
	3rf2NFrkdKDVx6h37LPG6TuJwmMUKTWpPaNgb5przsFk8roDp8c7CPP/epFBWgc9
	dswUWhsUR4MEcFTQhpEaQ4391G9Z/b09M4vVY2K51aY56eJdm53lhuQKUzd7gyl9
	P5FVk7bU1c1a3UITit9K4SwGkUmkbJ1E4JMVfHSMoLxFiYQ6oniILR6lomzgJN2g
	zbniuFIvqcvMty8TeaYp4b6nN/Y5a+MIzoWyYu1otScBjr4oDPMAn7ukySS3YZF+
	IDFCtk36NoPPam3lhohnhXpHfPm6NafQU8gcNiwl2ppWSA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6a10j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 05:13:11 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so823556585a.3
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 21:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348391; x=1798953191; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kJeJO8WQohdTCLYgU4XsnloWlnYUDC9fzMwq4Zb1kIM=;
        b=hseDVAoAY8uPj08lVr4xrF1QIpMVw5bjhnh3LUS5gX8oX39ckMiKAoQL6Wc9G9atX0
         OSKp/V4vOeuxPwMD8cGy/lPxjKonom4l3s4OzBIytA8pNoZ3Mg1DnMuRVvPER1d2sO98
         Fm7OlgXgPLKWv5kmciLTTr7pMOF6Xmiqoh+jQK3omUmvn7o4cr9O7N11OBHgHzSiRdTH
         30VzmdwVw8uG2DSX1R4YQbxTAadUf3CiPDFYVxASl05pEMFuPSgXUs2hz9Va6xRRZUqz
         A4gwnRbKerDlxBZjE1+ywCJN9y/fvHYtXPzTFAEDdoFI7cBzQfGGUa90ULeOEE0alZa3
         m8tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348391; x=1798953191;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJeJO8WQohdTCLYgU4XsnloWlnYUDC9fzMwq4Zb1kIM=;
        b=jMxWu1uJUFzPXCTorwlGrC3FtKDDOcvvQuaImCAWqj4GIJIZxG6bizlXYgUq0YcFZm
         87Nb8Esw8IstNnSnjp75AHa0J0XXbw4XAkQLUJZ5Zu0NOjlJU9FGLj2YatZHdWo5dveL
         8z/YIcpfUdU/QdlYSU6Oi9trJbfudf+uADPGLqxUsYygWQ0S9Vp69Ugxd13ESblld4KM
         /fM2p7Rxl1yK2YnMjiptHbU8CFj2lGHkRN/AKFMLTWNI/ydZG75E9wUw6RwidJI95doZ
         9hI+imI8tAzwTOy9Bo9hrr/omRRITjd1zYPB6b5gHxbLx4KbFH+48E9P8xs5xCvPjeuq
         l3QQ==
X-Forwarded-Encrypted: i=1; AL+hErEzPZSmYwFCjeo+Onu2QQr1Rld4BCFJ1Idu8xYThSL5+7UHO7B2E+uFVPLyDXTX6xmNdSf+sfIEkB5K@vger.kernel.org
X-Gm-Message-State: AB4q+uHmDYN5xDKt/0SF8oEQY0CcosGYFrOp1TiJgMDRV7asUR8m8O2x
	5mxrUwTkgg63RZU+r8EooItfKLyfASD3PTs+/RpfRfqZkbV7J0IX/e31j2TCADmeeH/6TXo1jNl
	2eQUJxYovEGnXKJye5w2yTXvEzUEZMadtAoKrHf5aukC2VEhSjIcjlmyyPZnTAgXH
X-Gm-Gg: AZFdTZefub3sPi/c3VmuphH7ErcQcoYhlSAzmVJfyjxDWVi20gQvZB0+yT4rMszlAtq
	5ZO47Eriut+Y2P/rknWBwqD3kPOoH233Yz+6qTwB7x60CDbDOvEUWski36n8f8QMr2aZfadAQsN
	FKA0hcgVUFbqELeCWF4fIG9VpGS6FJ6Vhv2QFT0BnhezFS4gJYAgiD5ttlRu4Z8JpPzbsdhqj+f
	kBZ7Z14Ztg5uJvd4lRC8OOVAyK152bOka89PGGfTR1EET5XJeFtwt643zk+dL0m/h5wnRlZtIDB
	iAQnT9VyLAQOVr5Nvm0fuY4vjOtLHBLyOhxswuQ0hYICEM9z8VXFxPhPAScD4R7q7dU1W9J7E5l
	KfR3/Vv0YdtLz+SCd5+MmFJg0n0Mc3Lt2qUBXBf8WWOGw2uLWupPrRIvzXi5+fGklQEB7S7Xusz
	PYewR0S06R3veXPHFQEOLIlCMhRFDXTaEJ3D2wC7kHWToEj02v+8hGpeFfVRHAwj4yl0FHhihr
X-Received: by 2002:a05:620a:258f:b0:949:94ff:9967 with SMTP id af79cd13be357-9562c000a09mr2790385785a.82.1798348390702;
        Sat, 26 Dec 2026 21:13:10 -0800 (PST)
X-Received: by 2002:a05:620a:258f:b0:949:94ff:9967 with SMTP id af79cd13be357-9562c000a09mr2790382885a.82.1798348390204;
        Sat, 26 Dec 2026 21:13:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c2f76e6403sm33234091fa.35.2026.12.26.21.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:13:09 -0800 (PST)
Date: Sun, 27 Dec 2026 07:13:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
Message-ID: <5g256hazix3cs3wnewtq6gxv7a3aa5m3opjf77atfn62f2lu7m@tfx2md55bsqb>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
 <5fcefaa9-a2da-4f6b-8121-4db7704099ed@oss.qualcomm.com>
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
In-Reply-To: <5fcefaa9-a2da-4f6b-8121-4db7704099ed@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: _fPMURNxBbb7BG4RzFKBH9LkSyj9m0lk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfXyf+SNqPa20Y7
 1pmXlnmjpWatDFgpoaSSi6cqI+0ADX/LlojGGiHo3VztRpykl7Xhs57xLtEgBAkWJpYdwXWFyvb
 NggO1bq0NICEffKJqN0knozD3Gwrh+s=
X-Proofpoint-GUID: _fPMURNxBbb7BG4RzFKBH9LkSyj9m0lk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX3wqyyMrT5emM
 LRojwhNrhU7eMShZT8k9QBxorJjmRxcViVmGgj0Y6Rm0w/E0EXhEVPtCamSghlzyIXaMN1R6YPd
 113XImgpn0gxddUoszUrGftvP2lqEPjiNLOW37aMBOhaMAvKoLW7MmybTuPWVUqIyQJ9Bz1kcdM
 Qet/Vv5Iy4umqQcr/x6iUHKlkWGssV4zMn5fgT5OUf7COChJmJh+ydQ0sVe7MdftCrFDV0+gNPl
 wZIS9GkKqMZtEdaYmMzaw4Byizu8gYBLrHGGDGIkntgAdRrtshimrYc2mgyuXnQUEV88xMFDtv3
 eT7PvOajz8xeHjmf997YaaGRkz+1rXLXUHP8VmVaspRsLGkM8iK3y5DT5P/MaJEZ0Z35JNb6P1P
 cmvCK03f56261MzRyZF0YHJbZ162khDZnE+Gx87Da5eVW3rOSh2UKu/2Z4ZEETTO4qjLh5TauHr
 OV+PC8XgFhRVZ7Ms03Q==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b309e67 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=vo-6GfheqGZHjQ5e0B4A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612270020

On Fri, Dec 18, 2026 at 11:06:15AM +0100, Konrad Dybcio wrote:
> On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> > Enable the SLPI on Primus. It needs a memory carveout, but the firmware
> > is relocatable and the Windows packages only ask for a 20 MiB region
> > with 1 MiB alignment, so place it in the free space after the GPU
> > region.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
> >  1 file changed, 12 insertions(+)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> > index 2311c5fb44e4..d6c09e351d4a 100644
> > --- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> > +++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> > @@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
> >  			no-map;
> >  		};
> >  
> > +		slpi_mem: slpi-region@98c00000 {
> > +			reg = <0x0 0x98c00000 0x0 0x1400000>;
> 
> The reference memory map suggests base=0x9730_0000 size=20MiB
> 
> But since you say it's relocatable, can we just make it dynamically
> allocated?

I'll update the commit message. The image is relocatable, but TZ doesn't
seem to allow it to be relocated to other addresses.

-- 
With best wishes
Dmitry
