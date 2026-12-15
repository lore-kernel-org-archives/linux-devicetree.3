Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331960;
	b=jg4CYzeJreLQNWnHi3n8R91XbMYaYl1GCDFywxfcEPSLVECNsnY8VYlIN+qW8QDNCw/6
	 2ecghlcPzbMiVSy5yU7coz6SgEQ20EGcyUXxu8z8+QL/pOrPOH2bERLWfee/zsnrHDvxK
	 j1BWgF78di0AigYOccehAecdDP6L4NcomRvEtkSL5ICp7ut1kcYCNgu3PEHqcc00PiCaP
	 jb3h/GzmB3m1nOsFRKDcanQpf/ghv8INp66UujMBIGEyBES1O0MxvCMakAlqzS5iHgdvz
	 aYeuhzYnUXTz8CVNaClP7a26MGP90ltQIuBkv+isL+7Fu1oBN5M/0K/iUwsqaYFmo3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=STqtpAjvn0myEPU8uHyy6jYlvYmQsfYkAPBGmW3KINE=;
	b=gTb6lPPzVRV5SUazPCG5PyexBhA7ezTIbfR+SMnK2WKLzA/aDRGgB6dKppknEznQN+AM
	 TzXwQxCh/bwNv4trfUrwjIM9gjOeiw7fW1pHjqD6IeF95lsSxXTDmzHVeS8c8jtk+hjdN
	 GV8N1pghE9Llk4ycfsHycYHa+/O7n5O5HL6I+LMtmWEJOSfC7P+u3QaN1nkJwwG7/CAcX
	 UEtiHke6oBst0yx5NkomL3fwRXfNdP+lM9no8npXdu0SCwJjwM2PKNPUAzRMEpk+4u0sL
	 L2+r8DJjMQzNv3F5TnBMKtNvAwYoLN06qFhAPZwLWXpK5DpqNz90exP/qoDWQDl2idg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NMEs/aQc";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JA5hcIzY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82027606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82027606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMEs/aQc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JA5hcIzY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAJeb01465285
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:52:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	STqtpAjvn0myEPU8uHyy6jYlvYmQsfYkAPBGmW3KINE=; b=NMEs/aQcmT7URDWI
	LnvlHOIgTbDlkIQcF4oDYCxHfbn9qx1dWqte+9AonpPOwpoi0KNCk+8b/wIg49uZ
	2RFWFyUx3ixYeEg2bJ72PVm6O+1RWfLWJtOvVolHRE/t//x7lJ8MbtevjF1RTprx
	W4qBy0LWtQGJiGmbpBQ7Hwfnp+CXTVmKYVLkVjGqqxcdcdcCMCxqvcrFRW+LUg11
	4D+C6Xc+pMTvcUDD1xqtvKChP8aZ3PPd7OjJ0n5jF8eXqDLcRtIgUvfYl24+DJuH
	ZC0Iv6U2hdjO+d79pPm+xlwJsME6qPOiJ/QOexlNbyPGZgCa1ERJtIjk8QJKJG93
	Q996/w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41fy6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:52:38 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1184621cf.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331958; x=1797936758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=STqtpAjvn0myEPU8uHyy6jYlvYmQsfYkAPBGmW3KINE=;
        b=JA5hcIzYmnFfF2CytgXxK3BhgBE3TZf3xMcEHxC19KhYFm3rN5QI3ya/q/qfclS09e
         XKNxtMZV+f/JDUh7MM4nJktffdfdme75pcivRmOFWtO8xwVaR6+HQ2lhfayKpugdNR5v
         cvlg9c1LifA6h8reBqFuwcjWyPzqHaUVczA5gQQJ2oWW3n0RnQ1cW74Ml3iR0e+ZEML4
         g0dH90ILjenJOtmvFVkk17b6SctxQfqq+P2KjD8YpJtBDY9Jl+Y1X91EhyMUUC3hVCZd
         AAfw23qB5iWaTHcaN86icp4RoUH4C+fhE3+0aMJvyUinq3DDGOFaCxn9uN/5HgOeDUd0
         erEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331958; x=1797936758;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=STqtpAjvn0myEPU8uHyy6jYlvYmQsfYkAPBGmW3KINE=;
        b=jF1ZhcSy1WuP5pEvThFfxXIoEA2tMwKKWJeTKHlidouTCKKH8dtJhWXK9L2jpGQeIf
         SPb0iA2cyGu40z7MGUV+/UwGpT71NNBJ/ClP6etDiMhiIyErb5/xYQkftjRmjDxLwH+Y
         sPF5iKlrp69joo4Rb85Tg98+ucB7wLqlM/KaA03B0wnuy3Q1JGhtl8OOEx84pFTJcYMH
         0C1mWuA0WnRYCXklGM4+q9N8E6uaAGiMZmrcFI+fhiitY6pJXgeYNbTHSfYQehm2netS
         u63xC8ipW0Wa6j3ZWrpNtMRtWROQP+CenG6K8jv/csPJf45d43cl+W5EKauMNI0fcOfo
         Ie+w==
X-Forwarded-Encrypted: i=1; AL+hErF+tqY8j8UbaRkKgotw0AMLc+FjmwygKm7v53LZkNG+jCYZQ0pmZ86TC7zQyKI7YL6B/rIN2YL8luwD@vger.kernel.org
X-Gm-Message-State: APuU4Z83GQv5wglJwR7srSdBfXfWOsw4J5iL7AboJrw5AhH7wZWd3ydU
	7X7EW5IapNWMEyNK0xC0VydHUZ+Filfsz1ZfsKjqJ6mjFcQbXi18Nx+qfgX+4atjoajL3RmTsb3
	QCaPal1ceDf/BFsQf7IHiUnDfzPFxUG0et0XHCyta9xjxf/PG63b1oSvQhbGqNh/M9o6Pc53M
X-Gm-Gg: AZFdTZf+q2kAJ4t8X0iltCeV2tSEOq0AqMVfaOKErkVMUI9xmX96fvZ+uni9pO3Iq4w
	3XL5iUY8ZutfP5dllwkEYSzDY1AgM7UN1gH5USYBTxsJyXY4PgzQMCK8mFiqGqOzmlQ3tIdz/Nn
	bv4M0XqKLxVbLTPKCYR/0W2g9pUvQ46YWNN+jGzhe51ioMCvPOShQoYNVkkek0cqvL9URGEgkDl
	QlqEn4gmJYOW1iSjmrH1N/3/dexne3/k+7G8M4yRXYfJnuSM67mQ0PH5sIaY5FQLKuadlkVFDgs
	ROCgCHzZAVi5gPdaqDHjbjosWnWu5fUNpQhPZupK3JNIm26HjGzptTLv2E5i3XVWTJmAyUxGOv2
	fNNLBshRlrqcWQU34Q+LYJFXQsRMq9ka/M19axjjda2VXjZm6ZzIfRc4R33a8KbYvhyBqZ6s=
X-Received: by 2002:a05:622a:a6d3:b0:55d:3123:cc62 with SMTP id d75a77b69052e-5602fbf966bmr35811831cf.1.1797331957578;
        Tue, 15 Dec 2026 02:52:37 -0800 (PST)
X-Received: by 2002:a05:622a:a6d3:b0:55d:3123:cc62 with SMTP id d75a77b69052e-5602fbf966bmr35811621cf.1.1797331957114;
        Tue, 15 Dec 2026 02:52:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363ecesm44970766b.2.2026.12.15.02.52.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:52:36 -0800 (PST)
Message-ID: <7f094f4c-2860-4df5-91a5-e40442b59fb1@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:52:33 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur: Fix PDC extended SPI mapping
To: hekatombe@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211bf6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Cx-xa0cHTTSHXHEr9LMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: f2yF61dPa_8nZo2ZEyOMoBHjYrGhBMjH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX+CzQo+6/SdY0
 Ha1RSqdqpbWB2WRIwVsBPI3KO2y4cAamM/M1H8bRDGB7OS94ah5en4f56mBdgQ/Aty5VnAD1ym6
 0iwFpfljNsXp6R8WrIoGxayzHuacuRg2MPMaV+KGJwshlFN6s9GvfgYUUGyS+D9AWrZMPKjPE0J
 VuNCFsvt4pUwzlhawEQoCyllVQgC7d7UY9pUlpwPEDfXKG7YLRLTLstS+U11/+Es/bMbNJoPgEX
 TxyFeulirvPPCLGki/llTxZEVqwxcA3Ch6mg/RibisI5pbPBKq5JWg6pgzL/zkXv5kdlDjdq0Xd
 36NZ/9C0Wf+Rtwi4P1HN9pRedcvmNORdvL/18piSFqPAv9QLTGzYo89qxOE6iAWksztipMcvZCn
 UubGn945pXioCXkRmsIHzdgYeVq9kTwpSJH+4bIBsJ4qZLbBBk9yatPpiIjzLYr3QfF7EDjEQGX
 X0WVYS+c3AAYU0JV7ag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX7H2eEq96AgA6
 +SmN5hAE5X+3crEHoq6Tj36qzCfT1eBAJzW+5YvFssWQDwM8tL7sBR2aTyn8VmH/Fnqr9E81W9b
 Nz3SWLsX33plLi4lVR1qCXxO4PxpMc4=
X-Proofpoint-GUID: f2yF61dPa_8nZo2ZEyOMoBHjYrGhBMjH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150043

On 12/15/26 11:39 AM, Troels Vognbjerg via B4 Relay wrote:
> From: Troels Vognbjerg <hekatombe@gmail.com>
> 
> Correct the ESPI mapping in qcom,pdc-ranges so that lid open and
> close events are reported again.
> 
> Tested on the ASUS Zenbook A14 (UX3407NA) and A16 (UX3607OA).
> 
> Fixes: d793f5346645 ("irqchip/qcom-pdc: Handle ESPIs in qcom,pdc-ranges")

This looks a little funky but is essentially true

> Signed-off-by: Troels Vognbjerg <hekatombe@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
