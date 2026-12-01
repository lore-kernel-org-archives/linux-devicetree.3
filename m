Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120160;
	b=S3NxU+eo3Ptm+IotwdYe56tsdf09ZqnZzQ0zivCy7mRIxY8OH6b3Oqxgnm0Odj61q5vr
	 Sx0ZGBGDQ82R/o7iy2SjK7WN5jYnXangbyxGpSkJsZccMh3L0q8kmHo4aybtb+9oXWADp
	 hiDSIdzs1dDJjJIuwJbi/rIuaSxHztvAskgcoZTamM8XMBlqqE4faqHAYzRIghq1KODoU
	 2dSNsOoyHyjqakl63RxyLzWSjEkYGC2B3IcCTFFG4tl74L3CrL32Bq91uMySE9LXxitxs
	 DS/KoS1HpquY3lsuXHErtnmQ1j21L1zqWVNtIMQ0HEHZwOlFQqKaVps0htJQYPvGUZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=;
	b=1U5Iy6jHTe4dMkf5gcj22Tegmz/o4IN3sEk8KZXBXSWl+hUNddb+Fbp/cOyKAqSPVrBP
	 wwn6Y0YaXS9EJEmBIQkhqkCyW0S5rFjrj4ojQ7YnCHLnCAO+d/Op/HAunYejivwAmhe1S
	 ktND4ctc3l0qoa6fcmduaRmXwXnlJ7RYKCqDZYEekDDDf4cBmIejN229bgwCgtaOAoJGV
	 X7um8bUuOmoko7GJv8jVfQ43rwY7pG6vfug6rFmBmdNuLUo/PzxP90E9pTzd3hGsHcaoC
	 neEfbS9KfYz92kOjlY8aNzQC7PT+EwltI+hewcv0h+VUtO1XHK3YPG2G14F+Bh72B+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3RAvRIK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNRNSqz9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C4B606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 10:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3RAvRIK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNRNSqz9
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B19Fevx4156792
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 10:15:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=; b=F3RAvRIKMNaPAroL
	0PdbOJXYL6cadE2mlfKPDvKmYwmtgDUph9DMOlwB9/0SNCYD4pVTEicrlb/7L/gq
	xpBSJTOSHcALMs4hf6Px4pzsng+M3Jbv3RMPcZ5GLHh58gHFMDSh6VaSaDueFKcY
	+qOeLQ3KHG3bORZnj2DRW+bA5w/NIU8DX8/T18ndLs+tEa1d6ZnFSrLv4yJYAdD4
	7bG/TuhybpG7a7tkBT6tRMFBF73Dyle/hnuTEWGLOVtoys4j9ASxhA7DfnwZGr2a
	+jMh7aU9GVWhMrzC5k4/ML1FNlt0Y9feqJ802DLoioGL0iVV6mbjf33tYyXvmV8h
	wYFPYg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts1g6p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 10:15:59 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5edfa7703ffso603107e0c.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 02:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796120158; x=1796724958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=;
        b=PNRNSqz9pB1VAorz/q84uNfxFLJvIdwNA+lt9sH5YCQ7gz5ARpS8bJOVFEvo6qpTBF
         no4l/j635WYSMDG5Hq9Y/D2yba5OqYYdZxvornN5rlBFM8DC1rZbolAv4op1yZ6uDl1S
         uuduoQI18S36xL1pwwO9BCjZZuNxkn7dgBx9gtLfwoquyhAfeuIqvJolpYOOn1smDAjH
         /zTG1tG5zjO7HzjIg3Nd1S9/8LATWLLIUMnfph0rja+K6+4DqwNU3B9Akvs6prAFf9p8
         9Yr8+OA6d6fbgmIpO5iI2kBWtm/a/QGC14oJQgwlyULBmXoggKaoZWH9IceakNijz6Kv
         NQ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120158; x=1796724958;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=;
        b=rykK/tGSFbGuqN7CtUlRUhPjeDdGjT2C8NJpcjr2hRFPlOUB6vM8JH2xgiGoqgjBcL
         qnuxeFxEgDZa45Ettw3psT+e4BhFxQHznFvxigtflOqcwRBbtLWsfdJgH0EoWSfGoS8X
         eyCRNmyHwsJfUqsHVSUDmmNBXtW09mdbqKkJOuqk861fygi+zDTeDQVWrRKOMMLX+j+t
         JDf9s1kZH5XfghVbd2jQZXJgkn204CNUmgN1P5kKEfHdVud4UAtpGLRfep+i5ksg9id4
         tgLrDNRCrKepOiYSEOCrkoiaB1mCDQacyJbSxkMKuqXChSFHTKGBQM+jCoxRtvh9t/Hx
         8n+A==
X-Forwarded-Encrypted: i=1; AL+hErGxTbx++wDpQUha/rv+HI3p2d7ekPYJ80Lyk4eD3A7QsBW4TpBxqNX8/4/uprodlVdMLV5KD/+S42oZ@vger.kernel.org
X-Gm-Message-State: APuU4Z9rYw5Ke2thIb8RdYZizItP3MWZre51yNOrFNCRAgRrxaX0Uasl
	tezLINw/psRfVDpTvT/x6u8M4VxpkpE6HaWczjZJZ5Zbf+D9BkTUv5KwdbyJPNoSe8OxjdL+bJ8
	rOgTagQt1SLzMZsP4q9hYMNVwAQWCZJmRkrmbfWTfFtSYM9cnit+udaHZkPmCkVuA
X-Gm-Gg: AZFdTZfq8pZbP1bmU3h19kg57JtIM7T8sm+JWfNln4vekIrPP9aJiSwphhBOUWy8o6S
	U6Cg/KPNrmtMBWP93t2K+mxBXeYey0X/G36Yfd0W7459K/H2vu2E3untXTqI+9hbX+09N/t8WdD
	in4KZVgIaOEn9H1aDnEKtIqmHUPmnjV4dchXausHekWm8GwOu+LqXNQnorvYQVDAWtWwaLhYvwB
	B1vjbawCA2qy1sehUedAOqZLB0v+N7TIgzymtzRx7pG9pUipSxShcEOdyjVyVhcVM4JGAtRl7zq
	rUiCFE/W0Gex+X9VJEcL6unC3PmGnCbKpUIuE15W7NoI3B59rsidqTdV7+4ZQ2p0I52YMMZ3teg
	j1zJvaVAWtru0Is/NkmvKcdG6lI9GY+zZQ8o3l+vvWX+a8chF1SL1uXHsdLyqPp59NDG5aA==
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32496154e0c.1.1796120158240;
        Tue, 01 Dec 2026 02:15:58 -0800 (PST)
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32496130e0c.1.1796120157710;
        Tue, 01 Dec 2026 02:15:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1b93a8efsm8307759a12.7.2026.12.01.02.15.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:15:56 -0800 (PST)
Message-ID: <e6a3b908-3387-4fe2-bfc6-f762ef8a9ca0@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:15:53 +0100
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
Subject: Re: [PATCH v15 3/8] thermal/qcom/lmh: Switch to match data for SoC
 CPU-to-node mappings
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261116-sm7250-v15-0-6acbb232fef8@gmail.com>
 <20261116-sm7250-v15-3-6acbb232fef8@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-sm7250-v15-3-6acbb232fef8@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfXyuCAVD17/6fK
 HVBZm68o5/qokwOjufMbNv0pXisnYzUF0bRrYJtGGESTfOtoomi1wRJJoN6AhGkRl0pFE8SitFq
 IhQRPgLeiCeSh+Vvx1jHTxZwWc+Fj+xHZtkZTlr+bs9oUF9IMmQ7VbhZq9cXSOttB2MgyyzfhnH
 ZO69mLuEkjtm/aVHUR50e2AolBKzuS5PVur5yxJJOM7AChWs7c4qvVeGrhZ9TzQpf2J9j3e0Uyr
 UhANikzL0MpeSJBPDA8p7hPWDQLzs3lWo+97J8ECxciZJA4AsY3klmqigVnNXxjLIZNd+8Efy9C
 Rixe855BmiI0FFU6lI8h9HgbMVmzCmPFbY4XuY7S5e0WdN3TQmUErbssTiXs+ZuLFCeDRNoyXde
 Xx14DX3Llcu6ndSLGQPWxkhUhcRIDoYP4xTTAzL5KOcJFvBvVjea2TaQLUaPFR62o4rTdLwT8xI
 pdvoGWhpnQTIJLwB7eg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX7SCwQzZnR0RG
 JD9E4BmD4m9M6ksP7kQEs9GJbTaS8aZ595Epuvccwd0vVrGPb/KM6XgmCrg6eFXDzfgZTjlajOC
 Vv1ap6KvXk//Aa6yZaZJ3WrGU4ZPlI0=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e9e5f cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=IHLTdnNS0O4C5h_P0CcA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: eVfy8USHan6IhqXCXrndE5FFdT7dhjkx
X-Proofpoint-GUID: eVfy8USHan6IhqXCXrndE5FFdT7dhjkx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

On 11/16/26 6:33 AM, Sreeshankar K wrote:
> lmh_probe() hardcodes the mapping of logical CPU IDs to LMh
> hardware cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4
> maps to LMH_CLUSTER1_NODE_ID.
> 
> This assumption only holds true for 4+4 big.LITTLE architectures like
> SDM845 and SM8150. On platforms with asymmetric cluster layouts, such as
> the 6+2 topology on SM7250 where the big cluster starts at logical CPU 6,
> lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
> not register its interrupt domain, which in turn causes dependent drivers
> like qcom-cpufreq-hw to fail or indefinitely defer probing via fw_devlink.
> 
> Address this by introducing a SoC descriptor structure (struct qcom_lmh_soc_data)
> and an explicit mapping table (struct qcom_lmh_node_map) associated with of_device_id
> match data. This encapsulates both the algorithm enable flags and the CPU-to-node
> mappings per compatible string.

Please re-wrap the commit messages at 72 chars.

The struct names you mentioned in there don't match the diff.

[...]

> +struct lmh_soc_data {
> +	uintptr_t flags;

This should be an unsigned int, since we need to carry a bitmask
and no longer need to make sure that it's compatible with the
match table's .data (which is a voidptr)


> +	const struct lmh_soc_map *map;
> +	size_t num_nodes;
> +};
> +
> +static const struct lmh_soc_map sdm845_map[] = {
> +	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
> +	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
> +};

Let's do "cluster_cpu04_map" or something like this

Konrad
