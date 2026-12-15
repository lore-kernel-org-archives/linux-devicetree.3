Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329913;
	b=i3Yl5d8EKQfOzQQSn2kXTr+1q8e7Y7LcDMrfQqerB8A4eC8i7Q2tq2YkyAcx6BNVz+AZ
	 om40F0pwfkIBqpxa/B+45Tl9HI3zCX/3e/s/gxPT/bgNCyQmQN38y64X34jMxSSqNdr9v
	 vYUZsU5GaX1X4qb5dn7jmQLXIdLm/hl6oHgg9KLMkcrOyma9qrtOdwGoOYXFA7/hkwQ6I
	 IGEQJWEAyaP0x5memtUOxy+XbGr8K2nngCUnyiGbf0VLhOPbSdSZE6zm1hlkQ4XnYszGP
	 ujeUqyFGVp/hRS9ZdAS0O9RbNNFc/B1t50Hb24AGIJqTaoIVnG9eG4avdm6JujzRJOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LuJsYi0EjWcdQwlLCuxSHeSp8hmc6HUSQiUmhBYKrOg=;
	b=5MfwnxcwN3a9LFB9/YvWHrfMvaUtsiriYBKQ/kWcG1H7J+jf8nw3jo02iZ4S5mNNbnQA
	 MBSEHM/Qn7QncJXkMVhR410rI6uYD0kjrbPXVcTWclkBsstIr8M5KEmw1MJMQXrJljmwE
	 KcUhe0XtW0ITbQRx78+rSNx4d7wvO5AQhWaBFvi1j8u0EvejrXI8SIN9rEj+VzJvY+/qF
	 J2sIZ2bjHT/MCzMN4Xdwiub8+JFF9uxTW9wm535QyMzx8HbrK53UNg4+LJ5Ic7x6Sb17m
	 kHmj/ADXNPq61JUQ8sw2XwjVt3wi4/A4hxbVshRdi1grEqT1Eyvcg+BCkrRMQTHvbMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErUGq3ba;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M7gxSTgL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A201B606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A201B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErUGq3ba;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M7gxSTgL
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9FDse4125709
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:18:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LuJsYi0EjWcdQwlLCuxSHeSp8hmc6HUSQiUmhBYKrOg=; b=ErUGq3ba0v+poNtu
	gaHcfwNrghRJOSkaa4LQKrSg67i+7dl8eykhK/SoTIafeQgQMNDqQv7qvAW5NWLd
	Zy3uifoXNgeyjNsam6GoH3J81Dh1ux4QgkIumuouxHbUNxdtOegZnLKksda4MvC2
	hJjQ0tpvEUxOM3+claprDgVDBOnd4M5MqQ0gZC2gtNpjyuU+XeD2SihM+n8falKj
	AtXOgkHPfuvs51jF6P0pIwmnPu+8BlQHTwUSxxH2LFfPHtg67lwTNCyIYA4FxI3j
	ShZ26xzmwenaZ4yV8HjQF3kGe04Ihf9Oq24SBNOX0yFNx8sPOnEoTweQZm/4QQR+
	pmzPug==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf261v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:18:31 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1447071cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329911; x=1797934711; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuJsYi0EjWcdQwlLCuxSHeSp8hmc6HUSQiUmhBYKrOg=;
        b=M7gxSTgLsnflPDOx8aayZkudMvvhUsDdMaLK1o1mDTZP1V1e0Vc8rC9WDZdj7ol+66
         1fzgrGPt9D006aDXT2bYaeqivElwq99xhUS5L3KAI/YytXkao7ejm8NFlTqvlIf/GTmI
         rYephBkqCy7aGGwetuznLe5uqOPyqBweh2Jm9hNyz3UrLzM6pFzRVYcwLJwddri3pasf
         uurftrwzeFy4lsMNW2UY3H1Nkq1yDcVInOtBljXDVOqbB9GykPZewTafty4SUH6iDwF6
         EY7zGrUeZLnsbB+9VP1dgcUnUKryNDOFllk7KlWYREiuzA41WnoznVnU+ZAtjKHlxGUJ
         e0JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329911; x=1797934711;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuJsYi0EjWcdQwlLCuxSHeSp8hmc6HUSQiUmhBYKrOg=;
        b=wom2yS/dIbaZdufWGMwln6Grnwv4jmrQY9M3RP6EcP411A/I99D7Y4Ps65z2Tub0SE
         eSF/MbDllsjrwM0GjmUA1DFBn8kabExMAa1CeWoLA2KN1gw2drd6MP98oLmyFe6/t/Wp
         XFth20PcBReVC5fqzaBW4pwjcXJReHwaySOy5y4wCXSB9cQabBjDDKfI3xNAu6dD+MBK
         /HPDICGBM79rU6Ikg9tCaCbWnltmLGMCAfxnfUiVSGvbu2cHbnnIixa7TzgqnY32DeNM
         8NRUtddNa/cg/mgcDiPbqJZ9eSZ63h7YgM7KM4Ab55vvx9M58//jazTIXJMIAOjt3Nwu
         U34Q==
X-Forwarded-Encrypted: i=1; AL+hErFYvW9/r6NATNmOLRc9zb40DX3kRcshvtd+YOwXkukhfh1xm9TTGBfHdNkldE/04nOpmSRK11ge04nc@vger.kernel.org
X-Gm-Message-State: APuU4Z8m6/Q54A7763G4/9TF02UwlpM0g+/FKWDzHoTpYIRLTmiYMHlA
	aQtVz//9aFNX4vagbTY1gVRoYymvEFky73uvfpCfxyZ5o27AyPoZpqDErRTJxjui4pYkXZq/s/g
	+Impk/xGAMk2yuLzxY/u55L9V5/fAIdD2PZQJe8up1enI3nDrYdJCfhP81JU7cqBA
X-Gm-Gg: AZFdTZeqWq46q6hTfSJgl+2RFljDP4GUpNFm5jbQkFsJM9e2P5/cwIjqZVdhzud0YND
	R8CKpgkrNMcQF6uvOqrKgISglBdFtz3c6/Ls6c+L0Duo0GwedVx+aXC/y6Tjq2t//T5PV3mbVxe
	DWZuunz6pjZwazYXuCVQhthrCuJqe/NyBYTpKP4FBXoYIYS5gCY+CBaTuHINJ+JKy+vdbIfRRZu
	ScC9dNRd5PwJetTAOZoduB2WQG92PA+wW84uhgSYsPaSmAmSKMazOqvM5pPLsXeAeBYJ7c6GT7C
	2l6bvUFBIuknrNFI6xoHTkusxla9njW3y0H3HIsbLYPNyt8RCr1OjHy7KcZvukCCP/eMjnou2oj
	mPDn1sMG4GHgQVpRVzAjomfMI+253jzTV7FejEqyx0WS127kCqVQKDku8lvOTAU7x+XgIlqk=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr26140481cf.2.1797329910786;
        Tue, 15 Dec 2026 02:18:30 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr26140081cf.2.1797329910162;
        Tue, 15 Dec 2026 02:18:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d4799sm41220666b.76.2026.12.15.02.18.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:18:29 -0800 (PST)
Message-ID: <47eae26b-71e8-4d13-a0e7-5dfc1a394362@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:18:27 +0100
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
Subject: Re: [PATCH v2 3/3] remoteproc: qcom: pas: Add Camano CDSP support
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
 <20261214-camano-remoteproc-v2-3-a04dc8dc8d0f@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-remoteproc-v2-3-a04dc8dc8d0f@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: bAKfptExB5Pq6lkHj4R-ofDM5lK59SRB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX9R7CKYxf/w6W
 1d1JiHd5EKgfqnz1t8I/ZpmFOgr3Ig58g0+PryP7XIzjVLLp0XKugx7EB0Rx1JJ0wLuyMSPwoX7
 HOE69aC77saVvuC0ETaO2gQrVLf1EdsXLG2Y56B0dTerVicXw7tF8u84Oz7YwQtv6zTI4IJ8PPv
 A881w9GBYfKLINfGNa/fxJp014H35zD47Gm6apAWLaZdq0zVjD2ACS6JY+w5xfNeaQSwhZdJCiw
 O6IdwlC0W+0SyLHsLP7dXfoCgutZJuL+Rx6t/adWOEKGtYw5fNzmDVE3p4s8tIZwFJZqsh2+qDl
 l2wHvrvbk9ZPNoPnvSFTOdXKzYZhxMG3gT7Ds+Zcr9ENBIdLxlaErhtyW6GrbMizzpSXmT84d+G
 wvF+dMEZCr9cSIlrsrHsOkuIrGeeBw==
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2113f7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=-GDVGII9v2KZbLdfg9cA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX7GsXob3Hmmts
 UkpEbda9sd+WU3JIZ00hDRSXAl4i9b+KJOIhPiEf1dnDnI0mxYoqqd1yDolpazgWuNtqHmOI7bT
 5J7LpKlbu5VAVbcfBTz0KKGLiPrScfk=
X-Proofpoint-ORIG-GUID: bAKfptExB5Pq6lkHj4R-ofDM5lK59SRB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

On 12/14/26 7:45 PM, Aditya Choudhury wrote:
> Add dedicated driver data for the Camano CDSP remote processor. It looks
> the same as for Milos, except Camano uses the MXC power domain instead of
> MX. Tie the new driver data to the Camano specific compatible.
> 
> The ADSP, MPSS and WPSS fall back to the SM8550 and Milos compatibles and
> need no entries here.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
