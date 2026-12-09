Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794883;
	b=yA6Gf3Lq9UwNNyqrH3yvNk69M7uy2kd24oAqedq2TenX4/azMcwl4sll1DM8sEftQrt0
	 30vzTuXhetSULRDsGAxtDsIQO69lhtqxUqxgA9mFrlJpHiZyAWyS3lidt2voRUIqDqIv3
	 GJaql2v+Nx5PfZC9L5agZuYt3JD2CV8nx045vVh2XqJklaFnQZtXOlC0hS1WC6GQyw1jJ
	 uSKagr4R/bVj/BU2my30CcnuQaGXGQ6R4iPwlCsjJTn7BkP8DuVLbErQIx2nCPbp3uEzg
	 dIsZU+XMN1EAp9iZszIYfSZbfTc2VFGUKLi+7ZORY+nYrW2SgN0c+dcggYMkzLuMTfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
	b=E21PbP9yZrepCCGMiioNuHlE/BBYELIVs9+NsxGxpsf8gYpIPWPNgYsMF820lIilOtWz
	 B5RZaZazLOfkXAt1iq4PeK3AQbOhYauiwRtRi6oWM+ogttQExWblc0mFZ/p1FL0AHeMUB
	 tsh3kKw38Tt2SwmviCTe50UOnU13ELnoGQhsfsoB4OZpF+LK+/Be90D9PQjwc1EgNxLLd
	 sW2QX/Kyc7AWRzEG9wpgpBGYLubGpC46ynDTOAjGYaMPX4xJOEB3nOEwQsucR4FzhXcfR
	 2RFHlFAin/2DcGITCIHfSGJ0gqymEqk9XwQDGuaOqJObV+ILBJeyRbpjmGzB+c7v4fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAOsiRmB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTz3DIMc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673F1606A334
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 05:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673F1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAOsiRmB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTz3DIMc
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94bgi73325596
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 05:41:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YBLGndzo57qYJscORFjKwZ5g
	lXDtVsLtGKe+D348diI=; b=HAOsiRmBCynMT7DgfPj2QuP1UOV4St4Nt0i6fnYo
	HVM/IYsYat0FWEa57gLbXZ9hE9m16+SnKFWfUkRsI1wlFDtrcak6siY10Fh35CEJ
	6G6LD/LeZrBEF8qZNw/a6Bw1gkiQHWMnDBnDg/VfoFJ6zHg+AF9soOi/HrU5B6Z0
	C+q4fPqgjrRJ5LLyjUWDFRNNEanwDwXRoFWiy4bYZmFdcbTOtIOGs3C9i5bAFp11
	R0BO62QYTIXrsuSj9UR7VMrMuY/UNR9AA3UIPR55mTaazcyAcBHdGcPgfoT/zpnv
	U4yIKvCwvnt1VKYigoz/z9u058oKGOE7ait+HjrkuZ9wSg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh1upc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 05:41:22 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b434b96117so131952a91.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 21:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796794881; x=1797399681; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
        b=cTz3DIMcCMLhU1gngE6mmjhGo/kuzVvMTOYFXabGZ7+8zOuFrgdH9kh67ZFDymxmCU
         fY5TZQLYLfxrKf76JLGDOSC1Y/gyZbPEcvP5XPEcVkQtZuUYMbH2i5HxFUvze4y9MDpF
         Id4bnUjC4AYH2NroE1hbvs9UUD0RtyywFebfpKM9drwv4MB5tmzPDcs6Xne7WibIsq+8
         yr8nhO6CuAua6/vBufXjMI+t6VU1mIJqK5DDt4A11wrDo1x6DKnTs7Vk5KnjUnVvbQkD
         zqtZS+42+uJVtYT0os4PTy0hf/ISVrUwzwMEqTr6cZuKmxe7wRF2tkdSq5T+v7r0rQH2
         tXCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794881; x=1797399681;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
        b=UbjOLTHs2h4LtIpzEGzmB2kavt+qQtOxFAN2jNdMPW/R49lcWd2pjDz6Aao/Pdc9EL
         b1v9iY6ktA2Noj4uptE2WiJCv++IvpTXWsHdOnROIexZn+9tvr2lO8MOAViGJntyfCGO
         VjGhpSqmlNwvmtPzoU2g4u7AxgKd7T4GB8Jcm38/8XvP+bjB3MLdjehf700GV0Ied+eO
         Fh3BN90TbXXwogFkxR2yMheDQq26rv26onmr72QSb2uCJwDLd/Eo7B/KtRnvQ7Uf1yqm
         wX41Vfp7vKQBM+2p3/KFXUxamNCZBJh/g+5VMwv2cw+0bPT53aCJRWoHrBp8ik1KC0Zy
         3R+g==
X-Forwarded-Encrypted: i=1; AL+hErGEx8xdiyF91ZV+RdMoPfHGdNi7dk2mPh97zYjWKff0xF2GkrFAADkXYjFMyam73JyfOHEezviodsAx@vger.kernel.org
X-Gm-Message-State: AB4q+uEcmVxh79I/qRl4pp9ILkenULVO5mnmVG6hr2gnSzykUYCTQVW1
	XdSCZ+GUs9r1dRa/ld2Avt2C33vNI+yoKKKzShkZaZyhfjMiFrXMzi6cERrYTTKG7XIONVdsOkU
	TRXDfV5ZXmi98fUXh7ZaAHXhqh78XX9pEfIjiE9CzXbAcdetBrGp3FgfN6Ulz9Djz
X-Gm-Gg: AZFdTZejS5xnTw7EYYWh1IfDOpesVJ63e3orDn8bcGEwWpy5sU1sHL8mEJRri250Qko
	EisZiXm6yZ1wOqSlEmrPpqrEgtwj83s0qCxV37lxt7wuxoMnl3KeuS0L0R9bpQtXmID2OssL7NR
	fX8zSRV9qy1wHUUWEC5yEHUJTguik1TGt6/egtShD2KEtv5VAkXK4drueZYKhyAwd+2U7USJLL0
	ZOA80dih7sZUtPvdQnEbho32+9gW/cVS3US05kkpfgWqBCP2Ioev+VaYuusoAldr4YtNdW+Qbfr
	UGLzGMzrh4pjygh4cZBvYgKr7Dh8y0F9rlY5xsDqRy5UkzAsZrX9n9OnDrsP5x9rpJqR98x0x4V
	ctjusTqXR/B3gAHZfCgXeWUsO3aH6wXyJuFKuUM9s1uTe9h2Lb8sy2eoW+AzpERe1z1sPQKCxVX
	NnFowFuSbPHxejw6cHgZYhU2TvYJKFhvvBWPAL0zNGPXluAUY0u1ghTwnR7Dkb3iZ6e0aRxksf5
	UhCU6RNGeBOWrGPXjaSzw3MOTc=
X-Received: by 2002:a17:90b:3bcc:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b8708bf19emr3128301a91.3.1796794881124;
        Tue, 08 Dec 2026 21:41:21 -0800 (PST)
X-Received: by 2002:a17:90b:3bcc:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b8708bf19emr3128262a91.3.1796794880684;
        Tue, 08 Dec 2026 21:41:20 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm435792a91.4.2026.12.08.21.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:41:20 -0800 (PST)
Date: Wed, 9 Dec 2026 11:11:12 +0530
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
Subject: Re: [PATCH 0/7] arm64: dts: qcom: eliza-evk: Add display support
Message-ID: <axjp+ISCgtXipvKk@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <aa5d1ce8-9078-4a71-9cc5-e73a2d81d15b@kernel.org>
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
In-Reply-To: <aa5d1ce8-9078-4a71-9cc5-e73a2d81d15b@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX12A+l8VdORZW
 gGwI9s7v0WjvOXF3mz/6NXyMFDdtrZh9cuCvNoaabWGkPtfib4+HGptQ70zzD8PVHAPwP1bXrTM
 9qam0U8iHZ9IxASb62A2An3ST81dtATViWwGzjAjzs8UhPkyuy5z6Cl/YL4gnm0z7hGL6B1+62Q
 37sfL3LK7B5Vm3mgNEtJQql34mDnN5jrFM+E0g08d0EExarPlP3URoZW2vH88+fNk+Xn8J2zJ7j
 p3zrIIWIr5/HXOAq2P5glq/trHUycZqxApM8kzFFX8AcISSouSqJrGs1QZTVLVA4429CFbtcYA6
 lnoxXfeGbQQBVI1yCrEABlhT0CPRhqPT+qJR2dRmtNf2+vGPrTzpliBWQGZPPnbiEO6gJfhynJ2
 zvQFquUsBn73nI6Ixk/owy7AKHMtRWgFt28ZKwiMaF0+OEO+wWopdP7SvSfrOrLtdhPrHDWeAzJ
 0K9K73zVc/11Bc10pfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX9sHnAcJ6woX5
 JD6FQM1daHxM4z9YnwDTRsg8btIdnwz6Cbllh8y7eSWZkRSfwqpAY+rkUXGA2RUIHBNghdUq9Gk
 ZS/qGjy6Sz+ESOMWymdRHDyHU2PUlKA=
X-Proofpoint-GUID: xn9yvT6FTfqOabzCZWkVDnbou37jT77s
X-Proofpoint-ORIG-GUID: xn9yvT6FTfqOabzCZWkVDnbou37jT77s
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b18ea02 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=NEAV23lmAAAA:8 a=cSziVDP4AAAA:20 a=iE-JTsYvWRF6eiq5fEkA:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090019

On Sat, Dec 05, 2026 at 04:16:56PM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 09:49, Vishnu Saini wrote:
> > Qualcomm Eliza EVK is using Lyra carrier card which supports multiple
> > display configurations through the DSI0 interface. The DSI0 signals can
> > be routed either to the DSI0 B2B connector or to the DSI0 22-pin
> > connector, selected by the SW3.5 hardware switch.
> > 
> > This series enables HDMI output on the base Eliza EVK DT using the
> > LT9611UXD DSI-to-HDMI bridge on the DSI0 B2B connector. It also adds
> > overlays for the DLC0697 DSI panel and AUO G133HAN01 LVDS daughter cards
> > on the DSI0 B2B connector, and for Raspberry Pi 7-inch and Waveshare
> > 8-inch DSI touch panels on the DSI0 22-pin connector.
> > 
> > The HDMI, DLC0697 and LVDS DSI0 B2B connector paths expect SW3.5 to be
> > off. The Raspberry Pi and Waveshare DSI0 22-pin connector paths expect
> > SW3.5 to be on.
> 
> For more ~three  months this is in HWE branch, yet you just took pieces
> of it without any coordination.
> 
> https://github.com/qualcomm-linux/kernel-topics/tree/early/hwe/eliza

early/hwe/eliza branch was not showing to me until i see this link.
But now i checked, the implementation is not same as what i did
https://github.com/qualcomm-linux/kernel-topics/blob/early/hwe/eliza/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
it is LT9611UXC, what i enabled is LT9611UXD.
 
> Best regards,
> Krzysztof
