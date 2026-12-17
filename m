Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504275;
	b=tjyoNLQ8JjRM5sJhO2OXqyL15w/QITZeFNEJBeEYYhkTT7dAiS1a9JcJgY9KvPfjtREO
	 Y0ttAQhD7p8b+p2jCoCZF/hlt05ZqQkRs6qd3FRNrpxXrvKPCAd3vym23+ikOIllINXy2
	 UeDhhyEuNQv8dac7NgZjOwVSHA7KaShsD9fzDZLaO9h0Evq2Yrh3xidiE40VpCG14Pz38
	 WQcSVaNIZ9nFrBQevLjok5KCaC0cJCY0SKZk2FFcYyTVFtOMseJWsq7tVvwY0DvMUGOOG
	 E3c1uXvazkv9A0adK/f+9TjSyOy0oGsn0W1QzNDDlRO593yZ2DEeSdkSfvR576Qf84A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hd5DmV8dDQoHTH0HsoM9BlLo6NbPKHg0aj8L5JkqEpg=;
	b=EI1zHJuhqD6Uhu38pgKTwT0SnRVSuehw0fnB+4eFvP10npxUYuj76Y8fUHdF4ehFs3ur
	 yYpAPS4OrRMFvkBHQFcD77gMZUQTDWwQxB3/Ck1sadT0BSWkDoeX5ucPLTSnIl91pBRtX
	 crON0i1KSRKDtpp/YGC8kwwdDtLEmIg1WNe7LGv04YfuDMMTaICupf803D/KqVN2SDp53
	 GbuvkfGBU2MBeAcxxW4KeDc0ZO8duW7745YRwS1QQL7trSknksKEcEIr8yzGJGrMZuFNA
	 Mx/ISEVHugwbXeBlOXjSYYAkp6Sp4QbiJNI58Vfce0NrrHP6dLMM4/aVupHpoKEYsvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZU3fjiD5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hd869Upv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02CD606A687
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E02CD606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZU3fjiD5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hd869Upv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iWkk3860302
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:44:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hd5DmV8dDQoHTH0HsoM9BlLo6NbPKHg0aj8L5JkqEpg=; b=ZU3fjiD5xW+BrGWs
	vfeNwCBqiEvqXVfdaNsMESUQW+A0bGSCvJquEuCQVoAJkY4ovcFti0wYNmze+iji
	D6vVxN/BYLiVLuZ7WlVJeK7FBbyOLKEr8SjcBuK6wTHnafBUpgsGjhN8UI44olGp
	whNV+fijKCTJ6EUcZOoguWoepRtltlGPPfo5ZVmlef5KSr6WTTy5u/3oc1ijfBLk
	/MOC1A6Ku6dGeCoqGJCYu2I+cftJ0zzgwwRPNcqPRKrV7gT72Vd6/R2zgOWzp3zF
	X3MlKVFKNewRQB0sR/WNwtGtGkxwTUfqx8i8xq0lJsmOuI5v3bq9zu5dStwAxwUK
	Ro7iGw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce88ew-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:44:33 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso1377891cf.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504273; x=1798109073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hd5DmV8dDQoHTH0HsoM9BlLo6NbPKHg0aj8L5JkqEpg=;
        b=Hd869UpvmZAgpWT2TeTR0VNGP2VnASLYRYV9Vd/+GSu+c39u+MEqxK4crJByCEgkWN
         QzuMHDdlsnW2CTUApUTCDYMVzgXcvlkvKar0Ol4gZPj4c3g1jtnDknTjZxT9qK4r5swD
         R8umhMYX9l6K9tE1beE8Y3QIU5rN29sFV2oBbGiPYSxfs+JekBVe56iT3lJvR8lCPfqi
         Nd+55tEIX55rnCx9MWME9ZDSMaN2sm2wqzaVDNk08yJ7A0MrDrC9OXHo01KJlrWOlGPs
         bvdiRbYM6SQowZjk50jDQSOlTP12r0aSex3hK0gBvxByGFJ+bvaIeOIe7IJ07vf81J5Y
         Fz8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504273; x=1798109073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hd5DmV8dDQoHTH0HsoM9BlLo6NbPKHg0aj8L5JkqEpg=;
        b=eBl1ShpxCqpzz6kklIOF/FE5Di9J+oiLnqFYsqKmL+VEZSDrfK86jBeUbCAe3FF1jo
         c8GhXgvi9gkbuXJlWvNzTAZM/MedUuSXBrRetxbTSOZ7iqhhYKF46fPMeQ3CTdXkp5CE
         BDgppHoAOxLTvnoRzdZhJY2dQeQG0iwMONdGxOOgRhFOD3UrNGFaqta8ePL8tKr6n/PW
         t7ML05GCy707tHFYNibRoHPMQ/h1q4uQSiH64Hk193DkwgVe7l1t+PmPwYc1UW9bgvLS
         Sd26rMEVKhVqxGKAZrA7fFXN8WC2bdQrejOhV1B/fIWNmlb8TMYGZAFB3Lfca4DYC5B4
         Bphg==
X-Forwarded-Encrypted: i=1; AL+hErGh4ANXaCUJqnUbmQm9m5idvSmCAl5bumFvBHv+Y1wItxOn9ARkZGHCXhAC2zDukIMi2CCsqSSvxwae@vger.kernel.org
X-Gm-Message-State: AB4q+uE3KGyb5mucgy33nbN8johEyPHV7gXxLf6XuRCiSpCkaXF7o8wP
	P0bUJaUfUPkIA2xxr1UYy/IkTax73fFsZkQSUqQbk5uCyNiack+38NeCPSN2UXuMlO8pA/oOh3/
	idT7vM9EuFhyYIntEy/HpGVIPdiQsWB+tf58Sn9ClzUI7l1NXGJCgSA8WXYtTxd9r
X-Gm-Gg: AZFdTZfoq91wDLsXAp9VxunFMOrB20S5w2t7i5bFvmZc79+2/jEtHpFMqDzOaXmZ5vz
	83Lbysvt4KVRYUkfNfB901wXr+IIKeGW3lk2TwEeodOortEg3Rz0m1AWe1Zro/Bee4r8w5EUs1J
	K1jZbzAczqXBRfiY3uNs58foaRLOOxZ3ZCWbwSDHxDHCGK335KIAc0FJXz3rYgxIMBrN2st/YmX
	AUz1TuKL6OA186oLPf5QeYRBpRqW4MES4Ug+s57cVxzaWTmVhRIL8J2ykGo5icLGGw6IxWOJh9C
	sDEayb9yMC8x8sGEDKWVmTKj538R6vif5HCSOA1lcxsIMTZxJfhWgCvQOoqvbgnoDLT50tX2lLU
	KLpmjLH96xMolICaRj4RWklttfq6rLGf9UuHwrlEwRjq4FF82UrnID4NdZXZ1MzYHKP54VTHX22
	s3+2kRmQ==
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr19139851cf.1.1797504272996;
        Thu, 17 Dec 2026 02:44:32 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr19139601cf.1.1797504272496;
        Thu, 17 Dec 2026 02:44:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a3bsm156603366b.38.2026.12.17.02.44.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:44:31 -0800 (PST)
Message-ID: <2f6bdc5d-1392-46b2-9652-90045edaa3f9@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:44:29 +0100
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
Subject: Re: [PATCH v4 03/10] arm64: dts: qcom: x1e80100: Add camera MCLK
 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23bd11 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=ZdMCpvQQgU_NcFpz1zUA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 35tCaY67Stt8GZCAMpny29vgITkTG3mm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX+dUwHg9VSBSz
 zocYznJGj5VhSt5FZSo1uEzr2fd9pnCHolKQppfNwA4gOVu1C5EeIa3uj0WiSsC9J5rUlDEYlHZ
 ucLLOxUi/PDnUWHM/ZtI3dEQswKc2R4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX/tegdksDDjIh
 KWJUIRE41RCIRMkMmRKJfWw93y1qF57UK2R56KY+4qD8qrODj46krrsihVeF/fIiG4x7uicwuH/
 p5+ZJr8UiNtzfgDJME+8UL3ZDnVd+DdmfYaBUpScGm3kG2Ah0FnDFcMaNKcTnykoh9cny6NzjXc
 fs9kjlVbXr3Ud3Ym2sjWvXJNmyxolBL4c0AP2KNbEmie9cGdgvxc2bnaoNGH9PDXaXFNuTakVB+
 gygq66jyAwHgMiygJlMzxgaTOO43DLg4yHjxqoVCQ9cqsye2jYvIfJGe91N0H9PkdTziSw4UwQI
 cV0Flp7HUK8xYI+SCIRbirIVO9aaTILQWa2Yi6KzizoSwNY1D3kYPimb7UHhmA+irZYKKTNqzFW
 h9s5ywMMByOHgCqWmmQFOv5C6NwbF7yHf9Q6CNRXXqsl0MBnI8HIsJZnf6iIyPRRl68IVRgmbAE
 e+5K766zOB67rUwVskw==
X-Proofpoint-GUID: 35tCaY67Stt8GZCAMpny29vgITkTG3mm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clock GPIOs so camera
> sensor nodes can select the proper MCLK pin functions.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
