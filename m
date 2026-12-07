Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656561;
	b=o/BXiVDKHOSsxtweVbaFDoIegkPoIwBtWFrmt75UQ7qfjBPWtIjDpGD+cwLKg6t3huOO
	 hS/MB0fwbXNNHCB6jTe3L77QHXEqts7ESmMlISefUo9wpU/6FeixbePEIwlSmcT7QgMDw
	 bgaghfGXyeunCtc0a5D3GydH8RaeF+082Y60OLt2ZdFk4EsBmF6Jen6PJM+P0l619bp23
	 K799mOnejU8CnbR0PFkS25yWHnbfxlRnL7sqRTphc/cX8984CGACQygtXEwS0gdVG7miN
	 hZQK2v8xNtSRN+aI5xAygEkFraf0MSBjwnNcC840n5UPT1d6cuTzH2GBMlgrChnxXmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AAvVB/SClfhn0zjtzsrfWi9RDBpBtto82tWiehtheo8=;
	b=3B37HlmlnJqV11OQH65DjLCPmiTE4bK046cpoVADvT9iu3YextNH2Fk3f02BpK4FxIug
	 Qy8mVpxccSDqYydfTJbGN2pcD6noinOu2VNBFda1O5irXgU5v0AXoPJqX9/N+lYEWCcZn
	 8tMXuhRJJ99JypP26LFIE5NOA1juVI6COnT8hDuYe4bWs2dup+wxA9z02CAJHDjqHOeQU
	 XAbp6+lLVdEx1U4GxE2Lwgmcs/zWYYCwTaJBKg8QaIccqvNZB/8UfMe2eOu7iDr/kzk+l
	 vNV9kKSXAY5eAZ+0etmiRVVrahiTeN7FJL4RxP375ZGPldgtK/wzs5gj6OyrB+kzytA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H3o1ysxk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCj0Bvab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F2E606A692
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F2E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H3o1ysxk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCj0Bvab
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Cdbvk3642777
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 15:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AAvVB/SClfhn0zjtzsrfWi9RDBpBtto82tWiehtheo8=; b=H3o1ysxkZP9l0Hwu
	orVedTGByOREGQ3llUUJTPc8S7LyEAoubVRT0Z2Q1aoMJNzgAfGIOuh2IEbQv+7k
	K1b/4hiJrtir2YlmI5CS7IVzb0dtp6T5vD7gb3TF9OowiygWtCMccWE7p7vq3YV3
	nvysmunS+zrH1Hz1Jc6hXELC9buE6OAsDVPBEWnvk3Lu5oSUfvsxr4Q+tClVPGZ0
	/aGIUK6YW1iijfTS3Le3GcmqPsW0rny71QAfviLduCY6y19L9xv8E5Hwlx/MTQyf
	8qOLNOEayWbOsn8iiQTR5Io61E/59cGVbN6J6drXgvzvP11V7hRm5c4DDLz8Bxtl
	y2C+QQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8m2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 15:15:59 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5476f5bd009so8055551cf.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 07:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656559; x=1797261359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAvVB/SClfhn0zjtzsrfWi9RDBpBtto82tWiehtheo8=;
        b=TCj0BvabN1H7JZkzkPMOfEDa1lQTJKIpyTzhjpx+utJ1+/6M/WZGJ3SwxeXwoPeNfA
         j/l0j0o2gShmmxc43OHNz7eCautfITWNHnD+755e009QyzpEGjsICY2mzdt6JlTpvJb9
         q1wGdgHyC7xVZRfV4miANT9J+Xh0xGK9xQSjb2g/6ik75NM4lNu3zOZTVWx5EQCnLKuj
         DQ5fprD0A01m8HFtsvpjaNhd2PAn2QXYM4rpIxy7RBdWQH32wTojXpq9+Y1K7sBtPmFX
         MZAVgeyYMmQHGykGaqGPJtdWbIBT1ouT69qKggDvQ9J5PKVBFlvwnSEuedDxa7gWbtzw
         tXTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656559; x=1797261359;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AAvVB/SClfhn0zjtzsrfWi9RDBpBtto82tWiehtheo8=;
        b=sCtClDVsf+BoEHawyLqDyWy6R18E3qzc3pzbMPDdzfE2uJaNXVbSM4qbOduiwrQ3fR
         0pHRrUJT9f1Aa9TCfihYCrjFLruJyklt67TAOMyF/spaQw3cx4HQ3/89GGTeWJjWsROp
         wPA9iDeZHeqrwht3jzY6jEO32CiRBQ/1sYdiIrrNFEgdVTuXiQj/9PmOn98FRE5T+2XX
         gV1rBCQp6Vv/T63ATnbjGn1TycuEUPPsftQKii0HQN80RQpY8d3ikznYrq0nk/M2Agv7
         psjZvIhA9Mdw1XIK3MNqjouTwqNyyqg5EgZmU3wVRHe0s9fYq1STIlDPbnJBNwYAH6L0
         su2g==
X-Forwarded-Encrypted: i=1; AL+hErHaXgSoWdjKwpv7tnFsyeAwEfDZQKPL47M83Zr8I39kuwImEtejeJOgFeg7XQDOAMlH4351R5I89w3z@vger.kernel.org
X-Gm-Message-State: APuU4Z+TQlY/2V6/oWBL6DtGTUaE3nxorReSPIftqBJH17pcDDnTV8iS
	Bh9YGElRysEFUbC6BZuG9RW60caFv54aaklHCIeUYTCcdip9LV/RW17yWveiIE62VuD0RStR2dl
	UvBWB7m2wG8acz36owYFh33OALbX6N/sqvZ+3aT25gBwWjuf7VsIXxH8J5snbTp9u
X-Gm-Gg: AZFdTZeljR30jScdty9dhZvFcfYI89l7enFTNKpsl4V5tYpyTRxS0LIxMrs4D6f4nhp
	s6WkpT6OVH5g2O2DPJXzdpkZyW2OBnO2z8VCu6ehQ0LbNAqvhahbPjBRIbZGMtpnJtL8Ze/P6Nj
	y3zCNONT2MIcesRNIpQ/G4ZzyDy9tLmOj8+8wGGwOwomRi0kVnOHTAqpW2tkKrZ6ZebdCZ7GxbS
	rL9ln50Zx2kQ+4dWIUPu7RhMTNVtGkV4elr22TCiOWi8xIksM/OuUlbybpYm2IRZKKI5ZxI0S54
	PhFWZHT2dgMqV9j+VD96U2uSHgqCghest90MLBXU3CxaPaKlUJHV/4fzoL2g1AZlJMBaclEHZ31
	NstmxOxQq8x4WMwxGe4tj1RRZS+Qr8vwrKJgem7fpw4GeM52fwu3nrvqw7IVeWH4Ts1wDAg==
X-Received: by 2002:a05:622a:7614:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e46508cdfmr128898271cf.5.1796656558893;
        Mon, 07 Dec 2026 07:15:58 -0800 (PST)
X-Received: by 2002:a05:622a:7614:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e46508cdfmr128897631cf.5.1796656558255;
        Mon, 07 Dec 2026 07:15:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b7eb6sm436336766b.44.2026.12.07.07.15.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:15:57 -0800 (PST)
Message-ID: <2a5603dc-ca17-434c-a5ac-cfe1c9af5b80@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:15:55 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe the PCIe M.2 Key M connector
To: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
 <23bf8937-cf75-4ec4-b832-c9a0b9c9e2a2@oss.qualcomm.com>
 <56199c49-136a-4f8b-b65a-f087507bab5d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <56199c49-136a-4f8b-b65a-f087507bab5d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pEV-t14D3gIYTk2smuf-AoecBVM_cfUg
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16cdaf cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=QnbjF4nusxT457mITY8A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX6nj3mYrkv9gO
 Gxq8YyVI3C/F5akkdvyZQ94zeOD7ZaWH6o/zyLz0yg21AImhAXdoP7PLvIQ+XKY3LX830KN0rrk
 K/ZuARVCCoGByvGst4EjrvRRhkRCv9pk9e1pKjz/gjziFYpUXS+bA9Ur/vKFI1Ub0A7mkrKS0nC
 yQIiQ8eq2C0Uyu0s8FmXFT3za2zJ22Odd17u9Ya2qDKnNQdqDeNaKtie1BEVjP/iLpWeX+H+GxP
 8DOuBJO31BPOJ7en3oIK6kjVjOdHFM/PI8Ogy620817a2jBelFIIAK0aKqoXq8mNSn8Owvm9XdI
 qpSS4vPH7IjraOEAawUethWjz0fKUr9hrMad85YhT648GawHBUcicX2mnEU13SLV8132tg/yXH0
 WLVbeTS8Wt0oRIW+TYQO5qAR2QMj4DjJDgRCN2bKiN7NCUufQnNK0/8RH2V43dG7FYbc5i+g+cH
 C0mHcgzmFh3OB7KbAuA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX5smgmxaodNPy
 q/41QMBkhxzGyj7OvGtEJA4lmgYKeO5VpRK6h5lUCkh5kXqkFtXy5ljTGKZn2fBePnQdXrx8d1F
 Los+usbGaYaWr32zTy9wRMAZc1PQRDo=
X-Proofpoint-GUID: pEV-t14D3gIYTk2smuf-AoecBVM_cfUg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070050

On 12/7/26 4:15 PM, Hans de Goede wrote:
> Hi,
> 
> On 7-Dec-26 16:12, Konrad Dybcio wrote:
>> On 12/7/26 3:38 PM, Manivannan Sadhasivam via B4 Relay wrote:
>>> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>>
>>> This platform has the PCIe M.2 Mechanical Key M connector to connect the
>>> SSDs over the PCIe interface. Hence, describe the connector node and link
>>> it with the PCIe 6 Root Port node.
>>>
>>> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>>  &pcie6a_port0 {
>>> +	compatible = "pciclass,0604";
>>
>> This belongs in the SoC DTSI, PCIe3/4 set it already, but for some
>> unknown reason, 5 and 6A don't
> 
> IIRC doing this in the dtsi causes a wifi regression on Abel's
> Dell XPS13  ?

Huh????

Konrad
