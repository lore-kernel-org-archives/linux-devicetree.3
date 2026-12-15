Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329422;
	b=HoluzgIaW0vYGxQkFJ4dpA4mqfYW2Zn5GgDJjlXqAmnxwu+jw480wK8viUOBylvEgqBe
	 k1bUksL+ej6llbO5/J3mmj+nEpJTdsI6JGF6hPswZS4gOwBeI31X8cUaDd7pu+ewbIcvX
	 fxlwUcQ9YHOa1CDMCH4GxP9CgqeHYLUvOpqPl9vgdsx75pPHRr4dbjUbutNxWaa62Uizi
	 gdhZiJSaxoLaxVYCNY4CO8GSOL6KPijbqqiJCEfr2hQaY1wVyEcDCAaknqT0O5mrB0bjX
	 j+wnP1fEFJnqyJoJ01ZWvl8KC5yxNEB72kuycSlcojLUX2TyTqDNZT0C9nvOfVR+dTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eqX7XHGFzgE1mqw5K6gF7UbGYF34rr2n94MoiYFWrnM=;
	b=c7Et5mv7448wWo471HGylagU+4JK9JJKMhBy8wkgvTxDdVdwz+MfPivq/XfdvwChvlvD
	 6JuPqTO12/BDTkOipCWW9ulLyI74F/h0+MiqEQlfJGciKszr+a2efquZP5xS8VMOkKUJg
	 EJhyXJO6deC1hKYDl2Fqjm3u5Mo5caZ2HNLBC5QT1AV3LWCH4xbRhf7Bu3bV0HyLS53Lu
	 75R7c3IvKzvMF4k8rJUlKH+3H93wIfiZJGd7ptZsN3BXgtWhBV+In8+ZdsS63EjhmFaLY
	 7VgS+G6q6LGyECtIrXPqeWSjo+co6V9SPKl09R51WxtQ6sWPCrmkddsFmPUAkQgbuXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hpx2g3BL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SgEDklq9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C76606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C76606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hpx2g3BL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SgEDklq9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9HXSv726340
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:10:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eqX7XHGFzgE1mqw5K6gF7UbGYF34rr2n94MoiYFWrnM=; b=hpx2g3BLEC28N2eN
	XQLLHnIfLihYy7iLTxSaHzj0gZAeQ9RXxfZhboMq6rt7ul5Q+SdsAJF6m5Qsrr5Z
	gqxLDqbnZYWk8hB+SS3APN29GB+qOI3f9I8a7yf/7q2wNteRw1qVxtwhTF2j+t0z
	3h8u789I4eJRIAfPEcrLln0RKhrlXdNCE0TM4Jdy6oJuFvPF12FndTzShrhNQYry
	H0+ArqGJdOc1oCSSUBUZaNPEnD+h8L03ng82Svoe5Zn92KkH3eOGtXyDR00dO9Db
	4tWMcvudX4EudWd6M3X0qBMfDobdc7Zs72OyfHGO7VbmJZvx8TwxAqy0EfjcBr5Z
	wqKLYg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht4ep-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:10:20 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1430811cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329420; x=1797934220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eqX7XHGFzgE1mqw5K6gF7UbGYF34rr2n94MoiYFWrnM=;
        b=SgEDklq9vPt40jyATr+CaA4cRRdb8nXRmgun8mhMsRFySJ1/M12W0G9D9vmBt8KKKj
         3XaXsywnQrwx6Qk4dHiqTJsR7rmP7UvWBbUaCfJI9T31EEG22jPq+ZwD0cz2Nx0V+GeJ
         +pPTXTgAovb64FCmqrl5DRPwu5SVqWyMIYZMx2vr/cQNlciB9STqu2ZHFpgELCG4D775
         K4knsjDxfczIyChK3UQWyJzwMGTzF8iis/jecyoI0GZmiqNaWmtCGCdIlTlV1RaH1pVp
         2fnrlMEIpm98aAbiku/dxRKuqMisQsFiIHTlAzP2Nq0Uw/HWjkUG92u5HfsYLnnGJg5C
         DUpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329420; x=1797934220;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eqX7XHGFzgE1mqw5K6gF7UbGYF34rr2n94MoiYFWrnM=;
        b=PsEYsp+tzR38fsxQRDPRKDFud+j0auxJdoVBy99gd9QJipzmBZTrT3n12sgJV7o1s0
         FDEx1xrk2zK4Yg2UR3p+tvcvXt8a41oNsIjodn1zRPrxIwV/UvGzPsk0rgTyfaI7QYqa
         2SIspkV7wxdpNdCtOqcFyrEQFbFgBxoWO9rxgugVBU/Fjawau9WrIAj/neaEMvnXNZuq
         KALyCZCEHq1AJO8LXmfbR3BVPjm7iuizi93U6grjTVmzMylxk9yCLN6TRURO6OUYyisT
         awzeNEEKTtcb7iM9CzEkuNzxVjN1D/5htS2IUEazvAdSUXCxPazVPsedk3lGuNDm4Nb2
         jGTg==
X-Forwarded-Encrypted: i=1; AL+hErF67AKuW+XFycTHKUKf3WJirTD/dT9oSjq9jWSsNThtAgef/sUP4ToYvpHEBMLa6/EoWgc5BQ6OFptN@vger.kernel.org
X-Gm-Message-State: APuU4Z83xPj1VJTJUwuuVxhyF9OiRS62nJ2kTYCqcaAq7QUK0kQ2MBUt
	Z+l5u/3LhmuH3OLZAafMX3FUS8M7lH2cpBujDBU8QdroCAEk8wWnaYqJLDrA290/W8udmQa+DrE
	QGMBsBP1gFHqrg0jfU2edKPDXA0i7dQZBQbhzR2pWfk5r2WOz1o7vpwZsIpgTz9+b
X-Gm-Gg: AZFdTZexOMSdOCnCmqBwz4ejdh4hvWLLw/NouxZ3Pjb0tSqmQyfjaJhdjHoPMP+teAI
	yTXbk3EcfUZ+m10X1CBA9xatVoeDZjj8d6zZPvV23Lgr2pTe59MFQEUJFal1ILAmSmyt2ldlEmp
	yzgvG+tIMl1IqdyV+6eCsGAKV/9Jy4qZSe1yYl9Pi0txo1TuWm9IaNtcrdE6pDqLowuc14TL0hK
	NSvjbGVU9npKmMzHfn8fVuQdl4CTzvTIPYys6dpKb2Xaopu7xDDQqMP/9Gh0Wfo1CgcRR3ELiqV
	68eD4iUtPwDKbTG8DOINm2iFSgg+PPF2xcMrAVI313b8yfKjtpCVBY35P67AknwiB9e+OzzLS9A
	NqchZfelfJ1OvvFFVDsFICrkN/RLZ4/EQermo5AyqfKlUejZzR0aVDJ+0kDJOScH3eMIe6Js=
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr40098111cf.3.1797329419999;
        Tue, 15 Dec 2026 02:10:19 -0800 (PST)
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr40097561cf.3.1797329419314;
        Tue, 15 Dec 2026 02:10:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee96sm40330866b.33.2026.12.15.02.10.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:10:18 -0800 (PST)
Message-ID: <0e63b370-6304-4230-8350-d03ef52ba092@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:10:15 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: milos: Add the USB3/DP combo PHY
To: Xilin Wu <sophon@radxa.com>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>,
        dragon@radxa.com
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
 <20261211-milos-combo-phy-v1-3-a3676a0fb109@radxa.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-milos-combo-phy-v1-3-a3676a0fb109@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX6gAA+zbwnjO4
 ZWuOmLhkId1LYuHcjX78Hr7u+LpQ/Kqdr/Km8KL//WFri5uz5Iz4Nzn61cT07itjFFFtzsTBa21
 jnk5pPzJ5zoNYkZKpWbTeTf+uepQ5id0cXyBTPAkBIpX2BGLoVC9IC16vHMZv1gE8sqgVwuzq6M
 C8ThTGA3RwFxwmBiVG6Sl1ctHGWBaOJswUjh/ucaG3K8iSfwc1wBfEhDuyKsz8w1sMpJeYhbY+m
 KJnbSdr2AjpqK+B60UAWdpGV85taAyoqKTjirLuPDA1eUvMq37fsbAtnJ/p2AsmioYzTtwTdij1
 zpAPghitWfxzcX3UQyng+5cy1rGw7u+qiDU21/GQnOuWS7WSp6xbVhN2sJDLXnVRMCP2lj4CQAr
 pRzAkNUinzZNc3B0d2fA4+A86Eq4bLkw7nfjj523NJ+nEIL/T0ZSPznSfEpAScfEytIq12uJFvf
 EyyFYsftBfKym2XZkew==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b21120c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=7cvvzXCx3_DyWFRn0rYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: qISXKKpoktPF29tBqbg4v0adEBtmpz0q
X-Proofpoint-GUID: qISXKKpoktPF29tBqbg4v0adEBtmpz0q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX/V1MmeViIePf
 p2zntzAxhWuAUj/s2+tO1wwMWPRPaUFnXRQFaYlXaQ18Fuw3M0BY0VQsjNuRxxkCvohKwqfh/7V
 S8Dc/xZO4s1T7QKcsHib56+bqgGCBE8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

On 12/11/26 11:59 AM, Xilin Wu wrote:
> Describe the QMP USB3/DP combo PHY on Milos, including its clocks, resets
> and power domain. Connect its PIPE clock output to GCC and provide graph
> endpoints for the connector, USB and DisplayPort controllers.

[...]


> +			clocks = <&gcc GCC_USB3_PRIM_PHY_AUX_CLK>,
> +				 <&rpmhcc RPMH_CXO_CLK>,
> +				 <&gcc GCC_USB3_PRIM_PHY_COM_AUX_CLK>,
> +				 <&gcc GCC_USB3_PRIM_PHY_PIPE_CLK>;
> +			clock-names = "aux", "ref", "com_aux", "usb3_pipe";

Please keep all list entries one-a-line

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
