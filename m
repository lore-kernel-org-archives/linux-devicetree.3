Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333384;
	b=s7URVoJZgUALcA05+tA8whm/+h78HNi8upruG+UtZ+na4sRwXqiyjfbBk77RYGMukOiE
	 ZSSXGTDq8f3Ly/lx3Kck8825iXwOZh61x6hZOju7UKe3pljneiVNhI3x4o2t3sS7AsX/V
	 2nUBztmRBNWxudZkLg7GMaY7A73jYJNo727chsNZOhBQRQ9Tpyi7TonDLEcMO0IJ3OQ/m
	 QKPURfNdjuq4lFS5nzOYBquhZlPSoI9pAVl4f//9TmmvM9crMwsCk00rXFhg7v/uLI/ef
	 RRAl3RTc/utIf8/apoYXMANEQqnZVwZtpf+bUpuR7Un2dOHnFoAVImAcvoPsTOGEmcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MYk76iUEGQ5A7nAziy8v6Dck1Z66y+Yt2m9n5Vpm2M0=;
	b=AIyQoxACg6dRhIN7vY374unb9SbCx+4d3E3vu9xZ3Utk+hGcDBZ74ENpPkXp4e3T9UH8
	 U2/IcLXoNcrm9dYa61Qguba/X4xrBNFvFSKUFndMNdXLzNRyRC92W91Qt+3cptt2+4LvW
	 LXqdDHskEptuvJJsQ7VqbFFuzuLcgMPhBAafxo4RQg1z6KUsDcJUBY9/g3vl+EkWsLJB/
	 Jg+rPm5aHt87/tYu+D1mbclQKIFrKDM1GdfK1lxgceAVG87cIYuItsG3P4wCN0zAlKgUR
	 hZ/7l85sKliBI/gR9AvtlBiLRrdRwyIuMDyE2gld7N8yn+0uHBldEckM7Z2IXMkkrJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WpF59roI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AbnenV6J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3073606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3073606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WpF59roI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AbnenV6J
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8n1Q32170125
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:16:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MYk76iUEGQ5A7nAziy8v6Dck1Z66y+Yt2m9n5Vpm2M0=; b=WpF59roIhui3n++9
	fo/ik+wEfeX23ZjvtEI0t0V304mbY255UFSWjN/5Ng9zD57tvt6gXWLdLJHFriHo
	eIyESu4VRyPP78e/9mBG+a1sEpT6vtJVYTa6gnH4cHeUibc+AYpYeTtf7zAQEM6G
	JDsdOpJdvXx9JKkMYJSdfRncomdPhZOiQbfdkMCt/cGEFXvBaUu+TyrlY8heO6Fu
	jqCEPmEunn+o1mVs77SqaSSUKvXUaZPP9kFqa7FEHQd+/qXJCLRlT6It1DgV/Mnv
	P32AP/BSBCVmDJl1Ed2z6agxWZF9uhFeKO0OG13GoAKEs3tskTYXDDnEoAUUAVGn
	SaZC2g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaa1rg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:16:22 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f25154c37so11476201cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333382; x=1797938182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYk76iUEGQ5A7nAziy8v6Dck1Z66y+Yt2m9n5Vpm2M0=;
        b=AbnenV6JsLfeyIsJYZBI7Yl2CuZ/jfr89y8zrzbiV8It3JceoapcTIPDSuLTJ6OfaH
         adzNg4nEkhUnWBWV9S91awrslkFbFsU+TiVbVHO8dGsqeJiNqazug+PjTqxnG11oTiC4
         Fcka9VnNlzcjiTTCR49054Z5/oEnnGEebAWAxFAjOhD6Lst7EuggTxbKy7S9rx9ByrF9
         22hqO4Zgs1/O/LlwNqL98E0jVjK6DuIvWYALCcjyE+7NEED7l/0H+/7H+FEl2hL7BDz3
         xM9lDqDDYgq3s5IVauekMBn2V5qSbUZCrTjjMRo869ff1q8tkqJkyaqdNpRSdMX1AKn4
         yMyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333382; x=1797938182;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYk76iUEGQ5A7nAziy8v6Dck1Z66y+Yt2m9n5Vpm2M0=;
        b=ghvoqCmCYw8Lg/aGruPN6J1X0e94VcHIsTIttDcJ5qCb3hvyUX/V8s+HZDjjO7kwGa
         dc/TdP6XaSYqWj8LZACYQWfnMbxks+IyZ0lafwu75/gyyyupTWzfXVzntNLaWuT4ecej
         Gem7dgxv3Lp2uRMNzc1gZ0G+qRmP9hUXGiXR8Vu/3gUTba1ASSI1tSQwK0k8NUmj3W6o
         9UymDpppCNpI2cyzLx5PdJoiZkR+HSk6clao/cwnjmPDFthbPV9LRWTSJM+Fjlrj7oxi
         gJzShljkjFdHxlyC3c+kIZuXzclIzaVWUVXrnc69B7g0rmqKs7wVtSyU6t0ZYouD+xm0
         LhQw==
X-Forwarded-Encrypted: i=1; AL+hErHjmmh4MVhxxw+yUnx+c0eu0C4Wdev8Rlxfv004fPFTUGIpBvHJzXryML4H/QFTEdaFXPi8ttqJYAjf@vger.kernel.org
X-Gm-Message-State: AB4q+uHeqtSTZYRLw3riQDTDXOmSFh3UxCzW8gIkpfGDFU2xA1gQn37b
	D0j2PW101TacQYsH8H9x6f1rkCqs6NauEE90xIE4dmeHgDy+JnXEZ87s0R6v7bajTOopQtAAG0D
	H1YGwlxouey6U0LMuIo7hIveUIBFjEMoRq/7pnFsy9wfirWBIHRpkVZzjfGzRNlYT
X-Gm-Gg: AZFdTZc9rT6tlhD3fCM+N0712RloFdx5Zl/hHNl68OY3UtJJprKHud5sr4qYbQM8lUr
	2NORV/IDxzoH4MgKRRIa7ZMny4dR+vANTO70ygBRBikkcwxO0IE+q0OtKnKLJ93gJHkae42skBJ
	ni/AHIHQoO6n6j3bJY4nYtahpayZG+y9dBHTAuqusF7acqWOdQxYP8AzMs3Z/jTzyjw20hgluo+
	OHrcoo0fIt6yPrhIcLNHxZrud5Oxb2mpSLoM+ewGcZE8UMUx+WfCIiqFANTsVci+MHOkcCNftIf
	ZeI7J8FGGbtxMt3cF7gwIfnjbKhvotjWeA0E/5QFOyZgAuCk4CshoyqLBmWmQRk4U3jL5vvtLVb
	WLaMLj0opCW9Cnka6zqscalHZxWHaM3cUKtg+19qiEgSoDO/lb9p5reKjwUmocCJggp2DJpZcEg
	eDOpx60NsmiHPVEuCDUoAZWbWqN9JdGcLALic=
X-Received: by 2002:ac8:5d92:0:b0:55b:361:a90f with SMTP id d75a77b69052e-55eab5e29ffmr192963511cf.69.1797333381522;
        Tue, 15 Dec 2026 03:16:21 -0800 (PST)
X-Received: by 2002:ac8:5d92:0:b0:55b:361:a90f with SMTP id d75a77b69052e-55eab5e29ffmr192963071cf.69.1797333381035;
        Tue, 15 Dec 2026 03:16:21 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm77903485e9.10.2026.12.15.03.16.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:16:20 -0800 (PST)
Message-ID: <d8006251-f784-4a4f-af8d-1a2cb2de83e2@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:16:19 +0100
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
To: Troels Vognbjerg <hekatombe@gmail.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <ax5K6IAd_gZAVVxU@hekasnap.home.hekalab.eu>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <ax5K6IAd_gZAVVxU@hekasnap.home.hekalab.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX7n2hwJvpznVr
 0ijaX/7HqzYTmsQ/ZV9NSbIaUb7oW4wiiYmF85qzucFYjowbYubnajm+iWMCbTV7P5bzU0eWDss
 ScgAYIb8ofrJ7UQLazvuLjNJgKheT84=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b212186 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=uXgtJ2WiDGAmnJqBC4QA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: h1ylyk_2HSqAlpUmlYkDaltJGtnFFMLB
X-Proofpoint-GUID: h1ylyk_2HSqAlpUmlYkDaltJGtnFFMLB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfXxX2coKhVMqFA
 qY56vkU9nQnUQIWJDSjRNk/PUdMNd13C9kl8orrnfGwSFKtQDz0AyKGiGwagTQWsBys1k6M/wKl
 GyIA1KXqeqwx89dqO6ty+iKyCTEjP+qa6TId0MGnY/H1eNl1sSNhroqecm4gcuvVRDaClzcNRQG
 8tkcO/tYkp4tPW5ZqTYCVulp26altJqv/hwLO2pSuNi/glpgODJ/5yzIDvWmNTQ84gp5SNESLR6
 wJsXbRG8pWomz/Fah2qn2aFAXtg1fLxz+chOVeujeZT8rJkIMYgIwPR5IcM5kNIgkittL+bZnT4
 BGmCdeJmZrUIUj1d62GppsbX+Ymu/sntMlV0xLfEzZhlqErjwaJyYpjsnrJHfoN0Sj9p2W0y7Ob
 W/a5bEpzA6EhY4V8omFbHjd92WsZX7d4Q9OkHB1rLj4EQL29uIqOPCAMy4y+RCTViYrUBi0dv0/
 EQJETNcijLvISdHH1pg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044


Hi Troels,

Le 13/12/2026 à 08:57, Troels Vognbjerg a écrit :
> On Fri, Dec 11, 2026 at 19:48:46 +0530, Manaf Meethalavalappu Pallikunhi wrote:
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
> Hi,
> I was trying out this patch set on Asus Zenbook A16 laptop (UX3607OA - Glymur) and the
> wlan power readings seems high to me.
> What is covered by the "wlan" power zone?
> Are the numbers I am seeing expected?
> 
> Measurements  and calculations:
> 	# for d in /sys/class/powercap/qcom-spel:*; do printf "%s - %s - %d \n" \
> 	"$(cat $d/name)" "$(date +%s.%N)" "$(cat $d/energy_uj)"; done
> 	sys - 1797146497.399841265 - 1574556640
> 	soc - 1797146497.403290791 - 416479492
> 	cl0 - 1797146497.406641410 - 38297851
> 	cl1 - 1797146497.409338061 - 128548828
> 	cl2 - 1797146497.412391228 - 144178710
> 	igpu - 1797146497.415738461 - 13119140
> 	nsp - 1797146497.418881837 - 475585
> 	infra - 1797146497.422992987 - 86732421
> 	mmcx - 1797146497.425857661 - 5271484
> 	dram - 1797146497.429378074 - 55445312
> 	wlan - 1797146497.432394156 - 836980468
> 	mdm - 1797146497.435532064 - 0
> 	dgpu - 1797146497.439200864 - 0
> 	# for d in /sys/class/powercap/qcom-spel:*; do printf "%s - %s - %d \n" "$(cat $d/name)" \
> 	"$(date +%s.%N)" "$(cat $d/energy_uj)"; done
> 	sys - 1797146508.899871381 - 1931773437
> 	soc - 1797146508.902295060 - 527566406
> 	cl0 - 1797146508.904701186 - 40932617
> 	cl1 - 1797146508.907538777 - 171462890
> 	cl2 - 1797146508.909714640 - 188040039
> 	igpu - 1797146508.912117120 - 16180664
> 	nsp - 1797146508.914704291 - 475585
> 	infra - 1797146508.917318285 - 104117187
> 	mmcx - 1797146508.919815611 - 6354492
> 	dram - 1797146508.921845378 - 68367187
> 	wlan - 1797146508.923840874 - 1009947265
> 	mdm - 1797146508.926073561 - 0
> 	dgpu - 1797146508.928714065 - 0
> 
> Time delta for wlan readings: 11.491 s
> Energy delta (uJ) for wlan: 172966797uJ = 172.966797 J
> Effect: 172.966797 J / 11.491 s = 15W.
> Wifi card: Qualcomm Technologies, Inc QCC2072 Wi-Fi 7(802.11be) 320MHz [FastConnect C7700] (rev 01)

Actually, the 'wlan' label is misleading because it is a legacy from the 
hardware documentation where the register reading the power of this line 
is called 'wlan' but it is not the wlan only but also more M.2 devices, 
3v3 connected devices, or anything a SoC integrator wants to connect to.

TBH, I don't like this name given its multi-purpose, I suggest to drop 
'wlan', 'mdm' and 'dgpu'. Keep 'soc' which is 100% correct regarding 
what is measures and its purpose vs the powercap framework.

Let's add the other nodes after clarifying their purpose in a separate 
series while having the base for the SoC power capping.



