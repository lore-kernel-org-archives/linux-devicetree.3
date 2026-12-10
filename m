Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900718;
	b=fkpvQLWUFbL53n/HbNNXBMNbiHkuKHYoAVJwgpgoblCI/ZBEh+SUqsL0lDvHLI/1u4+X
	 1dYNr1t8ZFtaeizwrmveTlCLfj03DjDbucaGed0t1uAIzBHfoODhNC5nNlEvpccEzbDup
	 EoEbCT/I8V5ochArqaf10MTndFjIFB+8kk+6h2dCDY6uoJSm0vY/A8c6tHP0EYCeU/ZwU
	 HtUB+coChYMCxkWybgWFXrAVqPDVrIS3TfV7aiCEwiV4iWtownM6XwXkShmALjJcny71r
	 j8aIRBsIEjPtTUeuONwWj9RaiwGnz7i54Kkhr+f6OpyyzdQAediILZ0or9dJKOwSuVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=;
	b=YB5Xx1H/vcjftqwZpCLUBH1jIUu65lkKMlChOOToFQTnSjz3R01kAVIqfNnDc5+v4aLr
	 82BlKVFLCIudD85uWbHpQgydlu/xKCUc8dto1oGCZ7pvp9UT7vQmiiSBWnQIsJVng6i4A
	 5SdYwsFyvGx1cHYwrMFVV36S8Iw/+srHFbad1OEUru65VVkouu4jYOzqDRoSslSXPmDQ6
	 CeEPOTvPE/f3MI7y/pNcwMSTF6dE5jA5azxVhVq3b9GbhQwZxWsropY7rqGOmgLlbxhQc
	 wEfJ0ivfu1aRY1TYwbBJAPlhBJxK0Cy7Lze6bV7V0ZAaU0PIfLxJ5BEA2iOZ577xWMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9DOFs97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoCOhyzQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D0F606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D0F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9DOFs97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoCOhyzQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7GaEF3135513
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:05:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=; b=C9DOFs97ggHHkfzo
	mOwZjfbKb5ZmUHDR7p1ngy2nqhKhgsBo3L2etIRBuMID+IEWi5btU12NqXC4Kaik
	8xnHyrYDiNG0f5HovEIBWdo2J1cj7GY/EMXDhL48kPkNXroDuVQPG9fOfnGwumBl
	rKVOdZSWQFtLl7ESY/D8NR0t0mmV1kPaNdnkB0t19Gqnxw5KVq8mG1E0ug8Vg4iV
	3W4gHM0cdTrLwGTtORyK/jY5H4VjSv6CssHXC7qWtLj+nhi5+wqzEcaBjT7bMsKa
	28/1AiieMxdjS5g7NWwJhfG2tyIvEcjNiaKnzS4lb7VW5avcL2Eth5aW9tsjGJAg
	DUF3aQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523tyq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:05:16 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ca26a454so52942137.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900716; x=1797505516; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=;
        b=AoCOhyzQAfKDzGkOGUJ1s1Ze3m+moBKCG1Qq/HLhyGHR9dEWlgh8N/iivWvjenbrd2
         rmTlJvVHQbjNGoWoZOWsRSVpzqUYssHub5dWyA6FNH3Vwc/66kMPced640ENfy7CB5VC
         g3AC8FnrvhS32MPOmmeZ5i9SDlswDGWkcAobTibhNd5bN7z+JalzlROOUAjzbr+ofG70
         cpRQDJ766g2JuT1uL17e68tOwqIzR3K+qUAaOg5lhQmOk9Bat9jkZFlmhgZzqrxvIsdQ
         q60yK+nD2D3AW7Np/Nn0odgdKo6JJNKvmGJTviqyNfomYwiWwacHK817f7uzOgFWZ001
         e76A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900716; x=1797505516;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=;
        b=c8tUciydkpb2ZYhKS/fZjP8G4tLCciIStjtFD5SFEDRHJ6+A1zBXY/9Og+9bdxMlm2
         FIHrJniuwQ19sVlRybA729SuUhTQvlqm/LdxhOJLR3M0cPZKmu+cGJf1LAij+3LOKxyW
         ezeKUNwK6U4slQYhn3GdfXBNto7BMzshi+eOsZ7GV4HcqchN6/fbHJ/dZ5BOk3EJcNX3
         LybzxhwhEMNooA5KvAAUNaJrhw5XqnJFSTw9poF7StzvKU7DnbR1/iMJdW+k23HV3FyA
         X3gM6l+zGYkw8Xtu2Vbzzw2aW3tDVhI6a+dI0rvgbtmdve3rmeH3yCIzswkmExFuKB31
         3cgg==
X-Forwarded-Encrypted: i=1; AL+hErHCFqMPNw0C0sisEU00993BZz8v5OVZfwHUU2MZWKG9elFwohHQJwuMqaNJ+wsEz6oK5RkdzpqicUNv@vger.kernel.org
X-Gm-Message-State: AB4q+uHEyTOzzryaEiblkGXgDkbbR0pf9uiyRLQKTntZKKErvcMiVJtA
	6nLMtUqw9lyQNunTmySv5gE13JAJmDF0dHR1N3MQ1uoZRgI3xC9bUQIB0IaZ/gkkUM+DiIEo36g
	dgZzmOuzvWt4ot4+t0ygHTAjX4gygfowgV9gLAJGKqhpgz/8MNCLL2/n3Z6pr+ccA
X-Gm-Gg: AZFdTZeLMhz1F1pFpgTxvUm5Ps83bmn5AAQ9Ja97L97OHxHlUwdkcVwcTHCjtu7bGRv
	yFMSNhMMFeDT1tMSQ6PSrNZNGzKz6fq98Ps9UXysZVN7kQaf3tTg109cy4IJhvvNbmqhnpoP/SA
	gFo5/c7VTWKVZRT+f7aSsW7EeRrvwE4Hdlk/zXLNvyYpEuJ+shMob6rfBRr4WomwPap0e5febz6
	4JTEtk8xuObKEHy4TPMjQ0TMCCBMMT0H/6zkJp5mb8+RJj3UJUAOR6abawVyL3sahMroTaZCFv1
	lPRnA8+Y1EamxUIvayLRti7Puqkd5b4nVom7bq7oIDhH6HmXT7AUk8GIAhF48Ll/Uz6pnAOSZDu
	oPNAexayhn6MVvItXB0hVsuaFXHJCgXVdFP2yqjrP49VKKFr3MgnJNerIVfpY5/D+XoxpFpc=
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr2778098137.0.1796900715812;
        Thu, 10 Dec 2026 03:05:15 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr2778073137.0.1796900715371;
        Thu, 10 Dec 2026 03:05:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643be1sm1652292a12.18.2026.12.10.03.05.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:05:14 -0800 (PST)
Message-ID: <9815cf23-313c-439f-b43d-f437d1e843d9@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:05:11 +0100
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
Subject: Re: [PATCH 16/16] arm64: dts: qcom: sdm630: add IPA node
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-16-b8c03d7f69d2@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-ipa2-support-v1-16-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Z99zcvrgxAlShYkqjC9Jbb_oQoiuRxA4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX00B7va6OEgpr
 o5zXLFwy0OjcOvqULtDJhc71iNAWDTlo8RucsRFYuapYPCoroPp/nn/PQASiPy1kRFCblvmBgTI
 qtteCPi/FweUb4d0B7cR3cgnaXLjJLHMktrCrQs1FFYJJiyQIhT5jLsa9Xzmi5+kRovtMFYc7mb
 ezgR4ZtvDIqhDFlOA4lINatCNI9/G4Y62z5rGv+dDiXyvBDg22HiqqThRTH1vjfpwnNOn8a3B2o
 WkU6/DsOxqtGXjyxVGgn5L+opvNg35WF4oO81WVry0Hy2PtpxxeKDToh5fiUxzK+jULEwYjJSiQ
 qZOMezo6O/WlSlbWvP9QPPaRr/EnnL4y5+KjH1MHdFdYke8JH48hIN/s5LE0++GM300SILEqDm3
 zwojEumrHIjLVqyWX7xGdzZInPTtg6UwjwiTLy/5g1+6IgDoae5fvkcGsdyqFQ7XFYT1mWTzegq
 +4JtjBTCijgo25KG3oA==
X-Proofpoint-ORIG-GUID: Z99zcvrgxAlShYkqjC9Jbb_oQoiuRxA4
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a876c cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=OuZLqq7tAAAA:8 a=hZJ-lWvpJyOj25JA5RoA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX3xlyLlgGwat1
 GkxvENe87QbcnKk1hZH6ysB20sU5UjBnJcf10dEdcprHYe2CON5bZcZ7Q/8FEwqziqv73Mkv2kR
 Q8TjaLrtSXw/APe2ho0qNpWZRcXm7ew=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100043

On 12/7/26 1:46 PM, Nickolay Goppen wrote:
> Describe the IPA v2.6L node on SDM630, including its register and
> shared-memory regions, IPA and BAM interrupts, clocks, interconnects,
> and the four AP BAM pipes.
> 
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
>  arch/arm64/boot/dts/qcom/sdm630.dtsi | 67 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 67 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
> index 327a8049f707..62444d06acba 100644
> --- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
> @@ -2324,6 +2324,73 @@ mmss_smmu: iommu@cd00000 {
>  			status = "disabled";
>  		};
>  
> +		ipa: ipa@147c0000 {
> +			compatible = "qcom,msm8953-ipa";	/* v2.6L (SDM630/636/660/632) */
> +								/* or "qcom,msm8996-ipa" for v2.5 */
> +
> +			/*
> +			 * v2.x has no GSI, so only the IPA register and shared-memory
> +			 * regions are needed.  Split of the 0x47000-byte IPA block at
> +			 * 0x14780000 is illustrative -- verify against the SoC memory map.
> +			 */

Please tame your LLM's appetite for comments.

Highlighting such arch differences would be useful in the
individual commit messages, and perhaps in the dt-bindings
patch

Konrad
