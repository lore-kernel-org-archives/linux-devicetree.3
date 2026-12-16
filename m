Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416562;
	b=4TX0kGqsKPN2wWN+LCtihF/2t1OQlG+00uBQPVq9CA9zPxl6HxjsFU6N+jQFQA4ootA+
	 rKd7mp6dEtvnQkTNucep6z31zalgRMKLaDn3Yo011MAReVez81mCpLAgjxx0ChoqSZgNu
	 gqejjUOEbjAEaGN+Zg7Bx+uRHZbVKr9Re/3WuoMLqxSzIi8Z6gTUlIpYQF9n4oGAAyBGI
	 ERO7JhHvPL5twjT6ALvUMRdVBrHNyu9SVyyTKBF8Dgk939q3mY//HX2vzWMH6CZduD+Sz
	 pF8XtRiv0fvP3AJmuqsm/i0c/c0WxzMeVwOMOOf3xT8gQCB89CswhDRBtldUjwSp0FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
	b=qcvyD/tRu6MSSw9SXhfmRRrVBzqTvSCDU10pzHCXlUQVAPpeg0QCRIWliZxtdVaNYvHP
	 Bd0q94Gp/SFpL2RmqJ/swe65557iKGqJepyn5QyVV/+jJsLT9THVWZUpWGffHV0QGJ0ts
	 gMwVXN/vvJ8XtDL+yxciRBnQIBTlUrZBR3/4fHnJQ7ZYdLhc9H7p/IqyxQNXSP3D772Rb
	 SLWZ1aHjbwR1nuHd0+TaAjiu1lMsYz5rRuyUf4hm+KPcszRomZL1/MMCjJ8x1rE1OqkMp
	 ssfWILKSAvsoZGk7D8FCxVWVpt6vJp79xJuP6qRjndT/3AVjA0oWV2jaz05/dT1b7OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRRaVz4S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuoyEMJs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66051606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66051606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRRaVz4S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuoyEMJs
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8aStp2966282
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:22:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=; b=nRRaVz4SYdQq519n
	obuc32avrjscL5B9Tny3vBA/8s6GaIYCgG12gguZqbx9mlOjAOoydPxYCLrNs9Sm
	EhLw+lHNywv8j6dgRRaWxYLqgT9eR3Dl3ETmsG1/kp2PkKs2eyof7y+a2gxqkAxe
	pzgK/f2fYOuRAy/opmghRzJXqhEjvM52NPASaEPx4g+2zDb/wnB3uFfZu/QNFrM5
	fykbhcfX2+VHbWUMxJJYo/q6LsB8eoaJkoVoCjQx30JURG28Sb+0Tviof6fsBT0i
	0mZhnABO+rpCC2p1v1GS5NoZcWoN6/eTpkB9GxWDr54CciobFp9AHqhARF3yOZ6r
	Vi5fRQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a8g15-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:22:41 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9243e09e167so720026d6.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416561; x=1798021361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
        b=WuoyEMJsvfAAa/TAbebVF7ZVtllW3MGlBqf+YS6xWJedNvaaDC3qVg92Xu8vP2L3qy
         ZuqsBYzJP124/A4O6Sf/q4JykqqUXaz3/s5E6jkZQVmCuCko2FFIuQdpVDtLmusSHq6P
         LoICywvdIfXySZMzL4E1n5Ljj+3Ymb8Twp4LuxqF/sazuOISe0WaRV1FuL+nsaQbsDSC
         0bA8KTdxoTq/PYyFbXebtX/OVxf0KONwT/nFpXonpUJXfb1h4+5rB83fHOtS+gZtnhW3
         nwxptlezbQ4NMdabX7WN6hFpLjdSeiOMQoLAqFfaNzp6ocGvWqqwkGmKDwI5xnBMLPkE
         oong==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416561; x=1798021361;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
        b=fa7/Tp8kWF6jzzYYC3UnoSxfX4GR54l3aVratKyaLB5/jr1jgFERbwfGHHuOyg1PFq
         yNnz701qfjXd6VGXLR8Si5UAju7bmfBhhwjGcMURStUD65vtjJ7fj6KMOYF2J7g6/9sZ
         NRpz3xcV29XVM3/RDYStagRLHyA0x0LlDoNWbx1YiqIoulxvTS2CoL/boJ9oCdLof6jd
         r39AiQZIDIZMrwztUHDyog+XOvhvY0DSN+TP85dqVeiRmvN6OA7RCnb/cQJA3Ritef1v
         NJzw4AwPywpeBtwCdWTQJFUNEILIHNaibgZhWnYvVu0Xl6P70nyzmglTQnrvC+TgMrHX
         12cg==
X-Forwarded-Encrypted: i=1; AL+hErFXLIGeKfOBhdWkWFQtTH91/NUXnaoxDiNrb13DyxJdg2zboQmXI4qvxE/bBhWm65jKR/9QEiz8oG2B@vger.kernel.org
X-Gm-Message-State: AB4q+uHfodlzdtiRCQAEM+SBa59w2zoegX1iKWsCPkYoVEqS2Yp2yCAO
	tn6JluTLHCJaLHw1TbN5V6JSLswSL95b+7BPVjkO3I1sD8zfNWqaPHNE4uu819EOfIBk1+8TQYI
	cKSi4q9kwQ5CRe52g3LRhy1Hd4PP1KHWZDPpLI9Kp7rrP4fva7pLYmVYU5zW1cayNK4NHeyJv
X-Gm-Gg: AZFdTZcXamQeisrNgPRTXcgBLmWfctgvxsrDURZmB0m6qqJXX3HqCWwT+R3Iiec461l
	rc61gFF9SJXMG77rn6S3x6Ae2ZD4tSP9xHDwCjI/DI3c/DqB8KxlAzg7g5LUY1zpXuwg2fh0oT9
	TREoC8WFnEmxx+Ec8eM0XhJ3zddKcnKXFX8MP1OOt3d2FweF9+ya7MrJQm5EnjcELznaHG2nqeO
	QLP3i9xqWsCTHRk7+4ruDb+yProeZ08MqEeaPDctvKYIyMOlcroA7Y9eFsiZXUwZfPJwhqFQBgD
	iH8Ge18G6lsNtRiyEKf0CSpLvo3rjuFWJdis3jKTS3a2UFgozZIwdwtrIm2orjXBrQkqSGQNH1u
	2tvQWwXbel7/A6b4i4RujFM4HAz//f9JqyQrrgAZ40ZeDveDMfD31GaqZCxpQVr5fYS56ax96nc
	a2jxJT8Q==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr52674901cf.2.1797416560549;
        Wed, 16 Dec 2026 02:22:40 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr52674691cf.2.1797416560117;
        Wed, 16 Dec 2026 02:22:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf3ccsm65043966b.56.2026.12.16.02.22.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:22:39 -0800 (PST)
Message-ID: <645751ed-7104-439f-8e01-5d7fc382a829@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:22:35 +0100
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
Subject: Re: [PATCH v3 16/16] arm64: dts: qcom: sdm630: add IPA node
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
        Abel Vesa <abelvesa@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b226671 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=hZJ-lWvpJyOj25JA5RoA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: IB0V5cNFrUrTwacjXlQkrt3BrCQJOrxK
X-Proofpoint-GUID: IB0V5cNFrUrTwacjXlQkrt3BrCQJOrxK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX9nu+uGUHYonN
 R8w2Zh1WEki/UrTF6n1ijKnsJ7tCJfWhi5HcnAwWdHzjRELngYRR1w0REak2HdJceMyecI0dINn
 2+8ydJnTBFm4x4zkqYWDg6GZQtjxRns=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX3KadeDIN8nzu
 9SK5j1Rr6cGsJeo/0eNUJHcuVWHyyuplNwDcjuLYXgkm3uW8imTl1b3ukZEVlGI1yH6rmBSNKxf
 U8Zk9BGNuUYPcr+WzeBiAHz88ohl4PN2oRzdNj6lpNrFFj3ZLg59up1n6UQllA8jiTWxXxzkapj
 yzwR7nJPETj4ZTFzipD00+WwALWz9zi50nqA0uYLcl7PiqAnzULN4JtiY3Q8a0Y7I/Im7IwcagA
 xLDd1Ht7n6oq0jjda8BlGZqeOm1xrlK7u5FK6K1FP/FlibFsehb77hfVTKWjYT6b9zm2k54ZfAe
 dDLmT40lm4uSPNmCyc8SlYmqYns0ywqa4cv7GB0+13KOrLx0TalmD1JuBneAI0598VHCBSUqdLz
 mHuCXiLg8T7HkcGQ/KE21X2WCw/msJKoXnLW59QqlnbVERnWnDLlT04JD5xWo+3Zh77a2oZw6yT
 9yLzQ2Zh5jjHauqbO/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On 12/13/26 8:14 PM, Nickolay Goppen wrote:
> Describe the IPA v2.6L node on SDM630, including its register and
> shared-memory regions, IPA interrupt, clocks, interconnects, and the
> four AP BAM pipes, plus the IPA BAM DMA controller node.
> 
> The ipa_bam node shares the IPA core clock (RPM_SMD_IPA_CLK), as the
> vendor DT does for the BAM within the IPA block.  Because bam_dma
> holds the clock prepare across runtime suspend (clk_disable is a
> no-op for SMD RPM clocks), the IPA clock stays voted while the BAM
> driver is probed; this is a power tradeoff of the two-driver split
> and does not affect IPA runtime-suspend correctness.
> 
> Both nodes default to status = "disabled", as other Qualcomm SoC dtsi
> files do; boards that use IPA enable them.
> 
> The IPA node declares a memory-region pointing at a reserved-memory
> node with an iommu-addresses property.  This reserves the IOVA range
> of the IPA v2.x system table window (0xfd900000, 1 MiB) in the IOMMU
> DMA allocator: the driver maps the window directly at that IOVA, and
> without the reservation the allocator could hand out an overlapping
> IOVA and the mapping would fail.

What's the reason for this?

Overall, the patch still has the general 'midway through LLM
development' smell, please keep all of the notes and comments in
your fork


[...]

> +			interconnects = <&a2noc MASTER_IPA &bimc SLAVE_EBI>,
> +					<&a2noc MASTER_IPA &snoc SLAVE_IMEM>,
> +					<&gnoc MASTER_APSS_PROC &snoc SLAVE_IPA>;
> +			interconnect-names = "memory", "imem", "config";

In general, one item a line please

Konrad
