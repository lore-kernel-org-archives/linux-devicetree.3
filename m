Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933558;
	b=RvfZwik6Ncn+evOpj2DQffWTOcS/dqNs/1Kk91jT8E/YDvLfhUunxBhazZdVVsQpMWOJ
	 0QblVAgh5Gj/+gHdiX7Nmi7Dkc8YpE2RKMNb2uko3U0z7EBj7LArsHj8HKRMDZRjxxTeC
	 S5eo9JxW3fVv5B8x/DdHkNCdgFmuFhA3lWbJvx+wrbraeDcgBdk91wcaYWVLq/AWzQa21
	 hbHXSDMvsj6uBgvGD40/GvAZ+78ir/ejFSdbnFljLkFfRvY1UGZbffBjLI3nm1SvALnZC
	 oyPwNt7FKrnIE8Tkf/9sJRs1MiToiUX6TwrZupfNo98Jhk4J1Q0nWRsh6IzYA5h4ePg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QeWdJ+umtoVe9MnglHnSIu/xXOQ/cL994X4kPbHMKzQ=;
	b=VRxbQhB89z5nu04w6wFP7c2y/1WxZF/3ls18sK9i2EugHd7SVFhDIcqDIt4X/JA8fiYv
	 vxqwOq0P6WqiYxDV5Ihc9/pDD59V+VK2plpu1AGAWTQGdXiLvzX0C8KpNbaLKAMHuyqZy
	 dLVfKsXpvB+XLGjsWrfuj9rYUDhPUo+w0YL3BdyScwNR4N8Yzp3gzC/JsRwJXKGDiTQE6
	 s2MBCr0WfEc4SSCDiTAC45ap0g5KyCxBfZ+ubsy1qgwO6T6+WyrOpi1UF96F/MxNq3aps
	 smqj2Eqhu8eBDUFqPy9E2kyymkkCuomFZPbKXH1I4+09IIbGpXaHb6tfk1uLM99U1Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CMdqZ17r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YauNXTbd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578C6606A688
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 09:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 578C6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CMdqZ17r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YauNXTbd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BJT41651847
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 09:59:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QeWdJ+umtoVe9MnglHnSIu/xXOQ/cL994X4kPbHMKzQ=; b=CMdqZ17rRRsHVpah
	PE4QrtafyVv3EEtR0k90h6xHSo7yucbXXuMRhj1cYGR7350yC+J/KjxQXn9577uq
	Hy9WqjYCzUZrUU/10qEwNo2IOABEz5pn4yr+Q4luMF41+6VYjnFoUT3BqvzOhhid
	pjo84/D5XCsKbk8njSzXuhFRIBQ0/fVJEd846vIVXPJjPqO2m9uv/7kZdORcK5Nq
	iVZ1ipBew0/q7olxZR6JwGKY4Mls4MsbLnGqjBOCKbNmD2pqTUaRsbsrsJQvqtFq
	UhPtLwzVnyeUO702yHtx7vUDl+EsaIZEDDmUoUByttfjd/rkLhgLSo/U08seDNm/
	oAwfJA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnj9mc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 09:59:17 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f0e191so381725c88.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 01:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797933557; x=1798538357; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeWdJ+umtoVe9MnglHnSIu/xXOQ/cL994X4kPbHMKzQ=;
        b=YauNXTbdznApa+zyF+SNzucD4fTQ96qV63VTfZD10/WRqokF3sGS6zoOZrGnUIZ4hi
         2WvEXDddqpluJrcV13kaZwf2vEHkqSTD0s0wuU9NkEX/WgEadwTpqiP2hOa8XnXi7PVS
         CqyHGs/905Lcw0DK+BZZCoB5+o1uWlIZjSMRnRf0W8NU8WTxxOwylY0bYVDDRCFgEfth
         +JaBf9Hrz1fKgNUeEVBZSThXflO8mGXaqELGsqPJmfpCDX8kSC7HFSjB0Hz6dh82ax43
         IKloK4/mXJowpXfdYSA4BrdwJCSymlJj2KrVfBZAJXRyUfcQPaymVSPQIRRscfnS1Mck
         /c+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933557; x=1798538357;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeWdJ+umtoVe9MnglHnSIu/xXOQ/cL994X4kPbHMKzQ=;
        b=wsvzKT+fyOupbBMNzdTesoT1eSZpYLzR+KCudqTlXS62khVczRshExNkLmZyE4nPV2
         doJnps7jM20NoKvSUhz7vyxajhkOdcv+aij023YSTopY1CO7CvDfYz8rMVAMC4e1n0m7
         HkXd5U7p5yvZkFS081zJm1/wD1nXEZlxmDdXmf+qviuJm1sq3QvYgbkCayHvSoGqlPV5
         tQ5+D3t6owgqI+sF1kzDPh6RstWN5Z+7jsF2nJFWXDtU0EMSG+TAEvcXJ+1uawmYjGCd
         bCuzoJgMc5dZZwS+Ee9BfeKAe+GARgUIonYA/ZANMafiF+G5ZR0vawXoX4wQIoyL86el
         NKag==
X-Forwarded-Encrypted: i=1; AL+hErFJ+oTedg8jJIi+w8ixBsck30X4+IBVJ8NwslAcIMysdmGJOuM7oHLJzace+y1Mb142v96EFyXpudaP@vger.kernel.org
X-Gm-Message-State: AB4q+uFjiv5x5KD7maG4qC41rZY0xOpyA/6lhAC5lHQmpBf43WdgRUpu
	AE2PqjwIrNwIGwwf3IH8YzIr6bkR7GvD8GOZ/PjISaSJKasWGolkklSXVs5iN4fTE0i63OW3WNv
	6GWZjiW0d7/Br1RhN1BKZpZ6RJ6uUSI51qrI4S9xCiRD6zJdf1TfJwQujkLeB5iM=
X-Gm-Gg: AZFdTZf9qa1UncTRef4B2oMZEJt4oI8ShM+eXCbyzRdiAilwjptXqSSxaqTYFZQkXZl
	X55gm0xJuTsx/8+UCViWFpstN6h6acu9lnsYG3ewugf1GIkBdWI56STz6TGU4b/eWi1XhnERMo+
	N3wOfenFrUN4/Nd0ek3IgTiZViXBonryksmsdEfYyNZzCqmsbs+oO4OU/33CkzLDTCv82Hnpwuf
	hBRY/mLTfvvtxMrHE5rfMG8wLELTM2nzaP6zQF0jxjnjuWE0wi9dPL0WnG3EEhC+Gmv4TGdxWUd
	il59Uuw9AGZPDS5z0Euhwq3OLu4MZ4kZayGP29BCWIkrSQzDxV6gZ3SzRN9vel7pD1A10q6mTGv
	HTOlmCuL/swpKhIe2XwdCDFL4G0vKweFK3LSVcPHMClKLcBWxfEs+bQqo2BbRJtcgWqsmHk4dAS
	0TJiLxdNbY3DBe
X-Received: by 2002:a05:7023:e53:20b0:1c4:6b9b:82fc with SMTP id a92af1059eb24-1c9b96cd61fmr1394877c88.32.1797933556785;
        Tue, 22 Dec 2026 01:59:16 -0800 (PST)
X-Received: by 2002:a05:7023:e53:20b0:1c4:6b9b:82fc with SMTP id a92af1059eb24-1c9b96cd61fmr1394833c88.32.1797933556155;
        Tue, 22 Dec 2026 01:59:16 -0800 (PST)
Received: from [192.168.1.9] ([183.83.141.68])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm31537634c88.14.2026.12.22.01.59.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:59:15 -0800 (PST)
Message-ID: <52a31537-4625-4f75-bf7a-676873dee95e@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 15:29:08 +0530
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
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: add Monaco Draco AC SoM
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
 <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
 <3e69ddec-b96f-4c3d-b299-c92bfc1bb645@oss.qualcomm.com>
 <a813a0f9-080b-44f7-b9c6-7d4b5474db76@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <a813a0f9-080b-44f7-b9c6-7d4b5474db76@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: -KNKWLDcOo3H6goDImbCx4kMi3K32KWo
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a49f5 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=hswsA6fJItMrYz/mdkBbDQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=wyrbVMBTnxhzxqbEHcAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfXxIUTLi/NZI0w
 gErZxR8ARLBBcj5u57DlJqXTx2vNv9pFef718iyLQBGJyZxzlUHtzb5om4xgmaalaxhAK11Fymx
 IabeJ+16Xcv079S2lDedSYJ/m+cAjak=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX0L52iTDoG+FQ
 onRCvd6i/ZGnWScA1KoWqvUdnJLLY7tDQsAZ2cTFlWbzjW9cDxjHUCjmf8rlfSg/tqLgwBOzmIe
 sNJ+xGXUNdzuHQytATL/4iMaswPiap9ySHBbiWCiO7hLG6Ycd+FkvZWRzYequ/3eZodhIxgs7L6
 WxsXW6GaIqjlaRpvi+Un8sBNcZ6Jl676We9kUw3CVJypAC69YpjPvMJZO6qRpee56MthrYdVBNd
 hC9x3wCxFRmyJipcm4Df36VPIfHl8pAjjD0Q+vXWRUBC2tgw8sroNMpGHAesLWastTO0r5svVtG
 yRPtJthfc7d7/sS+oqXM0ZpE56mwV69FYhuT1vdZO4ku5PUtBUFegFWy/m332DihKhYpteJobCF
 C+3WyRlJh9rKFPLo3OZvdu0grFDqRHQAuii4m+L2E/ppQcPJ+cgKppqWOtHpGxV5PDjXVO3rxsY
 3kl7t979nrdeQTzGKxw==
X-Proofpoint-GUID: -KNKWLDcOo3H6goDImbCx4kMi3K32KWo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220023


Hi Konrad,
On 16-12-2026 05:22 pm, Konrad Dybcio wrote:
> 12/10/26 7:53 AM, Faruque Ansari wrote:
>> Hi Konrad,
>>
>> On 03-12-2026 05:55 pm, Konrad Dybcio wrote:
>>> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>>>> Introduce the device tree for the QCS8300-based Monaco Draco AC
>>>> SoM. The Monaco Draco AC SoM is a compact compute module integrating
>>>> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
>>>> 623 GPU, USB and UART interfaces, designed to mount on carrier
>>>> boards.
>>>>
>>>> The initial SoM device tree includes basic support for:
>>>>
>>>>    - RPMH regulators for two PMM8654AU PMICs
>>>>    - QUP firmware paths (qupv3_id_0/1)
>>>>    - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>>>>    - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>>>>    - eMMC storage
>>>>    - UFS storage
>>>>    - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>>>>      with HS PHY
>>> Why does the SoM DTSI limit the mode to peripheral? And what happened
>>> to USB0?
>> Thanks for the review.
>>
>> There's no usb_0 on this SoC. QCS8300 instantiates only two DWC3
>> controllers — usb_1 (usb@a600000, SuperSpeed-capable) and usb_2
>> (usb@a400000, high-speed only) — both defined in the SoC dtsi
>> (monaco.dtsi), with the numbering starting at 1 as on the existing
>> qcs8300 SoC DTSI. "USB1 and USB2" therefore covers both
>> controllers the SoC exposes, nothing was dropped.
> Got it.
> 
> What about the other question?
> 

Port's mode is determined by usb-role-switch (and, on the EVK, the 
CYPD6229 Type-C PD controller).

Thanks,
Faruque Ansari

