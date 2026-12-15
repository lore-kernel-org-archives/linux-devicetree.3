Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326557;
	b=uupAO+i0lhWeuvL6Q+LagKNQ6K6XKpGCuL9y9hPULgzBz88FDFlO7njQ+HwAVkYNebgX
	 FMnVU5N7hdQlWNFtI8BBsuAAqgCek1xwR62kLlwu5GJhsgqY+6mjwwjXOOAlQ4+8GsERj
	 nLTbgtQ9+FGStjaNTK/oRaiSs+1Hj085NA9XJnHW+ckypkXK3bxjT8R7pT4JtJgrpoCFP
	 SiIxdSUeeVYsJ6X8PnC+OyIs5Qe4lSuXz7LEgRk1sX66fi/P1VRyQGr+75ypPiSl2ZV7S
	 Zge3s3MrcRnFyjtkxeXjS58wAwCZDX0B2onlK9TYTygExqMCF+9dx50TthPq7R7neRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
	b=aNZGo9VIiLmpspqEbGlpMzcK7BJZxzwIo5Ly69059a2RNEvtJTo70j1oqF88HlgZOPk/
	 fuoul/dwVVzglkLwmZcjs40tNGWBmORgzCsKWtq14IPuBp2NUIq493uHGUexZTwFYs2QD
	 6Os2XlXPftpwEQ6zu9AD+7FHusZ08fzBdHRbjkoTk3NAqf+edyxzCdmt7C/dKqpipSHpY
	 oRfF0non+iOHcqR4ueOwsbGVp6F9TX+QRth4ICIcszdM68glBa33Im3k7y6LIfbThAJpg
	 S6Dm1p0r0VT8JSxSgwje/YIAQeqsXz+GA1FIk9x9k7JbIaYT3srQkCbbh9LgC6NPpeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auFXEF3h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VtwYVMdg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F76B606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F76B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auFXEF3h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VtwYVMdg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nI0r1749005
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:22:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=; b=auFXEF3h69oWH2AT
	HT2dm9twO9eiXNz+pKxWa+XWb1jOqavdhP/9RJMfxUccHzwwGlJCSrInmUmR6nbp
	IdAkz1yuQmR9itSZSzxFxbZbXYGIg3TvQmbeJVwlorRuVg0b3Qo81Dzgs0/YaapB
	gtDxS7KX/ZZ4oiMBhVN1FX3jw2CY8VuFUKNvuVAfmpbCXfKcZwn6QT9FN3Y0/mcK
	hDmTKcazOyqmiREYrNh/o1OZQFYtonFAJm542zb9xB9NSoxyKa7UskNk8OZw9UwS
	4PN27ji+GbUxS0VpXa1Fn0d5gAc0wslbUE8uz+huAR1PFqMinBL5xtd+M3mvHGoo
	jO9P4w==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0n6n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:22:35 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92109408212so9298676d6.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326555; x=1797931355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
        b=VtwYVMdgsuKiaJouRY5y6VWUA6+k1m33Toe3MTtSZkdSJdR54ayMjV+IFN5F4ewJtU
         BIeL3pj62LnAlJA49tYdPTPBGPGfHnHHYw8YblMh3alqkDxGF+on993LoELjBoaaF1/g
         O49vJ99bLfXYmLe5VidJk7yCrJdanJ0zX7BeNZjSzz7x3h7shE6aNyfolzyc7H7BS1pE
         gHfpz9NczwrtdOJHSSiZqJqArsIt+cIVMddA0RvW6br+qFV+EppOaos1uvnN7f36YuKf
         IRWcd+c8IXg4Kn/DaxJ8YJZwhBnlLlV6tGttaCdjar1zDf1glmz1QinkhkkXY9Ic2q73
         vXhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326555; x=1797931355;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
        b=hsz0Q/640W9XjiSBJDVvdbYergO1CM14XdXnWw4ltUBzxA4qZZGUucs1nM47RroNzx
         K2vnYJzO3oPi38T3g0DH5g1q8aUwuRKUV+I/ubWYoo/IrhaXnRyGl25FaqFy4qb5pk1T
         /q69fogE2ijt4GeJrg3pSc+1m8+3aqwxewExaOUzaKGXdKVYsLFmSe9NW0KSSSH6OknD
         pj6vz3OglnwMXVZLMf3L63Q34FuB4H4s3zVKoaHUwr7OPXYKB08Audem30e+kIxZpWXi
         MN8PyhNsJoEMk9dv2rJxvYfCO8sM7+MdZ+aPfxsVN8FmLRFWAFo/29pLePdjihJaxuJY
         M7NQ==
X-Forwarded-Encrypted: i=1; AL+hErGvfgfAQSqzXii5Yz7Bbn4VeOISlMko4H11wgkcQnJmHSSOYEf+gttyAVNqOhzYc/mEInoPVOQ3yzt7@vger.kernel.org
X-Gm-Message-State: AB4q+uEK6j1//S9d3MMNaCcpkspuEtvnnP4PEuSc2mc/HDs9Mvgr5RBJ
	zJphIczbWGIThIqd27J35YPX3GsnZD/awj362HhQmG7xQKteqAMm7w/JBsr1zdA/vrR08+mRqEk
	xS3cuGBP1ZOCswkGSU7+iHPbAEKz3Vl8hbbfgcLDxBCS0yjlCX6tguIL10YFElL7l
X-Gm-Gg: AZFdTZfl4WRALCwy4SPigf+V32nFUBgYuMHVITnGlpr1Pp4QGfDSGCkeI/cWVY7k1ea
	PMFVOpZjwARPo3HkJ8r1L4Ky/MD7b4GUnAkyllTcIQmeQWrsADL+4lK9xnts4NbWH5cxqbUNjji
	PqZK9jsnT5kAOaYRibla7yqGuhuBk3tTkq3aDFKnynSCpaiW++BaL6PolK5iAL3eXGpsq4SVavH
	iTnTrXjtlXH0Iwbiro4lmLy2euVQ1sDyj3rIzzgIXTqnhy4Vom0CuneF8yy25/gXKA5qNiOs3NA
	kMUQTgaAW0qeSRk78RrL38AHF13/FRuro02RihOwqDBolM0YbVjrWIfC5dBleCRZX2ThOBjdxPS
	oegy0W0p9BUrOmBqBe+SdutA/syR+wOoPMaF0E5nlxTuWU6FOq1CfoqE2xmlcsdzp1A67aRx0Ls
	aOucSTn+umIiRHAa1VTZ6pB0lCokhqd9kCqQ==
X-Received: by 2002:a05:6214:328a:b0:921:6595:a2c6 with SMTP id 6a1803df08f44-92423bdb55cmr24109596d6.21.1797326554959;
        Tue, 15 Dec 2026 01:22:34 -0800 (PST)
X-Received: by 2002:a05:6214:328a:b0:921:6595:a2c6 with SMTP id 6a1803df08f44-92423bdb55cmr24109286d6.21.1797326554396;
        Tue, 15 Dec 2026 01:22:34 -0800 (PST)
Received: from [10.38.245.100] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92426a3f197sm6728776d6.27.2026.12.15.01.22.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:22:33 -0800 (PST)
Message-ID: <7dc23e92-32cb-409b-95b5-47148d5f7efc@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:22:26 +0800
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
Subject: Re: [PATCH RFC 0/3] Support the Nord CCI CCU output mux
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Lee Jones
 <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, vikram.sharma@oss.qualcomm.com,
        nihal.gupta@oss.qualcomm.com, vtumati@quicinc.com,
        bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXwdrLPwjVtHaM
 n9MIjWjgN8DRyMbITOANPdwh2gsOWAtIBPhXT/LCJil/9o4ovBIPKzgFITBFT2M4kkFoYEaWSrs
 4eMJ/16juHeVISdpLkHzZL8CBM+2JFs=
X-Proofpoint-GUID: 3MxouNjSA7lREs0pvPsjUGQKyMlSQxhV
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2106db cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=SgoanK2AN2gc5uhRNOcA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXznNEzZQXH3uZ
 K23PHPhrQJe/D0kO6dQe3BmoBtzHaQIPMS6VjqpyU0Fh/1rpydZMjjaqB6yUm3tMH5pcNxb74Oe
 IJsN7ZD1KH+VREhmObTQS7FI+IKkcV5/an0lnJRbgt0cQE/kRzuLuDpKAo5FLYgVZgzEPQFrV4y
 i/9ZNAzZgH+u4mtPb764EtnjRFR8ocV7otSp2HsWus8Rci6bKO7y0SffdkmABz1Cz39KIbUVMAV
 rSRwMuDYccfu3QOpYRQ/LW77CMwvdjXJVCfkq5m7YLnF5bePra1E/gYualgyC/j7WyNHCqr0pXs
 Dv6ZXDp9rS0mmjVRJGK4kU8ImEm2II9aHJuSAQZWk/bW233atmXLfpn+RnUtY84BMYOqvn+uxSa
 U/WGj+/k7ARqN0wqlz5EGiCqjeJnxoQasgIZ7wIpD6EE4RWzuiIKeCFFmxoTfhGrVgAQYb6hZfv
 MXIAI3iFvkN6jq8ILEA==
X-Proofpoint-ORIG-GUID: 3MxouNjSA7lREs0pvPsjUGQKyMlSQxhV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037


Hi Konrad,
On 12/11/2026 10:18 PM, Konrad Dybcio wrote:
> On 11/5/26 12:10 PM, Wenmeng Liu wrote:
>> On Nord, the CCI controllers are wrapped by a CCU. After reset, the
>> CCI I2C ports are routed to the CCU, and the CCU output mux must select
>> the CCI before it can be used.
> 
> I think it would be useful to explain what a CCU is here
> 
> Konrad

Sure, I will add to the cover letter.

Thanks,
Wenmeng
