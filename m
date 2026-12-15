Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332171;
	b=bu/RuTORRKiVM0e+UdWpa0YlPmvktpl/J+S4Gva4me49ByJMYayGo01pZw46xVoNMZ53
	 /YedYAAiJKinaBsQAiQthx1StXuX1+AfCMtLzIGQEngxrMakE7y5JlvWQYQwyNbmbgPqY
	 ImDW5XBTMZfTEbTW2UgimTg6uj9c4gqedeevRsOLH3yjGPYEyy9oyqOpwUagZ3hESqNHW
	 /nQXXoBh9cS1qpKuXRgg88kbQzgRdmgPmmr3qxjbo3cjSTABW2fmBdm00F7xNv85iqFG2
	 xU6CS9PH7tDQC78QflRrjDV/bsVHbrvaEmRA89SVhgpEkbofdX8Y1TmA2cUBArTE9mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332171;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=;
	b=c4o0IDDCUzM6GqlC+CXVB0zLQ2vZHKH73o+QUGF+YXDiMoRgTryMuIzpr2tCMNNC7Y0C
	 Z9pb1Kws6YsgRLP9cpMn4JXFZclkzY3IHrkZO5tWvj4O13ULy6EUh6jf5lNR1wiTuRXBJ
	 I5/ZG/kLBHrN9CapJSuRnPdsKnvTq69AnhVKX0JPr0sox8tnxP8MUz0c+X9xlTFWv+aPc
	 HpqYIrFrYdAGLQbIRWyFjo1dEJ7OiWp5viZrzyohD6wepkVcAKU1lLS4Gf2N22zsTeKeF
	 b+41vMptcqPlImwX8msSu1zrGFWJZwNZ3jEwztiQoEHYsR3VxLryGVY37fDqhsLiVOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pqX+odEM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7VgWnJU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E54606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pqX+odEM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7VgWnJU
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U27e2433778
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:56:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=; b=pqX+odEMewbFhP4o
	uD7NXmEt/5SBgDR/JkJOa2Jl709JPhS8FRLNX18/JreQU3cF4fd25v/pp7yoqN5y
	2dYPN9ZTxJnJPOzaEFdCBoyPd2trtHxEelDyDOa+9xGXwfh5sdqJ+o9ia78lrTcB
	5mTOhhY/QNInMuHMmK8/HV+UfDCjiCVrnLIZWmaTK9wgNobpJEfMbyugnIgUJC3n
	0c7WE+BF3RCl0vfl1NMpwBzzaGtJzZsCcIqsI81H11NvnZT2R1oG7QuMAWBjK3fD
	e7WiPPE9ZXQ0aqcU4Xqgem06Q8UKuz9H80D/T4e3HJbjgaf0TeAJkI2prFOtOK7v
	skxtlQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0xrm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:56:10 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b17eb5792so18102185a.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332169; x=1797936969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=;
        b=C7VgWnJUhjcY/FyGWk3yvDh3/c6Ktv83KvQf8SJx1I1TVMAs4wj3qJYOUEY0qxosuF
         bFbS+86uIIE/p+Cjfndmssnh7DBUFglIM7xOiRObS+X9PT6Lf8ZnwtGxhyLD1SII/aM2
         A2SEV3mcWzyIbctrFZxoh/Soo84IIegkmuzbfLaQNdJNogp/jkxeAfJCkY2cj36BUS1b
         q9SUxs+O2MLO3WKs9LG22MN/iulO9MpoJ9lltDtYK9hxFRpLB/nw/x6Gkni1LKTDoXep
         z+CzRLgL6TqvuFPPAJyasmd7PE+z5q+naZTugPKS8Rs5xZPvGmNvJC6dnHRoa7zrH1U8
         KLjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332169; x=1797936969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=;
        b=ePZdw3U+sEUOEYer/ShGS8eW2rYIADkUqeld5g7GeL44nXJFDvhQEhoPc4KV51e8gj
         for3z+zVIdP+eErZoWaYAZChUkjLELaM+V5pilxB87YpzoDPC8ZwSgLrj9SG0GvdNEYX
         zRqa0PWeOhqjBEYp/gCRKfzC30bSd09rY7Zc47M6bAO26ouRD0qydm7lRou0yKsclxRZ
         S4dGgil+q1ioQ1jG46pvlSTzC7GBOaiP4PINYM+ixcd0qNEhJn0CBcz2ueLYKKbt8pUr
         Kbxw8i62w16mNAJ66WuIgiW5yZI8URirrATQdtoEekeAGLU79r9tgEwvEJoVUEgylySL
         eFfg==
X-Forwarded-Encrypted: i=1; AL+hErFRtIJqY6cssXIHkT7iKcJHaUx62yOqLyatqtbdbVrEBCpFXhvGulXqIV/2OcdDmDmm+N65RRVsDwAr@vger.kernel.org
X-Gm-Message-State: APuU4Z/Si/ON8kUzgRy9xBSPKx8Lf4WPjMvBaTVnyOuA3TAFtg/q27W/
	F5kCjwhF2eeKPr6RtgyItQ5UKen/Y7BE1jon1FnZfXB4znOGUV4y36gGh1qyuzDvXpPUEAhzWLc
	Va2bkmDrsI0C9lYccsXUsUyt642X1BoPaQNvaxWs/p27gL7w9qG2E99qyuDLkiN/f
X-Gm-Gg: AZFdTZd8jwxnEqJzQZyikVKzTi11Jgz345acjEoQG3wymHj/GvAQbHdc7y9NjecqF0B
	hLeUqowtTauaDzjFzXlUDDNUuZHhxNunG26HJe+qqM5TyXdTL7sCPHgVBVA7un/MCGnuXh2KRxv
	UVjXXVkCnDRy6Dyxt/He13l3Yr1stzMLTSSEFTUSESszIU+8x0kTaQZxR2rwnsF5OYCUlRYh6N4
	3RLzSVN5uIk+qxLf72X2bjwtY1zQ/kYipAqS4xFqZrO5YDCJrRQxVVCdlkt0ufRQ7HnU1CaQoXb
	1ourpBjDq2chAn55RuEoG3HQFPFW+uehGNt0/oqUUyGU+aAduq6lK/qHZyZq159sPo4QCQloHt+
	YcqJdl+KrgLKC7BvI191B98Vqa/GPdI4kuBC9rW/CuZv1fhS4UCglb58s9qtI9dYDO1LHUFc=
X-Received: by 2002:a05:620a:2e3:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94aef1bfbd3mr2249344485a.1.1797332169090;
        Tue, 15 Dec 2026 02:56:09 -0800 (PST)
X-Received: by 2002:a05:620a:2e3:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94aef1bfbd3mr2249342485a.1.1797332168692;
        Tue, 15 Dec 2026 02:56:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28470sm557320a12.19.2026.12.15.02.56.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:56:07 -0800 (PST)
Message-ID: <a2a1279e-9ee3-439c-860d-8d46d3596342@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:56:05 +0100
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
Subject: Re: [PATCH v5 1/3] arm64: dts: qcom: talos: add ethernet controller
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-1-9866182bb24d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-1-9866182bb24d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX/RZy349mNIMy
 Y1EFOYnVtjx8SzPJwDIrBUGCDGtB6gEvOZnnWrXIZEcfQ7STnyRzOUkeICtO3gRsKp+PFpMGYjs
 UbqbeCGensApabQKIF8bp9Mhv9vKYeI=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b211cca cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=EuTBLmSbXJQZNHQ0zrEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: aLMxHWY1c0lkTCr2CeqLe_Hwi4BbSiE4
X-Proofpoint-GUID: aLMxHWY1c0lkTCr2CeqLe_Hwi4BbSiE4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX22QfmPWTvqy5
 YNvkx7pqmbPbsnPH2th8Fr12QzeTd9WIONdFNA2v/fxLM3gg/0huJyvTuB5v634shkgua4g2+Xq
 hhHD9ZoJeHrm09lmcYXWPMdlefm7VfaQX12rXM4ZIyq+5JD73/WHJghOfpbkAl9UPI3aXwuH/Z4
 bXojoX9okN2jU8FTaAeaFVG93WgE6pHpMBx7EYnbdRy7HGgj6nCsomv1NZhoHgUO5kZ4D5xOATx
 QXQd7bIpZCCK4LzLaSoVSL1hEyuC5Vc6bZLM00UDNHjzJwjz5gouotPi9HisN406rbQg2007ArS
 XO4XPZ+vaQgrHZuuahL/2O3MP0hQ20ehLlVqyWoBpQsCQNOBVfJQ6XyNF0gdt1upoEBbp3iyUrD
 Sp0XqZvTMZk35/WkC7JrrS/21fMyeWThfTSxBTtxXtzGtIzjFJKsk/MgWb+/OMtQdDLpncqE2/K
 AH4/cthesiI6/RO3/5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150043

On 12/15/26 7:23 AM, Mohd Ayaan Anwar wrote:
> From: Yijie Yang <quic_yijiyang@quicinc.com>
> 
> Add the Ethernet controller node for the Talos SoC, along with its RGMII
> pin configuration.
> 
> Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Changes since v4:
>  - Rebased onto talos.dtsi.
>  - Moved over the common pinctrl and MTL queue setup to talos.dtsi.
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
