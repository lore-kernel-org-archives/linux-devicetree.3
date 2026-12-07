Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628168;
	b=Pd4K4bDJZpLyOn4CdYvKez52bpYpKhTxXCo8Oo+yZyTBJFRYiXTvDA12xO8MngD7c+69
	 8Noix/gpBmFHsGPUw8f5IgJrH9EhvXgMAy7qBNgH8Jz5RzkY7bsygNScnY4XcgPyy5HyG
	 Wj6TQv4pAiD2Lcf9SgqeKFmdEqVvGQDaR3FubEJWN8gFtcnZy5i4Z6CNztAlmz4YX76AG
	 n9SrIAtCYlINW9lshzCAskkb2/i0DVOeCn0SkD+6KHB7RnHAau1hjS8KeMaMzIF/6DnOH
	 pEam3XdOggT0bq7dY0frYJm4Ipswhy3/RXt6vVnNphDRpUER3jGllQLETzJKYc+Ga9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kCs4kzoT1ZM4PoQ7BJM6IoT/RE2lZp34ZQz586ClzPo=;
	b=0zc46XRDiNTrFKSg7fsWItFjLNc+COWGS2YY3Vu8CiUvrhbitFy7y9aL8NSPkbXL+sXu
	 zizucWjtE4lQ7DoYDp3WF7bBhpWYG7SGsPqNYDYtLgJbfvLihOuKf2gWJQFPat7ngu/q+
	 8vyHkNiey0bNkCUuOkXyX0DAS/x0F7d8J3ckOwAmINJhfl192PigOmMz9uIYitLbpFClM
	 067qkYRaQjIt1FthjVbdU39Xo3UvI177ooS2nmRWmMFJm2jTD3BjebmEzMnKZdHQ2PO3K
	 wZ/3DPhl0tTAok6IaPFbSuN5YoFtADkWVpSJwZZIoPMugoQzRzd77e+1g+oU5bHG4vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DNvYcV4J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hej9D6H9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A686606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 07:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A686606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DNvYcV4J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hej9D6H9
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76juNK2321785
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 07:22:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kCs4kzoT1ZM4PoQ7BJM6IoT/RE2lZp34ZQz586ClzPo=; b=DNvYcV4JGlu6kFxG
	mJzUo1uDOW1wtq6jQ0xlerewy+vRIckp/NDPKL8OnR55r34R3TTO5GohA8XUyxOZ
	QqenvVbrSYi8OYERa6LPD3tjFsh2UK5Cs2sYyaMssetM7xYxTsWKXFSRy5jZiOmw
	WZCucGbL4iKOBceuGxa3DWoWMnyaUVpeH0aPHFVKIs0v0Ed2Cz6vtxtWLOAWv4UW
	ser3HQsLbFABRNK8R6h/4ap6vgQDLtE8m1ExzR0/WEMOkUfHysCFltPuqU/Q1NTv
	CHWpmOJfUYWqst4fiv5Qs3rgnzM43vn870DESmo15v0hDz6CLfDbkzeUu7I5Bd39
	oMl1CQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs67s4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 07:22:47 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so74697b3a.2
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 23:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796628167; x=1797232967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kCs4kzoT1ZM4PoQ7BJM6IoT/RE2lZp34ZQz586ClzPo=;
        b=Hej9D6H9Wqz+xiWRREHH3LFr29hvch6UTqjfnSO5zSIZ96XdBQh6oYoWtC2bJjsoFy
         H2yI1YS2TFdfbBMeTioJYcTMM7yBRTMZpywhAa2ysXyR0pIlx4YXf2WJUxR5YgqQyNTZ
         qJm3+k9tqsBmSHQ/k4lpAoqnPnZbNYC9Pox2nVJ5Wf0Jxa8gTYib0K/QIpnP2hjWuFKH
         FsOO3fytnnRe/RR6XKsJUiS0Xz1s1QMO7w7ys6rrgtrumjWu6l9bRW0gcqIVemxWtcqd
         cyt1C4fs3/0foZckpgbCvZZ/cNwkZvBA7LI55CMt9jZ8C8jQjRrqyp/PjZQqU9uhnmv2
         1rgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628167; x=1797232967;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kCs4kzoT1ZM4PoQ7BJM6IoT/RE2lZp34ZQz586ClzPo=;
        b=rpMJVBJrpd/YhUREz7lEEbJvofn0WUqA2ok2kJ3U7EukyTP/fN6B5T26pHlrOv6+iT
         GsOGmxLhTBR4bWfc43vSwgaYgJ1goAzXj5o1qILgz6nMDLJ74bY5+w4chgDut7uI5V7N
         5mocmiYRyaP0UMZvbVo/Q2cHJXonVf8npUPib1e0d9gqDO93XCuRCSl3e6czSEK2iP2Y
         M6K8RXNzSQIxDBBbCBkd/m2n2rxDhpkeOyOsXlzw/c6UOp4D17VQhvxw2D8qzsahtjHW
         4fjQHdsm321u8mOIyQ+t0Ks3XFRyju8S49BHkr6L/O7mrymV/HLFmy/JhJY7dEQfh2q4
         Qt3g==
X-Forwarded-Encrypted: i=1; AL+hErG578MifdMlPTdYcMRAzE/UDX5v23eA4qTnqm5cLnZ83oNNAt2gCH9rCJCsiogN2AzuAUdbaoLZmMYe@vger.kernel.org
X-Gm-Message-State: APuU4Z+du5aXlOiH6DutG28N409zG/COL2XcNq/X1UaICPT8XX5YHpyc
	JokrjGYqRlZIjJi4TcqRoAuk0hmJwETb7Eb7ucz4GhYoiGBNUew9UOpxCidbyPgaq3KvXbso3VJ
	vsY5GKD5MMgq+riT7zNmQqzVnBvlHCNRMeKC+ztnBhzFhO2JpqWhROHDF8rfSss98
X-Gm-Gg: AZFdTZfsPnLkqtHzhvKiDAEvmjCPQju4EsQSOw34eUOTapss1sJtPh/H2RRdLJ8QoUm
	Q5Tdv1x8hnj63UA7cK7vlwtZuet6aJvLMMZMCuKHtXnAekjBROKSbO9WT9yMDh5iSjFhmWIuzRY
	AYFA1L/IwWakglpdFLIEBxeoT1sJzN+vB2YAP0C+nZaiJmdwAlT+B4pfeErbvBCH4yq9LO+nvFj
	ipK8CUM+HsbilJ2pGyBUorUczrsGX8m60h19nDYsc2k9AOV5WEv1iHvhCf1Iry003M1TSiiaxq+
	H9wjbsNhV5Nj5VAA8kJ2UMz/A9GBs2XWEew3A4ZR0L/cEOdsvWFm+BFSGcAVEVcUYLI1pYtRdZP
	tZWVwMoV0dvHQgTkLPlwxgpJE9cId2dp+oK0f/GUEXhzfpn4xruueV8whT9F9tDRLk8faA6Hvh5
	zn8wtEPwCbAQmdj5AkiT5OEbzL42ye/SR6jd9IqVtUQkitHtbp/h18+bTgD23vjw6lbXe2iAJAD
	g==
X-Received: by 2002:a05:6a00:9084:b0:8e2:c9c5:329e with SMTP id d2e1a72fcca58-8e2c9c53609mr586530b3a.37.1796628166844;
        Sun, 06 Dec 2026 23:22:46 -0800 (PST)
X-Received: by 2002:a05:6a00:9084:b0:8e2:c9c5:329e with SMTP id d2e1a72fcca58-8e2c9c53609mr586500b3a.37.1796628166347;
        Sun, 06 Dec 2026 23:22:46 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e306daf314sm83566b3a.57.2026.12.06.23.22.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:22:46 -0800 (PST)
Message-ID: <f376af80-2c9f-4fc5-be99-d66446e9ecff@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:52:40 +0530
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
Subject: Re: [PATCH v4] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Rajendra Nayak <rajendra.nayak@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129-mahua-surface-laptop-v4-1-b6ceb31303fd@oss.qualcomm.com>
 <42a4b218-f55b-4e36-8ca5-efe534f4eba4@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <42a4b218-f55b-4e36-8ca5-efe534f4eba4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX6gx0v0YHrMqI
 jCcAu8lgEH5BwPcmM0WNgsLy+8jFkWmz0gU7v2RDnTuB53seLTI1eMBdALrMPboYBwoUZSApwu9
 9GxEya9q+MiKRCuwq3GSd9fLC1jTMWYEHDVnRIjWKJBoOUnIu41+ld0+7S7eD4zlIOn1DoMqJ4r
 6JStSKOsiMAzkSVTWIO1CV2qgcgs20e8mO78qV5wiWwQ9M4Gamd/8gHT0pjyR0thJFccJdgsXrj
 s6vWKFKRZbwr7PMJOvfV4izGXmeLm7Y40KlWH7pUJgUQm5397MzoumbsViovunMSR08wQpHcBQe
 HCdfHlUdJgz42XdInPLvUkBkO2iqVUTe3VuabjLSfhT3B9I8Fq/4VRtagFTMIeBpymx4pSErLyO
 6neEPQVkMQZCPa4JQCoNW/OnhfHemKL4X7iRTNukCgWZhqpmRHLB5w7FZ518NBYtNrONKWNRMa9
 LwjgUmKvWKwPPADJBFw==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b165ec7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=D4izCfKxKeAR1pW2kqQA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfXxXJ2oO0A7xUE
 jTeL0inK0zajNTSsCGTmSV1JXpXog1NZvHXObvfBZZVKrNmhnhVOo1x5S1/RlxE/Tve+ZtiaCUw
 Exj5+w3BYJ9ipfJG7O1bgB0J0FjPFPA=
X-Proofpoint-ORIG-GUID: PMPDT-JDFFtivN2Y6nk2Z0PehZc2VP4y
X-Proofpoint-GUID: PMPDT-JDFFtivN2Y6nk2Z0PehZc2VP4y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070019

On 12/2/2026 4:12 PM, Konrad Dybcio wrote:
> On 11/30/26 7:58 AM, Gopikrishna Garmidi wrote:
>> Add support for the Microsoft Surface Laptop 13.8" 8th Edition, which is
>> built on the Mahua SoC. Most of the board follows the Qualcomm reference
>> design. The keyboard, fan and platform profile sit behind the Surface
>> Aggregator Module on uart22, same as on the Surface Laptop 7.
>>
>> What works:
>> - internal eDP panel (link capped at HBR, see below)
>> - both USB-C ports, data and charging
>> - USB multiport controller behind the two PTN3222 eUSB2 redrivers
>> - Wi-Fi and Bluetooth (WCN7850)
>> - speakers (2x WSA8845) and the two DMICs
>> - NVMe
>> - keyboard, fan and platform profile via SAM
>> - touchpad and touchscreen (HID over I2C)
>> - lid switch
>> - GPU and GMU
> 
> [...]
> 
> 

Thanks for the review. I'll fix these in v5.

>> +	model = "Microsoft Surface Laptop 8th Edition (13.8 inch)";
>> +	compatible = "microsoft,surface-laptop-8-13p8", "qcom,mahua";
> 
> An LLM flagged this discrepancy in the SSAM driver:
> 
> drivers/platform/surface/surface_aggregator_registry.c
> 521:    { .compatible = "microsoft,surface-laptop-8-13in", (void *)ssam_node_group_sl7 },
> 
> [...]
> 

Right, I sent a fix for the driver side [1] and it is waiting for
review. I'll list it as a dependency in the v5 cover letter.

[1] 
https://lore.kernel.org/r/20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com

>> +	sound {
>> +		compatible = "qcom,glymur-sndcard";
>> +		model = "Microsoft-Surface-Laptop-8-13p8";
>> +		audio-routing = "SpkrLeft IN", "WSA WSA_SPK1 OUT",
>> +				"SpkrRight IN", "WSA WSA_SPK2 OUT",
>> +				"VA DMIC0", "vdd-micb",
>> +				"VA DMIC1", "vdd-micb";
>> +
>> +		wsa-dai-link {
>> +			link-name = "WSA Playback";
>> +
>> +			cpu {
>> +				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
>> +			};
>> +
>> +			codec {
> 
> 'co'dec < 'cp'u
> 
> and the link nodes should be sorted too
> 

Will sort them.

> [...]
> 
>> +&rpmh_vregs_b_e0 {
>> +	vreg_bob1_e0: bob1 {
> 
> Some of these regulators are needlessly redefined vs glymur-cob
> + the label diverges from there
> 
> [...]
> 
>> +&vreg_l7b0 {
>> +	regulator-min-microvolt = <2790000>;
>> +	regulator-max-microvolt = <2792000>;
>> +};
>> +
>> +&vreg_l1c1 {
>> +	regulator-min-microvolt = <832000>;
>> +	regulator-max-microvolt = <832000>;
>> +};
> 
> And most of these overrides are probably invalid (or neutered by
> something else in the chain, as PHY voltages are preset for a SoC)
> - see the consolidation commit
> 

Thanks for the pointer to the consolidation commit. I'll drop ldo4 and
the twelve overrides of the CoB rails, and use the schematic names for
the labels. I tested this on the board and the rails come up at the CoB
values, with NVMe, Wi-Fi, USB and eDP working.

> [...]
> 
> 
>> +&tlmm {
>> +	gpio-reserved-ranges = <4 4>,  /* EC TZ Secure I3C */
>> +			       <10 2>, /* OOB UART */
>> +			       <44 4>; /* Security SPI (TPM) */
>> +
>> +	edp_bl_en: edp-bl-en-state {
>> +		pins = "gpio18";
>> +		function = "gpio";
>> +		drive-strength = <2>;
>> +		bias-disable;
>> +	};
>> +
>> +	edp_reg_en: edp-reg-en-state {
>> +		pins = "gpio70";
> 
> Please keep the TLMM subnodes sorted by pin idx
> 

Done, including the sub-nodes inside pcie4/pcie5.

Thanks,
Gopikrishna


