Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346900;
	b=lcFxPKpFfEIqndyuj/E1az/yxIFV7m6LmN2hZNmRlGg/wweAmYS0KGPWnCuYSxkWXutY
	 cbDfmxEEh1XF02P1hbHe90waYFaLk2NdMkm2cT52rYvgvr0xvu++G8c6OJtH+wCbghk1L
	 nePwnzzkP/Lt4Nipf18huh3Z9RBebOO67jMF2G58kW3WmW/lDCaVw0xhCmS3ZY+PEyAJ2
	 L4Tg6CCqwb3MjJlLAsujXVtG8S7yHDenpSJlZHYOpe0jIPwJ+5mbdRoPQ8HhzGEmfeC66
	 vNKWzQs8Vl18Hxywc3dOG7aVjshn94Nzxz81HcpQ8mB0p7MEoZCtozKhflgFpQUNTmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UQW8eIPG0IqD9WfC8hyy+cFNxKFIHDQK1PIUsYUUVTU=;
	b=rnda2IgCgMnO/SlkFVCa9GpRGy/uuXAohnAB469lI/FI1NAQdCLzZV9kkdzOYdgb+7nR
	 5YM/RQo1lMw3z2Tsu9OUABUgUGB0RAWhHKKelipKxfXDCD54TRvCbqZvREgyPJzIKhz0P
	 tnoL0mVS3QJwJHaC5f8PI1EUmwTscc8g+JreWDJepylTzKiHAGL2UMwSR3RiLAVO2dI1F
	 htEuFeKb/iMMxkhIUXs1qj/L42Siq5QRoprQZHlNBVwX6tk5fbWb+leBx7TgKuyLs/L/4
	 nS5h7AIhckr/l700aBuL4EFlYKBfGpVBjk0SRyRoc5GFEBSAKM1MkGC5/bqDqDzOVoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mQfM1T3E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVTKsgu7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE17606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE17606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mQfM1T3E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVTKsgu7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Aov3191751
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:01:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UQW8eIPG0IqD9WfC8hyy+cFNxKFIHDQK1PIUsYUUVTU=; b=mQfM1T3EX5uJSldl
	y0nLCBSFRopw/HsVMpBS3AbFzIq8FbAZtCh9e7AwDdoSyFqAxRuEOTqewXzQjCSx
	HrxwDjLmCkLEBLydRlPozNb3alSwboo5CboN/3xnlmwxbqSFRc3an4SMSI4yHSOU
	C9rt7nYivgwcYqHdKcpeLxtZoUkwzPoRMidyPgjLK1B37Q/NWdq7THv3qiKBakMo
	Z5J/PMLyruhSmyUp13n1XXxcrtsrcgofKuSVRCIjJApk3q9sSwEOW1elAHr5vooq
	AfjQ2FMRUfojQ7UVPtw1/xDOU5t8Fg0EGSBcPJ0la7Rk7dcQz6huIhgQt5vAhod0
	KeV1tA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1yf6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:01:38 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2ca2a4489so109139137.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346897; x=1797951697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQW8eIPG0IqD9WfC8hyy+cFNxKFIHDQK1PIUsYUUVTU=;
        b=bVTKsgu7mpKyKj13Bl2pMznSpRhd1vX+mCHpaq9/qDZ0KIORr75qT+2BHsjMNkpAd7
         ztv8QARloewBJT419Ae6uPjegZrmE/kXSGeap0lkvKigp7wRVbyseqjfLYvoMKkesaOJ
         vqCZPH0gnk4pKNdhfmpRgMqnpau7A+sjpB/Cbj7YlIdN2GqNv7koy73km8pS9sSM6Jjj
         +u/jDm/hAEpKD0HQP6HbX7QAKqyJ7rntnDQZHM6q9jQv5RHVTp+Fdn0GNC54ohXE9B57
         QLplb1pKC0DrzOhpq50X3AbiWYW58t4YDjudP8bXL1G0x6QS90JjVm9fHKvSUDgY4cgW
         2dEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346897; x=1797951697;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQW8eIPG0IqD9WfC8hyy+cFNxKFIHDQK1PIUsYUUVTU=;
        b=B+CsiHdjMmqZOAE89gTSdVEWLUTgMN55BVa+qA41zFRFGAtC+pq6XwrcInJpN48fWi
         oX1Ckhki1Q1uIdk7Q9wf+PmcICbLO0xU84pQdCRewHjVkLknTH6NPS14ZrgzX25J6cq1
         xIT5a/Xjrk2cHdvyJbCDkoKw0oV/2+dY1ByHjaLQyqR3+F7Pd+ry9LRuu0s0m0oS0xTl
         Q6h8ax5URJZX2Sj08BcTZGYDQ04AgZBHjW/M5Qse+cbPHpMiqamktIrL2g5h1Ow+jFSz
         xcg/1aeLYozyzvFZVdlPf8Zcr39XcTNo5GPZLfQHDdOv0uwjNG4ZofMmW0cCR4gBNPCz
         B+zg==
X-Forwarded-Encrypted: i=1; AL+hErE1rN+s++WhVkfmMfEsACt8vqWxsVt8sUV+RxUEnm/pakCX8nyxHavL4scOZVtxGo+/CjO/ZAaKdZDJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEAnyWmvjmI3CNn73ISE/s2adFpKdaJV4v6M08hHl5tDlCAlkTh
	owXhT48VjnN2isQMZbMAYW7rFB8aLkPfEhZhTPftcFFQGUzesdCZm4pckxx97T/IodcgH/naboo
	5JSv4crB3T0IWrDsD8pusosk0xZ3uSUqiWcCwg8OURW0qAsMoF0REo6UYL/sLf9Bo
X-Gm-Gg: AZFdTZfu7PuUvGpyku9b7Zf+eiJDo2bY09O47txAlX9A6Ohr9Vo1hxqK8YhvdqFPo1P
	VP8Q3vjnQO8OizAk5g84N06wXSV+hEf2n4noGZ9UTiNe8R0EJV8C/14XWtDlXZRTpK0FzgMqvRg
	vNZe5VoQMR2kwFCTfO9tNu73kXfKv/f6/d00x5Ekr4GdoqBiY9hKRYMrLaEYKH69PiJhqTABp30
	CzxjPcNG69gs3hZaS01QVzq90aFGvWOIMrwrlgWhPsa4abT5jVaxBIggS+kT1CPZQ1rz6KhclNs
	IhLgs/ePQJyxyo+WEJK/VggF3CuFrZhZiQP2Y82EHjAjIkf8LpvELV9uNnTx0hn6V3Q897Dy7mP
	mCHb5eLanPNLMEwcbK91F6DzKgY+sOvc9NMvYFF+HygPPYkZxB1CwVmvPWCZn+DV5j/1zx+jYK8
	9F/199tkAIIL64aktrBx4zJ9tFO3/RTjJ2nHo=
X-Received: by 2002:a05:6102:390e:b0:7db:177e:826a with SMTP id ada2fe7eead31-7db8df42fa6mr4605387137.15.1797346896879;
        Tue, 15 Dec 2026 07:01:36 -0800 (PST)
X-Received: by 2002:a05:6102:390e:b0:7db:177e:826a with SMTP id ada2fe7eead31-7db8df42fa6mr4605292137.15.1797346896174;
        Tue, 15 Dec 2026 07:01:36 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm104421795e9.4.2026.12.15.07.01.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:01:35 -0800 (PST)
Message-ID: <a1d67d77-cc12-4b37-a9ec-c1b73751b7e4@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:01:34 +0100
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
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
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
 <d8006251-f784-4a4f-af8d-1a2cb2de83e2@oss.qualcomm.com>
 <7f3d7b5f-e081-47d0-9b53-e9d13dc46d21@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <7f3d7b5f-e081-47d0-9b53-e9d13dc46d21@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX5uF+MxYf7gO+
 K/M/VhLMUrImrSyJ6cwFNAM6kwDchu7l/NWEnZvebOZGtmoT5+9yI/udtr/p+zHy10O+4fLEaUe
 CVyMaweS8SKc4vdu9lY1MGnmsHEqqb0=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b215652 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=oksX2AK4rizoCuQK20gA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: pWEvSd7T6YISoqeGxLxmEX6IHmgRIVhC
X-Proofpoint-GUID: pWEvSd7T6YISoqeGxLxmEX6IHmgRIVhC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX7HBZSS6jo6CZ
 nVQdb0z4jp4EY5x/OKlbBvb4/hGOIKHpShg0bWsKthwYpZYoeKi4gzw+FsX10jZll7KLqlDgc02
 QNHNl1wuhCyzArWa7YyZDWNCmuErv4aK5rWQHN4BSY4JsEUFz9Otw1A9XJofnle/HaN9c8A68dH
 aqt2Td6Wd+/4GmhnjCCz9X8LT3To/1ZSDjKpddvllKjIzbowC5HvbvXiB+8029dIvGOxXzYtNF+
 a06xMbgOc/c5ob1C1679NNGCPh5XDgjaQ+8qFKWB+J4cX35R4g84ukZc54L2AQmQxNqEgAK3OS6
 HthJeMEwexDm9BFLl4G77RDVTb935YlxL34tyLllGtd/ALYyc9U00BQ1jA7hodaZt4YDhRYVbRK
 nxAwPKs1Lqx3RUdlcYqOXo8I4uTfZhvFg4Mw0c0ddnQhsT1g5Liltef2Azh0EGOnLjbiJ6Jkv4f
 5CTBAj9tTQ57Wwy0eqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059



Le 15/12/2026 à 16:00, Manaf Meethalavalappu Pallikunhi a écrit :
> 
> Hi
> 
> On 12/15/2026 4:46 PM, Daniel Lezcano wrote:
>>
>> Hi Troels,
>>
>> Le 13/12/2026 à 08:57, Troels Vognbjerg a écrit :
>>> On Fri, Dec 11, 2026 at 19:48:46 +0530, Manaf Meethalavalappu 
>>> Pallikunhi wrote:
>>>> This patch series introduces support for Qualcomm's SPEL (SoC Power
>>>> and Electrical Limits) hardware, which provides power monitoring and
>>>> limiting capabilities for various power domains in Qualcomm SoCs.
>>>>
>>>> The SPEL hardware enables:
>>>> - Real-time energy consumption monitoring across multiple power domains
>>>> - Hardware-enforced power limits with configurable time windows
>>>> - Support for up to 4 power limits (PL1-PL4) per domain
>>>> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
>>>>
>>>> The driver integrates with the Linux powercap framework, exposing SPEL
>>>> capabilities through standard sysfs interfaces. This allows userspace
>>>> applications and thermal management daemons to monitor energy 
>>>> consumption
>>>> and configure power limits for optimal power/performance balance.
>>>>
>>>> This series is based on top of the powercap hierarchy patchset [1], 
>>>> which
>>>> is already part of linux-next.
>>>>
>>>> [1] https://lore.kernel.org/all/ 
>>>> cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
>>>>
>>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi 
>>>> <manaf.pallikunhi@oss.qualcomm.com>
>>>
>>> Hi,
>>> I was trying out this patch set on Asus Zenbook A16 laptop (UX3607OA 
>>> - Glymur) and the
>>> wlan power readings seems high to me.
>>> What is covered by the "wlan" power zone?
>>> Are the numbers I am seeing expected?
>>>
>>> Measurements  and calculations:
>>>     # for d in /sys/class/powercap/qcom-spel:*; do printf "%s - %s - 
>>> %d \n" \
>>>     "$(cat $d/name)" "$(date +%s.%N)" "$(cat $d/energy_uj)"; done
>>>     sys - 1797146497.399841265 - 1574556640
>>>     soc - 1797146497.403290791 - 416479492
>>>     cl0 - 1797146497.406641410 - 38297851
>>>     cl1 - 1797146497.409338061 - 128548828
>>>     cl2 - 1797146497.412391228 - 144178710
>>>     igpu - 1797146497.415738461 - 13119140
>>>     nsp - 1797146497.418881837 - 475585
>>>     infra - 1797146497.422992987 - 86732421
>>>     mmcx - 1797146497.425857661 - 5271484
>>>     dram - 1797146497.429378074 - 55445312
>>>     wlan - 1797146497.432394156 - 836980468
>>>     mdm - 1797146497.435532064 - 0
>>>     dgpu - 1797146497.439200864 - 0
>>>     # for d in /sys/class/powercap/qcom-spel:*; do printf "%s - %s - 
>>> %d \n" "$(cat $d/name)" \
>>>     "$(date +%s.%N)" "$(cat $d/energy_uj)"; done
>>>     sys - 1797146508.899871381 - 1931773437
>>>     soc - 1797146508.902295060 - 527566406
>>>     cl0 - 1797146508.904701186 - 40932617
>>>     cl1 - 1797146508.907538777 - 171462890
>>>     cl2 - 1797146508.909714640 - 188040039
>>>     igpu - 1797146508.912117120 - 16180664
>>>     nsp - 1797146508.914704291 - 475585
>>>     infra - 1797146508.917318285 - 104117187
>>>     mmcx - 1797146508.919815611 - 6354492
>>>     dram - 1797146508.921845378 - 68367187
>>>     wlan - 1797146508.923840874 - 1009947265
>>>     mdm - 1797146508.926073561 - 0
>>>     dgpu - 1797146508.928714065 - 0
>>>
>>> Time delta for wlan readings: 11.491 s
>>> Energy delta (uJ) for wlan: 172966797uJ = 172.966797 J
>>> Effect: 172.966797 J / 11.491 s = 15W.
>>> Wifi card: Qualcomm Technologies, Inc QCC2072 Wi-Fi 7(802.11be) 
>>> 320MHz [FastConnect C7700] (rev 01)
>>
>> Actually, the 'wlan' label is misleading because it is a legacy from 
>> the hardware documentation where the register reading the power of 
>> this line is called 'wlan' but it is not the wlan only but also more 
>> M.2 devices, 3v3 connected devices, or anything a SoC integrator wants 
>> to connect to.
>>
>> TBH, I don't like this name given its multi-purpose, I suggest to drop 
>> 'wlan', 'mdm' and 'dgpu'. Keep 'soc' which is 100% correct regarding 
>> what is measures and its purpose vs the powercap framework.
>>
>> Let's add the other nodes after clarifying their purpose in a separate 
>> series while having the base for the SoC power capping.
> 
> ACK, I will update powercap zones as mentioned in V6.

Thanks !
