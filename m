Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321031;
	b=iaERUD1Y5GGR5O0cTUy1nTS01WE3cuSOdalApVMP5awtoxchg03fqaOpeNLWZ2X+cNey
	 H6u0OxKY7/3SoJJvfGhCkPmRfAHjFiqbz0adXl0HIYzAtxkCmg05Iq2KvNdUHsXFJFTW3
	 i7KmcXwe60KUXHKpjhta7sessu8ri92w+KTw0umXlwXGdub6kUQNCbu31Qf9qODJe5M+T
	 2mzxuRdpdNshbech2Z09pNyHJClp0V5e7ODJ+1YG9E52HmOYyBx4J+jswc2DvOO6eQ0y1
	 M+YkTDM2KBJRkUn5B3uWZIxEtikEm9NvrVgDmh39YQN5DSpMjT9QQn1JarDHzwplQQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1RMnYOYmXkKNmPsTCCquoVk3JMc/yycd5e8qovA4jdA=;
	b=LdBFsF0VIYCk+Vpl3TEN8BlMlydfbUivjWa85qKu23qBn5efo9nSVW+d488lkPU7kEmZ
	 8cDcjwC1JgTplfgdo/kORPH0Nm9e/QYqmiR80ofz7FL0shJygLglpBjVhwQb4YNaIbvsC
	 943iOdJ1D37yAQlhwLU8RxKHMMszPUBpfbkCRAzyVTjPYXeJ64hUBYe9kCcrfWl8ymk28
	 6eAsvceMYIy9EtqOv3YKqAvTnUb1ph/WnyLu6xhvQ7H/+bZZr6xlkSmfn0iMbj2jiYCu9
	 T6oJU3UuwM1UCnRo/esOU8tgGYSfKCN6dRZeP2axTEy3s3jXGN6ixTB1nmf5wulH78Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c1LA40JR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVuynZmE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5D6606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A5D6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c1LA40JR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVuynZmE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GJ4D3215594
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:50:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1RMnYOYmXkKNmPsTCCquoVk3JMc/yycd5e8qovA4jdA=; b=c1LA40JRv6p1HYvU
	UcsUf3gK8kbcfMz7rtRGzjd5tsQI2vtTLf7KyNJYcwOX5U2XMYyM4vr9BvxeI0x5
	ci7tTDMqBIA6cpEEBPfADjGy59Y4K0qMrg3MWUarVcURLBNtGXZ5v/empb6XnKgz
	H353mtYjGCNZnqEkCj7C6MGl6mq1ZBL+mqUPekFqjTElLC8XOH3bv7MunQ57iQ9q
	fsyY3wICiFgls8qtgFlnctiNQ0TeDr/woK0yTB3o/uRaxr2w1YePmIEzmEB00jQ6
	NyFRobNarAE8FvHKIPjcO/F/m2/1IZz3g/ToYPtswyEcqZBW4I8k9vkJ/8WJ86eq
	wFf5rg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gt0f5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:50:29 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso474113a91.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321029; x=1797925829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RMnYOYmXkKNmPsTCCquoVk3JMc/yycd5e8qovA4jdA=;
        b=iVuynZmEd9lTe/rEWnPdoLB/ey/tsEaIqARKd0Q4lsC7/ULSRcq+NiHfvVkJf5LsK9
         n6MQkI5dmBmYNNkAqklifZKOiaul4oe83O0Sv5nFdGxtxukkPbLxvqk2qHKWkygQJtxe
         ATzFEheQnp3yLYyBUhK56/bACInDgLWvAIpwJM7tgLLdcutcOgJcq+VjaETisYR8NKlM
         oRbS1a+7YlNYbhOI0Ohav1Ch8J3sMBc6NZyeYI0ya2SrHz6zAAMEvUIKYwMmO10C5jvd
         33AXJ4/1TBIxGLOtTMKR5B7mDmy6W/+G/wT3Tl3d45CY2P7bI4HPQ+BrJ9KMJx17dWSY
         +v7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321029; x=1797925829;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RMnYOYmXkKNmPsTCCquoVk3JMc/yycd5e8qovA4jdA=;
        b=xXDyQ9j6C8jDxfEZYU9nIwpOtcBGfDNVWmH307vo7odNjDSoaM73Gz3KR3IuSZD6aL
         CtbINpCnaM2qvoa7jnOeuQsJA5EZN5QOe3XafDTytuUSXWsqmoym184ImS82uVNeIcSW
         rGVYAmQqfdBWgrUOAeRO4trKgweLtCuvSOovaDnhellrXSbdPBjWIwVTbBhhWEx3hxCu
         Ga2HAUuR3F3vybDnCdPu/moM33H3s9m3gXBy4BsXtnwp9glI4w057tkUvNgHO4qC4okl
         xZGWTg5UibPoZ9FmJhrYS/+IB46YlIDBiVzJOw8TLkP3BOFYVUlymrrx5NSBQ9wgxtfY
         Txhw==
X-Forwarded-Encrypted: i=1; AL+hErHGoEA6iW3kZMsDRRRHhaWTBt4InbcOf07TeCgzQLacO/KupeZAJl2v9tqoQCTdurPjl0ab2BtvD5Ac@vger.kernel.org
X-Gm-Message-State: AB4q+uEQBhQU2oZMK0u73C7sayZ72gE7aPLMThDYszlN8MwHCqShK1+r
	xu/z6Tvpg2ALOgs7rcsDcifMwiTef5C0jgfjySWW6Mbuwb+n2D8YBHEDp3Z9bP3vQhlDSEcm3eo
	79C5up7eqqX1t1xOg3YGr8jMQGu+VTPXn5q3Tz04Fr1EvCZ6pcjN1h5DJYreg+rVE
X-Gm-Gg: AZFdTZcdVhwLMsZ9wE7RLfT3LuhuUo35HIuYLDUcQg/Xux4HKe8oizIzQEoM9KdJctA
	BFW8xwH5FMagvyITwnw4vpLbXJX+JHwCrNVw5lumdAysvrx5rCtBybWsOi5e8i2MUzI5ShUYnOp
	tKgLukm9iCUfMV51Bo5pC5J5FyWW46ZMmffr6vZ+HM0EDVzCqigt2VlDcls/nUEaqFeb/SehwUo
	JBYHdbxB/oUkPK+Kl2wNlZfde/bL8SpeQBq+jMMDAQV+LSO+LpzH3Upgp+auTN7I02CEj6WRpJV
	6xlrBn3JjTCetPzl//60eH0g5byRz0NiZxZUF0wWYCCu35KeN8c9QxWtMVdSL+7Bf2Y/Fdc1jAm
	axGM3CHJRkhZLpZKaPoDoLtl+dZKhdqkpruRavVksbAEeuf9iRV5BrprHU9suYqSoIZDXw8tJLg
	0/rrVlxEitT8qa
X-Received: by 2002:a17:90a:d00c:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b8ea02ca79mr6580754a91.39.1797321029051;
        Mon, 14 Dec 2026 23:50:29 -0800 (PST)
X-Received: by 2002:a17:90a:d00c:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b8ea02ca79mr6580738a91.39.1797321028523;
        Mon, 14 Dec 2026 23:50:28 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93074d5e0sm1743849a91.2.2026.12.14.23.50.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:50:28 -0800 (PST)
Message-ID: <176dabd5-271f-414b-93be-df534305101d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:24 +0530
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
Subject: Re: [PATCH 11/14] arm64: dts: qcom: sdm660: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX8s73+pqXe2Q6
 3bJco4pA8H4bgUEVQsUA/A5BlMstJwBPW/x+Cu4VnssKjBLuPH7yMzu+YbMbkwNxQQklrT0IsWM
 Gb+6CUPZAUbHcDaSrMgMGbQGEFIJrWA=
X-Proofpoint-ORIG-GUID: OueTr_XDISjK1dxGkCSbq6ttLGhJ1f-H
X-Proofpoint-GUID: OueTr_XDISjK1dxGkCSbq6ttLGhJ1f-H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXxG77kRYOe6Jc
 Ll/JE8mqi7gAFQmkFA2feUVd4BK28DDz6dVuCdQuNEG5IpZWooKo4sSizjmC86G4VqpydB2Evul
 hxywrRBmRA2gvsdXKZWlOXrjTCDRzKDWBAU6pxnpCAbX9X7PbLLP0jT7r1sGcl2WVAk3GuuGMIu
 dAVUmqArQ3w3UDSTnDDD9KF5hpth8yAY7FFtIy25kD1WLhWpbQoeVc6xt98DyxcrB2anXfXF5sQ
 AdCN0BroULtHzgKT1VV+/aaLKQ3IcDtMBZ2WKpkV4inoOC3FP+W6xyYMNyFfpqA4/hebere8bbg
 TeGxChtSwdsUWnoZux0B3w5mfpAM+WXXyeVGbtzbY0w+UxAB2f7pdBBVWrXcGI/H85dNiHd4G9P
 FnwiEM03hauXYSwWHyzJpPzhOV7tv1pGHJdKnxZXUNntCKZwk0pbFm49v+La0j5AqU2/Ln8ju9X
 k9WnYFd4O53G1ym3CIA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20f145 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 708ab9d3bc5b ("arm64: dts: qcom: sdm660: set cdsp compute-cbs' regs properly")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
