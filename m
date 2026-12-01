Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144087;
	b=BJ6tvd3RdmRvzUfJITrncF4rK4cu+t1FZ/JqyKIn6suFXEW3lCASFagBtU7cYAIaQYMF
	 WYjzP2Hx+FTbYxXNFFevh77z1RdwjCiCsJrN3JJgyWjXu6WjfSkKfDrCqX59IuMMi61wL
	 a9hZn3WNgSSgNKTiQDuHJf5CaCCH9LQd1B9sUWBhWTWHVSG1x5+nBtTGNVsAieMBuPloi
	 9d8MqVI21LNYPCTY56CT0A/9aspoEUmh/TcYvz5pj6x5fFrMS64LdQ+SHIEh16U0PLWxm
	 Q5g9aSY9a6eXgrVvgzeMyyV3UEdCvpAN2iY+Wd2NBgrl5SOG+mHsxV/GY4fGkvR+vrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3AAhOdxZe84t/XboePLgxLXG586yvVLmf1UwO8PucL4=;
	b=kE2VWvo71FVQ9AgiZQTpH35nbUHGqB2ETrewRbRsYcONjZRph44wLD77r1Ny1XL5bTXh
	 VAVw88u+ZAlnpbhM+sXzfZRmwV4mocuwOc4Afpq1UH60W51NgEeukRriqo8Csn98rI27F
	 d3GtvTD3s+Sd6Ax1w3KrGuEoZ+Ieoo5IG/gwy3sE8Shs/QT5UU411ABG2jng6FcbChBLk
	 nkCO5YFNP1X0TUs77iQi+RsjhvsKPnZoU3OFIGC6l7YeVS3xth5eoGVltl3J2qHk7zy4m
	 xMnmcukULPTWardkvVvCVbq4FFt3KZPXJ6PQ6m1Jjltk/XNBpRbAVxwlOhaQH/KS+ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYkzTcEz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZeSPHpz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A04606A331
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A04606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYkzTcEz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZeSPHpz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7CkL1719455
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 16:54:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3AAhOdxZe84t/XboePLgxLXG586yvVLmf1UwO8PucL4=; b=XYkzTcEz3fX67mLA
	oG+Q9CI+/ZJjZ5zmfNoPErHQhCH/FNHa/4lBLF9pQt7v+vtEhG477ULZZ2W5Q9cp
	bUW0b5OE8LthJPoxGuAAigtFWCHpeKClny9tkx1VIT9a/0kJLXGxDDG5bvM3rQC8
	3SoAdbep8RUy/oLr4an6uhnFewwUcFGvN16hYt8ubyA7Wjl5qtjkJ7xR/WVaKG5Z
	eek6Gmffe5NrBZ8CoFHvsyFryeEw13MSyhrhJN05fIKvpEA4BGPHBZxxcU14hVPF
	+tROrC1MufE5SEYLbLKdq6BV1RH/yQuHqeTp2AoB8NyHWsK2PCdNbsXeMshqwLev
	zguD3g==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvga3ck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 16:54:44 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e6e78e025so5866731241.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796144083; x=1796748883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3AAhOdxZe84t/XboePLgxLXG586yvVLmf1UwO8PucL4=;
        b=BZeSPHpz+1XYrDBX97KOmdFiOOLAhWG5LYOGiCzkA0dYgng4B3o12QUDeMzhcDkquU
         SqAu8g/HEvIG+bTPoSEYR2pC2Xy6KcglwmWszGjldgQPznL/lfhI1JZVYLRzAGzFn7Kd
         fJmhmbr3wctZB2oDFl2tYEeTJRNAhK4RRe4SpRmECpevU74VLHT/YvBmAzxgqKkhgKs2
         U3rlRKOUk/XdYVgpgHHOO2SC8E/Dy0RhIIAhExaqwP2k+apga5Sp3Pi78L0z7ude0VhY
         TK3wiYObIhn3BPxjvwv0n74vQlu+UkpoPxhLJJG5eiXq+gsfSQsL/Kuk2JuTwnNa8Uz/
         H4Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144083; x=1796748883;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3AAhOdxZe84t/XboePLgxLXG586yvVLmf1UwO8PucL4=;
        b=X9c87AtDzT3HDjUljBwBeefzuXfzFiy3bQ7bK61yuyXCl7cq23Tn4RxAcsrDWJFFpV
         1SnBcNPRwsP86a3dH9Oa6r2UfPo2W7IZyGp7HTjMnXpRCPf4ZPsfC7pTDi8CvAXaKm5l
         2teLTmHw9BzGA3xShijAW74xdlaaReCW/2c0xxfNuHFI3HWA4zfhuDw4on6x69agD6O4
         Z3EHXsf5/x7U8M0NLwjElOyxyz0uVgwBobsABX//x04kxyYxVzsAcCrLlA+UhCC9UFKc
         YPVtINjcHTKj0u6VKefHEPCflcLhohxJZQlcgxmBi5aRqecRBlJlASRMmwFhDPQtWPFA
         DpTw==
X-Forwarded-Encrypted: i=1; AL+hErH1OplXd9nWRLvAEfpEDnn16ehVpfXEnpwUMd7aCiHquEGxfmXPO4jEH89fjCFBVZY3wYSxGrYYuUH4@vger.kernel.org
X-Gm-Message-State: APuU4Z/sIEe2ciukdkgLeh62K+DUBXEUldnvWSYUoydGj98TxnSbK/Ua
	MLxSUlmtDJXs/UOkY+axN/lHY6/C79rv+jIEnR74oXraKoWCIm1EoYt3fGXw1O0IstQzivT9r67
	Fy6qTlLVlWw/T60ubsAoXBQT3Y6etkx+clqPHLM5VSZfB+x8XpCihFThd1rDyg5Me
X-Gm-Gg: AZFdTZdMqLJRI5D6jg/d85EppOT4mjnDadednhw7F0ZJieRMl2bSCFB/85eDEwNnQrh
	56x9Ee8apnoWtDlaPF622IjuiWUBiokDbiZCQqOr1rLBXN0Ej19NCF0v39ofBwKPxlCW6bY7Ph9
	vUfxAixn/C3zGge9ndbKLTg3RfrqXUg2UT4v8YFbDluC2hzAkL8FSMG0oUsaTL6jpikVUT9a6pk
	8QT8TR21jyaCU8xlEWdXWLex86ylfOVruQcm/pHJljtrDMQIUlWFdPZj+TdonELSWvxAb2U7z8K
	dyU+3kLFpM5/wsphXAkYJP9MGTXZL2jFCxOEsqkRt5DGk8mrnPNBQL9hbrGJ/h/8swkDLvSdeSg
	JlK7RoF/ZS07oJN79CW1734VlpkucC5NVs1KXQZx2cB08tde//7+m+6ro/CZpwmRtWyyorPh6AB
	bIRgd2CzEop9Q50BN5mWEPCyxx+/Drv8iGIw==
X-Received: by 2002:a05:690c:4806:b0:8b4:d8f4:8cd1 with SMTP id 00721157ae682-8b52047e643mr139434267b3.56.1796143463653;
        Tue, 01 Dec 2026 08:44:23 -0800 (PST)
X-Received: by 2002:a05:690c:4806:b0:8b4:d8f4:8cd1 with SMTP id 00721157ae682-8b52047e643mr139434077b3.56.1796143462963;
        Tue, 01 Dec 2026 08:44:22 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:d8da:78b0:ad48:3b53? ([2a05:6e02:1041:c10:d8da:78b0:ad48:3b53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm72565877f8f.3.2026.12.01.08.44.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:44:22 -0800 (PST)
Message-ID: <3159e4be-597a-4bf3-b61b-1cd300be2f75@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:44:21 +0100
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
Subject: Re: [PATCH 3/4] PCI: qcom: Recalibrate the PHY on temperature drift
To: manivannan.sadhasivam@oss.qualcomm.com,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-3-b93a9feae156@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261125-glymur-thermal-fix-v1-3-b93a9feae156@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 7TA0zr4MhBntfN70PAxKWz0AdZjDSV9j
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0efbd4 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=--itUQ8Ax_PAFucu8LMA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NyBTYWx0ZWRfX9UFbxqccMf1X
 8reusgZOSELbLEsdSARsQseD5t4iho5NLyGbj2PN27l55035gK2nUKLIVbLSW4NmhUJSHGhvXQg
 8YhG5Iq5Dl6a2Jj7p1c3PxL5ChIKmPAWnhR2ZSNwRi/qM4Ixy0GK2Z1rDeuNRAKVk5prPxsBEcJ
 Ldm4MXN6ychk40nraRxHHpqiQoAfISjfJVbIyEVr+wgSzB2NXjKVmMrL1UaeZLjjeyndgy4xWop
 wvmfH3YBjL9rQctOcVXiCL/QGmIK83+Dgswo2U4IddtNjuJ6/kRzYuGA0MrzHmHM4Hm9zC/h74E
 Hhz++zhGtVuaPzcBDKq7q68zpE3tAXrD8EXBYa9bquvcUHL6Z/dxHX9Sp3vnnEbqcYOV2d5Odep
 fKsTin0FOEJcoTnjaMbR1aCMSe2yLwcrut74z/C/1VzANoYlzlJsHl7WRNTLsUQ2DAeVoYyimzZ
 ihdylt5/IHhIEw7hk/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NyBTYWx0ZWRfXxpfWozsjt/WV
 6KYAgLbMGNyEDgugKKMb4kwG80/EWk8MmSQCaIYEC70SkERL+goOq3GUxlzKaJdThL+7gLHUzhn
 WQo6K9Gyd+QviDLX3adIo4925+Pl4o0=
X-Proofpoint-GUID: 7TA0zr4MhBntfN70PAxKWz0AdZjDSV9j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010067

On 11/25/26 11:17, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Some PCIe PHY instances on SoCs like Glymur benefit from periodic
> recalibration to compensate for temperature-related drift and maintain
> stable link operation. Otherwise there is a potential for a link drop. The
> recalibration is performed by the hardware during a PCIe link speed
> switch, which the driver initiates once the temperature change on a
> polled sensor exceeds the defined threshold. For this purpose, the driver
> needs to know which sensors track the PHY temperature and the drift
> temperature.
> 
> First, get the list of thermal zones and the drift temperature by parsing
> the 'qcom,pcie-recalibration-thermal-zones' DT property. Then record the
> current temperature of each zone, which is the reference the drift gets
> measured against. Then schedule a delayed worker thread 'recalib_work' for
> every 5s to monitor the temperature drift and initiate the recalibration if
> the drift happens.
> 
> qcom_pcie_recalib_work() does the actual work of reading the sensor
> temperatures and performing recalibration when required. The worker
> compares every zone against the reference recorded for it, and if none of
> them has drifted far enough, it skips the recalibration. Otherwise the
> worker performs the link speed switching by scaling down the Target Link
> Speed to 2.5 GT/s and then restoring the original Target Link Speed. This
> forces the link to run Equalization again, which recalibrates the PHY
> against the current temperature, thereby maintaining stable link
> operation. Equalization only runs on a speed change to 8.0 GT/s or above.
> 
> Finally, the recalibration has to be stopped across system suspend as it
> touches config space, which is not reachable once the interconnect paths
> are powered down. So cancel the work in the noirq suspend callback and
> rearm the recalib worker on resume.

This implementation introduces a separate thermal monitoring mechanism 
in the PCIe driver, including temperature polling, threshold management 
and drift detection.

Wouldn't it make more sense to handle the temperature monitoring in the 
thermal framework and notify the PCIe driver when the temperature 
deviates from a reference by a given amount?

The PCIe driver would then only be responsible for performing the 
recalibration and updating the reference temperature upon successful 
completion.

This would avoid duplicating thermal monitoring across drivers and 
potentially allow interrupt-driven temperature monitoring instead of 
periodic polling, whenever supported by the hardware.

Temperature drift monitoring is not necessarily specific to PCIe PHYs 
and could benefit other devices requiring temperature-dependent 
recalibration.

Another concern is the thermal zone lifetime management, which is 
currently a weakness of the thermal framework when thermal zones are 
accessed by external consumers. What happens if the module providing the 
thermal zone is unloaded while the PCIe driver still holds a pointer to 
it? Without proper lifetime management or a mechanism to notify 
consumers when a thermal zone is unregistered, the recalibration worker 
could dereference a stale pointer, potentially resulting in a 
use-after-free.

How is the temperature drift threshold characterized?

The implementation assumes that the PHY electrical drift depends solely 
on the absolute temperature difference since the last recalibration, 
regardless of the temperature variation rate, the absolute temperature 
or the thermal history.

Is this assumption supported by hardware characterization? Could a slow 
temperature increase or prolonged exposure to a given temperature cause 
electrical drift that would remain undetected by this mechanism?

Additionally, with a polling interval of five seconds, transient 
temperature excursions between two consecutive samples may remain 
undetected. Could such excursions affect the PHY calibration even if the 
temperature subsequently returns within the acceptable range?

Finally, updating the reference temperature when the recalibration fails 
could mask an uncompensated drift, allowing it to accumulate over 
successive failed recalibrations without being detected.
