Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827812;
	b=3wM8BmX8YFGz17c+Hv+jnpgyRqdXxQuC3YjSpwqfbt3olf5dKXA+06QMBhqltSDrNcQu
	 7+bJNNhApPHPOeT4pLPkZIWHN0Z8y71n2JdsX27TPvOl31GRPIzzs32gqaRUmcun3VA8i
	 3ZTLGkZwe4LmQ9Q6wU092S5mNySNvPBJwH5Ubw9O5WTL4knKbB6zLbc5mp15nawW0s2hS
	 s3mJrQ8//irCept2hTxZxKk8uYwHP7GQ2l6wub80YQF4DfHvTC6bY8UExOE8cPGBm31IX
	 5712H1yEH3kegT8qRw5IwF6Twm6x8TTaihuKkKlkdZByLrBl2Lf3kEIvZ5BdnTzqmJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=;
	b=h/a++XCQ/Xjup68vVmqDVlQ+QMr/x4WFiQ0RdEWTRRByinGyjgbT1CqNZS5jY5UUUgbJ
	 VI5UFHOXGGT22Luy+8KaHN9JWVEfRiRPyNO2Yi0yrrHhsPlqA/fxJ3AYGy2rXCVPXrxM4
	 4tasBM88ZoVLB5b+c/PTRungduDI3ZtWbNYiOlrVAeU0jzhxCTZYJQBGw0rrYv99q6pUS
	 vbLIbUUMe736ZbB0CXd2jCwtTPH9TS4EljE8wKo6ZFYjNLw8BdbiJfPMNEq9wAQGZG04F
	 5eXCHjq5Y3UwuYiip9vGB4uHaK56q3UzfRPZDY5H/lHFsOq2dJdOuLa9rECJq0224cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KXNpUG1t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XiWVBgiC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE48A606A33F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE48A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KXNpUG1t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XiWVBgiC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMTeu045692
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:50:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=; b=KXNpUG1tA66FflJu
	zQF3WyX1XalVVSQu3+VS05MxkM5yAaExi8zY2+63RGi0OxV57gy9wr/dS657AzTv
	WEXaecu4gHJXaGtjulxRriglpsUlJxph4Q8m6fw/V/TcUIiPWOAUO6svuLp7MYZj
	wzHWszloNKmeg7AQkqxa/XPwLshm99OHUiypu1EA3JU9P/ZKF9scgqPn9OaCY8QN
	H7RJpMF7YvKgvGGjpfSgy1CYaUVEYbawqBIRVq0RS0CQGjmu5NRTrpmys9LwsZ07
	Cl8RgghXHHXlFRPzKbFsM6F9snFwLh6LMR19YVd3A75xA9/ED3icKc9YY8LmiZJb
	ddFvtw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqg4ep-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:50:09 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f01662579cso67726e0c.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827809; x=1797432609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=;
        b=XiWVBgiCJ86gxtzobhXLMO5g0NC0vdXNZGJOkX5p1/fe4/qk4xKA5cRQeyKbYnbDXr
         0ENdipqCDXbd2vdxM5Nqf4+a6UnfYpbuPl1kDKDSjt+YxczwNAh/zGu2SnQzmViSZakM
         4ZXydmL8MXA1wf66/ZDM3u2VXXnxC/QSqmf7TenDKsjYhC3kEoqSgi8r87oieOXCMqMn
         bfru7gk4ZzqfEsCSDVKj7cFK2orrOtcFWHz5l/21VPLGCfvlNon3vJitQ2s19BwRPIdD
         z2IS4oVRSdRwGiKoPi3P5L2w3km7cQDTyU/uEW3DMApN57kdiaOZ5MrAuUv0FB3uc0f/
         RQeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827809; x=1797432609;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=;
        b=kM1LSdRvE60E64xwJIRETuOcmpSfFe8a8oDHlQdjpGwWVgqFyDE72lZOk2rDB8bHEo
         ZDL/nJ/chpKWLuAvn8LvdcGuiCkF7s36niR57hHcR4YmYHKoyHy61w8tsZn7SNtIAExI
         gvqnGG02irQOfuMKHtDtv/+EIdhyI8bq8GMBB7209lnVFHMwWgq07VmCZFyYmTxNVGP+
         Bnpzh7z8dJtzLEOazILss+mC1qwIDiv0ZcklZMj9HT3vVbPSBbRooFBYObjj1h6/oScn
         krNWKo8mTJJ28DH8hOWSp7uR63fJOND4TKdaGOMpuQvmG7SJ3GvThCxRFhkgpv110QLE
         RMVw==
X-Forwarded-Encrypted: i=1; AL+hErFzATq1QZadBXscZvnUe0u5TCPcxewL1/qG8LcgXxdQ2HCyKIok0+forGGiI7SSq1QcmQ67IsElus2t@vger.kernel.org
X-Gm-Message-State: AB4q+uEQKAElP8UDasV82nP1Sss3ymqp5BzA9wiocM/C9IGjaZv+iO3O
	XzEe+VjCnW/ZbghwXn/A7Askd2NZ6q8L2xrnNyh23g1EovTaIrpO0/Vp5JJPpJIlF3f4sW4oRmT
	K3oX/u6fGatso0qiGBiBEfEUburQM88qR0IvMPzR73QocqNnb48DyGkPmcgh/dud3
X-Gm-Gg: AZFdTZfZqUWLOeowD6eaE2po6N6eUL6hgI6nXwfLpQY0ywsPAL1PlNhnwknUFa2ERNb
	sDsxJu5/Ii4jXYKLyYlCbdjvqZj6as6HjCAc9l57fEbaQhCPWg1XV/CePTc/oIePVsC+rkhlLV1
	EkhDn6tyhiK+PPyDyP+qFGcsWhsrPwfl3KK8VDdIXaTW8qybljUtIT3Zo+lwzLqxf6yNiAxScMo
	Et1NxBJrdP5kWEi3rJbOwFZOe6NsLp4ZMIoqMQIbqC0Lim30X8iICMC9vpPORvu1usMEfjP2wzy
	loLi99C2CyIwlpM3sUzO3/dGICdmHe0YrsGogqATj/CY2wZjB1FYLFD7rrEoFrwh2Ggxa5zwGQ1
	xGjKM2+mL6mbXNu5eIQdn7V+ew2Ye6Hq89dEEcwEq3eQ5yG5HJmYRYUctZ5U7ngQdOHCbJQ==
X-Received: by 2002:a05:6102:a181:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db48f0d71dmr1008529137.2.1796827808725;
        Wed, 09 Dec 2026 06:50:08 -0800 (PST)
X-Received: by 2002:a05:6102:a181:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db48f0d71dmr1008513137.2.1796827808202;
        Wed, 09 Dec 2026 06:50:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm763303a12.16.2026.12.09.06.50.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:50:07 -0800 (PST)
Message-ID: <9af93868-d232-40a6-b5e7-b98cbd53ac25@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:50:05 +0100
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
Subject: Re: [PATCH RESEND v6 2/3] arm64: dts: qcom: Add
 sm8250-oneplus-common.dtsi
To: Frieder Hannenheim <git@fhannenheim.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Robert Oscilowski <drgitx@gmail.com>,
        Casey Connonly <casey.connolly@linaro.org>,
        =?UTF-8?Q?Jean-Fran=C3=A7ois_Bobier?= <jf.bobier@gmail.com>,
        phone-devel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-kebab_dts-v6-0-94aecc0b5bc5@fhannenheim.net>
 <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b196aa1 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=WE8o4AYwAAAA:8 a=EUspDBNiAAAA:8
 a=RDJzJV41rLCqGB0F5dMA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
 a=cvBusfyB2V15izCimMoJ:22 a=6aV5INxNnvWGCTbEtcBN:22
X-Proofpoint-GUID: J9e_Gt64iTP-APJpDS6IL2cEuAbSBbVZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX7/i2pzOgpcW7
 blveKANrz2K3noWQ0CEo2ujw2T6E5G5n1+nysqXYQsXJgGV3ynIJ1AswnuhQFVO+d58GVpWywaR
 xdbz1QW0fcgNdbtfzvkLmQEEKuq8C5w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfXy8oL0WG1Wv/Q
 Svckz0rHlcydMz2loaxz7PdmZ8CFJIw7X81x0kZCpHPg67Ygk7yYJeZtejG6bIwt/9puUmfe4TZ
 WYvpVxxCDu+9GrcQE02Q/zp63LS7vPCvBkAXVdU2h1BU9p4+jEieNtgQ5kmuKgUMmvV1g60uLor
 h8frVRQ0MivbAtyARItcLJJuAr+tOBPQPQmR9+aoG2KiW9KPH+k3caO0160ta+1kc27JZuLeneu
 qTMu5kSEBi45Psi5nWIwfVnk+nbWLiaO6tzg+CDgjsFZY+sGdd0aDrQhQkSNSuBO0AKvIeKU3Pl
 I1fAZ2Q6THRW2ixIlne6dhKvvWp7Ue7TjWtEiRi9n4aIuKZp4AmUGvPc5kjYS+xSjdZs2piNsWZ
 Pv94uplxvJPBPlzJB2Vh291f4L0Cjc94fm0oTPr8HvzkaSwLTXV8STbmgCKNTwEAdusVpQPp8Jn
 9JjwCIsHs4rAWtAEgpw==
X-Proofpoint-ORIG-GUID: J9e_Gt64iTP-APJpDS6IL2cEuAbSBbVZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/7/26 1:02 PM, Frieder Hannenheim wrote:
> This file contains common properties shared by all OnePlus devices using
> the Qualcomm sm8250 chipset.
> 
> Co-developed-by: Robert Oscilowski <drgitx@gmail.com>
> Signed-off-by: Robert Oscilowski <drgitx@gmail.com>
> Co-developed-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
