Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128930;
	b=mYQ2g+V9oin8oE6dCNeVDPkKtaAbHZRhnbNOIcgxGm9Um8+UNhsAF6ns010t15VJLqh1
	 Ng/k/phHZA7UeoAII197Elg0U0D+pUFdehHBn4J9zV+rlW47eowH3aV7+et9ejd37pMOy
	 UNsm9LJWBntSu7FxRjhp/SBY3TNkBPXZmuW2BYKeK3MdN6qJz2eVrAvWaRZnXSoFHbpc6
	 Ed4CaN2o9x4mocdne1VxjjHaDIHfLQukyaYG1MD0c9D+VVQlkeyt5nI5R1aCNwdqkA/zi
	 cTH2WfX/eY82Oy2mZbhiT1JdngtZxaV3aU0H4RdSYSJnwL9Hv1xNYo62zFON+GY3o8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
	b=lTz73CM89IJc4fYSMgPAtNa4QAMYSZBEXHgMwY2Q1Ks6RyKkh2K6fDcqhW+31icfxZfZ
	 WUcnn8uHaZPzY4pINo4pyRlnbHqOiYQmNfLVRF9t54eTzzoXMdoOqDrkOoIj9Qg4EQY7s
	 tfXXo/RKFZ6Z0ZKrnRwKWaktz/AVnLSNN5oU3T0G/3TkxdQuVzjKiTysCPeTHnSKY6bQ1
	 SEL+WtmqEMNRV4t3b2E2wS8syFJkRMNa2HboEHPwN+EW9sWKcJDvLeMqn1ocjWRmJXiKA
	 p8rvC/KwyrIy3dcRJoTaQtdFo7Rss/QxRxdXDWSmRrHQi3hewuRvVuj9g0SKJYxJ+9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KSKqkStv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eV7GVSAg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC011606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC011606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KSKqkStv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eV7GVSAg
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQHkA827491
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:42:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=; b=KSKqkStvMBY+Z5xd
	fsp+yinA/0X2r9cOJS9g02FJ+S+g25R2bgJ2GjnzN7WauTbIN5zRQxj2vRStrIb4
	AbWLG9OWuoNbGB56XVFLjlz15jGVFE+oVxQ+oWFyNkUazIXq+o4Nf9oLcogd5ZPF
	5h8OihLiP+8tsVW4y7scc+76k5EIvuoUjKqUD5CrxPQGp7FbYuUbAQ4iM8omLFLd
	snu8mqW72C/+E/0WuOVPMBljmc1kZGif8OnveBWS7jjEUiaRAX7BT55Yt5b8jc6f
	Xne7gfQg4lvYmzZfjXkToQDGp9rIKz63FBC787ejPowAQdJqbFzTQmhLHgCYUiJH
	20kaBg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts21fu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:42:08 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5edfa1bf94cso240422e0c.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796128928; x=1796733728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
        b=eV7GVSAgkdN8u2gCE9aCryUkv6WnQwNmp/OLtsQ8v1Cb3Nr34nUmpv5CoMNIjMMMUf
         ENVXQbGxkBfcQodLQ/YKRw1xGcLZNe/gk2/FTwLJRUb126J1ZKR4JRkWTuHxW+Axn6CL
         QBf/8UJot1QKQURez4LlcZNDWJuumRFHp1lGpib3/rfymo2lWQEtlKsXkJ9gygaQc2qz
         DzQcK75l6Se2K997RkHu8zgsdM42wUEVFdHD7y/Na7LzIhE6aOdeMUuwnX81d+gDFdEm
         LQTcdID6myfPONnL9y08sCjvgEXvgtwG8QY5Tx4RJb6FGhwSzliAgubufqJDKZ+T239x
         +Vdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128928; x=1796733728;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
        b=Ya5e69iUHZLKbREQqPB8E39A+dhNJhFgRJ7oWJ0zsCKqd8zYe3CRaWD7ktXWFly2nF
         Jwcmoi0ZcMEtxqFt6IzOH/BBAniP9hX/Xt5wmp7J+mO9ruSkkhvT/iDcmnxs2Hx1pMpI
         6eiT/9m2x3D38oem0KEVtx634fPEjnY/pes5CyNEVp4Za46ceScAmC4RX3PaEX8/O6kG
         koapti2wLAWr77kAfnGdcwy2ivbeDjtYI8OH3ghabdnJpxSrbexkGMNixk33iCJtnmSG
         EwFUMR+A15WNF3GmSIaNfdadjw4Vl5oRa3ovwj9gtJVq/vAx3XBohZ+wC6qF4FUFKZ03
         noMA==
X-Forwarded-Encrypted: i=1; AL+hErH5Frn2iFQ/Lde7zL6CAeWmX5ZjwwPwI9rq0mTJPXXZoBYgVcK7yRKZYjNduS/6zAg4dlsnzMPAZ/N2@vger.kernel.org
X-Gm-Message-State: APuU4Z8wXzkDKcsIKCknAGgbHkvbaMnqjHUeeQZ0N/PTvkd8g5Cx/gc9
	5rbhbSGvKUIvFTve1S+MQNrb5thEsrTExYmDDQPp2Edl1c8wQHNCR49eMOJjCTHmooWMSA9B0ZW
	oCvdMNIyiHhLE9aacngs9AUn6hioPKa4vY0k52GW11lYqiGiMrvb3IC9zmEyzNdof
X-Gm-Gg: AZFdTZdioRD4YoNTv/Xn86ddBRLUcVfj/pxaaB0eXKvPJiRd+U+sOrAPsWlyjKCiK7o
	LYTRyZLciaG5lyvkVNmLz97egsyY7mGDqJLPCa0PLzmoPu1HJP7cj2dIfIBm/MTqWUG/Eb4R6t6
	Lsk3BLZB54TUj5hNBy5nqpYg3eUtnJNv2lFAwp4jA/qeVkfd5a2FX+vXTsXgeIZTTxR7b4kL1Eo
	IsPHApJmY0aWCUO7wm4/s9HqH8KSwsIY4Jec29A61c9R00QvHpGk/XRPBE31C37rVhgQb7zw/cY
	jN+K6nWBs/QeW+jvB+4f07UKWbLmK5P5hzK0SACbYvq1/mLH8tvdaGB2RzrKPTrWLhwi6ptmKCY
	+M9BL/z2PWTvblfI4PzR+SjSWFXXE/tt5xclaJliiXW5IlivnDLlk2dHLim/WPDhauFxG6g==
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27190523e0c.2.1796128927906;
        Tue, 01 Dec 2026 04:42:07 -0800 (PST)
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27190509e0c.2.1796128927404;
        Tue, 01 Dec 2026 04:42:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51a161e387sm745302566b.47.2026.12.01.04.42.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:42:06 -0800 (PST)
Message-ID: <8a09362a-9af9-4bbf-9f79-0d9e0b97e9a6@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:42:03 +0100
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
Subject: Re: [PATCH 1/7] arm64: dts: qcom: eliza-evk: Enable HDMI output
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX+VEWadND5rkT
 nDILpHmiFmwNwdNMf10GENUhg52B7PQi7w+c21pnFATLb+vIUfmL2a8DvRYxlt2dW0dIQ1XcYK7
 EXldli7izeiA728U5gvpq4Uxd3vJG/taqshfD8ZJG83KVND/oSTOvKNbj1gSjeGk3eEL4VdSRPe
 fgjq6hqzGixsNLGOF+Nqf42Li6LDQspybcGHaDlSUsIEtZjgRHVKAZuxiV1W9/LW26RmsRl2LvQ
 YS2I1nMM6ZAg+rsECICfAQDebbi8a6nyBd3RZUdGeEwcARvvlZyle4zFh65W9rh/+wm6Tme2wqP
 i7dofNRwnEYN3SmKPPGEae93E9qDrBPiBjdHabmk06sE6AGP3ExFkeSwLIXc06ZtLKEVXqunH9D
 Vh5/myUC7zXdlQVNRBYaIFvQtY0r75FUZSfkGxkpkhg3OnEPd6/3tJOqHybTjPo/+VtkR0eTyP5
 uO8ird8vIY2g/FLecAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX7SuG2IyZ/Hdj
 1IMghZ/GDIoSJ+mVlArnC0FH92ELyI/OtB+D53a+g3TP/xQHpk/v0xBgTuMmwhQ2YvzyP6gqeOw
 amBlNxcftT7dm8NDCn8J2nLOpAARwOs=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ec0a1 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=XAHeFqa5xZcXBYcoSkkA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: svL51FNUJbUQPLI6500EyEZFSalCMFJ7
X-Proofpoint-GUID: svL51FNUJbUQPLI6500EyEZFSalCMFJ7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Enable HDMI output on Qualcomm Eliza EVK through the LT9611UXD
> DSI-to-HDMI bridge connected to the DSI0 B2B connector. The bridge is on
> I2C8, with reset and interrupt lines wired to TLMM GPIO16 and GPIO13.
> 
> Add the HDMI connector, fixed 3.3 V display regulator, bridge node and
> DSI0 endpoint wiring needed for the HDMI DSI0 B2B connector path.
> 
> The HDMI DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
