Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656348;
	b=SfYpzKCKssiS9C+z6U7kNcyS+r/PpDF8xLqKmbVyB3iHRr5X8VOm02adagq+bLqTUfgg
	 bWzYXxeBxQdvDCNDvypkx5IKu9N56ZcESI6cwkBjAnlEQarcZrmntvU2AtHPSqnT3V8OS
	 UBnAUbzW8SXalcxGpoBwlOTl6SAWjPdkpFaDN7rzFGIYQ8l0HvZkiERPv2RDZGS5gCgIh
	 Uxk6QXKJzI/aL2IJxEipx0FK2m3ZDZ9JlFbXsx89FSxW8ptc3ifDBoLuN1Efn59LGBrSc
	 62OFXgNL9eXtRYAShinrlXPYg6Xif9gIHt7IRhvOgxbA4czeZ11KVvJtbrsD2MSKqTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wjS5v82G/RkW8GDsEuO7WESwvOhkNa6rFNmADcNjHOA=;
	b=ZV+3t0zxmfcVwu45B8e+gbOG0xpDGwW9yWhBVnARKjrWqDDJeNU0w3GIYv7HYNmB5QWg
	 jbr0a8OY7rKOL8CpDSKbf+KxA1lbQgrCivm9xTiPwHWiuY9awGIdZwJtEKrFdixzRW7Gl
	 RiN+Iq9r4QTWCtmxX6d20C8ZBIndjrVRAyc5x+NMPSCeIrInfkd99WRQsj/bssK/kh+uy
	 M9NBurPOML3a3NsPaZxEObd8A7ucUBEENmqwjOern8RZRWlXHBQzH2rRlQFxgmS3yFOxt
	 HoUGBcIM7I0al9amwvSG7DhwdA1kmRrTP2Dz0W1E6Xu/aI8mfUVpwd4wmshbCrNz14g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FYRfUpB7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y0kIXQ/0";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4C5606A68E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4C5606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FYRfUpB7;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y0kIXQ/0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Cxlff1751516
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 15:12:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wjS5v82G/RkW8GDsEuO7WESwvOhkNa6rFNmADcNjHOA=; b=FYRfUpB7pcz5hdmM
	6zHtmnXDfZvPHIxB3hGUKJ+BtHv1G1cXxFCEIbIxhbyOKYe+hwRtECc/4kK7u4HU
	AnPjlNHBlZRo4jNg4H/LmkfvQDDyvUBU1pnDNtBTdeGGlYyMKq2c2XnfxcObKuob
	kj4JUJVtpjpiwako1T+Oq/uRLx5e64ooKgy7b76j/SeqByg/QVzNIflrAqmkYGEL
	9UnG4AGcB4U+oaVqQB7IbX2gfoLxCm0ButXbdDJZqglbk5UifE9MLRvb6OCkXVQi
	M6g8Mf5nEAGrIQK1OoGhO/nTJ+O/WxzTEap0SE5RQv9Y75vLw/YUNT4A7eDZtoKM
	nO6PoQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vrh5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 15:12:22 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so161505137.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 07:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656342; x=1797261142; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wjS5v82G/RkW8GDsEuO7WESwvOhkNa6rFNmADcNjHOA=;
        b=Y0kIXQ/08aIHOe/afzEex2dYytL7NZMcoB7ItE+XiKV7QpNjEP6ZW6u4Xd7BORIy8K
         XS0Hd59Zq3nntP0QkQts+DoykrP5ZpLIUmguOgCw31qLSGUkjtBxWn6HXZ+GMhIQh0nb
         ldJLrqez8ND9aXYbfMDyHiCAF3G/NdUM9h8gLg9kbl3VvpYILLHlur/oFbLeAVVAmILR
         UCVKAeQA6AUVD0PfAXu1mKmYYR6XhXAfqbU82GzJgmFJltQhw8YJOvAJRB/fUFkVGpFY
         lzyse45msrIZwflWQGR4WYH7Qkph3cF+X3kZdfQcvOi8XT6Ck6qZ5bK/jdn2i1l8+i9u
         S51Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656342; x=1797261142;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wjS5v82G/RkW8GDsEuO7WESwvOhkNa6rFNmADcNjHOA=;
        b=PIgp4eN8o0lJx5X+34n45Pl0DxEOjl8jcDyWicG5Ca6oDnVpA4zoDGkT04UcPVQMGX
         IqbYsFlti5yYU9/c06yE/JjfM0Lmd5UCsfORI5kGLNopSZew4DN9W2QjRXG/7ubOMEpq
         /zZWDwltTeNKiiqcQfoOX8R4Nvt781bgGa/VKvP6Bo7nOOgtVZ+cJi6UxicXuNnj1VGt
         dt1ICF3s7PEAllPnxKuSHEVqDI17Yu4iVxQK3w2ARvEA1rycZ/LifQGmxVIn6dbpjH0I
         7H7X3Wvx6gtbkkJagTa9BPXiC9i5/EL4J4JpH5/J0jTO6b5sFpil8ZF9reszC9z8+fEt
         ivHg==
X-Forwarded-Encrypted: i=1; AL+hErG79UFbh2JwyQWmAQmAHNWtcMWlLp20KYHuFQjoO3bQly09fwqCNdTB5+umKrWKkFof2xCHvGpIXXTz@vger.kernel.org
X-Gm-Message-State: AB4q+uGWtgKyE6L7UH3ePBI7hHgE9ACYHCHnlMnm2SU4pIJm19BpAr3Z
	YbQ4sOuL9fkH6zEbwXox5qcz80dcN3UwiNObXC1Nf0+Ojg3uhBfJg8CEwPXTqobXcgC3U0lP5a/
	B5xyWqdHVhzGhpYp7Fzyks9TZwZnXh2b3YhJ9WvdZRvdcCui6qMbTM3QNjMKx4j35
X-Gm-Gg: AZFdTZdzXi5wAxNN5NmTl5fngX9TY5HIBB3BTsdGAMDO8MJnusPKSRg2GNik4O6bjpR
	vR+VjEcqFiKvQyhUqji20k7GCuT/BpQb83tfveD56dGERXN38zm1dHfinX8ec4HRhtro4BiXnhT
	kGAquxKeb0lRwsI8YbouJ5CeCfSbnvzHbejd5UWKqOxGTpPmEeEUJJlhpcTYU6wPKCNDDU1TPIN
	arB19j+KosqnbP/yBDI4OywLeqqwHRzoc+K2XCStyg/l5zosFSZd/FWOP9FbA0S8pIBs6Co0hHF
	fvsZusP8QHIDTJmCDmrMDYTqbuLC58ZfvlWvy5mJ1djKul5LgU87fIwVz3wBUNo4tfzrF+yCig0
	9eZ8D6H5DoApfeW8asrZhkNTWDUfk8IgqMjLbcEP/eOmA+RZJPWMV0i0Li/po/94UIvw9Ng==
X-Received: by 2002:a05:6122:20ab:b0:5f0:1ad4:7fea with SMTP id 71dfb90a1353d-5f02642fcfamr6545121e0c.1.1796656341842;
        Mon, 07 Dec 2026 07:12:21 -0800 (PST)
X-Received: by 2002:a05:6122:20ab:b0:5f0:1ad4:7fea with SMTP id 71dfb90a1353d-5f02642fcfamr6545052e0c.1.1796656341236;
        Mon, 07 Dec 2026 07:12:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm443001466b.3.2026.12.07.07.12.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:12:20 -0800 (PST)
Message-ID: <23bf8937-cf75-4ec4-b832-c9a0b9c9e2a2@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:12:18 +0100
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
To: manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Hans de Goede <johannes.goede@oss.qualcomm.com>
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16ccd6 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=diCLVUVt2eQs4CFRwJUA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX4ipALdo5tByi
 zRC8I+3QYgeAhxY9/Y0j6GSu49c+UqVcCn/d7Z6ZeRJwyTDp/EK6hHmORpAT963Acak3R0da+j8
 uyLsu4SbXPbq6fWvQrby1cig6w5nIM52jx469Tcnba1S5N6sXxRHaJCwtW9cCg/uoSyQBjRRJXc
 jFMy/bRRzZvfltQokgp+DxZ7IFFxcYQ2phOA3tKFqNMLxui2CxbjJ2nOPjKByq7TokqYH0sKESX
 Zgrh0k1xkwCzCZ6pRJCYVdfDsk1Pqdi2uTL3qMxiswRJ9IJAxY6H845RrRmezEVLcfBVSpcpfc7
 CcLFhZR7MngcNhYVNAvDrJH1+6eEvKrl4EuisvI8cfCpak2EtD1c4fEE58NMWImgmUMrmzk5eyy
 oJyZZdkRGIDENVrkCBYAHVflVEWVEMLwy/G8V9Rvnn4jyHUml/UxCrqK6r5BnxN6cSYNP+Gwuq4
 xZjRP0zG3F0YlHDkUeg==
X-Proofpoint-GUID: 2o2xwvf9tPPnlNerTlMdLZlKJyMNNre1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfXxZPWMtfA4KFJ
 71a0bMkmlaHZ9uAfjq0lSbA2D/IRkLJZwZ/gDMZ5QHc3rP6eAECi1Thy6njquhUO1rRj9BiN6y4
 mgd7gwpUVw+8q5nVmgK4hxqZS4z79/A=
X-Proofpoint-ORIG-GUID: 2o2xwvf9tPPnlNerTlMdLZlKJyMNNre1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070050

On 12/7/26 3:38 PM, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> This platform has the PCIe M.2 Mechanical Key M connector to connect the
> SSDs over the PCIe interface. Hence, describe the connector node and link
> it with the PCIe 6 Root Port node.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---

[...]

>  &pcie6a_port0 {
> +	compatible = "pciclass,0604";

This belongs in the SoC DTSI, PCIe3/4 set it already, but for some
unknown reason, 5 and 6A don't

with that fixed:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
