Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032315;
	b=Cz0eO9xmtLFb0wWjo4LSc7u3TiC8ycjFyEK8s3w/o/VNOCViPMA3hNd698DMMKv2ioS9
	 r3+gaaRAqChmGdbl2q+4+KgwwL4T6H628VmBrP5BgK8krSRIusKqk8fZdzKSgMEPO5Bzw
	 Mys86Z0JO87xyHX8RNpPD/Cg2lEmKi8tPxHsnaVPkPbfKB8XXX+4xakw1pt7gVOEbgK8z
	 UPpFTPt9eUM761WN0nWzp60ZrWxMTJFej/cUCGohrw3UZrYdeO5cX5fnUGZ9KmMyJ+yVc
	 JiBx6amOYi6pKgPw6cchMoP9g+DTRclO/RmmC9Y4/3a6sGBqNSYLBpfiLiJHIwenB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=;
	b=Euk4cGJAde28jvgGDWIZpdERPyb1H5bEpteeTMWqpgRQq9DPU2SHVpajYQC3nGhRBCkf
	 MM6FovX0eAJlUds39qXv0NsOzrbXi08GzXRGzeUjxqh0Fs9S75g6ZGFzxnzEhNFtvVZur
	 WA+t+SDI1UxTJAQ7hm0xP5MjsaecPIK/hLPdF7FIxaGj67ym+5IesVStHNScPm6OPZCG1
	 UnYV8BGytOkExHqZO7s4dsMlSOSe05UOEAwES1fWo2Q4SRL9jfeHer+nu4GO0yrmvHd52
	 6FmpKRKnhbplF0tWjKhiyI/f84k1r7BOWByF9sKE8K6bGdeucN69HzXwBlN2fxjh73g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNQAPTO6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXbkHWZr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0604606A33E
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0604606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNQAPTO6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXbkHWZr
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2Mv3018036
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=; b=hNQAPTO60Yz076sM
	qPu4Vx6SROkb2eWFNBM7cEK92y01vZsy+YiWi+lCyxl9EQUVWYy7B0XUMi9lKA4O
	gYZRUJbF9rA4ITgaKUAflSaO+GlctQWT/VAgNab4smVkeuuUWi3dKXOzoI864gWW
	nkTXvbu2ynEmCDB3hbog9Ucmoq4Rd5ddYVwW2+Uyzisp/Gee1O4zkclhRpF2QKZi
	ChugSj4FxnOfo5qWj+GkONSsJONmOWiRNrtnKIMskDe6KjeTd51QaYSoCnL7ey4p
	Tkjxdyh9JJgP5LenPyJt/2AaODOQSEpd5UQCL1BJuychK0EGa2+CzDkg0Xp0FxyE
	/PGKsQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph250-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:53 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94964828890so94805885a.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032313; x=1796637113; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=;
        b=DXbkHWZr+L1XsTRB4MzjxlwwgyMrxHqfvd4apV3i6qHgjCcH1/o9MUidUpkifyo3Me
         ebsAMacGxbt//GlWa6PDc/cKWG5qsJQ/eYbn/EAofjJXOajeqyJ9xjDl4xORaEd7qu+a
         ugJPUcmOpXAubKIfp2bkcsV1+dpZLrh4KVQ80h5mOD13QZA2dDJbZYdXu+OxlpaG3ktk
         GQqaS+OWa3dYG/eDYoTKA86/BSrzGxnyu8rxpfGAgcCpfcHVpe+9t16lGctHrJUFA8DO
         V3f1EYN4nF4sfe2EzA5dLkS4AW3ACdBqE/70fALIgnsS1Nvt7ILLo0cDygEBZ6KKlagW
         PeZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032313; x=1796637113;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=;
        b=Ino9GlWJiTroZYKzypFGd98ZtRU3A0GYmzY/IaOOWQ+hd8g6ss6Ft356YtjxCRvHDc
         xDinMqVCuOTJnqxCHYVK0xMzeV1h/R8lRq57dU/ACzNBujhQEd2QVpT0jHRce44wCCjo
         Hl3eFVc1P8HrQtqIuGBNp5fQ9aW9JvFTeTpmPjoUQA3CwOWpOyZw3qB71zPhQSIb2+XD
         6q27l2nqLJeJLskcFghdDzZF1s/HAMXrBVq6Lr4JO8xT3u0meJ0b8FTzH2o3WHCDKyPO
         atWkiBFJ1UKsxd5oo8U9xObKxz2mNnsauoOTZeTHRPT5Mp4NkhgzucPKI85WdR5EgerK
         t0Yw==
X-Forwarded-Encrypted: i=1; AL+hErG9p63aNTczI9IYPCQqm8gwFpp9Y6lhhl4sk5WGMzsdFEew3dhfkSQ1+4l+JxnHEKhvvIeDkyp7nsPQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/u5VEcalHgpzudEcSAu2yBqRmOooyJvfnNMm7mQscctpQooZTX
	aXD9YW4xAn4F4bkpL07x4/cz/GAgqDQpWI/ZLh9sPHMf3oSguN/z5PqOHERUiAruuSQ7HqwPbgp
	indltu76gfHhKXf+252htmGBea040sdgj4xEx8mbBcBHPYwDuFDy2Ssbr6ibhI92b
X-Gm-Gg: AZFdTZeOCBw842Zazy1FJcTMC7Zshch3IyuAMQiM8+DWwbsx53r7BVk024VxCn3o0Ge
	MBh/hzPoREuJmVgvafMpSaZBvdu23KboAtvttjkRtr2dFdymNJqws7MCCGe8NX73xQu9OcEvzuM
	A4Tc+MxEbcFD0+W6tbjNeymSDmRBV8CWk3maTnM9+IoMC6DNCMAcIdPqjsl05nClrpiZN2KQvGf
	W3g5DhoFaUwT+vaDQWuZ+1TEQoF9c6xsSIoVQOIXuB1471mPCAokAAFqHF25rTdbd1Gq4UXHgfr
	X5kqOsZ6MuAPUnZ16hi6CZV6+9IwkOtOGPhCtAAu9Tjj+ddW7Tos+iW0u0LZwun6hjraA3ZNUZk
	9jqlHm9uj4hGwP9zMOTMG3lC5kPsYNsAkm5LSxEYMTPOQvlx5kRSJe1WCsZHUQBdYuUcM5wY=
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5537381485a.0.1796032313037;
        Mon, 30 Nov 2026 01:51:53 -0800 (PST)
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5537378785a.0.1796032312534;
        Mon, 30 Nov 2026 01:51:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:51 -0800 (PST)
Message-ID: <52964fbf-74de-4f5f-9ba7-8eafee698458@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:49 +0100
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
Subject: Re: [PATCH RESEND v4 20/20] arm64: dts: qcom: sar2130p: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-20-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-20-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: k0lFQU05gYiVYxASaiRXpCbNG0IvTPnn
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d4739 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=DAYPQi5bmq9KOONtfhAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX0Hb7TIZTeH8a
 Nun++/siPFyFm4IyW4dzmJ87R9rhW+qAXyt/dKpz6FNVSVl8EOmC7GN6t7SiCKDrkkznNcuJjxb
 9z6YxEROHJ7GyTnDbWAub8s7Esxav1Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX4xIY4O6Cf89j
 l7SCddZPzgowL+WG9u61ApdIBrZvDmYSiQZzSt3wNn6//Ck1ihXoYstQXII8/3HGZ7VKH0YQdXl
 8Ks7hXT1eRgwMmtDj2qfUnMLN6mQuIqJiysxmmfHolnMgINPB/FAp/cjM6yz6ygmqMIapGyswNC
 Xi2YZB4QZ5Af2SJsq06iZxqxh5G6WWlOf/7w3RNVFZo0DP5audhwlbB7/BYcIY8G/WfUGgjPV5S
 tu8NRTmSSOg3EdXj8z409hh5Oal9mmBRWhEqVzFc+IoMaEgTXK7hw9ZjSW0P0KWD6h96BqnShlQ
 PwsNWdE9+ub1Ict0tlSpW3i5T5uHxQAw6vqidBQk6qsbYFDxbsxmhktv6eRoECR5G6gog7Ywui+
 8rR8TZB0+Vr2V6+BmLs7aKl3xwHwxYGQ3I13RMMczGiX4bTlOL9rPY957u0j+5SsWxwK/adRLqr
 +BVHopgqfBVesikJdjw==
X-Proofpoint-GUID: k0lFQU05gYiVYxASaiRXpCbNG0IvTPnn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SAR2130P the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
