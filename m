Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244883;
	b=0k/xWkxBP+h4Aui7CTYz6yrZwJ4XSLZDGnbOEN0dQ4uqOxWfzQtYrgOaDg1CGPNbHogZ
	 l24+yyka+f9fCZif75gv/he8Yiia0dAMVIfGg1fArglfdcMOn+pqlcd6gfUWitCJm96js
	 mtDBYo7SoeruHDp+cRomdCLm8dZMrenhhB9msHrWztkWEGcDAWZV1RwiJnRwW1L4UUrOL
	 QKgd8NsFxtl6IQiOUP6UMlGTYx0lOIkm4Vp9RWcU5aKkctDXUO2V38GP24EJLJg7x4Y3P
	 4jzh3/OquXFXy9DCGXzLBvFkzP0toq6U+ye4ahdv7ySaeqL6gkzOuQG7V1G13rguKiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cxyVlb9wZLmjmCUaQ8oGPn5OaI+5nFO6gfCpc7kiOoo=;
	b=zWfR89gDIsqzfdkmN8j7H2Ze8JEAW2HfKz1NGXTqm+Q0I/hP6gJLIJnTpNIP7Em81O84
	 C4ruF1dSzDHZ6DnDoDxtKdE5zMtYtyrwzDfv1JU3ep0/qfV4fZRZpHcQsUsU4kEuRQlz/
	 /LWZvYSQVA5dhUMFq74ZfjdkVF+I3wcOHhrejRWYYeW4H+Pgmq62gTwlwYpwSmWn5SucV
	 nlQFXFPtVDCwwj1lW7HOYkWMxLEH78bqtjx2+MaCpBhRhIGIdkNI4HK3/Pk1w+Jr6BMrM
	 GoTlUdBPtoT1Sr2BmQWAC1EC6qpbIo0okAzDOTTz4sPzdVHPSSc3gRypJQmeHXTHLmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmQkPDuT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3aPPbW2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A128606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A128606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmQkPDuT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3aPPbW2
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAeP3u2699501
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:41:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cxyVlb9wZLmjmCUaQ8oGPn5OaI+5nFO6gfCpc7kiOoo=; b=FmQkPDuT8MU5Qm3j
	zye8QsWw1v+YVFKg3aobueXGlyGqoSJUriZwWTR9JMGDbDHkKeNVx5uNe4Jqz3mf
	Ue2UEq4ts2E31FxxP6GejMRC+QpH2P0LZN0RcbaBTCOkK9Voz0CXYIZwQeOf6vv7
	uCq/22GmoxwAKCJ36a+otSYt3ZOla+wsjApjGT6BOrI1PsHYC0XgoJr6fzMVszz/
	oab0VnWzoUcAxJSh03igCwC+U8f+WfrChtokaPCpJ9p1edGXJ7qBic4QM9InO0gR
	IJkZo4mtlHA6lWl78uwUX/+0B0V+FLsKSgXmwi161DZu9ogvrzkEyne4zKjA9uNW
	pI09FQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gs4p0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:41:21 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso5051181cf.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797244880; x=1797849680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cxyVlb9wZLmjmCUaQ8oGPn5OaI+5nFO6gfCpc7kiOoo=;
        b=V3aPPbW2I30Hq8Ov1taBSqb7CaxZhLwSwkEgdSY+/b9Y7nJUcOQYPmW7Mwn0COXGT5
         EfsAsovqpdls5OVj2gPxpZlycwqNQ2SsyJotV9WbfXkiFdRfSudRGFoYnCMzGyNqAg8Z
         Hmx7US002AGjoLHC0EmnUSxMoOudX6Dg5PAMmPRZIm2CM6CufFMZrYKqy/UMkiukVU7H
         BsDb/hKbYEJgwQGW1kMYEf0oXpOrXrYduRdiSv0ywGHVV9XmDkRpyFn7Km7DQ+Fw6vMF
         KrGZcHDyR/cJrf3h1rVjkAwWNHAEt1sfKsC5gFNZVf7fFq+yxuOj767cfQp9HhxyGcBr
         00dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244880; x=1797849680;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cxyVlb9wZLmjmCUaQ8oGPn5OaI+5nFO6gfCpc7kiOoo=;
        b=O4jvLOUKVaI/WTxMO+HdNi3GndsMd54P0Wc+YPg183loJyDx4K4hKSIKtGaQ+DviZm
         7eLeLdyttAoU1oeN0KTI5dh9+EfccCQ55lZsAQnhlmqqxamqfGZqa8Ren5iDkB8LJl2W
         Y8R7sfv/KhRKuhMPIHpM+Db1GYs+mRfyMGTGeBnjurEMoAdM4PqVWITZg90v5zXyHBCr
         9+m2+kjZvdlR1cnVCHRorykTcr7Bi3SXFLGECcAbsQafW1NLoalC8wVSdtTIhysBPIrG
         wE/WL2+GXFKOEuoERsbz114ZgDBgvACypIm3uIw8tmisHGwkdw2Tl+C1hKBlp8dGZkvJ
         g3ug==
X-Forwarded-Encrypted: i=1; AL+hErGpUNtsYH/93zk6pk5Xbs59vw93/hUr4nhIETCkT5uzWr8lM691oIzuJOXo2k2Sc5LZxUe8+E0VAW3/@vger.kernel.org
X-Gm-Message-State: APuU4Z/vRULXDo5gHtvMgr9ZcD43Cb1sHMkvP9m4sM2gM4SsQBico4LA
	TZMA8ce9E9Fsc4pXxaDui0yQicpAa/Ky0kBxDza+JI7V0UJLMV5tzq7yDnBo5+P35VyQV/7mU/J
	qih2dRh7oEgz3ZlT4oUc9Vqqun4lN3qhBW0AAqF793j29571f/tAhskobcmlPE5WS
X-Gm-Gg: AZFdTZeFcx0zZZRh0hgfdfGcYPRT0DaUpgAIgkSN95/LiOZdpAE8piP7H5AB+y31uv3
	yEm+ZDk167+6pGKejxPd9l42oz+VsirhTIHKigYu+JSj3c1iWELjBAuN9YuGnzBR3a9WWV4VwX/
	V5W+rNPQOVGGEjwHBRUlRqbhep7LTQQwQvkSiRxNp6RCtdMeHYNkxAd6l6HVa4XRlkNnsBHKdZF
	PCg7Y1/zaMXb1kr4erOJ0Jg1UcDAUkK4ZaqoUVnj8e1LXvD0YYBqGwtadsaHmDcq7UTXRxDleM4
	AmV4Q83znVXE2ePWR0OcYk1xUMA15vuwznORM/geMlqQ57mNRhiv1H/pvSDY7TWP8Fo2JhPg6Lx
	3/rwPqKpBkxNRwVY/TcpwnO3W/glP1PWcTso56XQRdIhjDb5pLK9NQi+6XBw9fw9q/KwRlsg=
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr63395841cf.1.1797244880365;
        Mon, 14 Dec 2026 02:41:20 -0800 (PST)
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr63395571cf.1.1797244879956;
        Mon, 14 Dec 2026 02:41:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b68c3sm160704066b.55.2026.12.14.02.41.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:41:19 -0800 (PST)
Message-ID: <a79bd2cd-3337-4e84-8c94-215bd46ac8ae@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:41:16 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: Add dmic45 support to rb3gen2 vision
 mezzanine overlay
To: Kumar Anurag <kumar.singh@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        quic_mohanull@quicinc.com, quic_hbandi@quicinc.com
References: <20261027115115.1822423-1-kumar.singh@oss.qualcomm.com>
 <20261112090231.134176-1-kumar.singh@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112090231.134176-1-kumar.singh@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX3YvghFCaCVkz
 dM2EyAUUghjFy40FVFSWFDtdKtv0NsUQhq/fgqSvkZPaB02RWb8H4IMkYt116XwElcncKb0NVKh
 b4rKv7tN8NR6cD/AXfsftJMOGR5rUMpXbr2W3ohswM1QKzIVrbkwi70GsuEP1f2KiNYVsLsPIec
 eKbkrPGlWLMpkA0b1AlMzdOepo4O3m29DrXqPtWln/w5vgskWDpnB03S0CgylyasvBVZw5nKrzj
 7ifF0gBbRvASYFXZ2YCQDWCFknOv4u6hHFSrEwcIDv6nWe+B3OjYEAEtrIdqbn9FtzP4XP95mBp
 6Bwv9Awb/TAFJXOsLhC+VptmYSGmmXLhdv2dbZJG4l4klaEH0bAzsIoAtF6cWj9O4+uU/tDz+/2
 PyVRqp5peSGG0j1lu5XEbbqQnjIei4oJlARvfRZH0fb0IOvC/YACo14HAZQy+/+q9uHYxkh1i3F
 RFhYp/gHOzBCq5idLIA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfXzgvA51KvNrTm
 9Yxlwo7KfrRHmygErwds3PfFFiKujT/g7Irp7xR7R81O33IBj/lJVFeOuiDB0IcV/aQzUF1DC/X
 mmQiVtB5OA+O4ovBoprYuILaAicDwM4=
X-Proofpoint-ORIG-GUID: 0oyElxzUi01sQrV1Gr_9cDm28mNGMPXx
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fc7d1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=qobCt1Wc9_zrrJ1eL-0A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: 0oyElxzUi01sQrV1Gr_9cDm28mNGMPXx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042

On 11/12/26 10:02 AM, Kumar Anurag wrote:
> Add pinctrl states and VA macro routing for two additional digital
> microphones (DMIC4/DMIC5) that are present on the vision mezzanine
> add-on board, mirroring the dmic01/dmic23 pattern already used for
> the on-board microphones.
> 
> Signed-off-by: Kumar Anurag <kumar.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
