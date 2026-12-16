Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428673;
	b=by+8jNMRIdUi8ETN8OM+v9RuSHP2lg8EPMBAIzN5Rftlx8/Z2WOoKaEn/r1auUrlLxvm
	 e0UBkK2GpYQ5pY9Zi1IEhL6lJe7cvve4bdXvzaRpzZoUs5ZVXnbtufvhXuxZCLZI9guX7
	 m4Vwyx/CC4dfIPk8jzBWa5Tyiv2x8NkVMVmE0gQvb5+XBapRQH0fLmFBxyzoM1m2PlvPy
	 vrFxqztId8+HkO4EbvSZiu06mzsiK1jhAXn9Lyk32NZq082vss4LloQiwGHmGL0f9qshL
	 o8dwr2p2S1KvCyaE2oRtwKSr6UXRmZYekRFEyw4YzgiGT9K3xJkV6iMxGpCEQCP/qMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428673;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0yoM0n/bVxTAXeSlsxaOfBOooODQG6qnZTnZMj59FH0=;
	b=s7dOJ1AK0R9FqA0tLc71Hh5dCWLIcRxWHYyWYt7P7vqsWS8+XykOic/N0dRVUYRBzlWT
	 hecP35/vq4VTtc9a2L8TPLWpVnCWJMRP/R0nYn2HR9EZvit4SpbCWHXRaHM42YDy6J+T6
	 tb2MYNG+GJtfiilK9GBij7gRlzuRBCeYtGlCLXXIO/hTcfO2DoSft1AdpqnXWhmPZM4NX
	 NrhU6oLHbeg40KkdhcCOnU/qX2T5QBkOGt+UnqYqOgxlHk0q86GmnO7CB2bnVk0PjwW/i
	 zBe+bJzpkYJ5NClLcSmhk0HB1/Ir7BdqK7PHv3oo6rBYXCikezBHVqZCGUyrMu5g0fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UE+gx35Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LPhJiQ/C";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC17606A32D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC17606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UE+gx35Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPhJiQ/C
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbL0J258930
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:44:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0yoM0n/bVxTAXeSlsxaOfBOooODQG6qnZTnZMj59FH0=; b=UE+gx35Yp6JAIzuq
	Wd+j59sM+TZN7XljCC4E5SYCSQiw/z1H4lXwmLrF+wMoQyFARMYKl6YMwOVbgI14
	LsF6bs7OSjj7xDb4lIBgUdBVUQaOnFxoqG3y0cpcNftf60JZJbpPPATcBK85BMWC
	EXajtEdDGCuWAkXQWlWs/5UbKw0UN0uZePx6g9tI+zCezqewS5x+chKvfQ7hRIFy
	o8yp5r5BOEFmvFSmCkv5qWfl2+YhI1jW/lvG5bFo4U1P4AtNQlpyUvIEmsPOlEVw
	ada6VpAbhjX7AKVt7dQs25p4EqBIkcpjgxxkk5ohOfeRSzW6ILJDhkBb5yYn69Mz
	4ukM/w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0h0df-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:44:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b494fe37e8so327913a91.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428671; x=1798033471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0yoM0n/bVxTAXeSlsxaOfBOooODQG6qnZTnZMj59FH0=;
        b=LPhJiQ/C24ZSWJ+/CuJ492KbHe6PKxsVsWcPRy/JJyB46zlwOHKcD654ioK1sNr+j0
         0yOK36huasxIr0zQBnaq8U6HteFBfhdrWzDu8dcFwnlj5CrPMty8de7U7KUqFlukNWuf
         0+YCA2i29PIYN40Kg83+uS1KclGAWs09D3cEFWlY8q91vW1pCsKCfEMtHlBKr6NxyUdB
         lEncUDCNxoKnbgZRZg8BDoHDOQNTk3TVi3kHKIiecuDPzLjD/6wZqj3UlNG4tYFDFOTO
         KqPBoS0DmMkog+ftUIu3YGL0m0BfMVrB1Ji8FWVrF5eIHn1rJXjWUl4tKmwmwnyro9wF
         vFJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428671; x=1798033471;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0yoM0n/bVxTAXeSlsxaOfBOooODQG6qnZTnZMj59FH0=;
        b=u4+bxHJeIKLSpxKO0KmhswzTDzR/JRQlVpuayKw9CBMcUIdD0R1+XNUpAoKOlzGtEM
         sOD+9skhdxX2cuBKdjiUdCUkNWNbfAsvd8JhWNCLOghgdxqH19db/ZCgFIn7iu0rpsNO
         fMPAsdeN+MDc1UPRzX8Yw8/ZCXzL4M/zdkgf2g6cPkVe+3nhDBsRfmJ126saFFXi6NSm
         qCNagQC9ISu9F0Ugl8ot8g3H/phh5EdMg3GQ08GE8/fcXxgd2I01GxRE56b+DDesrEOX
         8N5K/K4DbhXurQWAT+F1iOnIp5Hko8osQdNRWF15e4HmxzJKJBeVpS/dNoyLLYZYstRn
         Zk8w==
X-Forwarded-Encrypted: i=1; AL+hErFJDnvo2E8c9pISwpGEmhaSMZ1EWhPNMTzESIxtkBQk5J347pTBTkr0fC2j47vvezFrA+EEfcj7fuq5@vger.kernel.org
X-Gm-Message-State: AB4q+uENc9RX45ormTgf++dmxdxjempMZK39o73WV62u11AhrKPnixI+
	NqJmAKsnKlG5+moY2PUF/p5XtwRyYqYbk4VBR1ofpXlcnRe5AAjvLZ5vB51PM23/Hbdm35M6Mzq
	ML4nPKsy78XQ0S/JdMtfVDkQw30NWEIMlIhV1U1wSD+nzWX4azDPyzjdUdBOC+/ix
X-Gm-Gg: AZFdTZcJ/sfbq/X6Bj+NC7485lNHs5nOElb3OD6TFymKIE2i8+EprwPjn2zX9SNhqWP
	EqNH5o3VrHidMuXeoEPmTAc5uWm7KvGI/fCoIJ5ynn3P/lKhoXQFKQDac8KYno91za8X25hQf0a
	5boV+RK+k1G9B7Pw1uOhlsS+fsbcQfeE97YEcV4s/DQ8apt4AtVKUZ2fUX2qOuZM5cxBMjmEnpK
	jFqW7giEudysI1FfB06L0VRlDNEnmRnhWTNwqS4OY1TFBA5l4kaGMHyM1nBKTdQ2GHdc9rjbzln
	ZhIJypGYmphF9T/fOn/k4OWMDsPqEUysag4gJq/DiL0JdQT5u8PYUt/x4Y3FT2IAB38wxsiWb5v
	m8EeawkuFG3WRc5SSD9sPNAFpkDKkcbMAnhjlTUrtAfOppsqB32r066zVRyvVYOwHL9qNch68tX
	kxBw1Tp3VIdVPOfWtR+6vXq8MeK3fPez/+4YSo73EJ7+ZNcemINeBRkAkR0Lsne74abRwO8Tae1
	WE=
X-Received: by 2002:a17:90b:530d:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b945f06b34mr4693487a91.2.1797428670480;
        Wed, 16 Dec 2026 05:44:30 -0800 (PST)
X-Received: by 2002:a17:90b:530d:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b945f06b34mr4693440a91.2.1797428669915;
        Wed, 16 Dec 2026 05:44:29 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm5363493b3a.10.2026.12.16.05.44.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:44:29 -0800 (PST)
Message-ID: <ebddc0b9-5f9b-4da5-8af8-df2f047ca936@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:14:24 +0530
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
Subject: Re: [PATCH 5/7] arm64: dts: qcom: monaco: Move platform resources
 into monaco-embedded.dtsi
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-5-39a5230075c0@oss.qualcomm.com>
 <6334389b-225e-4346-9375-1c273831c3b8@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <6334389b-225e-4346-9375-1c273831c3b8@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 521Eq2l0MdGJm12nEFBbHum7-dIY60z8
X-Proofpoint-GUID: 521Eq2l0MdGJm12nEFBbHum7-dIY60z8
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b2295bf cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=QMLQDsPoGNfF-5m4kqcA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX3DPbXO7QAfEL
 XC9n6hneHOKqLpkYgvS2LHmZ11myXW+VRzFy+kPH0+CvsGs0DdcEE9tgpIMInPPBvAlw5ygCsf4
 aAPICO7FdFYgrilAp/CZJY4YT2QSSo0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXymMuBPpEwI9X
 R880PtvxbDlH1fVksH7Bi4LJ3CLEQrMcUbbDpoO3x89p+oxoMpmhk9JWhUKHvwff4Uae2F9VaV3
 SMsFFY7qZCtiEs4+JCLulOpy31zD+HdsrKcNyRMCDMYyWvlTmFVbQ7XlQ9R/FE1hSXsUTOCyWys
 iH6bxPElH0VfGqE80AJvsOloa7xbK4cWWwBNgg832uZ8XI1xD2l9b1i/4hE8glQyqs0iuWk7pkt
 eNxjsfwgr11M7cDNLxH7650nnY/1rUPs7Ir1Q8xBDh2EiT9BhVz2R3uaU3vgzQHk1r7IKuGqcgh
 SMb81uf5JMR8NVYq5tRti6SI3dShcOxLdpfb8LPZyedkzKC+oXasClNCThAkfllTnzPEk/5TKbT
 cnzRGNF2ueKrTF/8oxwod8JE26Yb9S6s+5LNCOdt8LNEDAxm8KrGIXGfApldqPJV4WaErx96dSZ
 h5tiJebAKNSM1RDrUSA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054



On 12/16/2026 1:32 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:49, Ninad Naik wrote:
>> monaco.dtsi is going to be the base device tree shared by both Monaco
>> variants. Platform resources such as clocks, regulators, interconnects,
>> pinctrls and PHYs are managed by the operating system only on the
>> Embedded variant, so move them into monaco-embedded.dtsi.
>>
>> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/monaco-embedded.dtsi | 2458 +++++++++++++++++++++++++
>>  arch/arm64/boot/dts/qcom/monaco.dtsi          | 2208 +---------------------
>>  2 files changed, 2461 insertions(+), 2205 deletions(-)
>>
> 
> Srsly, what is happening here!?!?
> 
This moves out of monaco.dtsi what Linux manages only on QCS8300, such
as the clock controllers, interconnect providers, OPP tables and PHYs,
and the clocks, power-domains, interconnects, resets and pinctrl
properties of the devices. On SA7255P Linux does not manage these (the
firmware does, over SCMI), so the shared monaco.dtsi must not have
them.

For example, the UFS controller:

Before this patch:

 +------------------------------------------+
 | monaco.dtsi                              |
 | +--------------------------------------+ |
 | | ufs_mem_hc: ufs@1d84000              | |
 | |   compatible, reg, interrupts,       | |  <- stay in monaco.dtsi
 | |   iommus, status = "disabled";       | |
 | |                                      | |
 | |   clocks, freq-table-hz, resets,     | |  <- move to
 | |   power-domains, required-opps,      | |     monaco-embedded.dtsi
 | |   phys, interconnects, qcom,ice      | |
 | +--------------------------------------+ |
 +------------------------------------------+

After the series:

         +----------------------------------------------+
         | monaco.dtsi (common to QCS8300 and SA7255P)  |
         | +------------------------------------------+ |
         | | ufs_mem_hc: ufs@1d84000                  | |
         | |   compatible, reg, interrupts,           | |
         | |   iommus, status = "disabled";           | |
         | +------------------------------------------+ |
         +----------------------------------------------+
                  ^                                   ^
                  | #include                          | #include
 +--------------------------------+  +--------------------------------+
 | monaco-embedded.dtsi (QCS8300) |  | monaco-gearvm.dtsi (SA7255P)   |
 | +----------------------------+ |  | +----------------------------+ |
 | | &ufs_mem_hc                | |  | | &ufs_mem_hc                | |
 | |   clocks, freq-table-hz,   | |  | |   compatible =             | |
 | |   resets, power-domains,   | |  | |    "qcom,sa7255p-ufshc",   | |
 | |   required-opps, phys,     | |  | |    "qcom,sa8255p-ufshc";   | |
 | |   interconnects, qcom,ice  | |  | |   power-domains =          | |
 | +----------------------------+ |  | |    <&scmi3_pd 0>;          | |
 |                                |  | +----------------------------+ |
 +--------------------------------+  +--------------------------------+
                  ^                                   ^
                  | #include                          | #include
 +--------------------------------+  +--------------------------------+
 | qcs8300-ride.dts,              |  | monaco-sa7255p-ride.dts        |
 | monaco-evk.dts,                |  | +----------------------------+ |
 | monaco-ac-evk.dts              |  | | &ufs_mem_hc                | |
 | +----------------------------+ |  | |   status = "okay";         | |
 | | &ufs_mem_hc                | |  | +----------------------------+ |
 | |   reset-gpios, supplies,   | |  |                                |
 | |   status = "okay";         | |  |                                |
 | +----------------------------+ |  |                                |
 +--------------------------------+  +--------------------------------+

monaco-gearvm.dtsi and the SA7255P board are added in 6/7 and 7/7.

It is a pure move: in the 11 existing DTBs that include monaco.dtsi,
all nodes and properties stay the same, apart from phandle numbers,
node order and three new symbols for the labels added to the bwmon
nodes, which monaco-embedded.dtsi extends.

Thanks,
Ninad
> Best regards,
> Krzysztof

