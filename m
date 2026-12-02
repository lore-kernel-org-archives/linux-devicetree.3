Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206540;
	b=JZMPNqTW48hEjSImqHz0Q8i+or3dvOAiOb9yTFkyPJLCfhzySWoplK1tzFfFwjPTXxYX
	 M8IBXtE07x8oCEYC2dwipz7zs43s5M07mvVh5Rll3Wb0u/5MjNhOuJhgbGN1IRU5EBd4G
	 HEaLIezjmhG+0IhnlKTIQbur1Cgxyeo/YssT2HBUyIZhEKkIAHfsvHueHydZYzUA1+s3i
	 3E1klrWxI4YiT3y8T7CUbYcM9Sp7DjAJ4P0jcpC6zw5mSW+FupY+DSPwAcZLlhH+XJpYf
	 nCApYAwlNZaIntok4cxuFRHlbFp0ia6JyrlaF/EGVXNMiCj3afVa4SReApXn/7kvGIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A3oZIflinS1ZejYDWIX3QgMcnwrBRGn/rI3MAaaDZRk=;
	b=T6lyEi6TFh0kEZzpd1DkpyFT+Ls8dDrAwvFMSVrWMW1MQics6pfXLkKg/Y3FHZ7MGxaC
	 cAEMxvXtmomS4EIDHT3PHJDFyzC1wQLouy49NH9mXxtZD+rykk237j2TKdb4NRvaDczib
	 oU2XUY5y0/3g4Q0jMm3GoD115OtjoeQl1GGGU6tSzERFkTf4BIzMTdxTfArblaECnYVZb
	 9VSW1jpWn33fUE3pMWb5BQKaqxzRwMIw5EmUrBfUf8CfZg0MoeM0v4j1pnEwSv7ff8QUV
	 P0LxsZyFDdJnWDfsFREAb1hO62fPrVuD08CK6Tk3RfBkmXoiLG7AMmGvP7r80CgtRAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o1j0Xo6a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFq2foDV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB48C606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB48C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o1j0Xo6a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFq2foDV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26osXg267548
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:15:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A3oZIflinS1ZejYDWIX3QgMcnwrBRGn/rI3MAaaDZRk=; b=o1j0Xo6ak2MafTMw
	gJPF/MpqZCwP83hAbMt/ODG8cbDOdZ4Woano8bUa8PPJlVKkloAOe2CrGZ5QMF6z
	2lW5nbCDGVuTk7dEARi9qPf0g1JSu5VxiTyQWe3tgOcpXppLFRPuFckLATGkYjAh
	X0Ug2ufxlNeQ7pKIdOaP/Fl4ikne0zTwAjKLSuZ26fHn3Lm+J3zvt/u/9aywUEaQ
	EieizCwDZrbul6Rja+fFxHTTCSkg4r2guBWIvodL6FsCmrlOHmtngwo2H1fyTMIH
	TCatijq0nB7jprcVEn047C9SPMWX5rNTNbtDV1a6gQl6uEbvXdLfJM0dGqSzqpET
	nYMJ9A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax3exh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:15:39 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c5caceee8so212933681cf.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206538; x=1796811338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A3oZIflinS1ZejYDWIX3QgMcnwrBRGn/rI3MAaaDZRk=;
        b=jFq2foDVIxkC6WR+o9D1YbMPBTzK5+IkW4QhizKREhYRgHJMcoKo6tNbjtvVpBff4P
         5y/cRDuUQBdym+lO9rhZtgu1TOLdYAQUy2slb2ngLa42aAzDqlgFqhbODnbnkTXbtk6s
         2J2jIa6ahewqXAQIxnMG45f+Mxw0cDta61h/Plv81YgvNhF5hyxHBoTo0ebjnz4F6FwK
         mkMdYHh46boHqeQcdbg7UeaY7qNLtAbIZ8fl7hpfwLcGJP9yEja5BSTRB86p08qozwjZ
         Fsq7iICBd3b2R570P4KXGxk9lEf/zdE4+zWMF70siU0HBmNu6S1RHrVlmbvt5LpZZ+Ym
         5u1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206538; x=1796811338;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3oZIflinS1ZejYDWIX3QgMcnwrBRGn/rI3MAaaDZRk=;
        b=15jVVMUdh3UZkBxYgXzYZCRLXLJEao9/qH4FIEx7HJxNszjV/nGDjePhdVdWqGEhfJ
         sadEDD+3GNXIitir6DnghMF4t+FhB47sIQVqcY5PQ6nttZIy9/KGYRdLTi+soxnNjAUJ
         Zkhc/m5XB2uF+sRVdbUMjb7YESl94UDiCBwvcvz/jGSTnVViwyU71UJ/K8YXiXjAhUef
         Kekzu3cGJiAFUvtQLuerjIKAuyAIc5KMHWJuoN9j8LvMdeskoPNLK4Y0Li9kMoUhgIIT
         eUSHu/AvrCuOo57DTSsZMkDa4pKPtzZIPjMmCO/6VTeA8J3FuYdmni3BM5mVe9JcjX4M
         PtaQ==
X-Forwarded-Encrypted: i=1; AL+hErEmFUGIowMGDX4Y8xPFKV4OVCYRcvUeZ1oczWNHQj8KnIV+ujRwaJV6IBqouMbDrvsj0XkYWF7FiGGq@vger.kernel.org
X-Gm-Message-State: APuU4Z9E3cZsQLL/Ym/LMI7o/BGTzLVOwDqJW7C1CWoJJY2TBGhwZrs3
	3i+lTlFFyC402dr8G4+kyll7F9UtN9deipNqqrT499hgvd+y2oywbV86kNGfUDgC3YTAW6Kg/h+
	sKlzhYY1HInqTItrPooSgnbvyTuSDgXSy36YgmD0U4F3xLjyJadRbuboqOBrQ/jCSJzD0/4uj8z
	E=
X-Gm-Gg: AZFdTZcETmkt00bToRs5BkcVShyw5QxIdsVt6Kk+RTkqITEcdHfP+qsF+gzrA6OP1Gk
	6ak/UeZbV0Hcw0w8QpLKNRjyR4LZwDrJSWsQ6OTxfERwyxc067FRlHydRJyru7VrQT1Jd+/CJhO
	5N9TuFA6ipuqqybOp4o7eSNVD+WnznXd095vpQjwJo5H+RIFWmqOb162U4nfFzTzMylhgUl7vfw
	3pNxbVYBMSzp4THQx//uPwksWYDFYqz3tfOG4qIZE1gHp9OmgaiWRmNIBh7+VZoFv/i0VsletWS
	xLfRAIGBksq3/O266yyeVYOYHI7MaB5iWMSh54ADSKWTd+gY0PK/rFm7TTtnZ2mVpSyKaGcPKzb
	86bN5A42Ri0J3ZljRFt0mrsWu1d9hUoI/iFOo0ap9JfdrWznj9cKGBJhdx7YwDiiWijxDedCEaj
	BgnVPHPsgdSYGCwhKAcFI36f0+54sZi8UIbuVQ
X-Received: by 2002:a05:622a:8847:b0:535:a5f9:7529 with SMTP id d75a77b69052e-55d76ae6faamr782898521cf.72.1796206537887;
        Wed, 02 Dec 2026 02:15:37 -0800 (PST)
X-Received: by 2002:a05:622a:8847:b0:535:a5f9:7529 with SMTP id d75a77b69052e-55d76ae6faamr782898221cf.72.1796206537411;
        Wed, 02 Dec 2026 02:15:37 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dcdd1a2c6sm140677331cf.20.2026.12.02.02.15.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:15:36 -0800 (PST)
Message-ID: <e10a4bbe-21e8-45a8-80da-3c00a8740653@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 18:15:30 +0800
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
 <20261201-hamoa_evk-v3-2-d3dba76b3267@oss.qualcomm.com>
 <c5fda292-b297-40a2-b601-565b18fd1cf1@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <c5fda292-b297-40a2-b601-565b18fd1cf1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX2sxJ38jHCtzS
 /YFgYF63j0XSnC6vC/ry0Xvt4Tor78PpMnuUZFsRPu3JrHB7a291VovIHQT2PZQP8x3jX0Kfi3f
 9XYtP3qzWkhBxbub78pm/P+MynktQH4=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fefcb cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=W4EikEscqvq4y0f-YOkA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: 2tCH36xbuCGt1Smag0h6L9Mod3LsMzot
X-Proofpoint-ORIG-GUID: 2tCH36xbuCGt1Smag0h6L9Mod3LsMzot
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX9RrNA8jPqI30
 AsEX0NSh+wsExKfF9r0qGVt7k3q4T+OkkIEki72Kji1b/W0ZscJ9II5ndO7WX8BEDtAzigm2b1p
 2QKsrZ++sfEoljeRXvJf6eeCX6/44CUmXuVYDN1fC4Lo+78fKy5vFJdidXr8WgwF/W18kfNSNhb
 b8c03vLgK7K6WwxoTLseUBh/ZeOjB9Upv4ND9Cz9gpNItczYJQoKdyjUjlGRBA1JNhg9JHdPW8/
 /sfY7OWF+04aM2H+7FDwVvJQb2jNeqVbV/XfbRvenKgjXALP9M/QXkJujNMP0XAXfWFZCRWYAkr
 xS5+Z5V6Hx1J22nyGu8RymTC0qgV0LYBUW7EggYoR2TbY7eQSU7kPnLvf2Qospo2EWbdaYT0Ydo
 L0ZbD9vuoblBKcQ3QtelsajI6eUQfcdRHDMF9H3is+f1prPoWaEZbPJkbtd4cknC4S1B4+GqPDN
 HfHADyj8aCfsmfdkxug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040



On 12/2/2026 6:01 PM, Konrad Dybcio wrote:
> On 12/1/26 4:26 AM, Wenmeng Liu wrote:
>> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
>> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
>> pin state, and add the CAM1 MCLK and reset pin states, so that camera
>> module overlays can reference them.
>>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> @@ -1249,6 +1264,29 @@ right_tweeter: speaker@0,1 {
>>   };
>>   
>>   &tlmm {
>> +	cam1_default: cam1-default-state {
>> +		mclk-pins {
>> +			pins = "gpio97";
>> +			function = "cam_mclk";
>> +			drive-strength = <16>;
>> +			bias-disable;
>> +		};
> 
> This definition belongs in the SoC DTSI, vide
> 
> fd3850cde71f ("arm64: dts: qcom: talos: Add camera MCLK pinctrl")
> 
> And please keep the entries sorted by the pin idx
> 
> Konrad

Yes, I did it that way in the previous version. In this version, I 
changed it to follow the convention used by the dependent series. 
Anyway, I'll update it in the next version.

Thanks,
Wenmeng
