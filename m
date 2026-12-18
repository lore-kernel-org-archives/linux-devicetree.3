Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593986;
	b=ZaQD/9KO6fLQ14GzUOJ3TI1wTq1dvtuJjL7WerxfnVE7kr9sWZEQOVjsKW82QGkJUr8Q
	 i7DMnQyZMQWUVjzhbLklJOEVpriQuFQ/tiLO8GWq6zQK0S4X8SrU6xGGjv6wuSTd2O7A+
	 WSnXqKlespztnOWbdPF9gY4IRV3bhyqnu/c7ncku0bCVl2Axr0LgFUzn17frEiNwyUBFa
	 EreggAFIjpxMhhjfKhI4PKShQB/gZgNJr0I/hqGcNtiWAg6dKHlAuOSX7cJ/3t/SihXzF
	 zIKm3kA38PAxD/OI57CblEmAuH/O8f7Z9Op0pBL5wD2pPBt99HAliv8m9ZrVm0VWduw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OnzdszScHhTEnlz73TIDrniDI0XWcFzFF6dvdjH+Dgk=;
	b=Ui4BRMXN/80V6/B4JlEhofnQF3atXFPy1BX6cP7gM38sO3/2MJZzVdgPQ3ujcLulWrbJ
	 SaZis5vksxuvVoU3u3nkSEoNSJi0jhUeQEekCItw+qjchqJcAIL7PJMGeddNZX7cOHZ/g
	 5ibxlBcy26+F4QNwWJSFf0wtp87xBirSrUciNN7fNX75TLXlQDGEuvQ+vQp1bUAfbtfQj
	 QrxmX6GDjLmRkcMHfJ4tC8i2WAtTmoPhj+9IXY0UJXpcSmA0NwXI1+ql9KTReOt1O64JU
	 b66yrA1s+7eNvD563t1Y09MNT7hO6i/+bukHXSzzGXJLa7TwHzub1lYP5IX3ED1Gw/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LZF/lO7b";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LBMphGWR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAABE606A333
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAABE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZF/lO7b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LBMphGWR
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8aG4064834
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:39:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OnzdszScHhTEnlz73TIDrniDI0XWcFzFF6dvdjH+Dgk=; b=LZF/lO7bcsWnzOMB
	6SIiHTKQoYQGU78344FYMBnJ+yM318xPguunAtIXx3/nln80WytELAVPFYHSv8yB
	llz8U2nmeFcxeP61ryGUzxrciuFs1PpErrm5+bMdJugujnjUPAEe6mHDTcxv6j2T
	pYix2U1cxh0zPibW0A1g/cVlwDrQrHPp/GL5Skq9C3lXD/zy3j82MlNSDqvjZ1ew
	JbGPPn42O7itBwj20rVES6ONsm6KhxQBk23XxhwIUTsBIebkU1w2RpSWRBXwPuvP
	Gd+J26bhPomxBqNP+2egbuQoMw6txx8enmf9pj/HmpImHboPcbCI0X0EIPFGY1Ss
	HPF/ig==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9qby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:39:45 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so3474201cf.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593984; x=1798198784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OnzdszScHhTEnlz73TIDrniDI0XWcFzFF6dvdjH+Dgk=;
        b=LBMphGWR9Lab+nVfT+R2opXBoDeSdZE5/nXN/2yxuFjK1O7DFsnK8B2uoFonAfRNsK
         DWSFpHDjbImAtZ95CJp+duwuYjhsgB4LNfXs+amYEiGhow8Oev8nue5WQoLujfiO3/dY
         EKwG2NCdSaZtRj3uVUQc+k+QmKuiR8Z22mSGy02OXd+ByqV3siThn8uY5GgUvyn388Tp
         v0hiDYdsVxtd2k1wwRVJ7aOP4AtMYZHcf+RmkRYUq8QXUleJdpwH5Q8IT7MFmsUju+4+
         p4SVyN3Zy+d8JleHEJTLZhu7Oxj375baS4kPpnTV9sRHkSj1HXGPyLs/+n60Y7tfDwVt
         Y61Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593984; x=1798198784;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OnzdszScHhTEnlz73TIDrniDI0XWcFzFF6dvdjH+Dgk=;
        b=vvz25Bnv+ni+iAPPY3manU29TbleYTnJGDHW8vapHKCAfdLkMKTlq0m0Kfkpdv5Ltb
         uOsL9zJUqrwut8Fb5Rkqckg4hC030kDxdWhpFbL8m4YE0x0Js80OZMcBctUPIZq7d5LA
         akbbhAI/cx7p7oSeLtSe9W+nMf2jpa970XuEEXfwGvu/WJFs692IC4xPgOEnKnERRNMU
         cyZyPrzbhwZnpjf8QNLPipnZIxIa8I8BOGFXoSmN7paiwoS83EAiFoaPFeaWXM9/1FgK
         1KCIjPyKRR4wFJlqAU5Dw2IoUBY2JD7y+ylQ+82yXsdtlgJNu73fdUDo3anvo3Vl+Fv9
         tZHA==
X-Forwarded-Encrypted: i=1; AL+hErFQaSVtHaB3XeK8t0KmlEwCeTulQeFbjhqk+F4zVfQGXB1TVIaHJEQS/Iko3lZlvePo1/ch5l3PZjXI@vger.kernel.org
X-Gm-Message-State: AB4q+uGNGkBrni1yLmUkUj/wREyeCskx6YmjbMyq3trKu/LRv+O8D9k2
	viA1QV5FCzyFTrHK9VffSP7daGrjafauQAgYr6Het6Kg97mdus7J+HBK5Pb5QfO4B+CgGSHdp++
	87ptjFWuXAUWRVUgQrsB3USzNj6ex2PnR6gW9JhdGcxbQxMjLbY4NLaOsbroesjvQ
X-Gm-Gg: AZFdTZd+SuhJyF5a4YMX3ZB4zxCzlSyST1YzqidK2PYPdR8BrbqhfcA0u24inHySY8W
	w91URUgOZzzyGbNC26iwm+SeY5ywWcS8cxI3dw2TyptenZZpfNUR+rUawSvD+NQLBJKNol+wSb4
	8s/pNIem1GIBHhrXz/dEU18B+y4K7LZS1ua+s+kyMJ0wxsDR2/3eSWXIFijWS/n34qQ+XSFCW99
	qosQOMPGtgcCN1phoGkQriItT1peiEccFCwO6ZSNoaeaJ0pq3iVf1m2FYMwEtQ0rSoBQcYWqRzZ
	Bfe6sA9XPJs3HSL0+2B84FM6zYG4a/66gS+a78z6KYE+xkzw04Wt4B1/0PVw0cxVtB/U+ej2/bi
	LAdRM1iBFTNF8TL8pzQWOVok0C4SZqQxPq3Ync+rHhr8hHDTZpLR9XCgvhJuMzYITn4YGf3zl6d
	iZJdqVNQ==
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr85385821cf.5.1797593984069;
        Fri, 18 Dec 2026 03:39:44 -0800 (PST)
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr85385511cf.5.1797593983550;
        Fri, 18 Dec 2026 03:39:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c63c0cddsm40159066b.46.2026.12.18.03.39.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:39:42 -0800 (PST)
Message-ID: <e25346c7-7a22-4255-a36b-a05bcd824563@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:39:41 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: build the Ayaneo Pocket DS DTB
To: azkali.limited@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-pocketds-fixes-v1-0-3768eb15af77@gmail.com>
 <20261217-pocketds-fixes-v1-1-3768eb15af77@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-pocketds-fixes-v1-1-3768eb15af77@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX3q6xNIpf06vV
 viMAxwMFr+HKyOUu1YrccYiiuu3qlHB0I1KptyDUFfWDi6RCo5WcLWSywgFPq2icyZ9VBxbDM8g
 2VtGjFt6yMZyaUrpWCRcXnh62+B6Ya4=
X-Proofpoint-GUID: oJNE7JQGaGhM4CdgKJEZ3UVSbH76fYMP
X-Proofpoint-ORIG-GUID: oJNE7JQGaGhM4CdgKJEZ3UVSbH76fYMP
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251b81 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=4LLve6W1RdMJNvfSkdwA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXyIHwv8vEMn3l
 zYTDhkmfIk0K8GYNmqMiCMPwTUj6CV0CldNjRyjotS5tyExsngI9RJJAoujkI3sNGyhW1b9tuzX
 lNCgzrLDGQL1puIfd/TeI5xdDR9E842JUMHPfFB2ZR43YbOsd3GDJ72Z6xbsYNkCKMpkr4xeMuX
 wv3t45fLZSeqgAf2u4z/8vPa8HNar472GasAeLJJH0EzMSl9d32KSjwvxhfpS7VW9mxczWwCYvs
 JkCxxvH9bvVA/U+6M/tuaPzBdptLlbru3kWvGnSqrJbNquszzuStxwlC0T652kNEFXsCy7WPZv9
 BmPuduGmimN1TfLrAy42VWoSLmf0n+NNjMox0gtw0xfTG5RaHt3pzsxNpaXxlwfJQUFjNbBY2Ny
 xOy5tebdy/T1h0rVVU1D/kurntTlmLya3N7A2TMVmBb7MhYJJ+HmVcdUjewiU/xoBGsikZv/iiM
 qvhfN3vxznHb9f2H6Xw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

On 12/17/26 5:13 PM, Alexandre Hamamdjian via B4 Relay wrote:
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> 
> qcs8550-ayaneo-pocket-ds.dts was added without its Makefile entry, so
> the DTB is never built or installed. Add it.
> 
> Fixes: b1d387319cdf ("arm64: dts: qcom: qcs8550: add basic devicetree for Ayaneo Pocket DS gaming console")
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
