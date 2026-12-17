Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514713;
	b=xapT0ZFvp8AsOI7UH4UvJBRpZclSQj4HrLdsuFjDioTY8RMlqmPkGBEwOvciBuDL7Q0A
	 +PzyKAOw6VWQ8QzlGMXFXakfTbrxCyUXWt2SQ+zQkQE0OFuYqAJCKifKIiffSGi8ebmck
	 lQkkJn6o9Fa0Juvg2SFG+Hvc5RcnnaTOt9VINLminfKotVoZFV71+5kjn754LY6RVQSxy
	 UzMC7j0NMW5aAn64GqK3Bwc0twUEX9jDtY4mNUBmgsA9UcyiCbRdIGq1tHVcfq6YS74r0
	 w2bz1cB+TSq3cGH6PxJe7aM+sYU5yrKURfgCBW56ZJHC1E2VbwaPHCKMkUuGSJ0jBNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=;
	b=uD3+2a8s2YhBY1kvoeLx4k5vxKhBHbO4mdR/S1o4+EQdQowaDyiDTucFmfDdPI3Uf4Vo
	 bP0za5J+9r/KmnCNUxLTIA/5mMLOqsaIm8d/+bK7+QbpAlQzdQpNlPGuDcd3omIV4KQ0i
	 RgbKJSoP1IpTFVqkakLQvAZ6PeVWNqKZT9NYA4lirOzYUnD+2b75A+FRMRFQTrurKCxEM
	 +WrrHZKfJd7VbH3TOEIIovU61a0Rg1ldFPC6IbaCl+6hdj6Evw50g/OwXlmKCCPf9IIp6
	 jsU82Ve6AHsj03Ookms6P/lQt1dRgThji6eqfs+zEWxowDdDbgeIYaSodrZvplYd+lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKsd+yZY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cStEMUdl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A641B606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A641B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKsd+yZY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cStEMUdl
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQVra392375
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=; b=QKsd+yZYhIN6rpKS
	iov5tG4xEGwEXZX/3STlsOsr1kYXJKX2MGphHQNdQHa86vmzixf/H3lyCEOnIgip
	mNmkWKLxbigaDWC6a87jUx1AqMUB7tPSQSE1Z5IXN84rOzMnxuENgsUk/gIPto3b
	2hac2yzBzNTQ2P4bn4oiipSGU0o0C/By1ksr1R7CykGs0mFbtavEoWfTX0RSiu09
	11uK3OFkznjgIAn20I4UyCU18Y68ToV4kBSa+vXUnWzeC4vFgGMoirO8OQdCH0CT
	tRk/iBKAsEomDuBBq7u/7zPskICla8RL5k5I16WciIGq+bxKRngkazBFua47nxty
	LTsJRA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrpd7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:38:31 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc0ae52207so15987137.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514711; x=1798119511; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=;
        b=cStEMUdlU078fNozKH6wOUG12NlugoXR1NEd3/0sl+SPp+BTHE0VppoVPM7WqWDIkR
         xxhYUvjksTCqIj9VayDyDyGXuxs5pkK0ZRj1bPpIyd/sXDqEcWLc28AaZr60aiVxgAim
         2MmWb1oxudXaSH83lp6AaiCBckEtIt9qjcF4zEsWYQbZ0DKrnHN0uA6H0HPkniu0/1OB
         4sHVq6eBJRpK8QqEgPKZ85SQGgOfKY1t+pzeAPNzA3Kcjmy/UDh7nKO/69PNQiIWQOaK
         QVzHZFz90yKpi0yY56CvAWum6sIeopf6Rja7P4gaMPcW6bgd5aKusi/IvWlgK6GabxmN
         OXxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514711; x=1798119511;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=;
        b=g/HQP1fTsNYh7cD8whwjWyxlHk1woOMoN5x5Ar/HyeA21BH+5V3fOqZZz8k4L/ibMk
         rHdC9HVerzu4T82Fdsie9VvgnkLO6ZmKXTG1GsTOSMfj6udb1PD7oYCewaXcjZ6C1yBw
         nSvHztosl1hVgphvJBRN16heTjkt4m3hgRSwHux/rRiZ74adcUIswtXzvkdxOiGf2dNG
         qKQkOh+8t2Ydc4F1wR8xT30l18Gh/8hdxwrZRoE9Ci0zWre77t0XeyrDz46X6F5afpcp
         t66sAlinZm1FMO+kON5QymlKeSBYEzT6EiVAD+x7erS2Eqo4V+X2ohlP/LE5JeOr2mWZ
         /68g==
X-Forwarded-Encrypted: i=1; AL+hErGMLab7NjMoKZDLQdJv8QMi8BVKvp1Xmvvk3TtYaQ9FoWDTTv6zV8L0RzBQa76iWFgCXue2TFpuCyd2@vger.kernel.org
X-Gm-Message-State: AB4q+uGYYLwLTjQ1zuIShDRsZa0wZVdrv5oStjAioNKpoS0OreT6GoBL
	X/ys7vuVcQBeBbff4kJ3Pe+RiyHnhmNQ3uJYs+2bTXmN/Kau3C8ZwWg+V1RK8hnlQthdQ5qiwDS
	1yzNIZRsujrLz8J8nlR5OQbybCRDHFVXoNDOyPzV7VYtDWPNwiThzBgSGYhSoyqeC
X-Gm-Gg: AZFdTZe3abZHHOrMSsau1mzAAfvbLqrGOw7we4mBBG7uCOHLBgzN1U2c2y2S2VAtU+j
	UQbiSkQGXkO8/TJM4nJ8cq9QFnVQQODoFb4yRzTEh/5zPbIR8ETEfH0vJ+GOHJtEdmtlhZuCO2K
	jJXYvvRwEYteOy+qmEo16zPtJSXRaF3kwSRlp8w/NVroGHydJk3WQ8uRtCbTeKFbRa654fHBSww
	VSoHGWzplEj52gl2dO7OPwlqs0keTCUFag46IiG9drj1asq+L0NgwVnE0ehnhK1qlsVqAVrQBig
	LlGm7BvJVhvc1TYQmU3I5C/Lb79lTE1T9wsrwZdosM2KAhxh3gzkGFcfDRqIGijtEuJRN4wWQkR
	01apMiT8nmQYq7cfQYMBkmKd6j7rem4f9SBT/Nqp1FJFccnapNx81W2EIMu+l3fVCBSQjrdMI4R
	4aA+z9Aw==
X-Received: by 2002:a05:6102:a213:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dd6c1ab75amr457213137.2.1797514710891;
        Thu, 17 Dec 2026 05:38:30 -0800 (PST)
X-Received: by 2002:a05:6102:a213:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dd6c1ab75amr457168137.2.1797514710272;
        Thu, 17 Dec 2026 05:38:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650edbsm2843995a12.9.2026.12.17.05.38.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:38:29 -0800 (PST)
Message-ID: <12ee505e-b913-4c00-a37b-c2de85a14885@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:38:26 +0100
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
Subject: Re: [PATCH 5/7] clk: qcom: mmcc-msm8996: enable runtime PM
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX6o5sRXELJGa4
 DbqBioo/Z8j1IP4Lfu4l4PAM+er0ArugNOnFvA1Uh0jpJvT06J3WCdOWjznZGcWyRhgMhKeSgWi
 CPeu/+ciyNMjw/WPMwGC/06jKo9ANDE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX6FhUlIAniUP/
 /kYd+moAOcEQczSJqf7GypK9HOASJRZJb/pqtP8OkXj5nzL6PBn9Gs83txpyf6dEkOA0CwwfVcO
 kylASmioxU4g4YiSQHxCjxAu8ESyG7v0iwg3B69/Kuy60gq9G+y2kFjr/+sTGHE5sGXXTMHAGS5
 PWVc+uAHdU6HhheCqf5jffQbZodOFzyqNnIon1MSIo0laXyInsIrgZjhmbK+o25BLaph/YB3Mp8
 ulTYflnQ4rS9WikF4x1wnksx6tLOOyXbX4cTu/q+wyXmVAHRvEqwA+ez6S+XfP5ueVk6Bq5jyPh
 W/NT8rYownPCqIKsSG6YdPCigl7NODAtvo+/nnhXuujYlhVLIwfaXDXsF8S8oE/bdlOTzRgGd1P
 4hTqJukYoAeDY7f7osLqWx+7S4WamfF3a5whi5mbC26nC6l7PwjpthAcZAG1kyydopYcV6SauQm
 Po+hUN/Z9NBLHopX7QA==
X-Proofpoint-GUID: zL7Tzt0mp93hcYs7BdES595Zd2e_E4O8
X-Proofpoint-ORIG-GUID: zL7Tzt0mp93hcYs7BdES595Zd2e_E4O8
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23e5d7 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Y0N--b1nxQ2MQVehcAEA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> A performance state the video codec asks for travels up from VENUS_GDSC
> through MMAGIC_VIDEO_GDSC to the power domain of the MMSS clock
> controller, but the controller does not use runtime PM, so it never
> holds that domain itself and the vote does not reach the CX rail.
> 
> Enable runtime PM for it, like the newer Qualcomm clock controllers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
