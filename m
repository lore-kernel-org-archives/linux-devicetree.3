Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645824;
	b=mmDbFaUM7LKoOaAhB/wvlkZZCNVio1M0BcTE58fzVipw/WEIJMbVeLsH4sW+E//2hE+q
	 sOL525AAhbUTt4tbezoxP81E+So73b9f62/QOfrkR5GC9sRGLBplzmdIFKQCFxrDqLpTw
	 vpt5VC95Pcn2q5+m/Fs2OEyLI6MtuDLzbzRZiErWygLmzqh/cDErofC3ZEV96HmrN28dh
	 3wH9mdc5Cq4+TLKXDWbVvfDvkFk91oXXAiLYalE8J7xkd2JTUaWpn4D1JXphzR8SytvVC
	 y8C8ptaSsam5QEXQd42TdpfHZ4/KCSifiyRpKyFbTNGtc6qnFHiAfnQD2URENJGnXLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WMO5StEMf8zPPWnGcsYFFUsg1pTxIVdza5q6p9tNhyg=;
	b=PJ9JgeycfsVJluqkcKBWCqZwNK2dHwCzY+18jf8GevMVmlPR/PrjuHv2IUwuuIgr2E5A
	 BQbzVS/9aCsN3bAvgJENmUWy3W7enl9tY6yY/KG1US6gx88cMde5r+kycVPqpiSZwz73k
	 X0EnjU+ESNvRfU64yfqnqJUMWOA9U+G00+b1+SN9KOVqN0RKLqJXMxS6cf67qOFadDqyW
	 ILfKA6BLLR+GKJ7EO3lH7G6ccQRSJ6D2nK9X31h46VjkrPTLL3GzcK6HgREhpBMM8zuUG
	 VdCP+nRBxJXjInUSZMhJbCjO9IvPHGP3mMsdtE2nTWs4wsvZVt5jC5ZVFxyqZAIq0mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEhrb+Qc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuEYfsOy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9CA606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9CA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEhrb+Qc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuEYfsOy
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7ArhRB3839617
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 12:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WMO5StEMf8zPPWnGcsYFFUsg1pTxIVdza5q6p9tNhyg=; b=BEhrb+QcUE8PnmuP
	8HzdSgmn0TGPrARv6AZcZ9Y1gFkE6IjP/OD1LFBs69dIGBYNqhs5ji47thdZxi9/
	SetI2kC2lXuVIRisuY/T/11pNuC5y+B/gsdFkSyYYVOkiQunnsuOR1d/HJW1uklj
	owJRMVckM0YUDQcXpKB6/5vEiVVODTSAYlcIwBxpKcjfZXlE5H1s7K87v+wqlAYU
	3nJflhYvNuE1fQJ7+bwMqrgEO94YO9fYkT94xBmAeFX7ViwDTeIwwEUtjggUG6bv
	6fvkmBowzvHwzTC8tZikEmUCEeB0WMp5XbXy6BIUh9K0YHZj9bAR3Rtdw48+x74T
	/gh9uw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew89xd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:17:03 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so5321681cf.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645822; x=1797250622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMO5StEMf8zPPWnGcsYFFUsg1pTxIVdza5q6p9tNhyg=;
        b=YuEYfsOy7IeTnpFdIPgNtnUHomBhzvWzdjRMHzZvd3B1EMVyDcyfD4kzxGdNt6jx8z
         uEZ1lTdsyjcPOgn7Y2oftH+Bd3/VDh4Aq+bohVpfysmrBApzPNlBpAdpF9aCaae7Fhqz
         ktKTe+SLOELdjQa6WrMTrMGqG/nLbnoZkqovywX9VYdyUhNKahhmC+nRQkq9a6Omov4P
         0nNcbOBy8FgsD8vrgEjoSkFmoSiu1b7UGTFXIv3M+WvYUduTz96oql89+MCwAdU4VxNz
         hV6bKjBQdY/u+xtgFTjzlbyswNYXa2etikCwo4NHRrXipaW4hNZiIwIWhA4fqWvpMiPH
         L58A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645822; x=1797250622;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMO5StEMf8zPPWnGcsYFFUsg1pTxIVdza5q6p9tNhyg=;
        b=Xaa+gbMezi7Y7oF/gUwsewNMv3VGmCis/DUGIIRHxc9Kq1Iq5sib+tA8q/tuJtKSOY
         8Q83qxikNht+TtzWTtrzeZWrsg2z21O2PI8wJ/kacTcX/IJTE20wPGA3HfIfg4eMXkGN
         ansikKEeuuCpk3R677OzmXajGKHDNxHDl5U85AKbZu4eeg1PluEEoEyDZbOCW5qwCIrg
         IYPUptoZd6TAnlTxC8bIR4q/QBXWMQv19NByleijsMbKh4W+k4W8l7bE5lJ6FwF1Xvja
         7ctQxdXMTfrtSMYfVgvFJ0VCbgiiNFafVX2zXcxIwe8MD0thq8P5O/olFGGwAtumhVOx
         X+mA==
X-Forwarded-Encrypted: i=1; AL+hErGt3WW1LCT/vONF/IKYCVrq89WKytuvZl36hldKbPCnwGVeZtwJv0qmGyF6nr48X06LhU8RiHTWHW7c@vger.kernel.org
X-Gm-Message-State: APuU4Z93H0vsZCHk3sv30mXhXjlp4EK0JEzIbQccGyNcyM/r9AnS4oVK
	Gp67KXUGXH+YjZ7u7CAzEgaY6Ir64T6S6qOn0ZPp9hKIwtcn5f4p7RHzOOd4Rr9YJJi3NMkkDvJ
	9JyrshZ5fZlof5KTmVij7J8nQOq7cfLejWnBrs66NqL1aeDgoR2KzYAmRK5tpfPMB
X-Gm-Gg: AZFdTZcoEROaByy6z8fxIlhHBenG+E7WGlpW1kHsOPCdKlxRipkodyRdGPRPKDdcnob
	+k/DebndnrJYL1o05CQc9olIuqyriyPBG/AAexDOqHYtKtCUWRAyzUhXYsqjszpywIRoCIOzBmn
	WIZYXaxz0oFG7ZZCCJZ3JpKECDXizZVqa8ffQijK3cXCwNz3/M323/UmSf2j/fJFxNwuXlFXXG0
	AC8lyqfhtYUgusGmOQqv0bdoSB1X221KDeCVdS7nJhGrv7fGlPgMfFm+taDpQJKaR4LvOa/LnPE
	hnoBu53kolHFYo0/cPCVIFjuixWPTrX1lFIB42yXgujW5DAosyCvDCRVVi3pSNyfde/FTJZRqaT
	vaLl6tudcmxGpiWuJjAxlrzJG+6kb65lOfOOg2P8OKohzGUzUK8Np39f08yQnJJtZWr5tAA==
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr105080751cf.1.1796645822272;
        Mon, 07 Dec 2026 04:17:02 -0800 (PST)
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr105080391cf.1.1796645821702;
        Mon, 07 Dec 2026 04:17:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c556503e62asm62927366b.28.2026.12.07.04.16.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:17:01 -0800 (PST)
Message-ID: <083d7651-3f29-499c-8558-252b759ea90b@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:16:59 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: sdm630-sony-nile: Set pin
 properties for volume down
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
 <20261207-sdm630-sony-nile-some-fixes-v1-1-14a00d0dba79@minlexx.ru>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-1-14a00d0dba79@minlexx.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXwrL6qXkU9NZx
 tcp1zHfgbJxPvg3ckIpNOaafEc7LBvFjpE02A7S5cysUKfGyT3GpXz0cY2OWBN5+1HH7+c+sMIy
 c/dGvqd0nnMUe0zPHnipupVgnu/gYAx2YfuMLhX7pe7yw2NBkDpYr1YwbA6pwmYm+KPBpvG1NLO
 8YPLnYFTuF6IO8pXYK73EUnbQWcHbTHN/69jY06HXaqwhiSu95+OcKCFtx9sw57jqy82uJpt/Fa
 bgpgqEI+yi5V7WR5gFLCVKcyq4TWqblSHO2AKvbltWtnnFz9pE8rRa2P9y3ad1pC/+HN/ElP7Br
 uRuPi0WTemydXzpRAvY2PfSnXOICMcu3Y+TbQu5DaAGxSSmQpOlK9bdG2Hum4wxiuobMalFxVCN
 Nr5HAWtetBucre3eKwDXAosyvZdL1n4K9+PKZz4yU20stqX8JqnhmOnOhss5YxSdxTA6SBaiPUx
 0RulCuuv1f3h84woYYg==
X-Proofpoint-ORIG-GUID: 0uYZ_iFwSagBV-sH6w_7cF4HRzzqg_yl
X-Proofpoint-GUID: 0uYZ_iFwSagBV-sH6w_7cF4HRzzqg_yl
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16a3bf cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=ZEkBDfZtAAAA:8 a=EUspDBNiAAAA:8 a=iuJBO5WxV2FOiJLjwmIA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=IqjDwHP2KxQYjTbYCZGP:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX8+BNNTqT67/e
 XoNjpn/JaVKXuuIYGA05c1i6hUeTIEuE8w3fzTEK1oVvMD2EZ2zq1nDvHffi7BYIAT9jNrZkpaf
 wXtjQXbNKrtdOlGIk6nt7n6fLpl0Yw8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

On 12/7/26 8:08 AM, Alexey Minnekhanov wrote:
> Add missing pinctrl description for volume down key (which is on PM660L
> gpio number 7). The missing description did not cause problems for linux
> in practice, but lack of proper pin configuration was visible e.g. in
> U-Boot.
> 
> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
