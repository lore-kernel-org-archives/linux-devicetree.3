Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851802;
	b=yJZ5c78xzAKyCGppG2Y834JEgJD+De/ZUZJRkweow2wulNQ/hbSYzt4PUvKosnk3WJXt
	 AA4tpG0bpek/un1LytFysGU+4IuSVHz9mA4jRhX4XyGic+WQ6cZh4JtYUPgfNHI0wv9aO
	 XUsLYn21uJSvPREfnDjhdPKmDvWiUVcE9Pnb1U6fvSVN07+Ayko57rhEc6S8ATQOCoK7L
	 hPU1RSziHQfAylbvXoXfe51Or5kqn8Iqgx5tQ9mdxPxoJlVouFLzaAtvFY34MCd061i/v
	 76+pV0+zLPV8WKs/crXICWFIVutwvz4l3MiIPgE/AqLJdeJ3ERc0FTD2sS8GyDk8LOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cLP4ORCw7CAm7jvIDlNko2/Y8tF/K37I0t2IZLE7TTQ=;
	b=O+U4sNL2ZC6IVDtJyWgpZyqFlnfqC7ybuNnu8xp+RjCADZhnaJlBzC9z/ozpOA4/FlXD
	 PsEiYS2svR+F5mw9+lKJ6ltM+nXMIt37RXFTXNeW2ALpJ7IPBgjTq1xDvTnn79C/hEeDk
	 GejyOlQd7GNFaDTfvOgo1VfffuMdsmpthRNUiTB7mUdPeODbsc8834OTjontlOEEle1t+
	 JGQ8df5JfQgR0C/LO4agFunO86Gh5wwmMyJzblvFLnOulMpW4EPitX01GadccpcErQHmI
	 pMJ5FtsenHElXda8p+uf6FAt2bN7XibOdTbF1cIsUqh74Fao8GYzNpf2k5dBElOyvVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LlyrAkjP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TrJ99YTI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB56606A332
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EB56606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LlyrAkjP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TrJ99YTI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nihh3016012
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cLP4ORCw7CAm7jvIDlNko2/Y8tF/K37I0t2IZLE7TTQ=; b=LlyrAkjP7Rk/SFkH
	5l6OnJ8fbv7Zv2I7VEqADFWXpnAlhfXa0iVPvEMBmShIzQV2dPYiuFyBNSsdUPje
	ZO0UII82Vku7NVrhbsSrPxo74C0RD6PDAlQbMb65a2+MLkbKFYzTeONpZeLrL1Cw
	+fFHcHDA0igwTcSAXlFh3YlT77IWnR/U0g6jfvAvmP7qoZQXxegIm8aPOGwt2t9K
	G2L6lG80tObFU4ytbAnSunmK8lTI8sUJA7eIvAx+MPj81ZISyE1D0KUx/5/Q/gkV
	4wLVow/NQPpWuUCCvP4L++2yroQJi74Kge9NLbRibI6AVQaW/yM7igOQxdf0Wr2k
	JXRHLQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188ypd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:16:41 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92494a6bb50so1681096d6.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851800; x=1798456600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLP4ORCw7CAm7jvIDlNko2/Y8tF/K37I0t2IZLE7TTQ=;
        b=TrJ99YTIq4qQmN3vY7xrxLZ8Ytn1yfnTdyz5AEMxHqsCNy3z4ZCyTCrx5RVjrW7J3g
         YVgRWw9k9hiVT71RXinwy+sLPPWMz1iPoO00DDIfuXRu7Ud+KDa6F8gop2luyHUfRp+A
         4MiDVAZHuYlbiVn77xe8+5HJv4t2yGoo8Zm9sMH4cD3euDF664nl+kCnu36UO5mwLGlW
         +SVkoWM2bxBpncbX5WsZ9c/Ten9fega5KJsdLcBd7Hd2AwjAuvbc1x+fx4iF/SZJuTMV
         LsuMIcPW9uB18FzGS1Pbtw4vgE1RKSHdewlIvoXbFHqRtcNo/F9mRkysXfI12yj1DoAy
         ez1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851800; x=1798456600;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLP4ORCw7CAm7jvIDlNko2/Y8tF/K37I0t2IZLE7TTQ=;
        b=1uQY/qI8QKGntg078Ros1yz/mW0tSCgQ5eX1c9rdCtIjhU9bbScu5OiAUuTJqzT+yW
         8XGxobuqXjUS/B2DtiHu7AbOXTiM1frQa97n2OfNdjPOe/8S05SSk8v6x5G1DEY0obUa
         fdbo/1evMFksjUqaF6lC1/I+8xRredlLEheuVHRLaIb1xputfBuwkNJFkZLQVNLFQ6h4
         gkzmGAQ4U7xM1zb5gEEbwHxSx5w8ijnrB3VFtUjEehT+VAKX54xzrsc2sBA28yxNUupJ
         e12fgnLfCUAWVVpY8NEeQuoFx/IR6QAYotpw6sE1qGr2C1h52LY9x5bj7twlErges+jP
         1rOQ==
X-Forwarded-Encrypted: i=1; AL+hErFfOHrEEwHjT79wdacsk4klk1zIdwLK/AGoz3uwYrR8aFzGedrAyzv0idc7LvzX73dcXrWtxI+tKpxd@vger.kernel.org
X-Gm-Message-State: AB4q+uF662HJ59gF1FGnOCXihGz1YRHL55u4bcCA8VDQ0V/RN/emQrwi
	lt8lFFtEuMLagfArlbb96nYy79n6DSAHgYqYCyzO/hFI9jadCetytGSGdkdoxDA6ecFJz/vJWRz
	spe2QyElScoCziHtPhXSz0gxSnm1nLoqOvo5BSZkyhWn5P+nlEfRglhAQs82dHnfv
X-Gm-Gg: AZFdTZeWaguKT57pNKWcVPHemggHqVJi+ATx+8BDDFTd32zXSW269SYCDpU0phEkLOS
	ROI/j6Lh3qutBbJjk55SFrBdK+zL0ma+L3HlYVqO/F+2lUsuZWAjw5monCBYqtqA06D0V9KU6Eu
	obdgB3CGf9ErDGC1J6vg8bPS2uaVgInRdyVdqltl/aSYjLllu+AxYAJzbg2etN8ffPjMvA5jKXM
	VCixFhfm0TL8Dxx1OM0aRbBySQfVVME+o+YH3rhzZL8L9W3ZuGkV90/WmkOOUn1k9JOwXYw0Phs
	gdb/uf1UQrBGuOv8TEnAGa34OsobFFMTRrRmz2fQZOdYQaNuR7rEfdJScx1mCfNt7/K0sByV1ay
	QXcp742QWbINu/Oa23jy0FDARnjpcAQodaEuNxZsve/b+XOqmM8z/7tBfJZvXYIgsd9plZl00SV
	PugKMIwA==
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr125697921cf.2.1797851800207;
        Mon, 21 Dec 2026 03:16:40 -0800 (PST)
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr125697511cf.2.1797851799570;
        Mon, 21 Dec 2026 03:16:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb48fsm163416766b.16.2026.12.21.03.16.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:16:38 -0800 (PST)
Message-ID: <01b59b62-1dbd-4a51-9b7e-0e3e4f13204a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:16:36 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] arm64: dts: qcom: sm8750-lenovo-elden: enable iris
 video codec
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, andersson@kernel.org,
        konradybcio@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, abelvesa@kernel.org
References: <20261221081350.822168-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221081350.822168-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: KGJvCBJbrLfVxLos1VsUp4zQpd4GRGHF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXyebbttOLRh5Q
 A6nhi+sMCBgjhgd+CMb/l82D3EzxuNeSX4rGoNYVPjugNKgUppcq9N1BVrT5rK9CuegXDUq+k/i
 HTwoWZLns3NV+TSBsQv5a8OniNnvtsI=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b290a99 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=uy-M0YMv_KEeMM3HkTEA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: KGJvCBJbrLfVxLos1VsUp4zQpd4GRGHF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX5cFaET1+Yfc1
 Dglwd7EFgCqGzs6N7khSeE2ARs0XujGJO7Xt3OSJ5ExbfkaVVwwHoPM0Dy36MA54mNmjDBkF8Im
 6WXKKWYG1I3FZDIgrdFqWS4l++svjqBhqiZSJmVrazInVkpNa9knQHM1XPcbnL1UJXYKF73ikCZ
 x9w0VAenzf98JBc2kPjYeLr9hVfFgAJX0baWR+yoIAAGwxvnBZrogIvvlrRFdeMNTn72YmSNeSt
 EylrkqVHOjflLrS0KLm5VrpGGg9hh9V31DBldTEaG9x+Ce17xzogoGbMuW19qnd9kKudEXEhX8s
 R9bZox4eC0b5z2eAW9zYTUJ3O+eFvE55C5aTEPPgiMMq0Z4isJUAoFp912lheQQQxgFdmwcOyWk
 Ibtg3LvZGrWpvGX52gWA5IxvXx6zge5s5zWsBft0PcSZQRVlQwCCR7/bSiXpYQ19WO2ca2MnN6B
 wF9Asd+dYl39I3jysuw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210029

On 12/21/26 9:13 AM, Qianhui Xu wrote:
> The iris codec is wired on this board and the signed firmware
> (vpu35_p4.mbn) is available from the stock firmware, so enable the node
> like sm8750-mtp.dts does.  No firmware-name override is needed as the
> driver default name matches.

This very much needs an override, so that you can have the same
rootfs shared across many devices. See other board DTs.

> The GMU keeps the sm8750.dtsi form (gmu@3d6c000, reg 0x03d6c000/0x32000)
> with no board override: the a6xx gmu driver derives its mmio offset from
> the GPU base, so both the vendor 0x3d37000/0x68000 and the upstream
> mappings are functional, and the upstream one is kept.

How is this relevant?

Konrad
