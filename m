Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986795;
	b=VKu5HaoiQeMjs5tfPFJYjvhC5XwYyT6JGTE3Bwj0bufLymPD9d7+Xf9mi2Nzgu4RrvHy
	 e2AZEj3z2qYFOQ08hS3UQZU2K6e7vfQS06dzUEZDGZHnC4mVx/fjG1ERPXYNxTrnDGIMG
	 orQDoC9zTO1x3EApufW0CGiMLGtzJTHvzOc7ncx4bxDSuZQUTTvAswiITe+6mOMD6235y
	 kUtRnClr5OjB77+hfq/p7EcEN/nA/ulvmWqLDrO35mPr/UgOyNEw5aO51VjXLs/j9QvOi
	 5Kl2V4XZIge65IA1DJvJ1Ho4NYloYpO4LUaawCC6lvV7rAT+0QPIBCOBwMabx8ECxGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=;
	b=KdZG7RaUW8U5EEZmClv5sfJRjaxsACFI+VPAsO8fwJAgYKEjMbCw5QAh7rqzBYPisuSj
	 W7xNXgAz7qQpHFXU898CNIB7DKEqQIU2o17+XTtjrRv5jwb1M9Mt/wqvSl4GkChLChe4/
	 Rztsue77HeWCRkUEfZq/RnwmEu97GlT1hT/MrZgSkyZAWq30tggltNQblREM86zA38jcl
	 ziUnuF5+i009LH+RmMwAckSaHAHBZXrWFZqZKTbuxxAd/h3GjR3VqpSzHXpBdI8NeFoPF
	 8S3FTKgXL+x2sI4f14YWQmyF3UIAmOh8FLDQtDaVC/iVUGu64AiU61XimvSAM90UM6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bxEZ1iNS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjmAtKwy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E36606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bxEZ1iNS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjmAtKwy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCQf074219
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:59:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=; b=bxEZ1iNSGi4XmFVC
	nEyvcufsSS6M5JZ6MgQVMO2sBCzjPWlywZbysR5SeYaHIPV/NrHK9ZfkKzc70tbb
	Nd0ewtlI71dl5Snx9aWwuBy2xj/n85cADBrEmYzfv6LQrSgmTQBrTepUugbF5Yf7
	HyHnJnlA/PelhzplsmfBpxtkPndX3F/gbkxcfulL+t2imJNQidn6cRVmBlD081xh
	01IQ6igH5rUHXr4IKLy3WdKAzVZoxDehJ0t2LsU51mvyLckk028cygPyiXCiQK90
	7+UvFmGbBVXWSF4jwhxYJ69LfTQAFPx1Ce5t02svsRTG4Dsm8zB0AtSa4o8B8AfR
	WtvrHg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt910nw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:59:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so2675841cf.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986793; x=1797591593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=;
        b=LjmAtKwy6dIYHqh8qpVytIUhMMfRC3Znq4Vnw3ZSjNt1x7pUYcJ7LDz+z/aa9x42RB
         7JXsAOMuAQLyv7rUQ8ZFeYDAAeY+fjNOMdM1yKW3p3nVAauqBIzv/F1yy2DD+ZriIK1z
         OOaLbmtKodgu92TS5ueqKlQDuu3XXRbpA1BtdqSeL9qsUtlorjWXQndfj8HeZ7qcOcJ9
         LlyFOPtHBSC+btlV7pl88qs3S6MDIclwOn8aEsYunVPvmPlqfWQx7DU9Xi5oQfEbBaI7
         gu5cG3KRx7OjXavaKee/ksXh+62T2nd6FSCkTttknn3dEUphqyzBv+QlAucFKOgBPXQF
         eN5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986793; x=1797591593;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=;
        b=qRrQ7TLzNimQkPCIH2LuGGYXppbBAZ96vK00R7rkzs2j0jM0XT3hsmbRjEHzPGbA3s
         xCQmAPDy3ZvvwDNeBC5HXgL/f3GYMg4u0x6RgKvQMnKoXwPTsaz1/WHkrPaPd+s0RL0l
         2xUmEmmBbxTam5Qrt0tiB7FIF59a8SLPAH+wvSQAUY2rKlo/HSzDPpDswYZgTOyC+W2a
         gcmOgvr3AlmIJAH3o+2mfMjuTFhHN8Og2Mbp09OCkd9Bw950MDebhp1N1Psic8BqQ1xf
         iY3KktVNO3psvoxhKyEf3agEkfFHJEEnd+4bEy+2ROgLoXyuXgysuEVZT92eY2pd2Slu
         ZD0w==
X-Forwarded-Encrypted: i=1; AL+hErExbGy5uXJHJTPiarit68MC9DmXQ1V064gouasYP+u5YTMS6fIM028QHyBXNZwSzvtp9Ds97QwRBAmE@vger.kernel.org
X-Gm-Message-State: APuU4Z80CM9ZoPXmDqkuUfzoAz1Lq7trMCMncxPsDnm3NILbJZv0cTLQ
	OPdDHYJXY9c+1E5oVJrWcmznvzTRmN1c4eiY8n7bMekC4noB4Kkkk4od/G2sxvVHDIkqkEl/xC2
	vHjqo0mpjQAY+xk8+tbFgNMFrz0uA7pL8mEFBBnjhQa+tQ899wKn/JKov/jTNZLov
X-Gm-Gg: AZFdTZdY2sYAO/86A53y0UvMo8KWyvmNi98/2Ffh73tUr/UhNzMMKu+01nA2BkI0Kur
	1mWE3mYH5sq+fDQIYHpe6CCX7q3pJEDRwnMstKUMy8p35GpxZ1FIHbZ/A/NMDfFK9tqR4wdRDQx
	DiogZE6XQVw3SdX+z4ZXMZ7ZJNL/A9qDQ7jPfd1VInuHjrZ3vN+7GBg/EQO8DZEDDzkLStXAu4d
	rX8I2PQ2374ZD+MjqF8FO4ZauDcehJt0Wlm02Bwhg/C3nbY11PTHT8jxWNaTjcq00xls9hNLFgz
	aIg7n3CsmEQO15HnUWGWAErgfZGxhJR+BSXTIlmRD8XQQXS38Oe2gf9d8up2kGbrr1jXWE+ylMF
	UMfwWqz5MjeMoqvJBBDwUGMnK8VdEh+k9eetym1UX1mAzYEu5J/ArB/vFU3L5KefdHscgs5k=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr12049581cf.0.1796986793131;
        Fri, 11 Dec 2026 02:59:53 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr12049071cf.0.1796986792453;
        Fri, 11 Dec 2026 02:59:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm68237066b.48.2026.12.11.02.59.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:59:51 -0800 (PST)
Message-ID: <650a7ad1-6540-49fd-adf1-5880351b66f0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:59:49 +0100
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
Subject: Re: [PATCH 4/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Correct the
 sleep clock frequency
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-4-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-4-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX0GRG1JlDet3c
 PsElDi6r0AdsLakcS5Jp1lggpVV+JePWNfKlI995ZmHxwepulO7AX7pXIaTikAIdAQrS4vhCMfg
 Ss+yCh5xmIZdm+yR3e91tCUzNBTriVM=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bd7aa cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=cZc3kA9R-qXKObxrICkA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: wJFsVq7CwgBcL8y6nlOmYPP3dyDOmLFm
X-Proofpoint-ORIG-GUID: wJFsVq7CwgBcL8y6nlOmYPP3dyDOmLFm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX/u8S836GMqEO
 CIU+mf0MhVR+1oOExMaxsdOZc4zbkXSw1fU8g1sNGdB6XdKZXZ0UjgChPkYXGWycsGnmDxt4874
 Xs1+PhSrltxuOfVTCqCQFruCpem8bC51nLkIyvT0S7luwnpT+TIug6rOWTnpAfPOCvG3pf47Qyo
 SO1KB82bxYRHsnJ3foxTC/lL0ILLs/+ZHGaS1acqM1OAGhzVqDJZQil6GGJwzIiGozjv7cw8dKZ
 8dcTSeiDb8FWWDdApj1YnvkmR5ewwtJAMge4m4558ExcetmXzE7aGr4CrYOPQ4/cLxG1tArTB9E
 VRG/FPr4r9gWV4CJRH7mzaBvqroQWYi9iUlzeEh2ChmSi6+LuPfLKgy67TupufMZEEDex0ZJ6PG
 mSzfsmsYst0E9JRK9nCTMG/57097yhSSTpne2u110hNuPhIs/I1HcelWGnmftbEWroshYD1FsYM
 PtcilFephLFH3fNiQSQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> The sleep clock on SM8550 runs at 32.764 kHz, as corrected for the
> other SM8550 boards in commit e59334a088c3 ("arm64: dts: qcom: sm8550:
> correct sleep clock frequency"). Use the same value here.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
