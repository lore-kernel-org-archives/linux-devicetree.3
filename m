Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667057;
	b=XOGI5IJTik8uYPa9Tw6vfKK64hfkqIpwmhVhmS1jGR0Bvm5PZw1tR2fa7dS9y2sN6tbA
	 De5TBcIdlmgNuqdD1ndFPShFVvhVf0j6mvKuLiBSspd2F/zt5M4yKEOER0XNDj/zvfTZD
	 JWrmjFaB7dvw1QSBqg87rrJkZZZwTVcnG02qhrEmas/flw0FWsiQq1iliFbwW1i3dNzaq
	 4BRUroQFogkBYPjwFjFUVhoD7z61c9wV3559LhsFRJqXYeWiDP6rp0gwsOGZUotNP8xwl
	 yzR2A4LlkXRQOVhH2g3H5q9lbRJsxX1rvw9XiWyuE5STHsdYhe5ukHxTSYTYEB9GHMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BkIXlAtXmYd9AtvK1AGoEMVPbrBK71x4zkcqxtrks/s=;
	b=qsjv++kweMJKB5fJ2v2C3ePciGMCwbjFN3VSnw2PmNZDyEvEeNPi1gWEX5Oiqk7CB22S
	 VczuiBAXlLO+Hfs0vDkfumQkWfIWbQqpKtVbdvUbzIIMSjcFTkA2B6Ut78OeqiWeW3SVq
	 H3z+D9y1YhUNEOzyTMNzYzufsRVlcyRLJh9aEYxeTjLLiYZUocenaPyPxKOn2Pe5Ts1u3
	 LQtNXfgVuitqXYN92I4NJ4UXDZ+8+d3h+e8RxNYc+wkr6gjsazecSDNqRi4NFAuJ07dnK
	 XgZ4S9kHoh2iWIHrT8l+eZUWNsHaHZUura+Ei23bf1qHOnTjeIlJTd7Q50a5MUXhONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqrWz+tu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RFofkpSL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50A6606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50A6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqrWz+tu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RFofkpSL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVBYo405847
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 18:10:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BkIXlAtXmYd9AtvK1AGoEMVPbrBK71x4zkcqxtrks/s=; b=MqrWz+tuJkEZ3ddB
	4fw2kgQRl6E67T1EKwkzqHi0vEnFThlCwgKzjhfh2os8mfxoCgWXLSi1l9RtjLR/
	MsXk55aHkLHBIQtQslibgcGq9g/DO055yNshjDiXElAsZzP8CiB18ffxzbLS0Uso
	YdI20PprnMTU+3L11sbmi77GVJaUuiNsY/ZhQ2117q28RZmwWJ4XM4nRiPvcsopC
	nrJdI85EnAfWTGVaK3sqJ5SQF6Pb8G/EerZOOyFufU6h/Ik5MoNlwk6WhRxsdBA8
	gnBV9OAJBR8KzqiLkBqqeZtqXCeO6MNsvOiGVl0J76TB8D9ehzdwdym7RjJPSYZn
	1XjSaw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew9vk9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:10:56 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f20addba1so569972185a.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796667054; x=1797271854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BkIXlAtXmYd9AtvK1AGoEMVPbrBK71x4zkcqxtrks/s=;
        b=RFofkpSLVYKyy9kDphbE673mDi3/hJMAtkmn99PoJJ9PyOh7KGBNQg8ocQndKheDm+
         CpP9rAZJn5R3OzKbG7Pjnseol0XjN7HvhefgcGo5hDbmagLvLd1Gr+ZDA+aZthEpnSTO
         Ep56dai8r850k5wOyt0Zcb044ftZHU5cm4fGvXa0NSmHgQEzL5pY8+czWwp5Mw31gveL
         W2Barw7yT2ts9pdhXyzfXNQAtj/dQFtLdMqaT+idPtfMN4tozBHpRnewiNf22L5fK+8h
         3+NSPeLUBM7U6xPvN7IjjAiY9do1ALV+g6J/ozuC8I2183qxhfaxC3oNd0ybKmiAJsbg
         AJmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667054; x=1797271854;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BkIXlAtXmYd9AtvK1AGoEMVPbrBK71x4zkcqxtrks/s=;
        b=CurhxdqtkTDFAjXs6b9FrmxIib18cLYMar2Qd+DR/0pCALjvIYYebiHqzv4KHPMqhO
         /tASfx2YZGZKt/rA4LBa921y2hBifKEB4jP0I6PZel0Roa5OmXUmPth7hV2wUuqMwMs/
         2xBlQrd2z4fV0TiEToeNTJnSjToasdYbWhmY9Icfc5e0S81oFQfdWTS4eP15zI/bocqG
         +98MBXft0ZZhGf+LsOPyxgnGOlnOKpfHF4xH2gn9BUu5CtB1Ad3TpX8GAT0+hvsxaWcZ
         CO+R6LY6CgnNRpyjf9HA61IL02UrnhUzuOllnIGT0d4x0Ih8h7nNb8WPUKhGWayG6N48
         tbFw==
X-Forwarded-Encrypted: i=1; AL+hErEc915O0u9O7wPZp9PTliTVtRn+DuUNMnVHNN+Y6TtBRwGXKza0fTLKlJyPMSTvZTWDHtrLBJSflr4d@vger.kernel.org
X-Gm-Message-State: APuU4Z8cVDDDzZnvXMMQotb5leC2YD58VLQxZKbJjzHHI5qWhkA4JYXy
	gvwZvWQ9GCMNm32K1qwIckqndhFtHadgVogMInVQ4bGH6Uy22Oa7wsBwJ6j7MQMeW3aJVJkuxDY
	j3k3SW5nAyBxsKZoWcuaYmOaLrveSO0cq4bUqW4owoVaKCHko+KlPS6AZNJ9mbzmn
X-Gm-Gg: AZFdTZc8TN4i5ZR6ctlSkF2Tiyqa7yNURkdD+F15aZXFK5qRQfGHj0iWu5fm8zBDeSo
	LQcx0GJG8C4RBrZ35CV/jc7wnjHWzaIpzMN1MpifrrZLvYaKCpfahW4TnbfQtXyy6fcuhs70wj2
	fH875O/DhOkyUI2jdFoFSM/l4mxH0xueDZDnRF5hsct/JW84NOQ8Os9BuG6g2bCpLHOvlWoISeP
	n8tB6a2IAcwm//6AEhgWSQphm33lv2x8KJwy/bStyt1Qvh9PGCw/yjo2BZTnvWh7zMRqg79W+kT
	rIwJCeiemBWCc/Lpbpmib9gtnZ7kVy44hl7F88lWUKCauD7yqEQyOA+zikFdHD7KSrvzGUvm07m
	6Fdk63Unw1UrRhBKxuoZYZwIk183p/jks9CE7zmigEKAUtOuja3u24UoETljUGrfhULLPF31yyq
	DvuFrLn7MUUre1NmLyHYzipRrzdlaAnvxrq5afvKbYn+Wz59E947tduuPUqoSKGenExqenHQd+n
	3oByqee8tLMvNNMBq+6u6NxRh0PRdq5aEMBrqZfEek=
X-Received: by 2002:a05:620a:370e:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94a82f1399dmr1763519185a.81.1796667054044;
        Mon, 07 Dec 2026 10:10:54 -0800 (PST)
X-Received: by 2002:a05:620a:370e:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94a82f1399dmr1763511585a.81.1796667053529;
        Mon, 07 Dec 2026 10:10:53 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm443543266b.42.2026.12.07.10.10.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:10:52 -0800 (PST)
Message-ID: <c11bed76-1a80-4028-a93b-5a0f892c9028@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:10:50 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH 1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe the PCIe M.2 Key M connector
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
 <2a5603dc-ca17-434c-a5ac-cfe1c9af5b80@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <2a5603dc-ca17-434c-a5ac-cfe1c9af5b80@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MiBTYWx0ZWRfX92wffH/Dq/zL
 EIwNJHu+fBLJYk4UoY8dcWm38wDfd6ZSMCpWsXkcKHxMPnQ5CnGKxiid6mQwFLaQfWM9fAde3sh
 dgNLIs3CLx6Ii0sUwdNgUPTQvm5ff00esfGqjr2XdihFeq+STqIHr40lDxu49s+PcWosMFc2Pp6
 tfEgrYC/K2iZdnb+aAFG3r0VATJZxUrLUGUU/K4Bhmcg6yHoeBtv/0wMjbZBzrYprVbzjqhKUgE
 fBrbu0b8JtzxTKYRV/7ss89LhHXPuBnfq38ighzAwqlKcAlAKY+ZdXi71AYWUdutvAaxwPDCt2c
 jDmS5VF4oV5Gzbw82wEJ1MENCrHq5U0SYyziU97Mjt8k/V0sGDeCZuOB0BqfcTmxz+Ew4aFNxLF
 BA3XSo4x2oG1Uz2urMz5Z5K0quAhwTodMhxDbTN2mFn47dGy0KlxK8jz1vWLHYRZfXyzuT4f9yK
 HroiDxRG/nxmGMj7pmg==
X-Proofpoint-ORIG-GUID: T_CGS9wMosockBVGwTtlz9e_HJlrgoZg
X-Proofpoint-GUID: T_CGS9wMosockBVGwTtlz9e_HJlrgoZg
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16f6b0 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=7q6N5xKuzZSL4b6xufMA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MiBTYWx0ZWRfXyaKq3Z+hL5YU
 i/LplA8eZH6+eM3yzvwBC+oj+Y90y/l0WfoQhlq7P2fj5F+Vm5kNEC/am031T+hYmeOU9UORbDq
 vNlAuoM9bWn4jrTmYNkXG1A3t5ImltA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070062

Hi,

On 7-Dec-26 16:15, Konrad Dybcio wrote:
> On 12/7/26 4:15 PM, Hans de Goede wrote:
>> Hi,
>>
>> On 7-Dec-26 16:12, Konrad Dybcio wrote:
>>> On 12/7/26 3:38 PM, Manivannan Sadhasivam via B4 Relay wrote:
>>>> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>>>
>>>> This platform has the PCIe M.2 Mechanical Key M connector to connect the
>>>> SSDs over the PCIe interface. Hence, describe the connector node and link
>>>> it with the PCIe 6 Root Port node.
>>>>
>>>> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>>> ---
>>>
>>> [...]
>>>
>>>>  &pcie6a_port0 {
>>>> +	compatible = "pciclass,0604";
>>>
>>> This belongs in the SoC DTSI, PCIe3/4 set it already, but for some
>>> unknown reason, 5 and 6A don't
>>
>> IIRC doing this in the dtsi causes a wifi regression on Abel's
>> Dell XPS13  ?
> 
> Huh????

Setting this compatible changes the pwr-sequencing and without a matching
M2 DT node this may cause issues.

IIRC having the compatible inside the dtsi has been confirmed to break
things by Abel and that is why it is not there.

Regards,

Hans


