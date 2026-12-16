Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430948;
	b=f7wAjfSJhaCJhHPCNl/Dt9wNMlFC4qFgOSbb9q+ZnKPk9+FB3lhwkyUcRRxiHCYX/sVM
	 TZi3mYCpsHSUmw6dsum2d4t09fFN7RROdHVCrBisUawhV17jp/KY0pCpxBz3IWLqKIbuJ
	 ZI6gdhKNq7PBJT0FL4XqoWNQFW10dTowz3l8bopb0tkO2JAj1b1g0hzB3Ul6eWncpGQr/
	 gMhCsTNOIYc2TM2eQdyGeULWAOpS3QPHKV6VXIqsgIfqa4ZKaSlSpstDzh9Gy/RkzraDD
	 EaFT6KGr7OFIaXXHOc93gJpEfsM8kiLDs8ZAVb+b+9cESqYFGS44odtIJjVUzC++haA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=;
	b=NeV/mEeCnENkw8+PLqu5dClmU7dzL47BUaSzO9LflpkUbYnwHJ4nHNTBNOGSyGa1s6Bm
	 oktBI+UiUGyYqn9DsWrJbU0hA6rgXag0kqoT3mkqxnIEyvqnTEfNPGyHWxS6267Cw8ahH
	 HI1azFtfnmPTC2NMgarPvNGRtY9BNkVarqVOo96fG58A3OIsG/JNPnVU/CNN1+qERzD/g
	 bnhOg0SCw5gGHBoJRD5wq5Yr+pBslMkQ0+DgYpou4HdukUharJOdN82au8k+AuJFuFvqx
	 YgV24u0pzCxm/AC4kK+3W2VVtAEwtLQcwnDOctPuRAwnTMwg2x+PAYR/X9UqX8d8oXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ALMmgZ6g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gd0nKk3E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B604B606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B604B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ALMmgZ6g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gd0nKk3E
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6oR3380538
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:22:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=; b=ALMmgZ6g1tJjBI4s
	U1I7bO+YJ5odaaUwhT57SEjomm+kQ7WpSymGiuWJ/rkQGcNoeYP8BenMrc4D0dUC
	Nuu8YUKXQJ9dR7vsuISfzXDnPKrT/CEZqW9RsJlt/csf1OCpasME6l4UFNqrC8MB
	TxQ+7fJEwA3hhhuU4TF8kwK3RY9xYuR4Rg645aSHGrwNOoft+/knLwSrVVVJVvMg
	clfQzac4vqYDhbIxUtfiIWMib69nvpTTmpfLjMc6qI5vfcgsAyloxefy9yGxPJMt
	PDujzJoW2JNsuVadbwZnp/Jxk8in7L7UbTcIPDEm7ve4WYxWQ1ii9hsBtN9GVYj+
	8EHIKw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9gh9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:22:26 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1210f6638so162716e0c.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430946; x=1798035746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=;
        b=gd0nKk3E7j3dZe5p5Cs8hsyPLWEoEhwGuSkpGpVsIo6j16fRYSLpgJgAggjT+hQ31n
         Vum/89RDqZthFsuqHa0DpkpPtBr00Ws4Ys73VF/RjUyXF/FMAB7WVYJ7oXZdNugoK+zA
         3/XBf9PFUJSAFfic9UzPDTWOTUPek4ifRLB9iktrY6pHjDF1HT35amDYEWJ/Z7KLaIGw
         EQUdbza2tXETd96JyxOgZQDaQPWcp+5flhtIle+KJTg04PwOfF/9CjWLBdj+FEgGb7SZ
         HbS733zMFO+o9plNXc70CvSbwGNqurSYUHAzV+v0onpY2JQy+KvJQjUgLHwBLXxWKqji
         8XzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430946; x=1798035746;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=;
        b=gBQSgyWvYU/n7bsY+INMpIay7TwfvfWQ5wv67+s46UbLw8rNAPAKCMIjGtCGZ+l4b3
         hhyaa3Es+/Q3i1DpgTPKGIX6UkOcK/PIpG1rWjRAUrmn7ZKw1iF2OOSSf1+SAncDzAE6
         tW3Qm3GJ4IdJRV+wcRsiXuIVg/9upm8o+8Ds1B2R25GnGOtiLTKnD4UPwTh05vvUFP9h
         GEz21x/llLcANLjXwn/gdIsq8zegNDFRLkJXDeeBxkOrjnBEoaV4yVRtrKkIvDmQ52Yv
         +B9q7vtJX1q+MuPsIPwF4IYIamR1ZA5PhNa+TAcqXkcCnUMixhiFhHZ9jl9SAqEeWxzZ
         RWPQ==
X-Forwarded-Encrypted: i=1; AL+hErGeTXpKV4idrzh+Qwd5eIb/RjXAAlWeJWKDgJ0q+O6UOl63uCKyE88X1c3J2HZRAQue50O+STzy5B7L@vger.kernel.org
X-Gm-Message-State: AB4q+uH3NMnXZBneN6INn0BhWULTtZzBHdC0p0F3IEO/LL+ccxOfXayg
	wpn730BIhNsMQMMmjfUjKKTV6ExIJ56o5BgxkHYf7c5LnEVYHqGTezjGmn2JBpXoKAMIAP79/P7
	S/aVSB5HMPzxEAVWfj51UwwKdDRYL18m9Fruef9fqF/ycRn26ttNcxY8kpw+gnmVx
X-Gm-Gg: AZFdTZcBaLyoA/wSfIaRz5stNnz9i1QJYUcSlDe/c9UgY1ZfE/AepNDd4i0gHAN7qhe
	iT1xY+ZSOnVu3QZ7aZd1MxmAKoFei/W0e4RoAxKdFEkxS+6bRasaTilHmYu+pdLuBmpnMQybpW8
	5NDVDE5LdkeB8WJx4/ZiI6/UqDHr07lzUSdLhyukMhT3lhRwNqr2cgercNTN+GTgpMOiXxGlGv6
	NT14BcKT+GR53NRdeH43S4fE5u707/pXcIq+NvJUXIqjjWotyQImnj6C9Eot0zvoQp0AR2lEjZV
	zrEq7yyR9WvUqYZLM2Hcs6gINBFusQ6eKXFJwMAnVV5/ZRudxJ+yzAWODA8gfpeWbT689jKDTUI
	NJHtO2D+IlyJrBuN8iHpO1A28HJaW7gUV8ymwehNJ2brPXnMg3zamuT4unJp+iJ6NDMlYEnIFO5
	cResWhPg==
X-Received: by 2002:a05:6122:8705:b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1ab2f84d2mr1671826e0c.0.1797430945862;
        Wed, 16 Dec 2026 06:22:25 -0800 (PST)
X-Received: by 2002:a05:6122:8705:b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1ab2f84d2mr1671780e0c.0.1797430945388;
        Wed, 16 Dec 2026 06:22:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1201sm82701266b.31.2026.12.16.06.22.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:22:24 -0800 (PST)
Message-ID: <5e00601c-6075-4e48-ad31-0bb0d7ef66f2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:22:20 +0100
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
Subject: Re: [PATCH 6/7] arm64: dts: qcom: sm8350: Add SoundWire and LPASS
To: me@fromdisposition.org, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org
References: <20261104-b4-sm8350-sound-v1-0-4c872df294fa@fromdisposition.org>
 <20261104-b4-sm8350-sound-v1-6-4c872df294fa@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261104-b4-sm8350-sound-v1-6-4c872df294fa@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b229ea3 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Tt5JBQAfAAAA:8 a=WrP8Flc5p2rWmA_N4ncA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-ORIG-GUID: EKm38e34p211YMFAC-D_mlnOAWtxbUE0
X-Proofpoint-GUID: EKm38e34p211YMFAC-D_mlnOAWtxbUE0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX9emL2Q/Pi/nu
 TqbaA52dxEIIGM//Do0TPw3L/JrKSnAsE34RwMMVZNAcoqR/ISaYhHVZypF83zo+QrQqCOsCntX
 93uB6Rp2Pv6jxd0Dm1aJkv/BdvN3RPA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX8Cz/UicwABey
 r01KF9OtgO/iH1MAmnJCqamdl3aEyAsd0+c81MRh0kjqExTEw5i50v7ltypJmJVXY03QE6hhpLJ
 X1QidgEcMh69ghn+KdXrSAAUPd4y/MS56xbZMV+wj/7eRVXsm8rFPevVmQSbv3ZJenj/o3clvZL
 LoByv3/Mcx/5fGm5fUFhvZ2aMFYZBNcnkTWVfup8YOsuAdtO4KlhP2oftCkApehzpWpZcBxo/K5
 AYKnBmD0yP6abpy5FqX3KwmTYvRi0NJjBius8o6xFzOA06KPojb4Y2OZXlxMZJW5naKOBxr5DUt
 +ut6QSWLOzr554YBfXaaseL7ACTV5/pVZeR7V0Z1R1JJ1eZfWo2T8eBA1GsleMjqHpowYZ6WFxw
 Wuu/XcAnulEApW+zT4mYZBtDiTmNelFZ4wX25x6sDzyjeB6U3JYCIvegZelLFry5+8iDU/eKTyA
 n7mqYS6mcGD655tQMPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

On 11/4/26 7:07 PM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> Add the LPASS RX, TX and VA macros, the RX and TX SoundWire controllers
> with their audio CSR resets, and the LPI pin states for SoundWire and
> the DMICs.

[...]


> +		rxmacro: codec@3200000 {
> +			compatible = "qcom,sm8350-lpass-rx-macro",
> +				     "qcom,sm8250-lpass-rx-macro";
> +			reg = <0 0x03200000 0 0x1000>;
> +
> +			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&q6afecc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&vamacro>;
> +			clock-names = "mclk", "npl", "macro", "dcodec", "fsgen";

Please keep 1 a line

For the sashiko concern, it smells like both pin 70 and 130 can
be muxed to the same GPIO.. downstream chooses 130 so perhaps
we should do the same.

I think it looks good in general otherwise.

Konrad
