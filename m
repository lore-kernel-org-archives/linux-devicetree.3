Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348081;
	b=Pab4wPzUZNwMVKz1Qufo1nTeASPwLEVIUyrVfyTIAjuP4cWILJPEoDGayefRSiH3ipe5
	 CAth5DlgsvJd6y6CzVsbIQuQQZuzMrDsJkLDzAsMiQREn29EgunEQsMCfi74VaAmeVJhg
	 yEphMA2bzn6zWpRHPUZXqZzOD/yNTn2viD0qwBXynW3BgvCjEQKxeLD4UzodQfqXaU3i2
	 XRa2RGjOEzmVwnNRPeqWQqRQJSecfKU9VsH1N5FNt5KwaktlXbyyY5PZET7YTv8H5qbhF
	 YTlL9Jnnv9GCyyRAW5vJpDlthZKho7CgDcECnIA/S8J5CljkIqCvoHAr7kp0iSpc3Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W+QFjRn3Pcv04flYtqsM9RJ5HpYc2zvHXrfILsdKdKI=;
	b=lG2IED+VPnlu4fpAthP0MSHkB/BRpQWDap3DXZMSZ9gw0PZt3M9UdlETdP/tVByPUWTN
	 5mMKnqBkp72/LGVBpmspDl0krisv6ptM4iB4bHUQZHIgXCPGoOAbqobz3LdXou3aCUg1G
	 QTh3tyRPSYcgdVo8N4i2YUqcD9LDCDMIaTyPGJsrtUIEwmk3OTLW61ZBVpCwfploYghOv
	 V2uRe55ArwvxXChzxOxmgtiP+HmGmBh1iaMIBFtbuBBZdHLu/CujMKZualPhDmM3WRdpd
	 ufmFk9/5UJeWNL/la2ZOXgFwUYLpNYx2twp70tHDwMU24iRktUnAVYLoZ2x8u5/XPGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WYmy/5To";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHmLLp2W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424AD606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 05:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 424AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WYmy/5To;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHmLLp2W
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4RFZW1380150
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 05:08:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=W+QFjRn3Pcv04flYtqsM9RJ5
	HpYc2zvHXrfILsdKdKI=; b=WYmy/5ToESE7yIlLpLDnyg6n7fkl6Kzr80tYqgBc
	HMZyl5MYFXoWbNzdc8mRis06yO9ZixipAMdXmPeH/f4y2oga2F/5llFsq2vD6oQf
	qx6hZYPjeUGZY9BHbMm5uA87cXtS9Kio4e8Qt3qlwP51jDulsZ36/K9ogeY++YyL
	/nLwwkmOCYdRJAWaHw5xwiPG2zycfIkVlWkPxnK2S4fV9NyC8tajwX457lsCu4Xu
	IgJOqh49c1Wcso8daS6gawOXPwdgVAlXns5AF+7yDq8lQ3PMax3KNnZViZolNIKD
	HznlKf9/w5umn2vxG7vyU1cyRhYgi844ACcNAGgv6h4iGg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp25j0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 05:07:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953fd87160fso829571685a.3
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 21:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348079; x=1798952879; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W+QFjRn3Pcv04flYtqsM9RJ5HpYc2zvHXrfILsdKdKI=;
        b=GHmLLp2Wqi3gufQexCYnIeJKln5g6Gq6syr8HyTNOGY0USGw2Z3jJZCVhDk3lSduQe
         O0Q5+SrreagKnfqeiBgve7IdGA/jwa+7LJ5owqvpsLm0kxZq1uaZFM3+iXHdyMZ+1S16
         5aYHnljPwkXG17Cc/RGft5GKAJWzFIg+QlIC3Es6fXzM4JP79/Y2RzRNZIPlyhQIF8w5
         VLYKZKZKbtmtJEuR4weeJo5dSDjdcEQJoKz+btxKrKBZwmco2nLWz4eddU3x8hp8CqSb
         ZEfjcaA/0aJWATkbzOYdepJVKnur2+5A/uln6uraXSgODTURoXLv4wW1I4+Srax7pCx6
         RfjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348079; x=1798952879;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+QFjRn3Pcv04flYtqsM9RJ5HpYc2zvHXrfILsdKdKI=;
        b=2mGaYbdPeUa/S+kpA+uCq7FF95oOYEVUrpYift9QyYc6C3+LoXP9rY0DtOPirJGqsn
         GkwO4I5HMB+QOd4Skc5BnH3NIUsK7ATLs3asne9Y1X+0nMbenRdIaRHejP9yTzCHamcj
         8F0MB6C7PgZBi94wbOyoNPsrkPWcdAMaX72VEmtNYbEZuyC5BUq/ZA7SXUBkmWrYW6ru
         4hgENmG+tA2Uo5nXhNiKz16fxvbAD03Z2Tk4ehuGxRQD2xMD9QHoUZh2qi3LOJPIeJnI
         5qJxI3KrTy4Sns7JrIYxlLwCiTkiEBPguZc6CocsFAAYCwB4oPNgylhfhDPKsjEvaKP0
         JEGQ==
X-Forwarded-Encrypted: i=1; AL+hErFguIVHaQY9ORZnihOKXe5u+2/Fl8KygCoRph67yvJCSnm3I7vpElw0aTzIyKgalKdc76mWCdT2byc/@vger.kernel.org
X-Gm-Message-State: AB4q+uEHsABxDyys5EhUF9tKTIlsUO9V8l5cc7NJF/aUtHhN1hTYnc8j
	vJpXG2P6jRg8j9v/Uql/CVrwxBhDVtkj4ljc3JZTOYY/cdIAm7rdZ5L8zepenqsKAzZWZDOuBll
	9kF+NkeO2rBpdk+WWJVxEAuoJK3EoyKvKyGIizusP3U0qGXxnFWp40SrFrdokW0Iq
X-Gm-Gg: AZFdTZef97/Z2m38ucici7VT39xTw1eFc3jh3pYg3mnXqsjQJqOsgPpa4Mni2iufEfs
	XHETK1QPGgvVNBkdUVrEOtjkyxEvQwsP6zCifzxBnvl1wF54Pa4czfXYKo9vjBmlBlBYNo7ogpa
	ov7ftKHneJw11Tns9D2XOsmLNdYv15y6Hw1uVyLWD3sH7OrW7gPqL84vglUESDlQeRwL/ncJjOi
	idvPo3NsP27XQom1/J9VFZrIDL7H0gZVT4lqyrxnTCHnB72zefh12KDh+aV7QUS4daMiYNNy9wW
	7ETWFNb84c+26ukpNqUke7/Y9mkit/D/BgKMwvbqPnEFyZCbtbaDkbz3Q/9OUbxZ32SxWmz/E70
	toHk4SgRmB0blsBZJnPklJSnkKiJbgSVYxswh1jjeSBtxXkGzK0jKmR0v8OHYER38ZB+p0yH5jS
	jng5Op8ggOZeUVMfehz/aoFZghfNEQC+69m/1Mdm9jwU6yaGXpHaMhf+lU0aTKbEYC8WPjrbZq
X-Received: by 2002:a05:620a:4144:b0:949:402b:f1b3 with SMTP id af79cd13be357-9562c6cfab1mr2975427185a.70.1798348079151;
        Sat, 26 Dec 2026 21:07:59 -0800 (PST)
X-Received: by 2002:a05:620a:4144:b0:949:402b:f1b3 with SMTP id af79cd13be357-9562c6cfab1mr2975425685a.70.1798348078656;
        Sat, 26 Dec 2026 21:07:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5f964bc48sm155941e87.12.2026.12.26.21.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:07:56 -0800 (PST)
Date: Sun, 27 Dec 2026 07:07:53 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Abdur Rofik <rofikcoga@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-input@vger.kernel.org, dri-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v9 6/7] arm64: dts: qcom: sm8250: add usb-role-switch to
 usb_1_dwc3
Message-ID: <3pts2emdm6egxzmr45wcsydpllg7tcsp5n2zwg3mwtptqb5zcd@xn442s6mbet5>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
 <20261227044623.20952-7-rofikcoga@gmail.com>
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
In-Reply-To: <20261227044623.20952-7-rofikcoga@gmail.com>
X-Proofpoint-ORIG-GUID: j3n_7GnXIuU9wPfvHJvwWK0dVBuMVP8l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX2M1SXr2DwFyI
 3u7VAFM5mTeuwbw8EORI7D4ufx1r5bbNRbb+WsZvLZnmD9RsmlltSWVsSdoJfIBiZCd/sXl9uPm
 aVKieRrCkZ1Hkxk0GjBZZVfxEqG1axwEjqKv53f8Gssv8FKmYj83iLlWP4LsJgfw0F17mJp7mup
 QhD0Ur1T+a30v5JaEjOX25Et9QeVkFu+2y/1YRZ6It+eporjg8PPbr92uSMN4Vmm9GIL5I+VLAn
 s9QLvrh7ZaQsugkukoF/pA/bl3tPKn1ePqS3GarDETTffdkBwv/ruFOUjG8JdXpky5ykijWst2g
 3M8sAxm87pv0SlliPmSifonUORNB5A8VVdsaXqioi1S4J2PAX7muaRJFH4WFBQ1C3PjQbmDWdLE
 L1L8HpdNzMD5gkAZk6WvJ/h+G9+I6pxiA/V3CBTUuwL2dLb1NhRzwLENx8WdNUrSQYGAu5wRWvQ
 +ya0Ni+QWPNRXHQR7Pg==
X-Proofpoint-GUID: j3n_7GnXIuU9wPfvHJvwWK0dVBuMVP8l
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b309d2f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8
 a=CKX_rk4MS5otWgP3oqkA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX5vHo3e2vkSEl
 +8FrlHJ5xB0CK1jpRLKgtbfx6bYMOT4chxM77+kCVqdsNAaY7MOH/upp9Bpa94U3iAsrfJdlNMK
 pXVsS54orTB/hy4ausS0jMetLP15hQs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270020

On Sun, Dec 27, 2026 at 05:46:22AM +0100, Abdur Rofik wrote:
> Move usb-role-switch to the SM8250 SoC devicetree, matching newer
> Qualcomm SoC dtsi files (such as sm8450.dtsi and sm8550.dtsi) so
> boards using the default OTG dr_mode with a Type-C connector do not
> need to duplicate it.
> 
> All existing SM8250 boards either override dr_mode to a fixed role
> ("host" or "peripheral") or already specify usb-role-switch, and
> dwc3 only uses usb-role-switch when dr_mode is "otg".
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250.dtsi | 1 +
>  1 file changed, 1 insertion(+)

You wrote "Move...", but you are not moving. You are adding it here.
Please drop it from corresponding board files.

-- 
With best wishes
Dmitry
