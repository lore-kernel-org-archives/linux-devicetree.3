Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131297;
	b=IDqV8XXzJfVw6SPDXn2YZYZB8SkkS3N7zhzHs1gWtU1z+G4yrM54oU/yFHuuJJp8DQuf
	 2HgT1vYQmgWLaeZpOoQw+RhAt25QNMrELozqVw5QAEGOzqDxVKqrQqt+izp5v/qvBbhfg
	 NBtgZcmiZ9pOL458ssvn2nbHFsmPHeipSywaz+TKhxm3n39gI1HtxchP40vXDRgWrXOmZ
	 kN+HOH8xcbHdVpHsMr1fGESx2LOeiP4CQjtszaM43vm8we9jUEs9CrQcZew+peAkNq5VL
	 JViPYLQ6FD5HZs/t4okJp277LHXapumfs4sXR+DhxoRPZAaifANpSL2usuZ81KKqpzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
	b=2z98a14FDNN/c6EfYvsEx2L1ecBgZYuLp9DR30j7wzdPusEbsxDnjMSLb7fyUDNfGyvy
	 A99Vt4HWClr4ZqLrgB1z0bDsGxvdJHRvIOSiovsn0uJBwyVXJo0caLvgQKxsiGK7d27C0
	 rAKAtTABk0sDkeenUng00Z/qQqqe41cWyzux6EhnDnXvqglPaccj9pTykzCCeNFjnN7L1
	 ArnJVwmt6wZ36lZgaDIGIrR0RecncUM0J25wea7sXxrQAHXWHspVbkOP46X30Oi2U/p7b
	 MXwYe9f14CBAFlt6s4l7t0mu9dWhiqMtvBQmS43ys3X9FXv1tNUh5mCWYNl17eocY9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YxKr/csq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud5OqP+J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2303A606A32C
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2303A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YxKr/csq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud5OqP+J
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1cbu1722736
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 13:21:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=; b=YxKr/csq1ZpmjMRg
	8DZ18sGCb91+jKzGNftqOGaE/gwhI8sL23ESS23FrXshocBQlQPfzm9vHyZqKwtJ
	d8TIIOqe+uJaRnQRhb1cR+/5ezMMMbONMMbDXGuxYLUv+OWTJz/fG6xBIbJd443b
	rcB/JwAZmv3OhiECt6DQncL40yVn7new5EklTO+fmRZZbDA5Y+qhmGo53gY9ZiyC
	0XkAj9oI7KeFjbRxVILhzRM10P6PaCWSQJYTLhyvN/CfLELOKQbNO/A/YIrcwlV3
	1A/5PiZW+DNVdESVKXiAegq7sF8stLoJEYbOjkiVKF4KjQRbHyPVJVzkuByHsT4M
	rKBlHA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkfqe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:21:36 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5edfa7703ffso617789e0c.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131295; x=1796736095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
        b=Ud5OqP+JqvPvNa93X0gDb4qnW9TvuDiEc4grZGhls9Gxycfci6H1qdPgIpBP7HDQSv
         BOPHhUnI/nqMtZP2a5Rg+58PkeEk1V0WQgvBcnSWg+T4PNjj9hfy2BAwsA0xiPiJ8yzi
         AOaujaS+hczO/DQDnepZWVCH6BfREUSxiL+r+ULzWU8Rz6onVUbQqlVreNDBx/q9Rrb2
         m6B8QlgBQvK8tN4BcFBjogUxdpV/nOwskzC/VYaKgn3I3HH3lclybDXdtMicRgvwmXdX
         v1mtPqKFAdhWfugeIGDn1C4P6R46Gj1aawihltJ35gFXOVOhzGTZJi0TMj8zTXdnRzsW
         Dndw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131295; x=1796736095;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
        b=UPAstDzk5LXGsf07BvHO3e2Fs9kN/RpDsY9d0cbm31d2ZmijAXZUlX+Huwnub/YoHN
         gN5AGpY+NxtGDYGBp/zdqJz8cDJWt/M198PpCN+A7j9nFPv9VVyt53kag/O/HQ/RR8oA
         f0h2ojZqx0fAkU1P4RwcZ8AHnwLv3VZLTkGm8+GnAkb2jrLWPOcLrxKvtuGPiwK75Fvr
         skIcHY0pmMRtz78y5WY/u+mcvVgFnddBpQrjKrkJVldFzBJoxS/KErrFM3YzIPWYf06U
         8GEJpqHu9O2Y2S4wPT021EKfBZVr5TeLd0L345oesIIVttTxwvNCl0ju7aEd2WlLrBNt
         u+1A==
X-Forwarded-Encrypted: i=1; AL+hErF+PwmUptFeI/OIovq67rqWswmrQAdDdmRHbuDPCQk5wHGzyXnWo1DF9yVj2UZUGvqJ/4M6FwNi6IEC@vger.kernel.org
X-Gm-Message-State: APuU4Z/cfb6J6y/U+jHd+zVwvob2fxiPTBFLq2O7668N9xAcxXYt4LNl
	D47QOzTztHBa6v37IwWkp76doTxPWjILVzux+qsjfxJ88QZn0QNzowQ+LnXR3gyzov/erF/iP7u
	30EBy15sprt+b8PibLxX2yRWL6EfB0RArjidI7TEIQw9e5Tw8IfI2un9lCGhKSf4Y
X-Gm-Gg: AZFdTZevpk2MHusx+fM/v0tK+8NoU1R+mA3Oo58ejD3L2Eie5DzauVXe4yE2yqBvEY0
	2H8xuJq3z6NtrXfA9uKIIveqBYxPlJjXE3eRKA1teDmM9M8wqLciA2M4InwR4N1be0czvhaqeQ7
	CmHpAmscR7nnu0N0SkQDkbEl4McO45304RHW5nrDSAmPKVzEl+qdbaHIQyPmC1zJOdBVDFDr+6K
	XSOxafF09wXLKTAw4CmBuljEO4em9k2pp/nUGA7TSjo/RSbgxUTitpY+hLYHIZ+XHWsoHkY1e4Z
	b9FnbQI2J3LN1SOt6fm/t8/IcUg0/kKpBQCR6KuWGmluGeIawrlmMUSYmBJtQ9sSyyaH8FBiP2m
	56cnkj+PBf1wJ/pZ3XQpk4Hmqcn1PGlGSEjzDdl6AgK0+Oiim/82j//k+oBqLay2vQeSB1w==
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32975041e0c.1.1796131295281;
        Tue, 01 Dec 2026 05:21:35 -0800 (PST)
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32974963e0c.1.1796131294772;
        Tue, 01 Dec 2026 05:21:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0776edsm9409918e87.73.2026.12.01.05.21.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:21:33 -0800 (PST)
Message-ID: <d6ce195a-b384-418e-b1ac-df6f5d96ab26@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:21:30 +0100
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
Subject: Re: [PATCH v16 3/8] thermal/qcom/lmh: Switch to match data for SoC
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
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
 <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec9e0 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-0unf_D2tE5ZuV_aO3wA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXwCmLEGXOcuNO
 LsNFu1Dn1dGoCUktb2Jj8irpXZbqkfAHfB9wUml1wVJi88kYG3GVgb1U/qoOOB6EJ8PXgTVGOPw
 v9o+8l5FdPKX1ST10qxxg/2FxepNhUs=
X-Proofpoint-GUID: F3o-pJiuc9RzyW8rKg5_tA7dOvYaluW2
X-Proofpoint-ORIG-GUID: F3o-pJiuc9RzyW8rKg5_tA7dOvYaluW2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX7/Nza0HyDWAN
 A2zeM1bI6qNSLjiOR5Z5U2+a14GMtptT8MtW755UX/6onZXbjCn9ajsa3BUNWsJMXAXIZJ42jbW
 NaUBjvbXZvqFjktYnvkMa0pHzBCvcI+Nz9EQbZLxuaOMqCKOJCLxr+kJqFF88GtKXsGVkn2/T8c
 rPAGF48Jji01NDAdEb3+f56onyCJDb6Wx7ZF+rNFMHXMX8nytD1X3Eb8BzyBmCX5Lmp+Kk+/ouE
 6DgvoBxjfNMhFTlWCqehuqmls6DuFJ8G0UUAMPnEKVFbCYgOwJATEGRI80qBRlTMFMYbERrkQ7u
 xJwNKAP45AumqYJf67bukk55dDGXwdABLti8CaLxlsPcNEqOMQjqnVuusHJ2M4PO2QoayMbt2XY
 GqmC3WNX+vYKrSXx9d742DhoPVJrxwRJ1A3ov3JCbtZ3veFS+ne0uTEGhuCgNEJIZxUwus03cli
 +xZwCqM6/5Ggg/KHvMw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010053

On 12/1/26 1:37 PM, Sreeshankar K wrote:
> lmh_probe() hardcodes the mapping of logical CPU IDs to LMh hardware
> cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4 maps to
> LMH_CLUSTER1_NODE_ID.
> 
> This assumption only holds true for 4+4 big.LITTLE architectures like
> SDM845 and SM8150. On platforms with asymmetric cluster layouts, such
> as the 6+2 topology on SM7250 where the big cluster starts at CPU 6,
> lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
> not register its interrupt domain, which in turn causes dependent
> drivers like qcom-cpufreq-hw to fail or indefinitely defer probing via
> fw_devlink.
> 
> Address this by introducing an SoC descriptor structure (struct
> lmh_soc_data) and an explicit mapping table (struct lmh_soc_map)
> associated with of_device_id match data. This encapsulates both the
> algorithm enable flags and the CPU-to-node mappings per compatible
> string.
> 
> Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
