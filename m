Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795290;
	b=dfd8fm+PIJ13AuW4K1HKihQUEoBO+B4NMthcZhpc2kRFaTJZvUYVKTXzFLND+nccX8e1
	 cH38VMGJrIG/iug16cZ5qUGvQLb277VLiKkzFMNc40DRHMaih3VHoCwlIvuJ9hYpob4sZ
	 b+L7mEpfSW1AVUhKlnOEqmqy7f6eHWaQRIgsPo9Tb2HXv6rZjZnM9If7Vnwei0/+DAIeF
	 M6VfeSJ7Xm0AIVx976Gp77vnUjLbi8teQyvKqIZ/hyjaKIV447MF7XJfzZxduAihHSpZb
	 AKASfNMyAFMj7DbI0HUkXjtH1EfIkJO8WYWclOmRaMsNY1O0g57c/X4Y6rt0cq2Nfsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
	b=P5Z3s6SM10ani9DBGhCuh6eYkZeBUYMV7nn9dPrfCX3hTI0RAkFp6j1YyXrg6y7ztdio
	 iBDNjdfF9rPtgQHPH5hkoKMUGstwftdxWP0Dg7XfjHUv1bX88hR7W8AOtk7iW7SIn8NXk
	 6KQCT3ot20mKIqP3UXB9TgTQWUlkFh2J1SvK9ePJ9wD3BedHTNyCCPJjeelC7tY+nFWWp
	 okm6MOO7IBgd9laXv8nQvskxQSCUEV5U+zPFIWTB1gcrAnNC2RQeq+hYpgm/RAAd218fA
	 YjKOaehqzW/izqlZlm8B9kz/kwQcQ3JsUYQxvy+bB1DMYDpcBNtFGOBBJk2rqphE2XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b1a0He1M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jz1qU2TW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DBE606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 05:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DBE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b1a0He1M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jz1qU2TW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94h8V51263914
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 05:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1ctaUL/3UpYSlITWw+OAeYAG
	OdQA6Ot8PV49kFcTSwU=; b=b1a0He1MafIYgFjlC75wnZ18zCHnT+kIYrUfAtm0
	uVm7/oKUtjR9QXKa3DK8SkCzGlJdcVblE+0EE1fPmch9SS044cg1TUFUeTD7b5wx
	1PIXnjnICbNq1e6ieASrZ6BND2syZgOQDUZ4xSIPEN3egAKaI99FXfu8G7udfHa8
	UDbSYWYz9leIV1aP2iYrW21H3MDn+nlQfdrVV+ounUA7tSF1LRnL1wpyj82EhpUo
	zATWEz+6SNleJRZD46D+Si+Fbx3hOio24C17y7vxT9o/FibjvWKUcekiYyNFN06a
	Uliu8fo9Xw7eagpZwh5vhwFwVfryc8n6swmRvsM+jLi5Rw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jekavbdby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 05:48:07 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde8c5d34a6so7520a12.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 21:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796795287; x=1797400087; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
        b=jz1qU2TWcCnNQa3E9O4xkibJOB+jYsGm39PeizbVSBLXqoRthDQWCUoS3Dwq6UGbXe
         a7n2X3jvvKTffa0zGYD19mFvdDVvfd/Zy2PVbVx98w84enpVNUVvj1GciSQGgt+82fTU
         rz7Aj8ghJaedW3r7XLv698k57pCM6JI2F0dfo9+5PZa+xWSW1UiEqtXx36vmbEFZWprs
         y6Cw0k8x74ySutuVHVBt4+GeroKoMRZouJ2HTRBw/U7mYtuAntqksFbWQMV2IBz+Cz7d
         Yxn15Rk9kKknDX16lCDjzs3uCXMV99rKC4c2HIfxpdUNlUJNHoFXNWBg8vKuPqdYVNBx
         Dt2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795287; x=1797400087;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
        b=KmE89E8io6EEECoAQ19nmgaJYqrDqOF5153Cgq7Fm/jiIqjLNBddlpwq8Fjr4QIqXf
         1rnono1SZ33U/KyvTyYBXLZJkXr6CIEO9nHTO1JQ0sT1yuAWjFfcJ8Tf6I3qxfcnSQNI
         NkPlPI3SMkut8SZrAc9/XDOkyhidlcJgmWR3tnvwLCB8TD2eslBk1Q54Bt/Y6UYm6kCh
         m+TCWWySFN3EigYP7/cY2CxSt+yGzdbGDV2X8wdt3icbJbtxoOBNLGkNfuZWHyBabmmH
         tsGSGW21fqnDYVMJIFS3sHO3op8kjxK91k1yweLmjljnpwempWmCRsox++AI9cgYRLJW
         qBfA==
X-Forwarded-Encrypted: i=1; AL+hErFDNrrr0slYNKVFFfn9wdh/lntef8rJRjy940Q5sA/D5EFkmIOh7GgIHW7Fksx9F6MiLhwK7Py/QwVw@vger.kernel.org
X-Gm-Message-State: APuU4Z83Jsu3drm30vZ2zWWa5mv2ufEy9bQjpBdOrbVaRHFX5HQkGc6q
	HZmeMW35kFm2ZHT4UHOeFtrDpL7aF/KU/Yoeb0LHancXN3yETLAasTxjuqKM+mlde45Byk+XC4D
	Bu0pWrfXTRv7b5AnFjwQIjcrJBiZfSB61B4DeQ4xL5zOi5XlMBONXiK78CC7UQ6MH
X-Gm-Gg: AZFdTZd6ldjU9iY0MUey6xB7QXyzXFmDBbDavVrZfNhYtDBJ0/ZEVjxl30QWtok3ez6
	vyoPQ+6GWPgWEvIvoBPFk8x88w0xNZD9Tv6DSka+UIXAAQWpMwnoJVdtP7J2kQWZLCiFpDUvt03
	uKwpEDHe9fnlVGcXyDt0iT+RO96tx9coVKBkzf35RMCJK8jKVifq5q4NOAU9rtsCvUbiAIJr1bn
	jnbRniRovS6CW0eW8VnDYZnAv0TMSVpBgsf95Xk943KpYRWb45H/17IeeXr9qSsjmqcSHdtyrRp
	FbEhYyW4zT9tT1lPG/NDITgbPjaxKDGPBI4VYv/paPgUkyVk/K2VR3TjH6uW5JN0jYktUp/I+kE
	zfrQDIg6aTo9x3VNn3VX5BENFub9olDjTJ1GzDmLQFo9xBPXp0tWMpjDnpHrPIgD2DcOxAX73dD
	iNTz1C6XpHSGD7kdFDnfzGviMQyiKa9NwamrFgKksfKcNRP7zYRYcr+ac/WHzRKjxxJKnZreU2s
	zGkD5i2v6Kj2omRp2uFsDVx2WLp
X-Received: by 2002:a05:6a21:e598:b0:3df:15f4:756e with SMTP id adf61e73a8af0-41cd6b95271mr814530637.1.1796795286921;
        Tue, 08 Dec 2026 21:48:06 -0800 (PST)
X-Received: by 2002:a05:6a21:e598:b0:3df:15f4:756e with SMTP id adf61e73a8af0-41cd6b95271mr814503637.1.1796795286497;
        Tue, 08 Dec 2026 21:48:06 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747951fasm752882a12.7.2026.12.08.21.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:48:05 -0800 (PST)
Date: Wed, 9 Dec 2026 11:17:58 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
Subject: Re: [PATCH 1/7] arm64: dts: qcom: eliza-evk: Enable HDMI output
Message-ID: <axjrjnbzIpYrt4Hf@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
 <9489621d-0435-426e-89b3-329b2293d565@kernel.org>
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
In-Reply-To: <9489621d-0435-426e-89b3-329b2293d565@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX9X+TwdZ1p8HP
 EV1N+RgOgj8quWZMHTZ4ofkUqgej5U7WW7P+UDXUVQ0M9L7RtxD3yk/9X0jbAERfZTkYV00Rk8a
 7GatIsQZsOLjdYaKja+57Zj1c++mISq1KBHlTJGUNZsEURTVyyG3SGqjGT9hld7w9n861haUO3M
 HsqbuDfCunMjvkX7Fjs+GXSkE8u3+ykjf0wi+5tt7qHAId+MzlgQRNHxcyHbF6wMwv90wyBh2Pv
 xeyG7rQy+24827p3u+8scEjeLERO0TLqCWbPGFEWF/YMUae36ReyBhIG6Jh+7Nm16Uqe1Kuiacz
 tXaGjFnMk/rgj8hwBUG3A2qLY7WqoNWcdyOgRVwrwvJoJ/kCTA+doGhrlSU6d7oEcGChp13V0KI
 lLOVaPjqu3w2ahD6Y5+Gs20Rdn9Ptj1bFt9HhYdCuF1olBdDiFDGKhKMTj7QmCMDDq1j3PJ/1p+
 ZKopgdj7eOwlNA1PqYw==
X-Authority-Analysis: v=2.4 cv=YIMKWhGx c=1 sm=1 tr=0 ts=6b18eb98 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=cSziVDP4AAAA:20 a=EUspDBNiAAAA:8 a=kdOmtSX-DK5Crf9sfIUA:9 a=CjuIK1q_8ugA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: XksBqwiiBgc5wqk5aN6begqQxE6v-pB2
X-Proofpoint-ORIG-GUID: XksBqwiiBgc5wqk5aN6begqQxE6v-pB2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX+f+vW/hvU4cd
 FSJB9pN1mr/8uibL6cQnaUubP57+DK+g/Ni9vYFHefWK24wIo31PavmxZjgy5bg5Aocz+uCWxrj
 MnDKBTIRiVAEWAtUAbhF1staWqBa9y8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090019

On Sat, Dec 05, 2026 at 04:08:20PM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 09:49, Vishnu Saini wrote:
> > Enable HDMI output on Qualcomm Eliza EVK through the LT9611UXD
> > DSI-to-HDMI bridge connected to the DSI0 B2B connector. The bridge is on
> > I2C8, with reset and interrupt lines wired to TLMM GPIO16 and GPIO13.
> > 
> > Add the HDMI connector, fixed 3.3 V display regulator, bridge node and
> > DSI0 endpoint wiring needed for the HDMI DSI0 B2B connector path.
> > 
> > The HDMI DSI0 B2B connector path expects SW3.5 to be off.
> > 
> > Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 90 +++++++++++++++++++++++++++++++++
> >  1 file changed, 90 insertions(+)
> 
> Why are you sending work which was already done by me in HWE branch for
> long time?
I was not aware of HWE branch, but now i checked it is not same, some peacies like mdss nodes are matching.
I received this request from PEs to enable for the ES release, they should have mentioned if some work is already done.
https://github.com/qualcomm-linux/kernel-topics/blob/early/hwe/eliza/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
 
> Best regards,
> Krzysztof
