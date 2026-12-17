Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504453;
	b=hYTXr2zt6Za8g799lWtkXhhNO9tEQp1L/dinsi5vuBpKBqqReRR99aJYijFZzlZPsoo0
	 0OBQ/HLfUL7jc1N24Pa3d9SFn2eT8Q1jqvSazVSKPCvzCuaKdI0pEIWWBTlIfEZ19t/2+
	 3UpmA8ZcjJvqsItVaKfBbSkOMcdY9ln+bax+f38MHod6v9KgqNYzTSIdzU9IZwkqhIf7K
	 5DPj//n1ajO0lZbF0dFiZK6Hhqn5UVhHSP0xsDWboLfN0DfKynNoDARV6v1nhP9tAn6w3
	 Ku/BdWrE6Egr41fGyMRgc2YVxjnwZanJZYfOEonwM8aksIWWVWZdowqpXi4FZ7dsE0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9auD8dldNEMqY6EjguvhJjUly8fakTzlYEzCL8SuVRw=;
	b=OepzS5YosjsNtdt3VyXRtLReYRuOgrN+actqraKe1JDihZqpGfDtLatNEwQGnhkB2ZJt
	 1ihBYzMagttvUxyljmPaVCNCdOuyeTNy6yzPTEEzgsg9K2oqdKpIfw+l20naEHAgaFdbL
	 0LCCRrVJmZyyjmolgbSvgVAZusQw+8sWhjMFBOiDhT9OTsFpuJ0WrgXtqXT40Vf8FbbOw
	 NTeDbXAo7w/FaxuncW0YGjOODoWJKe4+i+z+uX9Y4HFR+gYmDTigXR86OGY9xqqny8w31
	 x4BdVT3Ee8O9wVLHFmJLtMgALtqnbB8liZ17NTtlGNFWnRRlmugPnJXNGmUbTDPCVcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cm2FBL84;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=huO3kRim;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74393606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74393606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cm2FBL84;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=huO3kRim
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bh712773855
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:47:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9auD8dldNEMqY6EjguvhJjUly8fakTzlYEzCL8SuVRw=; b=cm2FBL84K3362gDZ
	vxJCFimlYGb3TmHPsxa/K/ooH5ONVmBTClACPL2vIY3b1Q1JnG0Ueidt4zIHiec8
	GSIwRaRYwu1MGvyw8iXmhP3W5CDlv9GE+eQZ225Il6DEKb08SF+ykWuYS2coiySn
	39KisaKjY4E4NBALkVwoSZCmp1FUczQ05coFDtgftdzc95bPEgLl9LuAgezzHJCB
	xk4jmedM2AFteqS2sSlALKglK9w5e0hyeMwzvHOGj5TPfX5kEmYiGvrI0FAR7zi1
	XxKNnGWpoAPhfhuYQLG22VHqeYr38vu2MZh0y+3BIVNGXSeJQGM7oW7Ke59EQfFn
	Zu9hRg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygtq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:47:31 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94cb06009daso8356285a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504451; x=1798109251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9auD8dldNEMqY6EjguvhJjUly8fakTzlYEzCL8SuVRw=;
        b=huO3kRimjSNRekWOm8aC+N/jyr/Dfs5tAzfWCtwbFB9t/mt5kqDWW9aVsyVQV+We4b
         D5L7gvL5d2txzo88IPbybv1JpkgglvpQOHrlcD99sS7PIg5lWoJXunEFUuP79CVK1L2x
         hD1aGZS/GRHigygtYeL2f9B9Y5ZcQpjRPG7FD3UfWn5fMFlFTQiWznkW7SBpI9ElN/km
         +IOaeDPgIgnd7k4/j6tTcn/24TTZfK9g1pkFAOuqIZDBFW+f4zvIiOoc/mzybSM8pbgu
         ytRey6n5YLwE3DbImVp1ip1X6K3RTwrVwrhVNsOu7ikZITckq5AeBSaYSuyMgWP3+oeQ
         H9XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504451; x=1798109251;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9auD8dldNEMqY6EjguvhJjUly8fakTzlYEzCL8SuVRw=;
        b=hFgaNgaCo/DVU1T2RPyG+7gH1Nv9fj3EyNkdZQNpBncsEV/dVPM3sPiWjnMCbPK0Z7
         63ArUdPyrWeQdrzijhzzzjKKbZDRak9iUH8rdsh8QXQajCgSGuA7Hz8eh2DWVmpR1I0G
         PKrAhYoeRKsKSTe1QYFDbuGeT5sE65G1EZXWV+0i1iHJCftWvfgu+SPIbSONKntKJ3Ys
         s/+/q2HU9hrekqUT17yMRPbtBKizCv1hzrelica2cFDbovQyexV+xhs7XPG6YPnwiUiT
         BWrOQIP4s0yc59ZwS4A+lmbKfBk2X4sk9iK1cKKhz8UPmdg+JQ9WMWSEifaXq/bxeN4b
         KbkA==
X-Forwarded-Encrypted: i=1; AL+hErFCd9as2TzVgOjSfYoNyMqwK2wPuaqsng3PqQFtY/oZtp5NfuPhxv00ohMU8em/IpZaNQgGyrZDvxd/@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Y0Ao85FHK7MnHg5/XMusJEBBsOPpKj8mlAOvdHTx9MJrmz+4
	7TYAtNuTA+3MKunM2Gix1Qm8q/h3/LbPF9zQgkKnXu0uNKHZAc40tVTFrN0kMK1KBBy+8ZbMeMS
	zuFt/OPyAb1UkK1SY4Ok0W1cDKCaN+kWMU1X4/IXLJfx9XU8LnUcQnhCUyWcmofHP
X-Gm-Gg: AZFdTZcEf1yrh0/d72vTuYiEk1QFYvfi94yu66lNtJqFCFOxp/HYYQnZHp7j6EFuXEK
	vnMsJE030aGPNsQ0ar5aNHiq2ctfazeKcrUVoKOrL0dLKgr4YgNvv8MlU5PRUask8WDqP2RTdNS
	V0e4ul6FKMOmDFVVoqkgv8rQmTZ3WkpLQxNz0VC14PimS9GSNMpydL8YCo91vUv18+Vv6wkO2z6
	SvbTxi52AMqfrVtD3gld0lTOGLpJgT7lVnsggILwdwdzyl/27Bs5qZbS0RZo4oiy9583RxExpq6
	StlL+I055iw4+ktg+XoyBZcygtTWveSwctrzlLR8laQgo/OcnjFyD59lE/ZmSK5YbTxEkcmB32/
	N7J3PRC0Arqaup+fKmbM9KZPCLywAiq+zYD9xW/37oSREzVZdMVLO+Q23FbKJnnZ9MFz7M4GDgD
	uJYNcyqg==
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr288901085a.4.1797504450750;
        Thu, 17 Dec 2026 02:47:30 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr288897385a.4.1797504450186;
        Thu, 17 Dec 2026 02:47:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046b0d9sm1722657e87.83.2026.12.17.02.47.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:47:29 -0800 (PST)
Message-ID: <5aeedff7-5ce7-4d47-b00d-712e398c1f8d@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:47:25 +0100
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
Subject: Re: [PATCH v4 08/10] arm64: dts: qcom: purwa-iot-som: Add pm8010
 camera PMIC regulators
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-8-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-8-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23bdc3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=q0w6nr8lbvhb3H5qoIUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX7JhxTSO4sPDw
 AnUBZUvgLqFkietWB+jRniVhflXGDHhCypWAT2cddF6BjepIswKNYB3POjMSB3XMpljhddnqyvm
 PgGhRajWfe8ejteexc+FShKJJPnZNAk=
X-Proofpoint-ORIG-GUID: fvxlii7GJ_aVZJmeZ81PdXLE4jcVvzqK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX2cakh8lkcndo
 /6rcjFkls6AXejYbiy06eh3ulildBnK0S9rFKeN+zm4r2DCjYDdXg34kxUJe1CQyvn6ettNRvwe
 0n9au5ZVqr8bOQQ1q1RK9i207zSMhDeKtTIVud5b7dBveiP55ok8RkV1xVEQXFvBU35A42QaD3J
 lxiIuus4Pd7OWNAmuH3eepOOg+oalu5v8Y8Lts23IWyc1mT7L4RtHP/NxD8oGo99uWTiYMOuc8j
 TjFFF6eVC/WFkYzvHx7mTJnIZvwYdykn/XOJc5u+h4Ns8F1zujaX3wuIVsSDdJl+WCGxtpB+jI1
 /2BxYyqQU+78gXNyunXFRBU6iX1DMOBULTd6vUobntEXRLYAZQi71gEFRZAq5kA6P4tqdq5wTFj
 da7cPEsXVuAo0cKcsOjoUov9YYDoSXacesHmw6T7hqxSk97JtjLx/K5Dqgup+RmrUQKtb8M7o5X
 zrwR1kcvxnUdx8xpoFQ==
X-Proofpoint-GUID: fvxlii7GJ_aVZJmeZ81PdXLE4jcVvzqK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> Add the PM8010 PMIC providing the following voltage rails:
> 
> - vreg_l1m_1p1 @ 1v1 camera core (DVDD)
> - vreg_l2m_1p15 @ 1v15 camera core (DVDD)
> - vreg_l3m_1p8 @ 1v8 camera analog/IO (AVDD2, DOVDD)
> - vreg_l4m_1p8 @ 1v8 camera IO (DOVDD)
> - vreg_l5m_3p0 @ 3v0 camera VCM
> - vreg_l6m_1p8 @ 1v8 camera analog (AVDD2)
> - vreg_l7m_2p9 @ 2v9 camera analog (AVDD)
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
