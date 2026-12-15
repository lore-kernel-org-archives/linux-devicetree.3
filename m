Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346982;
	b=jcVAZ2bdlULE657CJptppwvSm09q3yyv2UE1L3zEChGmoDfm6iYkkUWSsHZdSAjyIkr1
	 527wTBUTzlG8Ojsa6Law+QfBqJ/Ok0SMn+DadGVgulaMH474UpIATfa9QXlbJYYNgjafv
	 hawTVboy4oTOjfDJ+4RE36kc/zWG6ZnkvhZLV2Yg8WVtfgk/oU78p5Kn9wl9GJ2yV5yMP
	 YBkY3vHr5KuAIl5iDvvpdsGnnGqE3dXglL9iyl+a4ucjEx303pmYfBOz3XMjJZIQN8GAi
	 i71H7PUwjY5UodNFYiONrgNyiiKQjz3pljN4/sVPuCeqiKN+PA1D9w8RmudVrWQLwJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=;
	b=cTMCK53aR5JSchZceRZXCtuHlLhtEZcMd2IQbCq9J1PnzM3gEcIdZcoDijJFYbWpruaJ
	 ZJPH9dr/mKfW+EDL4J95qk8w2o03f69qUNJE2jMokeoq3OBzVSkA4tnmQVYqKRhDp7OvZ
	 goLTf30QNXuucsi6s017v+B2cciSxrkUzLVVacT4XfVY5mar1lzc8ESqHTQx4NrSNVULq
	 jiUp9QCd9adK5VfRcNQ7rbIqMDcQqhE7fajURGmQLGgt6416+1gqXGc5+Il5Coq4CDQZF
	 YSLoosxsKjqqdCwc/DIOPBH6akO0ttqzSx6n2mzEJyMyXctI40slJChgAbmspNsN0PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8q5++13;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyNONrLT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2910C606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2910C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8q5++13;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyNONrLT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1f6G4091060
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:03:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=; b=j8q5++1379I6sIpi
	rbBm646YYAsIoT4lCZtFtKxK76Fgjj/YN90DYbe14VbuRVBVpXdkeLmZUsQJ9V5Z
	acU1bDaRj8X/5Q+hB7A0H73TKGT2ZnW5DLguwQHa1DXApgR+XbKDkTmDnWVb6klI
	2f3/+maqZ+/ta4NSb0OTrm1Ed204B8PF6nE7FCToOmXubsnj2GXlAwVY95KcAD/f
	L+LCRFCCNDUmbG5sLkt6IkwvIsjJTn7QPhrdQ8V5y75RpoRAbu6HdLXCoxMjVvxq
	0x6sFXy83ihhERq6hVXUK0h0I6FHFzMdzdtbWsTWMTqDaPUREAiGwRFvTXPz53Tf
	WQYhGQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbyha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:03:00 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so744515b3a.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346980; x=1797951780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=;
        b=NyNONrLTEQAglK4AjGr44L0XgOJhN3/35BGW77ESqCM32FIMxhwd7OuvBT32IiGiBW
         u2IOftPMucXYW+A2VVEBppfzPJrkCPWlu4VPqn+1XR0NIzja03rn+KHSB3Gx5C3Eno0G
         l/0KNCul7O8nVkmKk9eSYIBZpzXyWNUUN6/vYBB2aHzZXVlBDGoEPHi4OilpSbAP7NxM
         UUKFRR5bHui9HNhimYu1CivZ5TY95/hK/MIfBaZDtWN8WtTPQlnwSxPptohFZCf4WEuO
         eX0ZOGOaNQbR9EXfh86hoHkNjofGH2edi6ve9EVSIqrhi/vuNDA5Z0rue5c3zDKlx2Rp
         pbMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346980; x=1797951780;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=;
        b=HYYP7LdiGxmsSh+hPzc3P2U/oy7r09UqEG3rztgHedbEhruCJTHCg1Xy+ylsv9TnyO
         IbPENm5CmfzKEz+mHeZsFHRWRRMhpNbhiMuhHV2sUiGhU7LDm8EosQNk71BjyQnBRZVT
         nTff8tN1uSkxegJi1aYNWBffPDt+Wi/VZZp9yEVjhzGYwPmSv/c5/z6qHQPgHesZHrsT
         QPhUxzj4ooFqEzQw9cLdE3ZSGHvlM1cqIBTtORmfdRBJYuu/6IuL7fWDcRzBkKFPWVyG
         phXLXkIJJFPl5HfVV+O55J8Op3wxoeb/GOxhGlEc0z4AhYyHQjfOZyQ1uCi7Q4u5kbRN
         1+4A==
X-Forwarded-Encrypted: i=1; AL+hErGTUc3Fun4E07DEObUfvnia06hKJPLQUR/WUKj0OqZvRZwzWAYDbhvBc2u6TOUKcvD+I4/9k8f2ZM73@vger.kernel.org
X-Gm-Message-State: AB4q+uFkn/502U9fZDSG0hrU559qOzxy29Nnf0LKv5XE+/qRoTwxQ3CF
	0ZxJl9lkMAXYWAmGkaWKXlm7lDHKc/Fpgg2PHnmEcisxpjeyPA+zawTakwKvA2HgOjvULeiHPkr
	YIkgPoWoZEUc/sfYIhgWB4KuqIyHUvfX1s7dI0wvwSCYIMfGLDU3HYbyc2Z0dthGK
X-Gm-Gg: AZFdTZe+b+S3z5D9R6kg42ggiiCGd/d60dwpXh0obdKOUwRYL3+t77NouvJ/IRxGKpY
	kUy8AFJ6KhNuIrv6Y84IhacFCyzStPjxgeKFqNf924Wy8pqjR59a9AFZunlYW23ik1APfiBBMOn
	4QrrgTn1jxJD6/ccgUSdai+HExneBH6OKPuJB/cgy85wmpzCYfA9CpJo0d9Xy3XVYUWV0FnYTsf
	ra7u8pFgyCvVTMiPCckO86Q06SPvyaIY7/Bv5HfUPA9CX5Mzjiw7LR1rJWFFMD62m0DBOfoW5SQ
	0GMHjqppl/eRMBLZupjh7FQNmwkipd/gurmwRsNmsQSso1AsJ451JJL7gLDJWBlC7zyDjN7bLqz
	AF2K9Od2p29w/+T/eLraGw414VhGbEDCHBrDAqEa1DBWvD3ZJFYlYR0xJjLUI2ZjKy0S4uhLBC7
	7GHz6jBA==
X-Received: by 2002:a05:6a00:1d8e:b0:8b7:a925:6f with SMTP id d2e1a72fcca58-8ef3c886104mr1743299b3a.15.1797346979750;
        Tue, 15 Dec 2026 07:02:59 -0800 (PST)
X-Received: by 2002:a05:6a00:1d8e:b0:8b7:a925:6f with SMTP id d2e1a72fcca58-8ef3c886104mr1743163b3a.15.1797346977111;
        Tue, 15 Dec 2026 07:02:57 -0800 (PST)
Received: from [10.218.37.21] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f03e7d273esm221175b3a.52.2026.12.15.07.02.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:02:56 -0800 (PST)
Message-ID: <029226b5-2df3-4b77-81da-0ee5aefdab3d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:32:51 +0530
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
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <ob3igj6zwau4ktbae5sdmxb5b4rx73bdhbafevaeovfd5vs6tc@e7npn6muwroh>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <ob3igj6zwau4ktbae5sdmxb5b4rx73bdhbafevaeovfd5vs6tc@e7npn6muwroh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXzIEi1WN9iZLy
 pVQ7+0uausXENQj61tqCVwMqjgvE/Vo3volrDkxeA/+Zb/eCivQAdf+5CV6Lv4/1Ht8xJsOn+1O
 BCnNIjALwXhirUVj7KvTJWAFbnk/Ie4=
X-Proofpoint-GUID: SKLKGSYMYEVK-q0Ouw7P85agbehvSzkN
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2156a4 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KEZy3PHDGEmtLbLSZy4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: SKLKGSYMYEVK-q0Ouw7P85agbehvSzkN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX+wgU4reaaxFp
 1ZRh72+voimzSfPnAcOp30yLNAUeUZkuqlu93jL1PRZpqZhAjfsVM11N2XTheUHEscTLdP3hVER
 rg68QjT7TgE4p+IVRJeC1Nq9WUF+z1w8j278qet1eE80CG9Y+L63+IBBBVLNNeZuSGE9J7aaAqs
 gu0COg2w3Zfo5gIWkEUdfblyIuWC8bayXMaaNeyptEigckrfbRIKrVPeq2AEZBKEsXiJR8rngEq
 bAsRIUlLcrGHY9tX7pvAJAyqB76F4VYPCfgUsQ5EQeItD0ATHvZiIWGKy9JNyvSrXF6yMJknw3y
 Zd+8Z2zf9/NB4UXSALAFaH3oiZW2fCSDC6MBtJhZXkrM19EPOkCMkq2Po26VzZfAasgHuoLuIe+
 tk/VUlog8JiaKaomtkpg6V4sXVa8+1nPox2PZF8E3nref8C+u9nnCuU7j05V3BVCvKXQxHDOWD8
 FhbrChPYh6IR43I7qyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

Hi Abel,


On 12/14/2026 6:20 PM, Abel Vesa wrote:
> On 26-12-11 19:48:46, Manaf Meethalavalappu Pallikunhi wrote:
>> This patch series introduces support for Qualcomm's SPEL (SoC Power
>> and Electrical Limits) hardware, which provides power monitoring and
>> limiting capabilities for various power domains in Qualcomm SoCs.
>>
>> The SPEL hardware enables:
>> - Real-time energy consumption monitoring across multiple power domains
>> - Hardware-enforced power limits with configurable time windows
>> - Support for up to 4 power limits (PL1-PL4) per domain
>> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
>>
>> The driver integrates with the Linux powercap framework, exposing SPEL
>> capabilities through standard sysfs interfaces. This allows userspace
>> applications and thermal management daemons to monitor energy consumption
>> and configure power limits for optimal power/performance balance.
>>
>> This series is based on top of the powercap hierarchy patchset [1], which
>> is already part of linux-next.
>>
>> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> Tested on Lenovo ThinkPad T14s Gen 7 (X2 Elite, Mahua, 22A8S0070W), v7.4-rc6 based, SPEL as
> module. All 13 zones register and read fine; cl2/nsp/mdm/dgpu read 0 as expected on Mahua.
> 
> Same wlan observation as Troels/Daniel, idle, Wi-Fi associated @5.5 GHz (10x 1 s averages):
> 
> ┌──────┬───────┬─────────┐
> │      │ AC    │ battery │
> ├──────┼───────┼─────────┤
> │ sys  │ 9.7 W │ 6.7 W   │
> ├──────┼───────┼─────────┤
> │ soc  │ 2.2 W │ 1.4 W   │
> ├──────┼───────┼─────────┤
> │ wlan │ 5.0 W │ 3.4 W   │
> └──────┴───────┴─────────┘
> 
> On battery, qcom-battmgr power_now reports 5.8–6.1 W for the whole laptop (display included),
> which is less than SPEL's sys alone, so the wlan (and sys) energy looks overestimated rather
> than real WCN785x consumption.
> 
> Also: max_energy_range_uj reads -1 on all zones, and reading wlan's constraint_0_power_limit_uw
> returns -ENODATA.

Thanks for testing it, looks like these issues are in older version of 
series. It is already fixed in V5.

Thanks,
Manaf

> 
> Tested-by: Abel Vesa abel.vesa@oss.qualcomm.com # ThinkPad T14s Gen 7

