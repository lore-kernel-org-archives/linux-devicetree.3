Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728635;
	b=0ucJuQMqxb2A2IshqSjsCB2l5YcanOMFXTqn2S4Uw/RVgHQtZAKFD/JI1AxM/R3SpDFS
	 EZcZKZ40Vf1kCmfmEviahCZ/f6c68PtneKvvuo7amY8M94FxH3rEjNeG8VT1AFD3PVY3P
	 YlZCbjPYP/mXI+RyDbTGrMjbu057pW0X0dq9ywOmPDWYApmPxmAI50EekT3SD2HCujo7n
	 8HAzBuUEeMWIfW0u/tLrNu+oLVupBcTPglYrbGYbiItaMdYF6ZBybkqZnBvP+T92z6IUY
	 e26e46hTO5fPz95qyQsvZlC8LaBbHZ/TGX9owK8rSk8LkY++icqHj0mREDPguCSP/Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/6i9y0pmaziy3VrGalSd86XPY9OFFrambqbxh20HErY=;
	b=G+/JzAwb4m6mfFa98E7kFUkWycUYO47ltSEWth5wgRGjAV14emzbbuYHo0sHJul/XYbS
	 6CTiInvP5smcI+GFbho3JYm9VoGE+T+4DCYfSHUNQfus67LRJtiqCL5QTrgnpK2ScNUS1
	 QvNbU5FOthuCoSCSm5SnacrmMjYMNAkCBFNCgpYxBCdYN7ycb4bJ4FB7zvvLxivPGYArO
	 YPZinKxuuzc9bbmARUe5TC++8Ifs9cVio6WQOODNU2BCXlEWL9MX2YsHnYgPJv+iIfN+Y
	 1Kxtei3fiaKQIWBhG+TtnWw54mmmRUlRoPMSL16aCYQicqIXowBwesXNoeErENHuTyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V8faS077;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArKqeAlW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD99606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD99606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V8faS077;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArKqeAlW
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88Gb3J135828
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:17:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=/6i9y0pmaziy3VrGalSd86XP
	Y9OFFrambqbxh20HErY=; b=V8faS077Cl0ZDuUcqZ2ECe5sJQ0P2i1IYqkyZw1p
	IuyQjhKBUAccJqy4gR9Y2ZCqkqeGctvIBqrkG1Bfupaeaf0m+dzHGS7QssDagg10
	2V9A1YyTWNBnpDz22GwtWWUGHVnjDLfPnwck+06b7Mr3BgtCVbooE6spGaMgZG7W
	Au/pn1JituBoQe0AgaHWlk+lUgaOOsAQR2sU7wAqlz+1a8UrN+CWe5a9j2u2bGUx
	CLPwTgOboaAS0/XNpi31Dwf+Wloc2Ox0HrZgIyaGOZetSieh/puZYGaQFHgVKTRk
	zvIpjbL0e1JzmIJ86pn6pP2AA7f6jTJH24IN6qGT4m1qiQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890mc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:17:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960131b4eso132883985a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728633; x=1797333433; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/6i9y0pmaziy3VrGalSd86XPY9OFFrambqbxh20HErY=;
        b=ArKqeAlWNM20iiFnp0/NMMSIT7ruFE2YES7/WNAhRXOB+OYHTzK4BRZF675xmPXBCF
         06oDqfj9BNF/ysup+sLQrhB9SkWUDqjrWDZakv9JPki9NLsFdoVErw2CPiMd3m58RiV5
         olfbL9EyidN7944WtDYUzl6eahCBf21scWXqFWQzCH/SJ20ihRHZimnFFAAzgdqWcDFy
         SMH0OrgSkLQpWpD32+SLEVUAbBqOl+QquyqVZc5+Pc/dwuDuNFA0uyYGmEIdTT5VZBPx
         MWJolVOLHO6LRaamVD2JgSk0PFqrh/BS9c7po7WkjGCwlkOUIeNnAd8WGuSUNYSQc4KT
         74xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728633; x=1797333433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6i9y0pmaziy3VrGalSd86XPY9OFFrambqbxh20HErY=;
        b=ZgHYmf3qSvi9XZZOnwlqFPdF3e5hYcps3Zo2MPirUpJfFr0MbOczLzCSGso2Nsz/BF
         fyK0ct1wXuXO9mTPniFvaIeVuDpA/bP6lxp94jiiY8p/zAgDk5l/CaF8cVgdeNU6YG5I
         b26tFS9GmiwMDECsPIklL0Tj6FxDz1RdIw2KXZELLWuPaux/yXg5paq4FPVVcP1tFJp3
         3QEP2+oXFJJQD99KZERR+mcKiZEAQjUDToDfctk8MVzkCd3emOWxjln1x85tnEUOgpnQ
         KDz7wWpnQ8lWsthGAShNBzuzW4A/jdJDpLB9MekhiWa1ArKINvVM3Hg89aMw/3UAH7Qs
         +Fxw==
X-Forwarded-Encrypted: i=1; AL+hErHhX1IOzwqIAxi6/W9gEjT6l1T0Cfnu/4SzpCIZJnDOFcVfUQDE3YkV2IqdHBWySs3Bk4B04uvu/24t@vger.kernel.org
X-Gm-Message-State: APuU4Z+qrQq2i0mapVLhLS71BopezgSkgCmgxEafIz5PabbljOWUrXOj
	HUGtJC7t5yjRRoIrFaEZgSIy9AMphTXiqCBTUQoMLifDvtbtZwXa936c28Dm+PzzZQ7rTXgwVsV
	4ENM29SR8GjqTvbp5XQ2oiq92QJNXSJCtDaOaefW0KoZ8vjRSdYNY3s+bB5wvWidH
X-Gm-Gg: AZFdTZc1wRM6SNjp3C3FbjWsBEW+E/l09ukJgZ4YNEUh1NuiLB3Yl2rgJvB60Jew67e
	n2Itxm+65JTeL8FtjhLtarT4z+l8ws7/88jpkGU9mCFL2gWnTneAU5iuNaettC1ub+8LOeOL02F
	t30Zx+5vdLK5vWdXrpwrdXUwmPORuBoAQGtF44WdgqufASo7g8T/aGZmr9UWx8810q7O6cke3ic
	4fk/C6tJC7EIsOv2SOv7QmjfT7AzrmwaD6/4R92kOBD/IAp/otTs2CTDTc6E91jjtjLe18bra7+
	W42isMRSWBjiOrSEIEgS4uANjmsn2Lj1cLz6+rFznn1/u3XUKos2QXn7FTl/INmTzR2wT0vOSM3
	yio2xZn4qOLAg0FLn+/4kf/89WoPCtjqeSdKhaZjaNq7g717nIZ2MuvIhGmW+
X-Received: by 2002:a05:620a:4044:b0:93b:db80:e0cf with SMTP id af79cd13be357-94a82de5339mr2079692585a.60.1796728633262;
        Tue, 08 Dec 2026 03:17:13 -0800 (PST)
X-Received: by 2002:a05:620a:4044:b0:93b:db80:e0cf with SMTP id af79cd13be357-94a82de5339mr2079689085a.60.1796728632730;
        Tue, 08 Dec 2026 03:17:12 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba1898sm98846535e9.2.2026.12.08.03.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:12 -0800 (PST)
Date: Tue, 8 Dec 2026 13:17:10 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
Message-ID: <q6pycr6czmw6evk2z5l7dpez2dvy4sub22eicn7pyn62wharje@3iy66t5blblo>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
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
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
X-Proofpoint-GUID: hu5cdinus-u6QM_Rznyt5fS06oghra22
X-Proofpoint-ORIG-GUID: hu5cdinus-u6QM_Rznyt5fS06oghra22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX9di/AgXNC+lk
 kxNDwgaKHRhEkr99gI2loCOU/XAW+LAFm8bEK0+s9knOuve9FkfklaOpQQzmfFwjldcHNzXJfip
 dTxm1LSimHP875HAyOJ+bpvUyYO+6Ysk/eWDxlojResZQCYKx0Zz93Dn6UPm5JqwdHo52ym+FcH
 J+BzsLItE7ShvKoBCIm6jRL2uFH0akHZGdaAyyCVF9ot2CUd00ZQusGKeyxZ7A6Hld5Selx8nNB
 Zw9S8gs4uv2Tinl3WrW5qOL5C3RlZfxF/QuNSHPOTCWqYcz38RFONuFwxeBuBAp3rwW3b4PJY8c
 4CHyAy2MdfRaGdNwFFlAJRn2Fhq+LCaAeTkGuxPP5JUZNA2PlmKy29mnb3Q8Vt3VgGUAIGs5WQQ
 xABjeeD9Dwgbg0yAlPMMBqdsvfxDLPsWCFrqCP26Zab7Q3BYIJIsGW1fMR4/ABnqWy+F1r6BqP9
 HQBxRYhubVylGhf/aYA==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17e73a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=JrPdWQzYIH35A3UKWxsA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX7BffulimRtSo
 ArFe5srmoRqYFS35OChWiwXbm9rNUDcsHtZT19bNjDoeokueuHUTrZ0oTClZCLwQLvDq++SDshV
 vwkYxrBBDE22KhXmvQFQ94H6wJIuhsg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037

On 26-12-08 18:23:52, Wenmeng Liu wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Add dtsi to describe the x1e80100 CAMSS block
> 
> 4 x CSIPHY
> 3 x TPG
> 2 x CSID
> 2 x CSID Lite
> 2 x IFE
> 2 x IFE Lite
> 
> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
