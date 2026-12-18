Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602127;
	b=q6pmOaH3rSS84BsV74BRuSTf7hdJNZFjMDWTBtWiIwDL9E3hVLKE70JnHpAIFMHL/0up
	 1xvvAQ/YBfyLgm02GvbzJ0YCAz40jOVO64zsqgxNaAHYQzu/08HZXuzd9UMivmsWEpQ+S
	 Bx0XqkQiiPbTVRQoTT1eDtkHcRL9nfkdyb3LoYOTWvy1lEmDsZe+9IeRX28j53192s6yc
	 ixHIBktsd1EQ+Vp9YRU5XdlCSjE12xDHzwybs8jXTN44gDNVIgQI/SsVcvwN5UpMFQ/ku
	 BO0g60M/YEjbw/w/RcbdCnce41ykZmOFjOhKojzpivERmVhkLs84hrexmpIwQPHpfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=42Ye+JaVCjOS5QcZYi8m+4+r64ApnxbkshT9DaG/BBY=;
	b=v/ddUgfgHgrkbMAtMw2l0w9WIJ2S147y4wAxJ/8wMUgI7455kymH6+mbqGhwkq4Ou9Dn
	 6f2LOC+H6EmlAoJvU7cmC6UfVx14nYUsDnvBYyqtDQt52JtEsBwKpaNuHkUM0t2H4V88a
	 FvVpR4Vh/+Cr+qJEXHtpChQV2HL2UJBOkQIeMOa1rkW7IUzdL/LydVobGJV1KC2uKJi1l
	 aNVUyo6jxamTjSWT2a0QhDtVLODt60tnwtwztiDogMcdKsqudcHzh+g5qURKCwyhjascw
	 olR3wfViOeuotltQ26EKhOo6ByRdLv2dKPRvNApqgs4SWDBixAvJN/vBbR0n64FpCXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DzNAEqnq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZmmYbHQR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F46C606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F46C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DzNAEqnq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZmmYbHQR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBgAde1084964
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:55:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	42Ye+JaVCjOS5QcZYi8m+4+r64ApnxbkshT9DaG/BBY=; b=DzNAEqnq5CwewzpW
	71yqCPzT+GWPp9pW9/Ktp5XosvEpfhol1mntwuTJDt5CMatBx18ZvfezRVzYyq0B
	RTUCsQHeo0vrSZDd5wcqfx/k+G9+k+R5B0rlUtDLftvt/WYHSu2F9nraW0utRXyB
	TVozlbZgN5k2fOdsrRTMzKNrqZ7EdWXlHIFKDk32B/IXDFVJrHk4pqgrI2GaTIsK
	k+WR5i0oGbQiV6zz+cqNp9KnElVESwdPnTo6NqOMpQ+KHXvn0/V9hRXErntxRpM6
	aMWGgx40fQu4xKoNlPWxvfBeQdyKZ9SC76Luk7hT0pIf7nIUVekxNYc6eVVcu/bt
	DicQOQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hc0w2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:55:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b08c7a969so52302985a.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602126; x=1798206926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42Ye+JaVCjOS5QcZYi8m+4+r64ApnxbkshT9DaG/BBY=;
        b=ZmmYbHQR0S6j9DchyYcerQ9fQWkse74u92X0RYdC1OUwWkp7ZEJ2NB0HlOStJD+JMt
         nuzjGbi5PHI+X7u/iO05IiKiDPv4n41bfYgUzpOHDfDjKwaGtrJgcOnB1VVgl3/y+6vV
         qG/y0CBUXsRtMeMTWDtjvj5RqsiBXX4gwU9qt4hETjXcIDaAQhwUqxPHu1LTX9QHS1yh
         rT5ZsxYKTVGMpWUL4UmW+nJpYqGHOdY/PheHlw10a2zNwhR7ITPFHd8mVO6b9H70YSZH
         skGaEAFe7TzoAs4SxtzJ1yAh7XEdfCHYPLSvPocrFKq9q7m+C5d3Dz3dHaPHlQMwO1dH
         ZoWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602126; x=1798206926;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42Ye+JaVCjOS5QcZYi8m+4+r64ApnxbkshT9DaG/BBY=;
        b=yxPe62Y/PUu68+IoGL6Wm5ET6XHgMpadchaYEdkp9460iU/FPqS5tARGYIjuEnpVdJ
         Xh1SE8h+WX2DplwhHjveN76y8l1DhE8SLPitBaKDVZonWKb4HVA64QadR28cPYrMi9sc
         KLJnNNlyZ282TAtgECgKM+AWlNlOPibsYRenyrFPGrdiBpyhusc/iaNtmFDnhInyioWa
         6PKFqugAvYYShOtu+ZFqjtt0z+883TVcPkiTks1VqOCx9/EiqiapkM9MT4UyVP3B3bbo
         RsyYtIexvH4meinQhaMi40aJQtxj9+Ju/mt/YMU2qSuRFQaQebQS+0XrGQn7olaxa33P
         nb0g==
X-Forwarded-Encrypted: i=1; AL+hErF74JyTmxlu4UMQ6Zrs9baKHOeyqQF5yCkU0t5oZA1zMszsoQ/jad/ID1sc/RjmGwSlsw6jNClqJ8J2@vger.kernel.org
X-Gm-Message-State: AB4q+uE1xUjwEZNQP1q+5A8a5UDmIwCmnVsx0n8e/vB9Q3O+dvt88fez
	vX47DsFr6hvxYZVWGnfUOhC3eGJ5++JWOL8C+mciSpuUQOoxpJZzYX8f3KjKB1DFgRrdbqPxPIu
	u8iThOTAl6K2NEGDC1tScUb5XO9D8/96Q8iF43tp69pH266lHA6tDQKdS3AYb/fnq
X-Gm-Gg: AZFdTZcaxu8w5JzXGkvAHw+UsSx1QgDLiepstMTxde5BtYiRP1UZHPfc/ubbWju3BKJ
	4ZNjrSKrupgo4m518PV5d5f9iMAPZJd3FsLeSgQeh0ZdmtYUDTxvSh6KyUefzGq/5Vf4gdv5RFH
	uHuGLIMQyM8Vdgs0n7PCsPKwxRG+TlbUWa48+ZdKmntaXzi+ltEjQz6u2jWHaF4hHgqEuQAQd37
	PKxCIgjHAInxr44EJyHG7zl1q3EeCeFCIPOxwJFhDTDetYWxgbrK8hvcLWIH9R38b8ikeU/jWIO
	Nx6RNv+G6YcNrl4IUTTj69BdV+jV1Cvd+q9MuIjrSoe5f23mh1Rcncyr/LEih0bMTcm7iRxHYCg
	P8gQRX0+62g5Vq/ULD0L6HgFFB9uWeuky7sv9pJUjs64rCa+oK8m7b2mKsnq0qbXVQ5VQspC5Zp
	6tEv3skw==
X-Received: by 2002:a05:620a:4894:b0:94e:49e3:cc15 with SMTP id af79cd13be357-94f0f9eb959mr1096072185a.2.1797602125778;
        Fri, 18 Dec 2026 05:55:25 -0800 (PST)
X-Received: by 2002:a05:620a:4894:b0:94e:49e3:cc15 with SMTP id af79cd13be357-94f0f9eb959mr1096066585a.2.1797602125231;
        Fri, 18 Dec 2026 05:55:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm3326898a12.10.2026.12.18.05.55.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:55:23 -0800 (PST)
Message-ID: <c45f46de-148e-4bcd-84d1-48d0c26d96fb@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:55:22 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: ipq5018: swap labels for mdio0
 and mdio1
To: george.moussalem@outlook.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jie Luo <jie.luo@oss.qualcomm.com>
Cc: =?UTF-8?Q?Dav=C3=AD=C3=B0_Steinn_Geirsson?= <david@dsg.is>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261208-ipq5018-mdio-swap-v2-0-04e695bff013@outlook.com>
 <20261208-ipq5018-mdio-swap-v2-2-04e695bff013@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-ipq5018-mdio-swap-v2-2-04e695bff013@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX4wzDCzmrPI6q
 UMI+AtNImW7eQSDKKY+xTOCXWAJCQ6yzFbNlksgnish1yju/HY1XU+VlRi/7sRBS0WHRYPAByXN
 GrDVJf56fdtb2W1gMj8S5x1Mga5SZAmKxDBAR2f6mkbsmUpyaS4QjBmoEgTPtFmxcR6kG7QH+fU
 snJGD4pRBfIM2ySbT6H14UkaqIAr+KG9vQpi/jiiav2/iuZ5PLoWKLMlZJkwbc7cdGOYz1OHs0M
 r4rfO6Nbz8dQRVGiJlcdv4swK1kv6KvKXadC0IdyOLNWTjuv6iQjE57LuxZoCAOc0ChsI/ayktV
 Jz/mNDv5Tq2F8O2atbGcS4U1B1t+0dDk+npNcKdTSVyl7dgW6qQ2W7X+wUGfRorTZ1KFmMh9TCu
 bIccuDuGKO9nKNbfb6C/Y65U0Qr4YYu1w5BfLIF3GNHgj/NSLXkGMgTSC9knXPHOGqCAGzpfC+K
 mgR3t+/UqpVe7gpNwQA==
X-Proofpoint-ORIG-GUID: g2hircCzG8uopJQ9RxLwoZvfdJjoJDml
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b253b4e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=UqCG9HQmAAAA:8 a=EUspDBNiAAAA:8 a=WWQFUNGd85j635JlVwcA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX1RAhIkU0VD1I
 lHFzP3GfYYQp11dQsideOu+wJ2ZrIzlpdG2PXDLBXVnhW8LfHgC8R61/tbL3zwTGyGy9v/YJUWM
 ZFuzDqG252hezOPbdPRnr+IxnNcO/WU=
X-Proofpoint-GUID: g2hircCzG8uopJQ9RxLwoZvfdJjoJDml
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055

On 12/8/26 5:59 AM, George Moussalem via B4 Relay wrote:
> From: George Moussalem <george.moussalem@outlook.com>
> 
> Match the labels for the MDIO controllers with the clock definitions as
> per the actual hardware datasheet.
> 
> Signed-off-by: George Moussalem <george.moussalem@outlook.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
