Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299100;
	b=jsoBeO8SsstQH8177nmENEGdgqOngx7xY5n1MGiM8dgTRoz7meMDpCtsoG0o3MBrV+3v
	 wzOCoigX4qOMZ4rX7g2kSvlVH8QBZgs51HECg1ENYczKKjzGlgi0gxRvoXUdfTcSkAq36
	 227hmgvKDTnd6ZsoJd+Kr6ZxA5DfAN+z4iYd49Yc9eqWji4VLAWwZLzwFxZ9US98hzl6U
	 8W6+7ewD+NKI8xBL3HexVR2bZTieLjxv2WBOvj/RuQ9VR0JKZLRdUm4LQiAzkjrRHVmtl
	 cJygFiEJmpPXXpbd7MlXIvoZJzHQ7e4CaMXa990UXjzteWvk7I0yz9hSQVoblnbt3qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=;
	b=yeJVz07r9sPiIsvXBzzzXoaZ3KGmuqpbRiVhoQ+QWOsEit/h6RdwzVZJmKgDfheZGSCZ
	 MhqaljL4N4YTFFfT7a/lLhDZa3sJwmlzG1BNgipiKc8PoU7MRHRmzRpbxX9UVAI6XZKuH
	 A6zArp0GOUgCiNLQQkj/PQE/XaQgZQ40Ljy+maxFCcOcedWO0pNNw0p4zVWvn8cMDfU2p
	 sEdJZsb70w1U5EGMiaMNaRMqjUua6TsN4mOybuzEw5c8pOoLIGMLHrRlMcvsDdzeCTnPM
	 8oGi/xklwdgfkilUAla6fZYhzQqAcmLJb4PMvxtlqR1TlXIemfPEp/HY+Natv73Ey+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XMr3q06D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNSSBj5R;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4E2606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 11:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4E2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XMr3q06D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNSSBj5R
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGRiM1684275
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 11:58:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=; b=XMr3q06D0QlgRLtR
	BIBhtSu8ldShbWy+RX0JCSZ/35MFkYICvWkY4lv5diKw5B7fwbQOLkmhd0xGTiYG
	mrfvkbW/+QMEqmsgtJ9hE5p54ojSEe8gXTDvv1DwdD/rbKJUeuuw3Dk9I7Ge16Cg
	KQj6JJoRwSfoYhi0ptFcqy0z1xHKE39FKifLFaf2omRxkiQh8FbYq7HH8IINFHLW
	FnKezkLvsU/8Usa9MgcoP/ISfU1fHBfMjb4564aSuksFAX/qLL6xZaC0QJMYdrVN
	KaObMwAgghPt7okeQqiFnVfugUcUQ1vIXJ5uSG7Qu9m7rUPEi5c6PNTMLWyfsYes
	sAT5Og==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durekf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 11:58:18 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94965dfec53so157693985a.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 03:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299097; x=1796903897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=;
        b=VNSSBj5RbpfKeQZ29NyquPcvi7I/TBM64FJ7QIoJasU/BM3OsvZxwcdVy1o0JCYQuX
         4cjJQ/jh4oRP49fYufGN7s1u14ptuz5oBEbUFHGASKl7zb+BsH/dkSZFIKwsAIoc6o4X
         tsDBSnX2amS7pwhmWERpzcrqgaNWVMJkdVNxyW7KasR8a7XryVxwj3ch9vJFkZeD7Vn8
         auJRyxmoz9xjXo5C4dGQP5+CrolFqzKq4F6gZPGCNgo9F2B4hxIkiJhzxd2+XHBzT9xo
         0J1Qf/jF/K7fJF9IjUK7PNSfexvLQgW5yXsoosEdp6iGsqh+tUi6bTyGvEggHjPGRqFo
         gSjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299097; x=1796903897;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=;
        b=KLAtq7KN/yBB+sn9Wadadx89GMNi4+rNGJZV4ErTNgAfcEXrBt1sFtobjXohJDFPEp
         6mu0ydvMTibUywTnCtzGMkgKnMZj7upRMeLRJtxt4s3EviDzUAPEE2yBf2XO6jq9b582
         lTXyzulilr3GPt2xeWl5AVhBgoGIQ0P7hYHnTLULTzhFhPF2tl2rQa+fYM1vEQ3Qd16U
         +ObKwm318D0KIfT3guQEQm8v33p2QmTAEmunyxMx7QdSp+cktcratn0q6XHwQ5M0KN6P
         n+UqIBDkTIFLAmbaTnNC84kKKrs2Nf9vaNI6M7aR6TOC65+6QihRVoZ2xtrDnVBfJJSj
         OHIg==
X-Forwarded-Encrypted: i=1; AL+hErHDymQZkzyj9Th+tGdyKIpB0E/DRgHQ8FX47hFT0BFnMBAti2My2l0K0n5IL9QDd7oRZgj1C56igkG8@vger.kernel.org
X-Gm-Message-State: APuU4Z+hb9cTGxcllrTgPByPFq+BvDupPGFiF89JsD4BnQu3lLgwhsAN
	f3xXY+TbPCQqB5oqLPg8BEc8reAHux44+IIoqbqfsy8b9GeLjDf4YMa5kIA/UsonvI4VEQb4pPv
	8kzvXWdewQFkfo3LLQZh95V00RSV6+3kuWeXNVM7vWULE6UaNEHDYEBnIbWQtlNZ5
X-Gm-Gg: AZFdTZexVnAvQhvcJyhulMZdrj2yAbTz9JCstnnxsbIbmNujNlWKXvm1pDzCgKtGyaT
	1M2YOyBd9Hw4GKxf32+AAs2fF6BkXsTPBIA4+TQTGtX8BLdvpQq/o0luccH71WNHxfOzo25wX9U
	4BcuA31RtpqZNxsWOWIaJIjQDB2MHQn6uUjLQJX9HYc10np+Wx+z+PhhYvXVP14H/RHb3FZhuYn
	pRZ/YnJ+dAGoAZWBHfcJ6TC1UGCFCgyrn42iRshCHPGymUBMgDL16Xc4tTYjAwlNbgfJmAtuFVL
	W3wz5n3kgKeV7Rv/OXG10/RfNF4C0M5dtjsKorzwyteIObvi6ttWHxdGrc+sPn5vjb7ImC8mQ6c
	ybMlv9agWhJI29EVOKRM6BgzpqJQNlFuBrl421kBn826+COiTIC4U1wsdr8PZdXFEbsievg==
X-Received: by 2002:a05:6214:ccd:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921d69ce59bmr31773406d6.2.1796299097431;
        Thu, 03 Dec 2026 03:58:17 -0800 (PST)
X-Received: by 2002:a05:6214:ccd:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921d69ce59bmr31772826d6.2.1796299096869;
        Thu, 03 Dec 2026 03:58:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcab2497b2sm291341a12.6.2026.12.03.03.58.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:58:16 -0800 (PST)
Message-ID: <651f651a-a5f2-446e-beec-0cda3aa6c5ee@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:58:13 +0100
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
Subject: Re: [PATCH RESEND v3 2/2] clk: qcom: Add SM7250 graphics clock
 controller driver
To: patches@brar.si, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Imran Shaik <quic_imrashai@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116-gpucc-sm7250-v3-0-df68449f0e36@brar.si>
 <20261116-gpucc-sm7250-v3-2-df68449f0e36@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-gpucc-sm7250-v3-2-df68449f0e36@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: m1XJQXHXfaCU4o8q1tJOajijKnDbXA3_
X-Proofpoint-ORIG-GUID: m1XJQXHXfaCU4o8q1tJOajijKnDbXA3_
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b11595a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=xljH8BPAhW2nnAZQtf8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX6m4K53IlpF45
 lsv2P5T71AY8dqE4WmM9lxF+Ob34ZZ4vS2XQaVyCr3GSseyBMq3ts7u9RpM5HkUh02r1CYPZMEm
 2ztAAEFlhbYWCJ8RfRpni4//wG/4Q0GcDgZ/jaEbmaPceWblWybxMRBVLXy5QLBThrULhPGt5Np
 J7lOH75Gk2C5Zhx7FWd3Sfbse5w7OAojVVMvbQeNF/UFtbvXdQ1TTpz9ayBMUTzR3sUeS6D6eqN
 w7X29LxHBilXBzTKKTSIHeAuL8HE3S0mTFp+HT+dCU4pIVTcbH+QfHNwGnAgwVt702IZw/hQ8FM
 cY1Y44/PvaXlZywOLOUeoejKofuKn7l4lUlAwAysZsV1SrIug/y457N9OONBkPMz2dyVpflV4bK
 0o6r7s91gFs5RRMSYUIcxAEw+eFXKO4/ywVem5hmkX3jY6ryka18njhB2tLtsWqdrN9VGE+pXlt
 Z3Q+Z23HGC60Erf4qkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX1qQQ5LgSgcB1
 7N9yjR3PwREsLuL4IQVkaqI7JxIOXk3El5XubkQiSLADdTtXVoxmc+qcM/6+5TZvYNRUchASGte
 S1EMYkW26WI37dSGN8fQdW1JkNkwqxM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030047

On 11/16/26 7:21 AM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> Add a driver for the graphics clock controller of the Qualcomm SM7250
> SoC (Snapdragon 765/765G/768G). It provides the GMU clock and its PLL,
> the GPU CX and GX power domains, and the GPU SMMU vote clock. The layout
> follows the SM8250 driver, since both use a Lucid PLL and the same GMU
> clock setup; the PLL settings, frequency table, register offsets and
> GDSC data come from the downstream driver of the platform.
> 
> Tested on a OnePlus Nord: the controller probes and provides the clocks and
> power domains for the Adreno 620 GPU.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
