Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825587;
	b=MojtHaWgvFLNOvduEKVNZZkxLPdcNp1QF3nSTkXOdWSTcRHyFpOspce8B7OAfT1CgP7q
	 3tyoDxU/jnLsqDKa2eJNogpn1W19HH3AuWpb7SxkUXEuJlPXTjxPnt5Af9GdNMPSGPrWD
	 XdF95RbRG24+Bn32f1PMPV0YPxtyEBSn+t8XQ18Frl17kepKPNU5GSfqv9cTk7EQzrSBW
	 RDUJfUlFRnTq//Vav4XBcCZ7EO697RvYx2WmG+IgQS3vGa140lkObG58/8ySZ4JddqoK4
	 PjpEe6xdv1gnPKvXJvqOfJCmP/vifMN+qzpDVaPkbucwnI2xPl7HyNUfK1OEBZ12HfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=;
	b=NjoXZcN4k1JKKfHU+ldOxtprUQuIIHlF06ppECoOaqLfQiH5vZABt+A1h4oXUqznACnx
	 Ic5fwjJAtiBHEIhOmbHGl1cfOC7SsEjQblmWiii6tYHT6ZvFUB4sY6u7hQxgUmluhOMiB
	 GUrNK5QM4bf3QGcMD6pLyay1SN/GRZAAmeEfBW990AnUwDhKDh3EnSZ9CYI+6uy4KZoHC
	 UVBgxIxnIfsMGqWkgP3Hdv/NEONLUCnlXJ2kIyD+KkIvevVVIYn8Ayb5aL5UloSUXDiOl
	 6+bj1K1R9N+FtWsldIdC2NYv2AeZtKuAOFC5P23IJhismIKPVvxKY8M1lmn++Qmt5GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRoboP7U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5aV2uYF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B0E606A334
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B0E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRoboP7U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5aV2uYF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASnLf2234460
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=; b=lRoboP7U13uqSHBQ
	mac/heOIVXq/asOiH50qpnysYRs+LLO9ME5O/mTv0R0c+mx2N9iFzwjONG/n6d31
	bEKS66i/LhmoNIp6EbzT6rdZldQgJNFqwjwYE74ExQD2nvRITictNsl0mLecaxwo
	ZW/qBQ8xcBuX7wozSdUk+k+Njxydp8nYm9ga3hgtRjifc2tN27utz2vQ/Y1R6AWU
	xNNcRYw395EgtKYP4ETm+oOpY2y8tnMGQmWYC/3FzSn1u2VKIvz67JD1YKcBWyWe
	1qr7vhADyfqSH4GT8n851QSiBq524cujQvkzAu0nVi6wmDIGzw6OOuQRP1SfXoKq
	fa1Jqw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjnbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:13:05 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ca26a454so21783137.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825585; x=1797430385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=;
        b=N5aV2uYFgarnQeQdLSdhLaXcULZUu6i2CqGUxT3IG8ReXic5E/Tgr2pvc9u/Q3xVIC
         EEIycRJw6Zkn40DNru3S3ISUtVfjCNRnubNs4xXrsSRvmJnuSq46owELis4Oo37Jz635
         Pp5+GT1dmJ9XA+3BpnWJ3c/EF0gGZAsK5a2lptLY3lwLHhkmjRZ+LNjYlLWx66eyrYIL
         EXIZHaIbLDiUC2fg9MnKmHu9JGEVvaHS56mMlIDMu8FTU6ugIBoey1LWjjvlTNpG9ChE
         zemLLsf70yAQNA7mf3PHUdJNoHfHUvo8Hn603jnRhsM5FZAqG5JMD5y/UT66YaSO/VVm
         fvvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825585; x=1797430385;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=;
        b=dIolr7Wv00Hd41kY5sCc5nSIenDFR+gRFNL9GukHunDw+4omXG4bRhdfxMnz3Hvx/f
         03grRvbGWYKZ/K7DO9Ek0CmQNvn4KsRYKO5JfhKU2qdy3Es1DwwfHYZWVEdbSiFipc8D
         xjf8d/6LACzVBL7ZKnecP689cBrvLEoinVf/tqhl4zQMc8/ySW/zUKn7EmjOz6WEMBN9
         VlnJBHklpiR2w2BzbQcpZMlLdSPoIKKu2jeydPHmnTgvmxN4w+EgiL8P5j6x2QTY4h0O
         mG++ynfkHvjmK5eZ1GtQLH/GHc4NeVlk0gbbBekhpDY1isCPGzEWmhtX1qcTyy9jZkN4
         tKHA==
X-Forwarded-Encrypted: i=1; AL+hErEO0Mmnkl40shTFKbXkNOEv/fIZj7hw7l3ftU8zK+8PMlcasvDvm6fcCgqRJIz7tZbsuQe56/poUGVo@vger.kernel.org
X-Gm-Message-State: AB4q+uGicHsmcPuBhGpj6MAkFlbuUpToiHO4S9Fivyk99ziYaPO7i4iz
	Jn7f2yF4ZoWm1n4TKBcljH3a8AyOWBB2Ve/AKyH73UbbX7pYJfhODfKXwYwGfH0Vne4opX1zCoF
	lmuGrLvZDAc2YLsY86Vw19FSa8qmnAE9S1oELn3SUq/ghvMy0SSsglsZt0qToK5gY
X-Gm-Gg: AZFdTZcRsAM2iMHi5MAtHkS44Hd4DYjOMN1VPjcvGon2W5R5NZVM+kYBOUHUr34jEsx
	6qv7JG1I/jogWhDN/UMc4eujjP8RXjHe4vsZaqA3uHjB08I+yF7xoThAKfd9CkQrp9sqQbZ3l68
	MX3RsnMoL26J0Zidqq2GAv44MljhAZRrHVJkPJYdxaB/557LzEzWZdqmelAQGyR7hf532p/rk06
	IeXyVy7DMY+OhnQ4Bm+9/LCJ8TIepEkQjj7x1f805b5esxJ/bEMKEeSEVJcg505x9Hn2QrL31jk
	VGrGzfjR/QTG4ZSuJuZbCzfNmi+4wu16AfiRClrdpFPG5u5E7CgXukUbKxbujwxJgRuJmsDMy3O
	FcxrwKK6Qk4mG0NPRwniQpEvQsCcpF7yy5jEMfaygcMZcYYnSWWnK/shNOVi9oSaVqJ5c0w==
X-Received: by 2002:a67:f0d5:0:b0:7db:228f:226b with SMTP id ada2fe7eead31-7db4ff2cf25mr493905137.1.1796825584871;
        Wed, 09 Dec 2026 06:13:04 -0800 (PST)
X-Received: by 2002:a67:f0d5:0:b0:7db:228f:226b with SMTP id ada2fe7eead31-7db4ff2cf25mr493865137.1.1796825584276;
        Wed, 09 Dec 2026 06:13:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665ea77sm727770a12.23.2026.12.09.06.13.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:13:03 -0800 (PST)
Message-ID: <59ee0ea9-64ce-4cd5-8fc6-83557aaeaba2@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:13:01 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Xiaomi Mi 8 family
 compatibles
To: David Heidelberg <david@ixit.cz>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20260915-dipper-v2-0-cbade54919ee@ixit.cz>
 <20260915-dipper-v2-1-cbade54919ee@ixit.cz>
 <20260917-heavenly-weasel-of-criticism-1add6b@quoll>
 <b324f0b8-0875-457f-936c-89b858d082fa@ixit.cz>
 <0fd3e0a5-33f7-4bc6-9146-dcaf035c3ef5@kernel.org>
 <222ff97d-2c06-4c84-8234-8495602abbcf@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <222ff97d-2c06-4c84-8234-8495602abbcf@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: t_XzW4ukj8Q3u2IyC5sJBNT5V_nFPc8u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfXyCCN/8SdAQ8n
 gAtc03TQATPt7n8tgShld+QFz5cyiLtuosTK/zqODgjZafemyBpHDHcj4y5Doj8CDOcaJDksgjm
 5akYBAiRiIUfDqtCy0xsWbAAGXLBiJ8=
X-Proofpoint-GUID: t_XzW4ukj8Q3u2IyC5sJBNT5V_nFPc8u
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b1961f1 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=-VnlOF3B9i587MYnH4UA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX5oICT3UvMJP1
 tIqT6yAzuo4qtpajZtId/t8bJtXpUfKOJhj9+h2fVdu2f3Dp1Ce0yO2RzmsC34EwqWyuuY1HcLM
 yqbtOQpQyy+6qA9daQJrB5sbIlveBgmdkLqbeQUn9iaA8WVKQhFK+Rzua+I7qhA1gYSo/DQ8cc/
 f9+kouo3mXU/qWptTDlUq0srCLYx3JYjEJWRzTcHcq1CvRiZ3pXTJOpnI1wbcO+xSROGS/VinaO
 k6lo5nAWG2M42kgbSBWS4RAYT0El22YPBSEae/OpWoOkVWpEn5B8DaVK9rN1yqFUvICWy+Z94Pg
 da1udcH1R2SrWeldtmMlZvEA6bSeY1WLHUlhHzGlEcV7fQFbGQiGXNXix21CgNUZiFDzR2c3A9H
 vktBd/+X//+GFtRtP4UpZvJT3sIN8Oj2hxX0cJCPoxuDgSksM5kFYqCxm9PuWsF/zt7to8NHIiU
 il2ulemUt6lvJ7jyOvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090053

On 11/25/26 8:38 PM, David Heidelberg wrote:
> On 18/09/2026 10:40, Krzysztof Kozlowski wrote:
>> On 17/09/2026 12:25, David Heidelberg wrote:

[...]

> The change would be such as:
> 
>        - description: Xiaomi Mi 8 family
>          items:
>            - enum:
>                - xiaomi,dipper
>                - xiaomi,equuleus
>                - xiaomi,ursa
> -          - const: xiaomi,dipper-common
> +          - const: xiaomi,mi8-family
>            - const: qcom,sdm845
> 
> 
> The files like (because the dipper doesn't imply shared base):
> 
> -#include "sdm845-xiaomi-dipper-common.dtsi"
> +#include "sdm845-xiaomi-mi8-common.dtsi"
> 
> firmwares would be:
> 
> -       firmware-name = "qcom/sdm845/Xiaomi/dipper/ipa_fws.mbn";
> +       firmware-name = "qcom/sdm845/Xiaomi/mi8/ipa_fws.mbn";
> 
> but for specific devices inside dipper/equuleus/ursa.
> 
> Would be that reasonable from your POV?

Why do you need to show this lineage in the compatible string in
the first place?

Konrad
