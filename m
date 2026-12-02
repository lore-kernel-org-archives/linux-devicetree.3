Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228590;
	b=E5BP//VaGZmUH1Cn9/ynWwuz+JEhCuavpzStIDxnSUEadi8EULtcnLzLoIcW6b/3mwmg
	 Tn+DtUmWdzGRO2Sm6SnORXFN7CG2DFrA/9ujpvOkiABbjdhxz+9Tm2xfk8ynzn5hD1rhp
	 Q19xWLdqJhgZ01NgDj264xu+7iyS/VXRFrZi/gE7I1wgZG5nnNIVsFamjSfxzY9FLmddV
	 doyhRH6di9vPN9oUYOhNuPv+CzvZVWLOEXbr/6/UfjBiQbgQzCTRWT/4pT/sVcRb+uzXV
	 C17vImpvn6dk0b7dBxjkl5G59m5+gQcBu92rt9WbhCahXjtqo4/Pntav6zIEmnU9uaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VJGB883N6KL+ekBdH3J3sKjx4UYRLtSsVhWT48iG9Hc=;
	b=eoeb0lldV1GLlVh6FMLeO07cuBo9kuhwwEd0leaymY0XYVLfF8ILXhyXNvLsvs8X9Ncu
	 Vd4rtkY3qopClYvGiug96Uba882t7+IW1MUXVPjpXGpxzXH/6GUbVHh5x1AVwOb+iJsBS
	 CAv+mNmNnDo1wwGVMEk/EHx8wIk3HNJbmGiTKC9rFdpDf/VbQTxzBRf7aeRV6M55e1kVz
	 fmQuFsR4HStHFT2Zqq+9zLKB078UWiJrfzngpX33wTHGnXt2hTVusCpqd615LMA2Rnb+U
	 BUNet8QbkijRy25eYjS9fkKpllAB92jE/a5jGKLytzy7fKALNGzB8k7wAJ3Haua6NKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BAMF52Qk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SSyjnYcF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65F5606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E65F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BAMF52Qk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SSyjnYcF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQ6AJ038418
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 16:23:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VJGB883N6KL+ekBdH3J3sKjx4UYRLtSsVhWT48iG9Hc=; b=BAMF52QkB4GfZNHq
	eDLUkm2OexSxHopQ+HAXQ1ZbKC4LLvNGkTJ2lirREWaCCf/TV//qXqvmuwl8zuon
	M+s0DX25N0S0jCqiD1b87QlKZiuRictMIZhkJThBoQv+LEmWbhkHhwl5m/li/8Vd
	bKRJCjKT6qGFFqk4+BuPHmGlnIfg5xfmXXbaaKkprFPOTHSq94rR9yMhzTVm2UcV
	5OlNmNupalCfpw0dg4GktXp7ISHg5jEfvDWt0d2FwkKIkV4fg9Z0GM33snYALCXA
	hd/fwmIFhT4V361PloMXxcKeEmgfvt1PyRjWvqJdcYA85OQK6mU/98R4NexvRDl5
	mQgGTA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx1hdj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 16:23:09 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ecdc7807f4so562061e0c.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228588; x=1796833388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJGB883N6KL+ekBdH3J3sKjx4UYRLtSsVhWT48iG9Hc=;
        b=SSyjnYcF5yMdToOI6csR9VIU7oe/odNkrMzyM/6w2PI2pulPX3at5VS78RJalYBFrc
         WNvWclPWrRj/zGu6FJObAwZIG/A9DnmmVOO5Gjnve9aRuYdBbTc+h+jL7BKje1yHP9oc
         oj0meqjs5naFWX1OOTJhgErhfEjTOCccWlvF5HAJO3IxdcshCFBQ0aAuR/FUmEKIkWNM
         vqYewBkyNGQOCGedBDwbypqiZkcSaK1eYLRek0W0uX7YaSlFWyyAZlUt/yQhBqnlghK9
         yx320sy/fPqQNDY1ZpgOpjUoJmh28hEn52Hlv0t2iKBDLBdixfqYB7QhJ5r9rwRJpkBH
         V46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228588; x=1796833388;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJGB883N6KL+ekBdH3J3sKjx4UYRLtSsVhWT48iG9Hc=;
        b=dFgRivxyng+4cuKbsShLu1b7Q9ub4zhXk8rsziyurRVxMNx6GdGpQKDzr7AzRwA2p6
         QNbMBQ/0cMGGiF1m7M5oxgi+02zsbL+sRZCJuYfZAAXByX0Lm0hhW1g2Iy2qhzD75bmV
         8x7DWVafMu81+9/C5t8HmQfZnSGKuJUPViop2QnKDrJqP3bZVlI7f/H730Z0zo6Enit5
         9bOjBxD4t5uHC42OAXL8ATOHaM/f6R4TfPytJbtIrfZh+qORpypWiPbGE57XUeDqF6bX
         7wBxw5p1LadREkLXFIYzJePJiqrDDayrm4UKjH1JRwAN9qkbXJrNXf8bVM2BprbZRKzB
         iHhA==
X-Forwarded-Encrypted: i=1; AL+hErFgTb5wpx1wo7IXCVVzb0kiUw7vjDojvHID38l8g/NMgaTLMz2vinM3JTaaZ4n6NaJ9mHADsX/57znv@vger.kernel.org
X-Gm-Message-State: APuU4Z9CDcm9YMOSvDAlFl+ifzZl0rLJ4A0jYEaJtvWMolN6K+hm9Q+7
	3i0a4v6rALPeWfEyGbBFadTky4xjMEI0A7ELIoykTjzeIGBqJV5OBr7n//RsZn4U/qhfK66AFs8
	4vf9BBYMBZKhKPK86k0qi8tNKsxUUKe+k3b+JHeBQ5S1h2whBqSq/3H4EN2T6bioI
X-Gm-Gg: AZFdTZdbc9GTZ78vCfmfAyYdTJQziOtAU+fQsmcXHjetkyFzenyp3lE46ZMQHmn0sKt
	fR5MvIvQb05bur+GmjzSU3v2GIXXswBp/DW8XoRgo45uG7moZFe8XjFaHctpKuYuszGOGr5k4Mc
	7TM4z5CzG29TUdsIHGl89QuBfXMNjXpb+phghJcGyGQa1ZUIUh9o/2H1HurYrbMQAYByEAJ/Tf5
	OfHyI2UZYEflLZFavIRZ1mFkk274EmsF2/FSk058IyYyeibJoRyan+2tXCC11WRoA7asHnlxGGO
	uOzKWaTrbMKYSJHIfYaX3RhKWdJH9gCqKxFJZGmvrul/1lZ/4uHVWC7lJ3GCjF1UH2Ih+gQgbUa
	Yc5bu34h8mTwWdrKWURppdsIxMQcX8r9jDM/1GxWNnr6tya1DaraIzeSK4CTSpXgDQwy4ww==
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr32494277e0c.5.1796228588176;
        Wed, 02 Dec 2026 08:23:08 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr32494228e0c.5.1796228587664;
        Wed, 02 Dec 2026 08:23:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aebe94fsm1339937666b.49.2026.12.02.08.23.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:23:06 -0800 (PST)
Message-ID: <ea255147-c15b-4b95-8062-3fee53dcaeb7@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:23:05 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm8150: Drop non-existing
 enable-gpio in PCI
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Dang Huynh <danct12@riseup.net>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261106173719.276668-3-krzysztof.kozlowski@oss.qualcomm.com>
 <20261106173719.276668-4-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106173719.276668-4-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b1045ed cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=gzbE7YxsFfvZY9qmZLkA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: N497cWO_x1x4zrzygAmvrJfOfdUCE7zL
X-Proofpoint-ORIG-GUID: N497cWO_x1x4zrzygAmvrJfOfdUCE7zL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX3st4gga1Pc/j
 j2roLkKNyIL/mGMxYh46/9tr0UR9gOFn0RiPbKaqlkWnqMbk2ONfpqrgRljlpVAHg8smw6XnoVI
 LDl0GYXmghuf7q5gHXjmMHF8fn6Y0pg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX16Y+IBoRhxVN
 vt/zH+Psgt/9DcG3V/2elfYQ9G4DvMLA87ekI5qz7Nx9edQTpqF/RhptrcL4PN46wo1eCD80A96
 Lvde1RykSg9y9BJER23O+0p/jAhc0/W6xUFQlNcO3jbVMuHQAcj+PZQWrPJLFfyCAenZhaW1cRz
 KK8oAL+QD63e/pxG/pHlKSFLqCfc321mkSQBEBBh13gUrfCK+9/vLIwF6Mdxk5rCqyRMDWAnjMM
 Y9csQ+Z43vYIgCOkD5fnwnurCbaCyKgzW8C+W/x2wk3a3oFalEkff/sIOK0/zqfkVEHvLCchLBj
 fBaf1XMiR5aep6jIyMs+rMHgjytuloRFShIyPiosDr0y9Rw0HUn9J3McC7YLUp9bAVrLM9MITb3
 ymR64SQwkp+rL0ToATaA/eoE3kaSYIgW5AFx8NP4pt0+RbwoPsrorkLo2AvmwvHuCvEVyoU5XDX
 IAPGMqa2cclji87bZIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020065

On 11/6/26 6:37 PM, Krzysztof Kozlowski wrote:
> Qualcomm PCI bindings do not allow enable-gpio.  Linux drivers do not
> use it, either.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
