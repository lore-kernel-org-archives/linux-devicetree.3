Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250336;
	b=a93Zf2PiZnJrcXuMHdaDs+mBh6uxoin+c+VIu8XVPBSRitTHokWXuPSqD53d+UzBkHCK
	 rnSKrU6pv/cQkPyg3/eYifJ8Jo5bwt3PzAUYv2i/x/rJ5BrrHy8/3wKa4BnfmXSj1GK99
	 ++8zdtaEiF4eJ81LEDZIvqijPQidQmq9l8Vi3UY61ZTF+aRuE9mLontRBk1kC19my5Qsn
	 F2v6rFfpTjlU7449Q3c9TUSfpcV6mECQbeOEnSLo6o5SrvTapCNqX7StXegehmyE/Gt8U
	 F0rBZDkGgpWGwSHTaO6Nk+q/CtvHhJ5dyyKNnywQ/bYLDrPYmc1noY1Gixe4xv/hmpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4rmLZUOhUeTCfZEMLcZT1Fl2Yx1/BftCB+kzlN19vA0=;
	b=FOAqzRJ7UidvXc1AvA2YRzrDU5p6V5lMAHVMdHhJ1X5jMWHrNGc+kBVaf+mis3txnGyK
	 qRe0/a/GRKT89SwgratuxVM5G9QtFGSy6Zv7LJrKIEEBCZ7s7SZd4Jy7NrhvhXlN7Uvsx
	 ey7YQ60TcMd0tcNLphY0KbFtGrgBwySNvMQYgIwE+crzYNyHo8bK5jOJP4XSTQAuGanIa
	 0ukti4tEbfGfrBwjT0ySnnEKhnRdAY85AqbVCchBiEw6tST5vMZfmStHijYJkTn/qdd0g
	 RJuOXCg2OprPGKYgB097o9MO8lUsWtwX3ExjXn6y77vZOanDP3cOsUai4jsjjTt+u5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VE4Ahl6J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FgKyal+H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D1D606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D1D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VE4Ahl6J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FgKyal+H
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHEcM1586965
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:12:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4rmLZUOhUeTCfZEMLcZT1Fl2Yx1/BftCB+kzlN19vA0=; b=VE4Ahl6JnJv04nxa
	NVac3mNlU1kxtwpSVmKzGuBCpsJRsOGKnEpF54pmssLjY41R5bdCqMKxIA9fPxMj
	6eSqn+h0c0qR0QhvnjXq2iexpzqoDg3K8FL1CYwe7qHo3AA5gzhOwBDQMR3pyg3c
	rGmJVD8BA18tTmxbt8F8GjkKDqpa41UgPGjGTTtCvFEjNwug8bfLh4Uz7hLoyjyj
	wkB2zMxlnN9evCDcZjVJjc6HTSvV6vaXnyWVAQs/gxHZUZiTiOlCS3v0lue6eAYI
	TX+nAXp+YBB8L7eXOGhJ1dsGwKkKD7JzFsvdKdA3yqdsj/arX1a0qOygggLo+AJv
	m+AP5w==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988f7k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:12:15 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e2ae86687so39490241.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797250334; x=1797855134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4rmLZUOhUeTCfZEMLcZT1Fl2Yx1/BftCB+kzlN19vA0=;
        b=FgKyal+HJAmeSnQfACil8+mDrkcPUpcfZ8NzIGRS8wMm9ZUd9ZPJX19kSdBgrrIiD0
         jbq+YQ9NCMvxSfdcMOHLnrp/R+kq/V0wC0JwgxeCCCBFyMc7JSSW2vtjRLpvTNUpzUsE
         u1U87wbOgttkStsHV10fbiNigjJ8ZdQDV27uOHPTMft+iKnE6aU14KnKdyPm7Ay4o0Xy
         icfqiZJhAgZCJ025f/W+E8mRhhAZ7wO7cmyCx8BxoTx+Zu5D8qMU1ZiHWZnmSeo3YSlD
         L9O7jvA0ftiYpAqKruIq/L6Bs/Ar7S+jI1UVe8mcTcYt61aBbsNUP4BfpYsrVXc+cv8j
         UMng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250334; x=1797855134;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4rmLZUOhUeTCfZEMLcZT1Fl2Yx1/BftCB+kzlN19vA0=;
        b=TlDFfEKuE6ZbkGyZC1RH/HCFeLdRbS67cRkDHpfqM5TUmvvI2IpuU5P7GCAxOtVnUt
         eNTZvA7fZ6JpZvQQ7Hre2278lkbCd49l0Oc3CfxVG6uovxbOG6uSm0NC+0Nn5StiX8CX
         kGiZaHlqjWDSatCJoQmYJYWzIPSeb1Pj1kGHOiBEf60qmqDA682y0jBptrs0hf6IcyiL
         a0zozaCO++rHbOEJ4kpcJGhQZ1M8qqlZrOIQjlRsAdWlo3K3+mgoSJpskuF6YxbfFv0p
         qqxAc67AjHOF8WByyP6E3OEKGJf8Ts8dOOeEy+GoFhIXyHIPmt88clKhYrQnuoeNDX+r
         4QAg==
X-Forwarded-Encrypted: i=1; AL+hErGGe/4vT8D0MtX9il5SeaNZxQI1sq5LTTcXDsI257P38AUshihboYwdkyQdmeGwPz/ufxmO+8/peDyL@vger.kernel.org
X-Gm-Message-State: AB4q+uHwIT+H00KwgMrp8I0LUKYxcURHYuEYIBPNEDpL+GbCoPLy7O9R
	663xXVEUAIScGmXMoJUak/v/G5vXXhuTKG8vKdKEsmB/7y5akeJudbXRmLNuQVERU7Y/x2LLT+T
	o5XkMX20ercMz1KNqGliqcBAolg6YtPL02404c02KhqZbrDpiHEEcKHpzwvNvhupNVmLjg9T5
X-Gm-Gg: AZFdTZdV2RsFRWwUu/nqYAaQPwIAhJG6paD8XBn9Om7XcK7S6PALqZihK/GlYeupCgq
	oLS0vlmZtqg98Tx9LAf8Y2cOecsE6q0xCpaWvckbb+SXXYO7N9IE6zryqkhSIAjovFLtQq7h0cU
	N0e8N+q+XLpoQhYrlsDr2ATeYMyRRdbFSye80+JYlqWk2O2vKSJNJMjAWZXUhhTsxppNCSqhI++
	Ovkj8ArUE/VHAVr5A1PBwZuyQqzVrfw0CliEt12LVw+3UcP5I8+I3tkOh+5dNS/LhCd0Mxpn/nC
	fOPNUihbWXQhKzxP0wSOpKoemzcVH/+n2xOjN0kUT3uxLa1WGCNQ4UijfN3Ufjsr6IxPeLEFJqC
	d0hjmdo85NfYBzzJq2wxLDuOrZPOLDnKE7mAkkSG94EdImCwmOw0caOS0Xd7OHblPneE2Zds=
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr4740755e0c.3.1797250334068;
        Mon, 14 Dec 2026 04:12:14 -0800 (PST)
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr4740731e0c.3.1797250333601;
        Mon, 14 Dec 2026 04:12:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788ed2sm169053866b.29.2026.12.14.04.12.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:12:12 -0800 (PST)
Message-ID: <7b87eb2c-8ccd-4d92-b3fe-7c3cb4f6387e@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:12:10 +0100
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
Subject: Re: [PATCH v9 06/11] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
 <cd7ac742-3493-401d-848a-774a6dabd916@oss.qualcomm.com>
 <axZgB0dpQwCL7/vr@hu-varada-blr.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <axZgB0dpQwCL7/vr@hu-varada-blr.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fdd1f cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=amYJzGc4ktcQE1FsjAgA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: yZ6e5f3KBLgqh6q6mN5d-MDg_HfLBG19
X-Proofpoint-ORIG-GUID: yZ6e5f3KBLgqh6q6mN5d-MDg_HfLBG19
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfX2VJKW13V8vAh
 vODNZn0x0bsVVNqUej6iu6Szk2qjUg5g4uewPb5sOwWKfe9dQiPfQSam95pJ8KrsarzvkKIP58x
 uP2owwc1gbc38Nu43NliT0D07IhC2Rub6cOFL2rC6H439ARKC4s98hnDer7v298tp9R6jPUIf40
 KwpeCSEzTpmGFN0IGCdeGcsP/x2gIaqO5J2WgckgmBtfkGL1tk/9uak1r7jIiy65FRo+1kVWysy
 +j94NFaL2gYvfvq8hX0rJNuwakjJCgvFzODnrptOCLeK2OI5imsb8WUfaUDqr28/pl8ucBjO1TS
 NV0+QOl/DIFmLhhIbbdRVdy6ZVhvcMH+lWWNy1EWlFod5QPR/Wm7ofJIgt6y+e4StdHfUYBqU8X
 I1fXuMpqYVboiXuY3oOM3gC9dIupl/PMOuZhflQLdKDN599Va7pfNLR7GFxISuXNlZIfxkXAmkH
 i0Uqvzum1tuK1QIsDdQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfX6+X9eAc8BVrz
 tlv2G6YsGSbNOWslPOeDjF1unBvBt1CdboYC7iIyCK4l+5uVXglEHKC1iZaPzzHJ0ZZjzeKm+Hs
 sLl0scnu/s4t2CXjgVg99B2R8eiwzkY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140048

On 12/7/26 8:28 AM, Varadarajan Narayanan wrote:
> On Thu, Dec 03, 2026 at 03:01:57PM +0100, Konrad Dybcio wrote:
>> On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
>>> Describe the SDHCI ICE register region and clock, and enable CQE support
>>> for the IPQ5210 SDHCI controller.
>>>
>>> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
>>> ---
>>>  arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts |  4 ++++
>>>  arch/arm64/boot/dts/qcom/ipq5210.dtsi       | 26 ++++++++++++++++++++++++++
>>>  2 files changed, 30 insertions(+)
>>>
>>> diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
>>> index 43cdb981a4ba..aa8b37d837ec 100644
>>> --- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
>>> +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
>>> @@ -22,3 +22,7 @@ &sdhc {
>>>
>>>  	status = "okay";
>>>  };
>>> +
>>> +&sdhc_ice {
>>> +	status = "okay";
>>> +};
>>> diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
>>> index f3d688fded80..267255d2980a 100644
>>> --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
>>> +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
>>> @@ -164,6 +164,14 @@ opp-1416000000 {
>>>  		};
>>>  	};
>>>
>>> +	sdhc_opp_table_300mhz: opp-table-300mhz {
>>
>> Please put the opp table node inside the ice node, as a child, so
> 
> dtbs_check fails if we do that with the following error:-
> 
> arch/arm64/boot/dts/qcom/ipq5210-rdp504.dtb: crypto@7808000 (qcom,ipq5210-inline-crypto-engine): 'opp-table-300mhz' does not match any of the regexes: '^pinctrl-[0-9]+$'

Name it exactly 'opp-table' - see

1eb6c478f1ed ("dt-bindings: crypto: ice: add operating-points-v2 property for QCOM ICE")

Konrad
