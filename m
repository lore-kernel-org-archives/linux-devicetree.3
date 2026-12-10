Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901823;
	b=lrbrnICzW4Iortc+1IyFUfAv7uaejaQIrS1iymE8mATTstD2G46V22IasbYv4oHhG/zd
	 GFSAMH3mW8hsBHv9e7+2lueEI5gYuNOsa2U4JBUGtjLiaJLycR2b34NcZrsLGPEBo3kwC
	 yIfmPtVxj0RBPnVLijyyIZWSXjoL/M9NZVPZ8c4nHnDqG3jut0OKY4bxPu4OQWvXC2WYL
	 KXSspjdpoxJVZZhzzXj3vaH6b0ltXPLwmWhTb3zOfBKsjzijw0v3eTlC872ip/aCne1Pd
	 1S+bFuYkPTNvLN2rBHpuAXQTpTSRim1dEPJvi+6i26G75MEfDk6h2Vj6fpQp+UVfBHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mzerJrxBEtAsIj1D0S0oCTBi2BwAaT0KH3W+RE035K8=;
	b=1rws6ig6leqiGwqyyZExa9pNf/Pws6+/rWxuYyNpB9VNDmTrg82HK6KYu7IZ45k3zXaV
	 9QNFCCgO4IlkY60a02atndQ/JRzpEBsjscZ6e7NGuQl7t+Uq+DoGDQ7NaArNgWQvX02XC
	 HJRDzHXQlrs3IHZT1S5PDo42VJQdcIWT0NzzbHJ6rQKTVlXeNJGdowSl5X/kBNtBFhCDD
	 7ViEMLOA/2VnlU2M6XfgFhkVqWyzMn2v855IgXnanSgRkoq/WPDPMZhn24ElqhvAqefqR
	 fvPV9UU5sqSepZ6xluOs5a5pDV1lRcIev3dFgxOGYuimn54Ah+PoRNYz70SMzDXX/Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4ch9D51;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPtAPO1a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51A2606A6A7
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51A2606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4ch9D51;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPtAPO1a
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J64q3177979
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:23:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mzerJrxBEtAsIj1D0S0oCTBi2BwAaT0KH3W+RE035K8=; b=i4ch9D51f41hSzfx
	78jyDRwhnrCHqvhc2bTZhbVnudreyslqQ6kVIVLQYVkqD4dEOcKSDJn5rcDjn1iz
	7gvSkDSBDIxy72qT9eCIKFRAznZEuDgRUeo9Y681V5feQpDi9krFpgFIt6wEWdM5
	co4+kfPW/Uw6LqCGV+514YxjAs/5qZ/Mcmujl0Qqp/Go0fV9UeTu8ZgzyubSOP4G
	uynvpEdGz6jSqcyEuS7Uh7cRrGLccP1ej2Dc/FRJBjo7XXQTZf29hqNNlvIGDXAu
	o1CV6/RB2QSD0xFHWLUuIIyvGLFt321A1PE3W40G1qbIF9kWmp3A60PpUu8jBrtP
	G2PXOQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gvg7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:23:42 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3ad11f50so3995471cf.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901821; x=1797506621; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mzerJrxBEtAsIj1D0S0oCTBi2BwAaT0KH3W+RE035K8=;
        b=HPtAPO1aYSABdzqlbltFVjoYpGJcID8YX0toTDrOx/CGA0mmujlHB+sqnTQR66trdk
         pHzbscsEmcRlXrJ+IqSkdAHkfxOXPPbTFWV4uK+TECiQ4tmOT5SOoRlejydfmRbViTLp
         7yzl606ZWqSemnK86KnGy92fvpfRiWMM0A3BUWigCdKKehiOL9/ZItLXxNU6xhXRZ14E
         F7sf/d3RH5RBVJ7jtGw3l+v8oXD54rIQEhjmTiXEcQzdHHEA83txH5CqLRMvSPmhaCOk
         hQHqlmBDJgSHjnBgQ748Av5iaL3WPwKgYLV2mRIMpwjlhgzUZ6jB4IH4VClyuMDXMXbd
         D6gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901821; x=1797506621;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzerJrxBEtAsIj1D0S0oCTBi2BwAaT0KH3W+RE035K8=;
        b=qZMR3JBNrqIh0bPQnqSWj0byrxejNoobSxLVfWdYxQq3iZzl6cpnalpzPppVNMyrAn
         waOWXn2oeNw5dyjs55oWgrGGW2QR7u050sDbVwmakYAGwLDfd2LiLLBY4TIuGqg2luJr
         j0Ucb3cQHDxk+BoIRx/Rgdds1RaPtlS+WyzIE7UoBAy2xvenOdQH6Ik/UFFcLkZIZYtf
         3bSt+l2hnclbb5Zdruhch9dczsonJK7NIFjNjZmey03xvJAPxa9oWzlsMcx40SbCz8kI
         8HVJPhLmfp+bXSMQTy091C9YwNtm54Cd8c4yb86oCwNct416z2OVAjz9xMcoaHkqDXc1
         t+Gg==
X-Forwarded-Encrypted: i=1; AL+hErE/fQdayVJzl/GMRVx2syZ7tIl39urEvDY3mR3ip2cyxV15LMDFERlURsTEvcUqaGxowH43xvEXnYtT@vger.kernel.org
X-Gm-Message-State: APuU4Z+Mgb87Hd420Id8QcnP60ZDv3cc+8osQyV2pgczGnGbyTbf0lxu
	E+KGtE6FjJm0jlw/tKhc7Jf8r/lIBUMdfXnli0fY226VCCwuLgRq8Bh+67Jn1lCFUWFaTO4Dwwu
	feFCXASuHsMhUz8QSUGF2oINn7d3PlAjS6kyEnMIzxLH/HUkjgA69kJnvfcbaq8SN
X-Gm-Gg: AZFdTZc9JEzaIFWrcmnk1C7XCrFkwg6eWeKT8ppGTpdCtLQ3F2S04pIwBjQDhPEoyNv
	MIE4/ql+ZbP4oKkWdhXIvmSgJJoEKhJtqIODsQicCGNjKB+Mt9BETz0e44SerZV2f4YPpzLagQe
	GlHB3lgLaXKcNHw+k3GtAyJC9Y7/BJ7YwsEGiqYlmHswVvcU2bNse5+/Ynt/+SnRwjFf7PYtOwi
	n0UNSxeHtCvHlvRMYqTB2nj+F564uY3N7sB0TXtGhyicIyP97ovIT2ARBOlRB9ZEGu3ztyB+U0r
	qnShTPGufjCIm1FGFxf1g7ehJ5LrwqSWi8FAWO3AI4qc1/hgIysjdGp0oK802LebXCo/qCvXZSH
	854Hp6REv5sZkAS3nR+AqdkaRLawfqRffnND6iOH3VX9zLrKw4sp+tUW/IxGK/J3B0EHztZA=
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr62293471cf.5.1796901820934;
        Thu, 10 Dec 2026 03:23:40 -0800 (PST)
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr62293091cf.5.1796901820303;
        Thu, 10 Dec 2026 03:23:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8153sm178131866b.35.2026.12.10.03.23.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:23:39 -0800 (PST)
Message-ID: <a291e06b-975d-402e-93da-6dbd8a5a432c@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:23:37 +0100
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
Subject: Re: [PATCH 5/5] arm64: dts: qcom: Add Kalambo LCD variant of the HP
 EliteBook X G2q 14 AI
To: Tobias Heider <tobias.heider@canonical.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-5-6b44d2dde1a8@canonical.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-5-6b44d2dde1a8@canonical.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a8bbe cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=WIAUSF1VMX8XG_AsndAA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-GUID: IAXynfOqAkg0sNDJ5NrY0kddG99SmB0D
X-Proofpoint-ORIG-GUID: IAXynfOqAkg0sNDJ5NrY0kddG99SmB0D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXzua1Syd5bmSM
 RfLSiefC4ATR4er8+HGKsLOJKBlRKRnnSceSNZ33P1wU39EXgDYcr4g2uL26ckuVZZI3yUDbpkm
 ncqE8/3tfMhuCx96QK3W+5+EFM47dJrYGqnUZsv0PZAXBQB/g2hvLEdJGMGewdtKLvcpCKRXy6l
 hCr5gUpblHCbBtl5ZelMRhtLA3N3FYc0zP4PAwzq9iAojukOo61oj8tEFxzQk1cZlRkhvPgJC88
 3uY1PD1tcD4ayZV/omboM9zcxJAHX+ncF2eQVgE7ORrRF2pWffJZaT4v0al53uLwFjD8LmCgczd
 UVb9ZhTSDE1TXz0vFW2xSOr4MDC13tzoA88U20+gH7NBP07IFp1Wumj2eepNv9xrIO+bcewiXhH
 guiuv2UbsBmJBQi2v3iRn6+As0ZzgjAGU06YWrOjIXXCSxsu3fttmTsZ7gfk9No1xMCytx/n87l
 UvOneGFmE8P5vo8oQbw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX5IGs8Cx+TMNW
 CZAo+3m/iibi41rlI2zMIAYbRCAdbNeZQdRp2mDc4w+4knvaK9SzQ432IGJSQJyXOLpNHfJ7+Jf
 9/hVHca8r7d6veOjUAGv3PsEGvejw9w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

On 11/30/26 7:19 PM, Tobias Heider wrote:
> The HP EliteBook X G2q 14 AI is also available with a Kalambo
> (X2P42100) SoC and an LCD panel. Add a new device tree variant
> reusing the shared x2-hp-elitebook-x-g2q.dtsi.
> This model ships with a 1920x1200 eDP LCD (AUO 0x9db9).
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
