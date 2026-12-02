Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203861;
	b=N2+r6h5oRFfz51BI4MwIAevdbzYofvn3YTiTw0vBALp/gkXc/fSreWXGA6vr2vRLOKWA
	 qGha2iYX4kv6xZ1lNQKQvE4LCh3YkPn0FgPHH4K5uApbpeXRKNub0S7CIa3vmcxhR29PM
	 aHOTJjyYxz5mFd/10FO+nmKFJRLEgJcby78VsLm9Ssu6v4g1VuZEBmp/fKvFEtKwspIe5
	 C/AeB4akCYquEiD0LF5LPLWZWntNv0HYp1AuWgxxhv+Jxyqo98k9ldCkiUkeaF9r0vNdW
	 Roy/ViT93Kb1TXYbmCbQuJztdCW97uYGLpzM3SiAXFyfDENDKE2/96kavjSHw6jGjpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
	b=YCCCwUm3zoMCiIpp56sJptN6FCoUDDlh3fhq575MjTJOsMssTHc5RpycIAkEiShP1Efy
	 PoC1F/XkCt4/xW98ATDaTuZbsPfZZgdAMzGOyPXnmSdp0LNVmExrhEpzi5EgMuzt0aAAe
	 SQLqiT7sEcHGnyTdEMX2rjKnMG1+FrtWQ+Z37U+Z6Pq7EjVqmTd6vnm1T2j6BP/HKyJ6r
	 /f/rPT8T0zXfrTRlKF2r9fAu73GhOn2QA1dbJJ+XA4n6WJCzV4j9x7vzik6Ii+uNOPYxG
	 DIuKkZt0lg53BFlTfhadBTDdoFLXGB7qAGqD1JbPEiPYfDJkwWY0FJHTVdCkpF1RV8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K68jRlAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oxvkKK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF48606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF48606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K68jRlAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oxvkKK
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJk2672435
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 09:30:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=; b=K68jRlASPpMijqyJ
	rhA6RgB7UGyFCIGm15zhSaeCjnFGmLdJO3ed8phXWl7sQUuGMsXLu3T9N/xUt/SR
	5xm5bDNdiddQntOh8D0pmm07Kfd5TxeCuKksMP1oKKDtIA43KMMw9RpB66APrc/l
	77BVVo9xMQTIZou/l+mTKhx3+PEHKR8CL4Rba/bONPgjYB/Hkh4b++8UmVL7ZheI
	i7kW9rJMqBiHugyMUqo/3ouNI5kBwnFVl6yJ5M0N9dlPi8noBX2KOtOzG5+eIz4l
	0/H89hdbCdynarsOhm13nUuACGmcTKg9JUkHDrcZMn4RMUtLjcuIMXDMoPVrDb84
	LS5BPg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2tkj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 09:30:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f1f1f2ecfso124675085a.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796203859; x=1796808659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
        b=H9oxvkKKeSGHy2TJ4X0ZsbCgCZLpB6vXndPWoXrejH58kKXg+GF1bJSFgbNXQdZ1cW
         ozxaftFdaPUm/yT8ciZpl+LSybED1U0/CO55H94B1+QPKBGB8ylF6tMTQ7nwLiYjxuyJ
         Y6QRtFDT2Vdphtkmg8DJfqRwPNQ5KtI8qmlwDCnkhg4eR+H6ho6wzs9v80111ZTv3Xxa
         f3VcNAuDsG8SV7SpWhfJF9OO3o73SYMXrwrIHpe+MjZYsfJJ54w9MlVfQzYCZ6bJdCEA
         HYoIV/ZFqlbyS9Ep8rrk9/CXN7I4OEzzZNLuTXKywflLi5tDLXn3FMuxsEs0sGE8hN03
         4+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203859; x=1796808659;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
        b=hJIikXBHxg7rOviedLXJs48nGzb6de3M1boMBoz55LiRzKb8rOnhIHEBU2ctL7HUtt
         t+Xs+3Iwiexo3vDj7Ex3k2xpOZ5iFoiENCRUnNYoNfXY4+aix9JkbjdBiQURUPRH7u0v
         6t2meIKzisBQ/rUkYHf3TqqhyWO5+Ub49plS1Q3ztCb6TF4dHOVmdzOdAxcEnOFW5ip2
         FZiExAtbc72m1qKAXx/fA2va7rbP/F9kK6QXKybMxWdjJqtFSk8ER077P7c3vfalMFYW
         KZCVjpH/L/HW0WE8Pb2c5NAqR+3/miB2TEml2xcaDayF2481818WZf8zluecR4sRBfQc
         wtIg==
X-Forwarded-Encrypted: i=1; AL+hErE4QlRQB2p9W/Oil/uwqeOwTqX1dqhVg8n/7qqWI3aid21z2/Swe5uoRLcGdDLkJmu6yjp2zagNrwW0@vger.kernel.org
X-Gm-Message-State: APuU4Z+uniHOcsjLETVl84hR+dxdkcvHXhoO92gpe+sVUMaqnxhPQDPH
	rNk4V0QPf5KJn488dp1C5YyyTuGDl48iBzn6pjsQkToPPESJQYZBX+4JKVr7gvOqXIwuvatFSRk
	TzNIu/dI36IfLEmSTvBIjZu7wHSJGOkJ4ff9Pemh6Nl94bEKxITRMDgn7Qn6fDVRD
X-Gm-Gg: AZFdTZdihvMRYg22oUYpfqMCg19eYjPl9PSaALPARy99D204AUxSjdmP/YtmmZmNNve
	M95hEGy5RJKJOIji5rcjz7DL5ftdeTKSm/dCfKubtuCubxESyAEIQaBGWzpImH5hxbLy31V8jgr
	/XMUs0xMA8fDtzRpUs8ZLraK6EoC78lYQPO/RvNWyne05ufFppeqYrdc261quOcE8W7xpWVd00z
	Rjw99LJ3UiKJpY/h6Ynu9tpjFr3X3L4I+kA+n7dV2mdrYtma9OwJXM+KyItOadbktl79g59ZHSw
	BIEETaohlneI3X68P0ANZQ6Z3ZIev6D1aLu6XYBnHccshwkfYJ0dVMpDDQOlJUDLhXEVOU7PGFC
	YV3/iVcajjsvSqEDXkvwtCLeCE4adoOUGpgo8n36gE7pV4HEU2aQcto/p/gv9TYntIMTmyg==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7485694185a.4.1796203858614;
        Wed, 02 Dec 2026 01:30:58 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7485689585a.4.1796203857985;
        Wed, 02 Dec 2026 01:30:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8d0dbsm1336742566b.31.2026.12.02.01.30.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:30:57 -0800 (PST)
Message-ID: <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:30:54 +0100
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
Subject: Re: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX5QrK8ZPulTTN
 EJps9XVQel33jKiLCGK5/pWnB1LS4Yu7QkroCwA9XRBse9H6p/3uLqPmXc85hA+C/vpeD/MBr6K
 sGy9v/LqUddV0ZQH4G5bB6Zp+mc0lq8=
X-Proofpoint-ORIG-GUID: F2iB_QEXf6Hf9eLEvUplIMsAo_Fieql4
X-Proofpoint-GUID: F2iB_QEXf6Hf9eLEvUplIMsAo_Fieql4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX7SBMA8rygMfy
 AoRuR7wClUMtFmcp22nXS2TWMZbRw+5p9Ou6Ifk0VQ/XpkhIVAivv5qvCDvUl4LP+N+tAmgZ/Am
 6N030sa8HCIkHiCO5Q8uCyyWP5u3UD7A+Q6nV46+6gypvnuJeLrMI8BhFDVl3kXQcLXpjjOIGBz
 QlgueGuXsQsohEnBI6Ai1LUvL2NXTf75xu6WHS5rrf3CzV3XPXr528cxQ9kJK5Ost3ACoJtzI+9
 cJKHS1q2McWjyLTbVOosncywkqKSuu881g9QYmeLlPEGqgZ5LDhca9strXiqCGfw/7VpR92BP7E
 gN1EVSDvS2/IwJRwK2qsWjyryPyVhjjHfFEeiP40+QurjnUg9sLJTrd1muuFWqfXK5VSv3oWjtp
 63Hw7vUdmAaPZa5mH9KgWLGxfBIuIgNvd2I7ecf+Z5mPQQonHnkLBWlTcT5SuKpHvt2ghW8f3u9
 82XSE7l4h+SNscMKzLw==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fe553 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=S_RkyD8Rk7zy_3mzJ0gA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020037

On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> 
> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
> speaker protection. The speakers now expose two DAIs, so give them a
> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
> 
> The playback-side WSA SPKR codec DAIs sit next to the speaker-
> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
> buses on the same WSA Playback link. One MM1 playback open brings up
> both chains via the machine driver's multi_direction_codecs flag; the
> SP<->SP_VI control link in the topology handles the DSP-side pairing.
> 
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> index 58158b51fe29..93bee2a97e54 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -257,10 +257,16 @@ cpu {
>  			};
>  
>  			codec {
> -				sound-dai = <&left_woofer>, <&left_tweeter>,
> +				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,

I think we could use some bindings for this, perhaps 0=AUDIO_DATA
and 1=VI_FEEDBACK? (the names are very tentative)

Konrad
