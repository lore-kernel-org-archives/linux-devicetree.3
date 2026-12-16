Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435202;
	b=vfgdM4ErRMUJOeXYKuRzOpXSc0vJZAKECGAmlCF224O9FwhdN4Z55Bmx1foSgMliuTPw
	 2HJkB+RIvORUhToXsxHtpJt2EobGM3EMLpWk2tg9Vr1giYUbFlAdPDVamn4X17BP3D3sq
	 +vweG2R3F1AIhHTdGgAB8liwr24NbnmeJyFAqsY0IIk6V7mPWCF3B9GdLGUgLwwHplgVm
	 KjuFSHFK65+g012Hi8oA+n5YQR/P3px6VfmK1B58iwFNlzqZJEOIIUg27zFCeI5rYTbRw
	 cTZqHIrH+GlaEDBsgcp7HwlrTlhPWhK+x0aXF0wDMMU5bRcW1VAHZaezj4E5s5lgZgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435202;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=udvOPXFmdvZOivzVO80ivvBdltifN3mSetdfj8Cdo/g=;
	b=x1VwZuQdd/D00oy3vu39EpdL3YW3gpqIQQf33D+upQvU26kb3pcFlZjB6/OpFgkXd2wC
	 mFy16SJOVGMSAwayutXQsmXWfxPnDNyGqTz8Dq8EUI3TuW7xNdRUzZbUtyk1LkMasW8nH
	 hVX7ehW5xQGPcmhO7l5O074I1gDYKknyFMDUvyJ00FcCYuU6THg+l/jpQhvdqwvvuJheN
	 S9Rv7nWXeRI3iU/jfBiyslMD9B1Aq9oy0TgI+KAuR+6+kkzWtcr89ob7cvDQZCBdsLbkG
	 Xb4rZib8Mm6xsXTcJLudMv7kbrvJCvAXilVRYkSjz7neL61l18K/1y0hsr0O4nln7uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="N/VSXLOz";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LgtbiDBb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C8B606A327
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C8B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N/VSXLOz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LgtbiDBb
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHQ142686129
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:33:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	udvOPXFmdvZOivzVO80ivvBdltifN3mSetdfj8Cdo/g=; b=N/VSXLOzLluEN1Kc
	r5azZJj+GYCQFRt6+bKlRv6GRGtv5s6kUdHz46bPMEn2B7aETE1Va3kA78qNwoO0
	4v4LoYyLlT+KagGN0CGo2QxpjYS7/257LtC/Owmn8CfZd6/Zm5mPrf88l+gnPBnH
	TN2lvVr9LJmm4u7C1YWT7mcWy6i+XqeJr52OB54BRciTBYGb1/xiHRgYjY6/QtK0
	wNechMW46DKrysjK1R+JCxoSpiH+km6tgyqyLehCGp4919+oLj2qw3g3ijeyJs4j
	z1D+dTtNGIBBbCOHhuFhEVhoG20ISmkfXIMnUP1PwllaOh78K8W/MKYqHRQ+lrxn
	M8377w==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cr9hu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:33:21 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db0636d859so124401137.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435199; x=1798039999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udvOPXFmdvZOivzVO80ivvBdltifN3mSetdfj8Cdo/g=;
        b=LgtbiDBbYWnvTOohVnp+1AhJsCo0kXDuMdrXqhAhblM9F5TUnQUwszzZ46/DIbKxcj
         CruYOo/Gb1mJ7vJoQAxEpa5CWOjOMn1HyT7OdEV/QeYgaifpQbmaU5CJ3/L/cJwWDZEI
         oKttlbzTcJ0rh3GwSGySIZLn6NpCG0URm79j0AvbQql30W4AxmyIpYvLqYUu5cPEo0J1
         lnRtrQ2SGTwXUs3fRtHxqB6l0ZD8g+qdWxcnUqv1oICWYS759ADEraYhuyiPzkJFYeMw
         Q4y+ipr+qCfzZOzm0PWYjU+51rwN8a9IaG4zvk9ecu8Egql0ovTWgHHUMYaotnHJ7c1f
         EsOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435199; x=1798039999;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udvOPXFmdvZOivzVO80ivvBdltifN3mSetdfj8Cdo/g=;
        b=bjiRkaLn+TgbB3j0XWELWoluq5KAcVCpasWRdkbWOo7ab2jej7gtirhK3JNlhAltQ/
         ZiwQFL8oLoqKhtd+XankSZP4xhgYO9iLE0SYfKPWz3DYudk4Lr+Alpze9Uu3VBQrWmF9
         8LHinrAfVShRbDSg34XU6TnfG017GePbLoAaaHNyDUXDFQeU+mJRrnbj7P1mXDKJAzes
         lBCzwq6AJ1OMC/tMsfoToRzIjxUfgbyYLP2HmatD18X0pot9WrNj4mnMl0F8WBw6uuMp
         dOq6S2Yg33DHlffVm/5l+5mvxtQcQHqs2qwI1zQu6u8/buP4mo1zL5F8EvH88miYfqGQ
         +vTg==
X-Forwarded-Encrypted: i=1; AL+hErHwGgezXUIKllFUYeunZwx97At1sLxynCb+C1Sv1iVnGtYnHKvq+TEJyev+113n8sNEEVXzcg4MJo46@vger.kernel.org
X-Gm-Message-State: AB4q+uHKMFciFOJRhRCmtyctyUvL5TQ7YKhl4uPLoBryneftDKC3NXRC
	7Bia+9jEc2ms+SHC/3dQ+78mMougdzQ7GRgsoqdbGwmIoznax482paInZhvx1JRfajngZ7uXUxC
	0TLyo/k6i8D2hbmTdo7lo1AHkEPlsz9VGB0erQcIEkXGfUn0nxl7ykvUmhNEXBWZF
X-Gm-Gg: AZFdTZf1tBlabsV7VIrAhCtcArfJoHVk8OmfnnUh20cdBAsfMYFDIp5Ryo9Do+Q2Tiq
	dWLnduuNwxTlrcnpK9ROLFT5XU2dwlyAKjFKqEZo/Kay8BSw+pOgeFk+E6DoZhIqP2yoiuIN0Ji
	Vbgu25c5LkD5MopHEA0mOzQAylrO6hpHDwAut5BbmgFjciwsWGKSYTB3ve7lydHBuCdkORM1sH8
	QcMmfdmhnovwBZcKb1goZMI6Ew9Vc+WBMyij6dpnywZYlZf0vDVX+d6ybNkLvS8Be2QJf2yERxC
	AUFv1TbrRgbvPq3qZZVOaNW3W4KDo53jiq6y5ZGYcIOHBb5q2qUyoi0QOrkA8qPpTBF+tRV+gQF
	4MruFM5d927He9Bw3m3vnfFq4OLK7JP44+tF9uyHRnnFmzbiRcE6m7dqr5D5AqVjXlmgOXXM89Y
	C9qAlKPg==
X-Received: by 2002:a05:6122:860d:b0:5f0:4d5a:2e67 with SMTP id 71dfb90a1353d-5f1ab6e54acmr1960590e0c.5.1797435199364;
        Wed, 16 Dec 2026 07:33:19 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5f0:4d5a:2e67 with SMTP id 71dfb90a1353d-5f1ab6e54acmr1960537e0c.5.1797435198756;
        Wed, 16 Dec 2026 07:33:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm88878666b.64.2026.12.16.07.33.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:33:17 -0800 (PST)
Message-ID: <f187d525-b1bb-45b9-8e67-f698f193d93a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:33:16 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-qcb: Enable UFS
To: Pradeep Pragallapati <pradeep.pragallapati@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com
References: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
 <d90dbf38-421c-4b36-8fe7-bda138a1488a@oss.qualcomm.com>
 <d6a52b39-e03c-41c5-af1b-bc252a560b4e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d6a52b39-e03c-41c5-af1b-bc252a560b4e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22af41 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=5E7zKe9rIpU9fvZd1AQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX3o3DRE1cYxwT
 ze94ZAg8AU/W218i7QrpD01FMup1BbBSIRlApPuvf2MBpFEohW7R1HwRUSg1Jf5VriPTSb4lzLZ
 Gqdc1HJPtU6HrFYi4jNgFz6bIgqG/ac=
X-Proofpoint-ORIG-GUID: -T7mK46FFI3dC7bWjWDUCwJKfVKo1knk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXwGLSIRqTfDQu
 b5ug0PgGjFVtrWi4wKq120nP60pkzdw8sfd9IbzpcE9K7iqQMB79gHzOLF5cL0c7QkA/j6ZfCwk
 q7MhTNHyt9g24VTqZcrzhA48FY8mssoMGlg0ImY/WKB1Y3U+WRKIyHWTm2o3q1pga19Lyu81+Hk
 +i7qNO6ki+eYxdxa7JmuEwZHnAcoQXXIg/enMLUjBPQ/GgRqgYUVW8Xl8BsfnsfNkVs2m2n5IhC
 720FmZbyDlVYwGksghsJHEIboW9T7MknnlUWwQCw2ns4BFW/F0A9plmqYDVqZJe18oTDIVpsQ1N
 ytBQd3RjCSQHZJSaPLtabt1pajsSRWhMeN9iiV01TvH8g/RJS78vaJLAgfBawJbM0omcJ9U61xf
 2ZiNT4bkCzH5v7RnocUKyuHqvUHy2ofG9RycdCE9VFedy0oY8zVY75p5aKAr2zwLM38qH95qDYa
 3oUfni0wOA4pG3xMMKA==
X-Proofpoint-GUID: -T7mK46FFI3dC7bWjWDUCwJKfVKo1knk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160061

On 12/3/26 2:55 PM, Pradeep Pragallapati wrote:
> 
> 
> On 12/2/2026 8:03 PM, Konrad Dybcio wrote:
>> On 11/30/26 3:11 PM, Pradeep P V K wrote:
>>> Mahua reuses the Glymur UFS configuration without any changes.
>>> Move the UFS controller and UFS PHY nodes from glymur-qcb.dts to
>>> glymur-qcb.dtsi so they can be shared by both Glymur and Mahua QCB
>>> platforms. Also update the UFS PHY handle for the symbol clocks in
>>> the GCC node.
>>>
>>> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> +&ufs_mem_hc {
>>> +	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
>>> +
>>> +	vcc-supply = <&vreg_l17b0>;
>>> +	vcc-max-microamp = <1200000>;
>>> +	vccq-supply = <&vreg_l12b0>;
>>> +	vccq-max-microamp = <1200000>;
>>> +
>>> +	status = "okay";
>>> +};
>>> +
>>> +&ufs_mem_phy {
>>> +	vdda-phy-supply = <&vreg_l1c1>;
>>> +	vdda-pll-supply = <&vreg_l4f1>;
>>
>> Please move the supply assignments to glymur-cob.dtsi (I think the
>> microamp values belong there too)
> 
> Sure, I’ll move the PHY supply assignments to glymur-cob.dtsi.
> Regarding the microamp values, are you referring to the host controller? If so, 
> moving the microamp entries to glymur-cob.dtsi while retaining the corresponding
> supply assignments in glymur-qcb.dtsi wouldn't make the configuration less readable?

Hmm, I'm a little torn on this. On one hand these regulators
go out to an external (UFS) chip, but on the other hand they
are the only ones that can be used for this purpose. I think
it's fine if we just put it in glymur-cob then, worst case it
remains disabled.

Do you think that's reasonable?

Konrad
