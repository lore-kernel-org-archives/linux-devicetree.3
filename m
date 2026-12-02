Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231046;
	b=YhARM1IAvSXDKqgtzN4U9+PP3KD9k19tqigvh3w311EaIOfVFkcWRFAgnonnE4yqqQel
	 hKHic737YJ3ZotQ8IXUULv8tOsV54usSeB09BIpAPiSnpxmDumBqxu07dmWTN33oRaaUr
	 BlBeRsqbt1WLyKyGapDuDeGvQ6pYRKf7UxxAHsn5ttmOSn9SyRoQeMnNynIz+pxuf+5Xc
	 N/a8dT1FipVKZWOHDtCO9/ZD3dyWAsdMbUmjiQWi2xwAX00CGz1jJ/D5gQfEXo4NO8AEC
	 P533YzcMOnA4yAcfbVQHV5yXohbRwQHlNF361PSJFVPQd4IiUXce/QgONpWGFMF+G3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ISb0KYnXqDPiNtxxWic38TnllHHuCL5e6VQCSeMU460=;
	b=ApJfUWZXP8RBpg7slDYt90g8WOaypEF3Oh9LiwqUcc7C7uF7OsajzYW2o6ZuVcs3NMVw
	 p0hSVN7r//bYZHsNDkyxKUNLkd1PV+UkPimC/xUygXd0P4uRc+tPJLp4V1zBk+EeT3bcV
	 KuEi+FUQUgSga2iOgWUZW5rw5HWEzQDBJ9hVw43O8XBcA8+kVuEkNXmlKqPT6Wz6DOoB+
	 CK3g/y8LyjGp3c1FK0L5qu88RLbxHjq+digYH52njw85PNvXwbBi7MwGFk2uavBE0H6W9
	 mLfp3/VCQxQ/q9tZpQnykRqpQc4HNmF7Ji2Nl8tEtL+5oOe5j7nAhSEctNF2wbm96og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NJ/D/075";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O8TQD4dZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED21606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 17:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED21606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NJ/D/075;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O8TQD4dZ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GwHOc1394895
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 17:04:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ISb0KYnXqDPiNtxxWic38TnllHHuCL5e6VQCSeMU460=; b=NJ/D/075ZMCp2SEh
	Ii5eijDIRttf/gQIWJn0agxDHOYGpZ3XyziBVv4YiJdJ8zK31Y9zalIDXumgDBzc
	vMGH4X1qnIulrhEKJ5skBBLu5dPukufeGRzCoRXi2VXgYF1PaLCBuijkQJT8oqAY
	TxaelzxhxjHn8YHrxwMCjGTQyjYOK0Y73hOmGZcJlfiRouzeUJWvxTP6udpF7Km2
	ZOY1D6RVQecMHR9PmrXxkXJwN+4Y8UWfLrMxhjy1XEwzgBIkveOwIW3M9tG7b6U5
	KjFeZ9hoD5o+gp4NqC/Do+KPdTerBpbwQAXDlRtf9/IDYTzYD98x06tR74MEaO3p
	2oNbUA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyrvuk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 17:04:05 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-77f133855b9so505458137.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 09:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796231045; x=1796835845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISb0KYnXqDPiNtxxWic38TnllHHuCL5e6VQCSeMU460=;
        b=O8TQD4dZwwP3qDmaWGTfOhMwuasZxH3puG2kKJ4T4A5ID9ED2hKV0/ATO2LEiT+AIw
         Hztg1eiLK3Y9ET+TCka3Up5J0QfzN1BGaTyPhtpSMHGumTqIFjYY58OlTiMdKoJSIeUy
         J+HZB1H+LsH+YwV42jYel0quKgjVq4ADgEvRuwA49JKVGHEnS6eibIvs28SrRAv1AOWF
         Vz0X+qoN/HBSawqRDjYv1I8cbUSBwgddyycbba93dJvf3njHWoUNcBZvnN3F861I5z4f
         kRvIAXULbd1o7IEqv2L6IKosHfHCwQ4o9Cezwnqk6pBIrngHJumxc4RQqcX2fkV4lkmc
         H5iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231045; x=1796835845;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISb0KYnXqDPiNtxxWic38TnllHHuCL5e6VQCSeMU460=;
        b=CVX0Y3ZboiBSzrha+Uwxi7QzQ47jXeEC1GyUJejweqkWvNlLiE83/beUrGMOGbOG1R
         ArKVNnKSpApoYC0Kfz45bWYXosgXPwZdUDpEY6HY1NCcVecl+Qs06MRO+oksmEPx5r/Y
         ly4D6vVzAj9oKzsrxHlddUSclgYSbTIfWJH+zicwPpROUF++wWl2d/XS+PJ6z/lfYfJg
         aJfWuA9yv9wMpvLbTtSnUjlg9IbIW4gGLsDpOV5LgZQnBlPzIBy7K+XXqOp1n8P/Yj1f
         RMFye81aHA5l3iCE5Sm9b1rNnEU4tB7fn6Ycf7/QODO+Cg05cYndZscW2Ylhkdu59cDW
         Ahig==
X-Forwarded-Encrypted: i=1; AL+hErHsKOR+JxDEqbu44vh90uAxbKQgpCcS8aYuTcr6QlKDk3s7s6TtXcn1tjTB7M10BY5gJxxdk1ysAXTt@vger.kernel.org
X-Gm-Message-State: APuU4Z883ivH1HOr3rnkNMsD1uOh0+CktNizvhFWtqRbHNMY9U5G78TA
	6/E/z/9lhWHKFI5juRVat/JH+NJa927H5d3/2o0gWSduYxRs8wytwCaNfcM5808vS0Q3pEftdUO
	2bPueU13/l5LSJK6oCOTuuuf2l/3Bu1ir03w+QgFE/B14VDDrFKEXvajelDYGQnPt
X-Gm-Gg: AZFdTZfZt0lopGawwv3bIJPyq4TLlmLofDh7Fiw5WNms01Dn3uwDv647R4VcQREeR4b
	Ug4fBJpm6mEhye+uzbp3g5TPnv0DY2IAJ+q8RNusoWX6oKXht8wjCjNZhnsZjWtsfmvzs1g/jA7
	Bga2e2AdkXqdHV2eJwpUImg8BE+8gH5SizUzG5tN8ZFMvdJeEQkf8NlkLSXvceR5kLkTAAknler
	f/W3zirG8I92JzWhwvB3m+lslIOciRNr6RVzHuMlRl9xcoCjFajuU9bIp337EUk375D054LHpwF
	xEEeQYvim1PffLMZP/eCJuboki3h5yf/zaHCWmrAH0wYWwlqcVYGcDObYAMrDPciZ9ovtoIt17d
	p0O7UeKnWTKDq8ZFU9OlpC/dJ1WEgK6r24Uw1aq9bDYDITC+taUoO/QHzeq8Yw/5TlprSrQ==
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr30740175e0c.1.1796231044018;
        Wed, 02 Dec 2026 09:04:04 -0800 (PST)
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr30740107e0c.1.1796231043445;
        Wed, 02 Dec 2026 09:04:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc316bsm1360372966b.56.2026.12.02.09.04.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 09:04:02 -0800 (PST)
Message-ID: <d997ad8a-8376-4e5d-a5f8-63891d74aa85@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 18:04:00 +0100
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
Subject: Re: [PATCH RFC v3 1/3] arm64: dts: qcom: nord: Add display subsystem
 nodes
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261029034728.633495-1-shengchao.guo@oss.qualcomm.com>
 <20261029034728.633495-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029034728.633495-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: haH8PzkJfq4AwpPj47zELqMdwcT2jC3f
X-Proofpoint-ORIG-GUID: haH8PzkJfq4AwpPj47zELqMdwcT2jC3f
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b104f85 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=wBgLaYitJ5aJLftVSKgA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NyBTYWx0ZWRfXwl4FeU2uisj+
 9WF6iJhkGob6fi6ZORmwCWkk7CJ7n2oUvQ9/bmxk+xWIZN01IeMvytxBp7mk73d7/VYKCbaQNat
 VpRAfNeczAAZZM7gCkZzZEbvbfEv8oc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NyBTYWx0ZWRfX0xSnKSMeEfpI
 bh8fTyPiNGyxGHHHuWXzmisSxt87Z0lT7tNwiCcNXTmHFsCDd3+BoceX149op7UibxfwAY92SQg
 mBpyrUAe57YH8aYPIGtBmBo5TJBTIqsuDZPYxYj52wXbFJHkALNcycV7cqQceR6id+OTVIQjTeC
 JLe/gNDZdiTX3tCqGyu17t9AEGGBwSYyYvsyyTOAPAiP3sHKBaL2mIHoD4NJBv3u0Qo7pTvJ1YX
 mbHMBXfKJNsOR62q10s6f5HMzcgjQiZqtGoMSGNCCi5zoaMbnz6uLYWuEPb6HqBkB7h0/OPnFeC
 h6oSauK49+3VNcSN8gZqAgJdRlfRJl+S3YXkeLkjIbOGSX63EVGB9RDLc+d/ZBUZyV0uBVG+SRu
 m3Dso7e4LbQxV8ZEOG3pQCnFGuz35mfhtx1Fr1YCkotK+6GVzMAugK7u/JrflMNaQD/AfzbrRum
 VrzAUQOsKVY+sNSsgGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020067

On 10/29/26 4:47 AM, Shawn Guo wrote:
> From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
> 
> Add the MDSS, DPU, DP controller and eDP PHY nodes for the Qualcomm Nord
> SoC. Nord has two independent display subsystems, MDSS0 at 0xae00000 and
> MDSS1 at 0x8c00000, each with two DP controllers and two eDP PHYs. Nord
> is DP-only, so no DSI nodes are added. Wire the DP PHY outputs into the
> dispcc0 and dispcc1 clock inputs, which were previously stubbed with
> zeroes, and add the eDP0-3 hot-plug-detect pinctrl states.
> 
> Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> Tested-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

