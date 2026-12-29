Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547181;
	b=tjCMBtAN4m4Vz5D7BqWQA6WDi3NAlV7m1pMsidvzXYX5rnUMr5RL8zUZrIqqQHBKzqia
	 5GtPg1OY6MobvGN3QybnbwDALhXpQI7yJsGQ2p58vlLaHs7ghzA+VPmxb0sRayo9MoZ+U
	 vgmYxJ5Qo+DvWAHnf9IjpZynR1u4WjpvbUbHBwQ3FzUcT9WWwOth4LC1AhdjF1L8RkDkQ
	 cXkhBCsxgdXiDQIbEg0nRWc1aG9MG3hC2el3oZmKtzyLcZcWQetKfVl5z/YgbVHlxZzxq
	 Kol8W5N/dT4kyMJMM6fxUeoyqtqPcxJGOhiIQ2hTIgOmu2AlP5Z6pmL9dpWaZeSfYSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547181;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OIkndRYKrHqyXeFCqOsZVGy3bal5SaTDjUhzoV4ca/U=;
	b=dd/1UDJVlCzph+rOUza6d5GzE95zKpNTy/gvifNXLYhouZP6B5xsR249Qza240YZUXtc
	 ux0ubJfk0F7YDx99/fKWIbv5ClnF9ZBFyO+sXn8WZXd+bNcFIaDtvwvj53fn33pTdAvaR
	 4lVk3J9hSpg+ruUj4S4xhANS3fFS8MAxVI2Vjh2alb2A6e9SgpfROdMrgT2Ok5L768byX
	 Rzs95ns4iw5nVTVOPe8jy7qrVHkENhvqFUx0nW7NMsCJ878grAVZwG+xvhEpSoigERa3y
	 6WqoUnxS1r24Lglnthty0nEKBSYEyKeiH+41pqnwNHGzzqu8CjawzzCL+8lZHJHnDUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okl68c+1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dWhhr3sE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2FE606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2FE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okl68c+1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dWhhr3sE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkYIb3794507
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:26:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OIkndRYKrHqyXeFCqOsZVGy3bal5SaTDjUhzoV4ca/U=; b=okl68c+1+KVGvMWR
	Froy9S1N449ZU0dd8rpladoSqtuaN/EmY7HwUb2ZNplyUWfmFk5sfyHB+TjFAOvb
	tvcbzIc4fwE84jatqcKS2ueZxqx4l68OCRaynwv19ai70MUIbbk1/FH8G72V7ptB
	19ibm0IA+xhmagJFGPeaNfn0saKTbxQ67l5I9MkOaRJ3gM4exTayFBEkgf1vuVDE
	V1Izbn7SrJGlBPUIoLPqpEi3+WYJn9l40KpaDIF7mhsZot8sbj2uPRF9BE5O6HgW
	mtVqdrDJxaEm/DYN0Bw2cv9ZAzaqglpO+GfQ1rfsT2tb9i1pj4rrGIOX2o76h57e
	wF7cCA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kp8rpc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:26:19 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71d93650aso67133835ad.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798547178; x=1799151978; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OIkndRYKrHqyXeFCqOsZVGy3bal5SaTDjUhzoV4ca/U=;
        b=dWhhr3sEZwZC7jd3+92FuQbEOnb7E+5+75Bv2I0YUJNHl3qKWQQCTAOFziUfYI49Qu
         vAr0Y+BjfsPklpXV1usF1M+KgdzbCjaqdTQTFfryq4QSSXp7jDCSH5h42Y9cKiXubHCO
         +KMhPcszErFCM570VifUQUeMiHcNvh9/aGrAB3O4sDek4XIHhEObGJ6jUB6fuBXuBTrJ
         AefCF6HKij6NCwLTg9hTZrT23dmtaKaFx9R4ge1Vfwgfq8dg+oEmguXdUJb1Hy+/2tVd
         Vjd0UWr+LqjDAYFb8/j8YHJ94EBgEX6FUUkjN/aCqzfmcjdrMNFAA7vmrmU4k5i0kYpl
         XdMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547178; x=1799151978;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OIkndRYKrHqyXeFCqOsZVGy3bal5SaTDjUhzoV4ca/U=;
        b=v0D3vBn+I7rxby4Mh0pgMNaMhDpaOUdOlJ699UKgcQ3invSzpEDdUU3f37hoBr1OtP
         S8Opa/x59aCmkfoRObdeEAFcz3ip7iS0g0NxA0LZuPlIIu7WPxK0XmS8Ra4BGfIlAjMf
         AvxcoN/gmT1QxLssRa3weI8AM8i3PqGwEm9pR3JuZlV+UjYIwt5eap0avQ5cqtP6Hnam
         ki22eU07JclHAMfLqrw8FtD59nXRs0wh4EubuVPHXyKNvTWJoPzdN4tfLlkrxgB9JMau
         xp1csqYSeqlTiRZ9YZZvqzTooCW6ChhzhEUEI7R7HoBdkUVGWkrNZ+9xRzn8xLhYarze
         MfEQ==
X-Forwarded-Encrypted: i=1; AL+hErHfzl6AXC1u9LeQtvdlKkbGJFRRqqiMp0V/kRUqe2mbkIz1mZBFQfvAtBUoXv8iB8qACw8silJExTsv@vger.kernel.org
X-Gm-Message-State: AB4q+uF1/DfJAzy2qpOyzL6gnrKwo+rWt/KrrpWSUjcF8SWWJ2WjM5MZ
	p5DNk+9VcnZHbeKxyjwtm3FZ9Sd+RIV9uSxkza6VDI2swAeCZAE3siJcvTZgUjaHwASCMug704j
	Hda9sIWj19F5LqqizigLH697ZufCkmcEM7bSUNOtM4+eajoGJuzY5wZEXkpGcBv/C
X-Gm-Gg: AZFdTZdddTSYs0SVtm1bo6++N0o2lV6s4mihQMCUB2k1trKQYvnix6UDd86LYGyrXfH
	doxvgCxqozDBLBI+2VtmtaQCHTO4Kk5AIM6svuRnBOkgBVlRqVOsoSXNDHSBgcfT63n7Mm8PI2E
	/YavhVYYgWjznJFuTNTXfJY4YOZVIjnx5ilJarY4RzGriVQ+eadyd5zYJHAUMfYAVVDJn6D1FXF
	4ViwPaYQCwNtrTwVvHZ63SQN1/2gkLRTRyJb0bJcD5LA+DDzGoAOJrQVs5mfM2b88Z64trf0C2B
	dV5PbjlCSBKYZoHIcuZKhpAHDAzQRgRg6D8dfZ0xDC5fD9zU2gRJVBATJx9ZYxXO3G5pS4BHPJJ
	fPWHI5G8VIIc3VV0wzoLbmpyaz1G74mCkI9kg4PjhdfQui/qpeE3LZb8ZIk+iFl61XSJzzAm/zm
	pj9xtdzOfIQBH3QpbJ
X-Received: by 2002:a17:902:e80a:b0:2f7:2a74:5f72 with SMTP id d9443c01a7336-2f77211097bmr176127895ad.2.1798547178063;
        Tue, 29 Dec 2026 04:26:18 -0800 (PST)
X-Received: by 2002:a17:902:e80a:b0:2f7:2a74:5f72 with SMTP id d9443c01a7336-2f77211097bmr176127625ad.2.1798547177472;
        Tue, 29 Dec 2026 04:26:17 -0800 (PST)
Received: from [10.218.25.112] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7610e4ff8sm158929785ad.31.2026.12.29.04.26.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:26:17 -0800 (PST)
Message-ID: <f93bfbbc-da0a-40da-bce5-eab48eabaab6@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 17:56:11 +0530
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
Subject: Re: [PATCH v7 1/5] dt-bindings: mmc: Add dll-presets values for HS400
 and HS200 modes
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
 <20261227-sdhci_dll_presets-v7-1-d1dce62f3ddd@oss.qualcomm.com>
 <20261228-resourceful-caracara-of-current-be0ca6@quoll>
Content-Language: en-US
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
In-Reply-To: <20261228-resourceful-caracara-of-current-be0ca6@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: v4lZt1RjPMtqh39ojBb7MrLlF7FJ0vBg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfXwr53ZZq0aX3z
 HAmplbUl7Qi3rhJCsq74eaJ6AtOvzePO33uJij6qlB4myptpMPPSI+e5PR9jGH0JFue7X3i85ox
 qVqhc8SgtWZReMMOWL8AzfvLPASZFN4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfXwbTk38JihGjz
 XXB8qWMKCix5DvHwWLws+7lNYpXcSWATu3tmw0YOBG7dJbyPeIDiMjtCKJgbNOhHx7iON8KMSDc
 0N93L+tt1i4nlci3kgMDNkQY3Yy19sUs+4Gcqq8+f+K80alSQ0HYJ3sxmFm0LnS1TS+32i15y3f
 Az+p8el2wk8xb3JZtu+KrSULloA7nt/Ebcd1GjYDwRJpgCAXqVqWVuZ730DBAIhR+/i44tFOhAk
 wgevi0hUvvL9EVODtCwTG4HAALtgvBPpjWnGMeiOmsWtrQUXPhtDZy3Mby2BNwrPd1Zl9UK2fky
 PYneYNivmdop1D07XuOf82gRxkzXg5Jhn57Y9vQ35qUAQ/3JG6Hx5fl/qJl7cENwugfwHB+4VZ7
 XYFUIz/+EiTiCE4CQHwzT4RSvQp7811y1zUgclemqC3ivPcvtuYBh/cEgwGpRkVIKfhqupE8Tx7
 0I053mOq5rFPO79KGLw==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b33a6eb cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=YoJoZlNv2T86fz1jj7AA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: v4lZt1RjPMtqh39ojBb7MrLlF7FJ0vBg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290049



On 28-12-2026 11:35, Krzysztof Kozlowski wrote:
> On Sun, Dec 27, 2026 at 01:08:49AM +0530, Monish Chunara wrote:
>> Document the 'dll-presets' property for MMC device tree bindings.
>> The 'dll-presets' property defines the DLL configurations for HS400
>> and HS200 modes.
>>
>> QC SoCs can have 0 to 4 SDHCI instances, and each one may need
>> different tuning.
>>
>> Co-developed-by: Sachin Gupta <quic_sachgupt@quicinc.com>
>> Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
>> Co-developed-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
>> Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
>> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
>> ---
>>  .../devicetree/bindings/mmc/qcom,sdhci-msm.yaml    | 22 ++++++++++++++++++++++
>>  1 file changed, 22 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
>> index cc43a3ea1d41..798c2ea4582c 100644
>> --- a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
>> +++ b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
>> @@ -153,6 +153,28 @@ properties:
>>      description:
>>        phandle to the Inline Crypto Engine (ICE) hardware block for this controller.
>>  
>> +  qcom,dll-presets:
> 
> So after long waiting, I see you provided DTS and as I suspected, that
> DTS confirms this is SoC specific, not board specific.
> 
Right, the property is SoC specific and not board specific, similar to the earlier
properties - "qcom,dll-config and qcom,ddr-config", but now with additional parameters.

Thanks,
Monish
