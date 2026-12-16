Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421969;
	b=aVL/FZkkaB1fOCO7xVgVRj5HJf4XNA86SETndyZjYTbxEv2UF3qz2pvvpQNk+e7YFRyo
	 IH2C3U3dt0Mrs0vB4rpzyP8XuCAvHG/puxGJJ7w1QuLAYteCsqLQDYp8HzqALkl1N3LHp
	 OzJWukNTcMY2jy4riFZLBZSZ2/9t/9CeTE2SFooNVv0YGwBbdw4zfR1ymJ7TI6D3BG6hC
	 ecnYOoQxVKHbbiYGMd7P0MgEAHFuVx4ryhnh3LIK8eyJgrAxvcxHW9q6fBd7Pc8TO8hea
	 o3C1vRkE+WXne0dd9Xy0mjQ6erCnonV1sflXe88ww1bdzSe1Unz3MZdkv4+C62dzBXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421969;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=;
	b=rzfajNZ7U1FjnxOSBEGtBETvQdgR9/0uC09dX6tcdssQ8bmGpwTZHBWPIhL31Y6etP4U
	 JHefbyKiUx8f9GgCtJFla8BA+eW7Hrx3hQm3qx7+effHPaRan0u5gzSIMTNkz5ULzuJVl
	 Gt6Z+R8bO17Ocrn8owMst61Bjj8ZiB0dEfIajFY+sr1VrseebDeyH4SZNaivuXcf9JBVQ
	 6nkaBXMFJIBIxg4WFXGaVXPUuA1FumA2bJNyM+nQ7MARQMh2MZam1wybXVcIXeaVBy7qD
	 wZslShDpeuuDVuCikS1KQkLAlh583gsRrp+pPjbfeXOOxWYR0j440k8wO3fKOE0FmpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I+TKAmKF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7I36opH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4457E606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4457E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I+TKAmKF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7I36opH
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbKJV1405478
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:52:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=; b=I+TKAmKFyGBLSqz+
	PCeZ2Hyk/ovYVyCXo3G9+5F3ngcgeJMoFcUvzZP+3IzSX3XnMNnjhesmEB7Yv+nA
	quXY6K3buWJ9ex+/xZOyCjFa53FwFOF+jco8wqHv2YW8jS/Mg61CTQzj+aoIhCB1
	V6UKmj/45hfa05aXcN+pWvzkyjVnLxgvuHk43/on8xc9oUzS4g57ViSeT7gIizc5
	A/kGHuIIQAPIj82Ym46ozTOyNsHlTxs17GA9WSbvLNgTui0y57dXu5badKlEnxbB
	R+3AVF0qHqgJUuHQrnUVR7UsN195FlgA3V4+QF33tUK07s/iyamBSZILcRPSd49A
	N5cDyA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bjkk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:52:48 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ece5baa1eso2616201cf.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421967; x=1798026767; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=;
        b=g7I36opHX/d1GQZLvW/Danjs0dC0wnlyKcGsDaEg6UuIbSYCfzzIKczohrzIyvueO5
         BYJ+f8SCnVnlJGD9I2u6nuxuuYbXQ8ueg5zhbn2hp7/s3Ut94XDC+488Jz4QMCmkSiNH
         gXQYaatPyB80IfAU3bk0AcVvjaXk1WB+1V9OlxnqobfVD4eXGoCYsdAjUq7H0oVDdbX8
         Q7FYuPs082Yx5x3OOFvAtAUqNuIbC1q52EFabzbstPIzo+a3e5GdwZhdPT3y1mhKSR3o
         xRcE/QEjEZ8hTD2Wh2XUSxoKoryyGPxiA+QEFlSSCQJeLheyIAhlmVbAiZu3DrFNAblb
         /PTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421967; x=1798026767;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=;
        b=i5x8VGvA02TCNhYDuusTPzdqbjnPX6z/JBJyxY2i+IdS3id6dQv/naAUriANkAgXMp
         dtY39WGbtlEZb34iT0GmRoZIQ3SUsxzk3Yi3xxBXg8tHwUW43ji9IqqtxXwhRKzpOHRD
         Qhyrmg3DMtEsetmFwx9hcYeHmlYsriBA2w/bUKTgk6dnxDxu6Zsj+2Imk0cxMLQum4mB
         9YpkAQCsRz2sLBgmG489uyKHEzGshzZ7KzH6ZylkmATo/Vpz6znbnZmZQuMdR3fcic7D
         tEg7bbqxRPY+LmGKmOPMq1WSCisSV43QY+vL1gQF6v7tFH8XKWV1UE8IhBjo2mZo8+JR
         S0Cg==
X-Forwarded-Encrypted: i=1; AL+hErEKrM9ukxmR4c1TB+aUi0h2vrxq3IKfzpTV2XRkCWjWY/CHBEPKaSjD8JYRMJHyd5P7NWakLH1UEpRI@vger.kernel.org
X-Gm-Message-State: AB4q+uGUvQGvK/Kc2XoGTLbAQ8anuG2thJm8Vu7wDcyvkm8QFdHoTRqs
	eAOwpyB1JADgtyRQdIFSO9xb3B9FlzplD/Qwa+r8lWlWQWHcUnLpSO8s4vjw0kH7GqiEaF34l/w
	tAlZY4twGpWFN9GddlFGYcm510EUUQgAcU8cqHVs2XyZHhr8SotuBQbiJVcNQ225g
X-Gm-Gg: AZFdTZdQXDagKM8b4bKFrjhY3J+TV2fos3SWCYL2E3mtw0OYpNNwH4avSF5rTCeQb3c
	4Ek2VhJElDn7p39LCmaVqqfAaTt/Qdfv5yrqzX9mJ9I87USJrGynaioU5aUu6HxLgx/YcGZEae+
	D7TVyQoAOTLX6RozOqzNkNmTZz92uF4OyqsfrfwVsDI2qY8bZ7AkWFZ/zHATv8iO3OuLlniJutB
	VmrTchJ3mtIeladVrl/1KAKNh7pVlAPBoDbKfeonlOdEeCZovrPcCwrqAfuNgmJU4Uz66iiF+YF
	3Euibs0dXifOgrehKLYXuUkcJRAgIdlgzZjdYAtpAYW4tEiQu7yD5n53q5vpxuvy0QX3mAGGJJz
	3iYVT6omtbn9arKDWpZLs34DqhC2UeAtnpNah3SsQx9FNd7NdfzcoMZAoPgA8NtHrf8UuWW4ndI
	OtAqg3uQ==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr56651981cf.2.1797421967385;
        Wed, 16 Dec 2026 03:52:47 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr56651431cf.2.1797421966772;
        Wed, 16 Dec 2026 03:52:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805651f22sm1801650a12.8.2026.12.16.03.52.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:52:45 -0800 (PST)
Message-ID: <a813a0f9-080b-44f7-b9c6-7d4b5474db76@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:52:42 +0100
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: add Monaco Draco AC SoM
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <3e69ddec-b96f-4c3d-b299-c92bfc1bb645@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXy1uWHiapgQDz
 z899Vd1BPFwIuWMZehvjVs0BK4oC5lQMqcaBh/zSduJHmS4DJ2b1JYzZfwH8c4Y03uN+snjhzNY
 yQx/ckR12ug1oA7fScBRzxdsl7cxIBw=
X-Proofpoint-GUID: 0iBw2RZE09Iwfa-MwLTVNCpyKmak8a3y
X-Proofpoint-ORIG-GUID: 0iBw2RZE09Iwfa-MwLTVNCpyKmak8a3y
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b227b90 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=OAvgZSiY35_3xJJdquQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX68UGniyJvGsR
 n74KZECpchf0am1AaNlSkf6hyuv6X7YkniirHv52sHGbDMOCmH701h/KTsHvpF0kdIRS4Cj+HVD
 m5IVCuggnEi6FSt3clRRSVp9DVRDrrHRBkYspvdgMGT2pm+xw1YyvNO5PQHSQB2nThXNqY+WvQG
 kKSz2rTE4p5z07ARdd0xkSscvJXGQZVVU7wIA260RiGnSGePniIf40b6iq2hjqCGl98McXuXDwj
 82+dgnm9Q3O3N/HkthIIqRyhIMv8A7q9Qsw1Om6Up/rOMnjMJzlObNdk7z67ahqiTHntvzFIzOr
 wBBT7RTFGupRit3EVsPk5lASECHwq0TLgvnvAmMnEZcJfUR00SPGXFY9R713I6E95Yt/gxNfosG
 Z1Bsxsielft9EhEk33cz7mGmUkArw68fIx5Ae5MNvq2AY+SbCWAFNOhVk1HOp9f/tYfvsot0zsE
 c5pyWstP0e0Nzw/QoRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On 12/10/26 7:53 AM, Faruque Ansari wrote:
> Hi Konrad,
> 
> On 03-12-2026 05:55 pm, Konrad Dybcio wrote:
>> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>>> Introduce the device tree for the QCS8300-based Monaco Draco AC
>>> SoM. The Monaco Draco AC SoM is a compact compute module integrating
>>> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
>>> 623 GPU, USB and UART interfaces, designed to mount on carrier
>>> boards.
>>>
>>> The initial SoM device tree includes basic support for:
>>>
>>>   - RPMH regulators for two PMM8654AU PMICs
>>>   - QUP firmware paths (qupv3_id_0/1)
>>>   - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>>>   - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>>>   - eMMC storage
>>>   - UFS storage
>>>   - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>>>     with HS PHY
>>
>> Why does the SoM DTSI limit the mode to peripheral? And what happened
>> to USB0?
> 
> Thanks for the review.
> 
> There's no usb_0 on this SoC. QCS8300 instantiates only two DWC3
> controllers — usb_1 (usb@a600000, SuperSpeed-capable) and usb_2
> (usb@a400000, high-speed only) — both defined in the SoC dtsi
> (monaco.dtsi), with the numbering starting at 1 as on the existing
> qcs8300 SoC DTSI. "USB1 and USB2" therefore covers both
> controllers the SoC exposes, nothing was dropped.

Got it.

What about the other question?

Konrad
