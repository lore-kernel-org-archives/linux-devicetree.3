Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301428;
	b=ATwSanfhQZ1RobMEV25GgPXQH0VRwbOJOBSNhVR05MSLEK4NUgztohmn144+Kr/qiUHa
	 yx9LU+vHLIbOCGOVyKsxrPzp6BXoZhsE/lgYnSd+IWeUz+NBD4XJoX/2cEUUR0VSVt5nw
	 vKxJ0C0R/gG+a1ISRTjgRZo8hnzfuHhWUHXL8cvhJalDIA5N2E/klOnLMPeYnqCbWpVUV
	 yALiVDoNHlwzwsZ+3Cnu8RQ2a2t3vc02Zna+9bk5oW7NLzIrZJtnz5FnQUXB8IatD07BG
	 zrR403zf9RcG8gObQbS7BXhRlNsoRIxdWYptBMNTAEoQukXODvwI6xeR17uJeAKhuDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301428;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=;
	b=MmZ5L7bE2Z7/LYnNX+yY+I/ieOygf/TTzR9U/N943PwmNQEngNeevvCMhS8ftVWtQcgs
	 MhWtm8RsPlbkVCv/AqCFAXS4jkYgznC5PSBtgAAL395KHt1rpWI1tRC/V4cpjiLG795d1
	 MillhNL0j1Qj6AcorP1cFiTjTgCCmANUTeT3+ybt0lejFHEIj777sh98TebBPCvYqRz9r
	 QK1/KLZr+lKDQl8ZQNHzgkNoY7rcMWNgPqPsQncSIGMZ7vGP6lAxUFHoHwdQrNAC1tTNi
	 A0V/IKNvcIbLnwyW0MaUYC1Zda4ZQpvpDJ94FUtqEtQDgvlHbSrfNYEPVgYCOZvSNKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SPCHnF+m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EcqDW0WO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F638606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F638606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SPCHnF+m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EcqDW0WO
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHAwY1091111
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 12:37:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=; b=SPCHnF+mYYJSzR0A
	HJO6EXsZGVGNuC3wHYwbQPuKul3FWVqEhVZrhYbx2Ce3RDGQ1azsk/dXiOvWqSZY
	Ms8JJjD2wr0yNKLeZqNqD8tGixPNJ1PcVqRbWvic3D6pH15tiYnHFZ3k6e5JUvim
	XCbF8L3aAYweUbjCENF00flHTnj+HnEBcGCtewpZj37O4PEav90dAYffs1UOBj9X
	Z6XPPh1PSvtnpfLuLlYpRkuzDgxcaCfnFHfcYUR9ft+TZTpwuOVPGkR3oJqLThCc
	ERsHTLANatXvZvxS2glzqf6KeZYgSKB/lPtOlHvzFwqVeyWA2142VkpiVcle00X9
	LtRZWA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdthdy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 12:37:06 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495a4540f2so112066485a.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796301425; x=1796906225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=;
        b=EcqDW0WOV7d4Y9MbZMCxt9ZrWFUMcGTIWF0UfIpzVsZiPGir/2M2UnoB5sgv+eG8ih
         MYzRlfVU8Vpohr1A2Jt8/tAuLdisgW+wozJ8zEIFFj0wd9px/lI+sW0AO73BzLj8lT3c
         vKy+OYypyhGM6/+fkCBA89S3wf9ulsAZRAgTFugR3nrI66vOkb6272d47aQjYAnhH7vU
         w5l5cMcaxQoDhxj7w7EkwymzlaU73LGMfygEWc9QhlxzBqvFpHa85FwPxvCRAla0B+pA
         d+2s5Em9DR32rbE4Qa/pXOiBAa56fD5xdQqP6AOdy+eAbfbUcZPdbm0IGw+pQXFJIa4L
         lvIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301425; x=1796906225;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=;
        b=k10WAf7spYJtZtu5gHO849C6XpvWyrHNVhWLO7+h+xhNm1PTnc3KiQzlAXXgKzblPq
         /+qgYPmN26TbcOTAJXe/lHa/SzuGAtPdMqh419u9B+feXU3OtqD+YuoT4nYYOunHOc43
         BWq7RFNCb8YNeMZLR3yOJhU0Tr+XC6K19A1mgw3jIt04m0LsXmC7fdJsL7hlMwN7pkU5
         RORLoGVFQBbZ4i2Je9BLnqbO/w8cI66ZCIdP6wdbw6o9YNCFtoJe90P5HB62wyrrXSLV
         CrBZ2PRXkmSmW/Kpx9fJ+2Ua1Rh8sm8rXmGQiHU+XvgEm8VMMc1+McJSQagE+7lqidD7
         RVBA==
X-Forwarded-Encrypted: i=1; AL+hErHun8jlzatbITamCuLKdEbAQ1Jxdbxz2CYY+gDBnBLHzcREpeFXO8vPPIVzx37XiAI0jN0zXVW55GAQ@vger.kernel.org
X-Gm-Message-State: APuU4Z8G6RnqNsmSuGLRxEvTh8V3H4QiaWRquz0tPy8hpm51gfgQoIym
	P5JtHDAa9NlA7zWpBzMEF0ROEVgSIf/nnqrHXzjtSZQVp6SW7M2PwBbo5Y4a7mV6AcVugXJp0qd
	LZbtND7ZC3zkUukEB6rATNm9w/gsHFnAJzRwTUs3idwwDHLNYnMptjePSw+GPNuWo
X-Gm-Gg: AZFdTZc0khkWGGCsrSDIqwF/sbm8fS7+eN8I+ZezPwkxJ7jfJBvVVwtlVD4GJer+AqI
	MqOUUI9HZmsPtTPadKTafJKAEsg9CJCNdo4CQuxl2hN0fyz/C7wyIOzU9HPl2okstoB26EarCk4
	3dZatKB38Bs6WbaKhsGCUDRjOO7n1Ahjtzozr4WB9mhPPZw/cJ6Kj38TYKAEDNgclvSp0qBKw7u
	6DNP5CinL0nTn8WXF2a1egRXse4LX4vApDrW8kluchEy+TmnVA4X65D4WlTIoQsAJgH1jijE22J
	RJ04EXy9zgw1pAdWQd7kZw51wws2PlgcZurcyoFpr9G+eLKXGoovO3TG1f5F3+sKFiXeuzxVGSt
	mfVe5D7RRxejTL6dFYcaubVVMwToJgFPPv33Pqz+3NKNksUvGoDRB3JSZHPVsVhrTeYMUBw==
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr313603285a.5.1796301425277;
        Thu, 03 Dec 2026 04:37:05 -0800 (PST)
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr313596885a.5.1796301424776;
        Thu, 03 Dec 2026 04:37:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae67bd3sm1444823066b.27.2026.12.03.04.37.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:37:04 -0800 (PST)
Message-ID: <d7ac05c5-2dfd-4181-8872-182a910ad368@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:37:01 +0100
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
Subject: Re: [PATCH net-next v2 2/3] net: ipa: add IPA v4.1 register
 definitions
To: robertijtsma@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Alex Elder <elder@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
 <20261126-qcom-ipa-sc8180x-v2-2-89eba621da95@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-2-89eba621da95@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 220WuPhiO-8Ycuceh12Se1nAIInz9aqL
X-Proofpoint-GUID: 220WuPhiO-8Ycuceh12Se1nAIInz9aqL
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b116272 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=CJwFIsqYXYCRT-2xNzIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX8sY0+1HmF1hq
 ijVQQG6Hs6Htf/XLzKd6vJIo06qoAp+RtVzPINKKPu/1yxaGkwcaH6vi4ORIXt07A7dmcjvdL/i
 tNMWKaE86SU7SxFhtPBvBnTXBPhTdgg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX2ueBMPM5KuQa
 fVDgElf0SZGyFZI99hjb9Rvx5Ow58aLaso3hh1zwel2h8UMB2IRWhIuJW0S7Xd0wuoD05CQzAqr
 +4Q7FCnsFSHa9xR0/3PXn1chl8CNah6UZwsVI2U7pR2rg8E+V0CyEYqgpAdQW12dL6CassfLzCE
 Z1dHASLKxjrhTxwwGO7H2FCXJQD2Ird9D59a9oRd24mN+54VtJiQRk5OA/F60mgtvmfV8hDhOXJ
 Jk3qUmLCBGtWp6BOWhmv6l5iEUv7LnBlAIsuurl+YCgtTLr1MfCt/g1NeveUArXEdAwtHoM6zeO
 J+xvZuzE4QhiK4+tNPouBRAo0cc8gu4LFhhSSFD2zthnMTYt1sOKLg0ZLCrHTjpdL8wasCFvWdy
 WPklPGsmbFkA/ORQk5rrE2Y8xTMAhN5e2WhkF12cAV4+orYjyzNUf7zq7cHeOdgUmkfXP9HHai7
 DBKu9SZxBU4I6vdRBAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030050

On 11/26/26 9:14 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the IPA v4.1 register table (ipa_regs_v4_1) and map IPA_VERSION_4_1
> to gsi_regs_v4_0 so SC8180X IPA v4.1 hardware can be driven by the
> Qualcomm IPA driver.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

FWIW I am by no means an expert, but I threw a clanker at this and the
downstream kernel source and it was happy.

Konrad
