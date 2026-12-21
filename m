Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853124;
	b=xqL41LvUYc668cOb+ZK+vCKbkZUvgVaSCNFrJBSvZK4KOrlGpYhZDv4QaEtZm8rTlwxj
	 rUhZqfh4toBkm+S4Lzjrw0s4YIYtwz/L1QOpvwL2RW2sM8WGkQXdf+xrhJQZwtwLPISEg
	 ixsKEaawa++eCkmfvxtjL7Gv/j0J9zMefiUxmGnbiQfd9WKGplKmYEgyqumnuw12uP0TZ
	 9bH5Qu9LXukKK2hP5UOMpAsmHaOlLzNoJlhKS9ZY5Y3ZCho1mdOZp9W6qbbfZ5EotW4X3
	 720DWokb+cpV9CVIRj3dk3sviNi5/L82GuArUKy/T4TaEWtzG3sbx8/MFZI4Untfrgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=;
	b=vBYjDJASZL9rIG5peVfCVrNzpdW1CfJWtr8L9cTuMM3WRL7GUiKfzF8Go+Sm64eoiVmw
	 szMkIF7kRYteMvGgj4926zE+iaXmvrKHqKuG9Uajyn4wnRBXhl4hVFNsNgZgBjgVSY9+D
	 aeQ+RhowXdaEYbiDyp2IIwo22J6Ymy4bX/lU5PgBrOdbrSOEBuAtFsnUbFJYCkZcLpNZM
	 PUjDjNxR2H/pnV2QVZnXNqB5vy6pYmONL4qoGr/KzW7cEX5y/peEdSKrqd3EsrWn1daZN
	 kiG8EGwiyac54rAB/aR4TdBa2SEnCnOfBflKJYC+CsUXDDrU4+fdfWudX3/meIP32rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PcKKjfNJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqRrPnt6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2206606A332
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2206606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PcKKjfNJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqRrPnt6
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV6PK1886765
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:38:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=; b=PcKKjfNJBATUE4bb
	npJ2HLktIO9R/CE5TdUjFll/M8z6pM0Ion4bYOOeMqs48nOGorMrE+0TSvQdqqQD
	DQ4rAvXjQTsa48PrNs6AAyGCVaRZSnLQKy4yZu60noAG3j1hk9M/LicEem4Bv2HS
	jVs3PRJU+TXFnotoyYJSdjN6vJVcDUZV0pT/a1wkabihd4/480i3ovSNZDuLSrpt
	lWJw/yrU/V9yhOgF3TU6bkPq/1ntZdWhfthP9Xe1rKc18wQm0yboib44B/KBub93
	gbDHCgLsPPpNlYHXimY5gDsRu+HgUW0xZPYXFI90lIFv+818JF2GURw+D893VqsD
	W0K5hw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xggfx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:38:42 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5608667b2e2so867651cf.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797853122; x=1798457922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=;
        b=VqRrPnt6Ltxy27fETabb9lANXVdliMwGCHT2E8eJOD7XzgfMpVWTjzliXp+wWk+gBh
         d6eafDC4n43mGY+2cPFnHI2M5BwPRKH/60d8xoGKZn6EFAFUYECAU0c/LC2eVn7jMddv
         iRQcY9WJ+Lo/tOVcoJR2zUWtd3S16APwweN0xkydiE/R5YPKX8Z6yZY0a1d4FULPAagm
         tMfdHnqUkO6gwr0XrcqDodNGnnbDV1aXP1RYWICRclmfxGZIAYKZHMxaLjzinnkfcLaO
         VYLNluiUeupMSe8Is+0wAGDmT/B5y34vcljNhRzn1DL9hcznuPJOA/pot8kP9DqtMJZ1
         yegw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853122; x=1798457922;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=;
        b=eEQKFV9iksvWL3uVLrhn5v3Vejuww2y+6uRJBD9otvYjPzICfHh2EDu/AakUJkDyab
         COwcv6CtDxMUEevoFWEINqN6CGGXVujtr9uMsKNRZ+x4jHHJ08GnrSm1c1bwHnf8bXO9
         deShA49RgnLq0kufgQrf6OZq7CnhO/YLDk3vED9cQcoYV/IRRJNydW/WO5wcmWqXMir3
         YgrljqmYNkqcF1rR3PdarOZ62Ssr9OhCmSIgQj7hEMY5kecIyUCyYqkL2/Da1bEVkuNM
         BFHYhFUclt2sp+djHPXp0ZfKFt8wPi6KFERPzSz+kSaTiEYPQAz+07mn/hrvs2Hpi5Br
         GiWQ==
X-Forwarded-Encrypted: i=1; AL+hErE0tNVdjh2qg4ERDTLiM9QFw9ArKyMuQVZjbx8gsPwU3FsPkRk/XjCUicRlyrbTK4YPQTbzOqWBGDc/@vger.kernel.org
X-Gm-Message-State: AB4q+uG8UCimMdZ5nbrKPhVT5ZVsLyq+BbZA/wCkmF6MbVoU3mPSSxpk
	+dL+8JDD1LbUgZkO4hXuoOBCrt6zvqTgqGTIuWbb+LFLIshqrQXVdWpUmg2JtH/IzbU7E4Gmedm
	9VbO1S3kiaGLbveQLUyswggdRpMFrGHwBcSt5+UuBP/Oy93V2zpgK1GavIz67Sfci
X-Gm-Gg: AZFdTZef2mBRfQ4LauIyf7jLHN2ahb8B4ljuOWCEzSmyhR7KacIy5/AOojTljEb8rMi
	JfF9Pqaf7fcrpT36nfSk+7YLvGKG2rP3Fi4+PTPwkYz/ue4pKI85NnprzaeJYus5OVvGIldE2MQ
	4gvJ/Ww15emkmNRVB15HM4RnHpmSqv0AtI3WApT+kpnqF4MbgDn4e+D4Tv3RQ4kGessi59ZqlLH
	PLRbeFHJWF480Ux8NMcYwobISDyPQb5BAmGTX+Khamuho77/w40HmEWE4VDNTEBnncogKhWVjPN
	9F3+Ny8Qu3VRk+vwTHP5SFkUe0hGYjofw6tm+erhSxPiVbaWhGqiH14JIYx+tKoPwVo4CbH/31b
	KDAWy0RHch95T+KVUvhOo+AdRn2u0sKPg+rZrUV/YGQBGspdbuks25w69YTLIgIX33ZjUuJnav5
	7B50Y7Zg==
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr56884741cf.5.1797853121850;
        Mon, 21 Dec 2026 03:38:41 -0800 (PST)
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr56884281cf.5.1797853121293;
        Mon, 21 Dec 2026 03:38:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3168sm166228866b.35.2026.12.21.03.38.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:38:40 -0800 (PST)
Message-ID: <7d0776b0-a40d-480a-8df7-d233b7b9e399@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:38:37 +0100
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
Subject: Re: [PATCH v2 2/5] clk: qcom: Add Global Clock controller (GCC)
 driver for Camano
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b290fc2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 9gBvTL5TgBKlRnnWtFPITuqr-6daY1a2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX0WAuISlkeZY9
 f9pOJgo7yqwNyK5F/6TATsGo4Uj+E8lcp9f5czKCNIBWmwJDwsrUxx+0vN9cJcgeAku7DdB7oCX
 DKutdcwRzX8fLqX4BGgUCHtGtQIbyFYUhNG+o/raBNgr4vgNIAKpGQNmRtLXJ0ebaspYkgSiqCY
 vel1az36JOhVPGYJS34enxCKi2hnycXe7LwMRpquxH7eO1FQx2lLhEAuYtnG0kR5B1DiVzjqUlw
 zJI0MXsGZmj+ZkJXbeslpZ7xoWXSeMmpk8bYeeD78E7rRIkeRnvz9C5CjYqWdQlwBPMxHuTAB1C
 rNgydfkvdP6Dgwg7Dfl9wZp6cg28DQrEk6EqbjGgq/5frIMW/9J7FvaLUYBNe+XC3I5tRbVCGPG
 bUZg9SBOeade8N8IOIOtkP/7dtdMgQCB1XUCvsOINamRHVzcAHowu+fyPawOYx7jv4ZY80jc29j
 9bSQ2IpOZV6y1P2ts+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX9jRbHm9j5Fnf
 3T5ybaDc4Zp/IkVGo7HgOYqkTiFWwJMcIESMAUUEMtLdWzmRZV2bW+XrPoVkctXjR+0wku9kPm3
 IXQHh0CjPQPTKvgS2x/IUVFSeRZo9lE=
X-Proofpoint-GUID: 9gBvTL5TgBKlRnnWtFPITuqr-6daY1a2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210029

On 12/18/26 9:43 AM, Aditya Choudhury wrote:
> Add support for the global clock controller found on Camano (e.g. SM7550)
> based devices.
> 
> The PCIe GDSCs are not verified, as the only Camano device available for
> testing has no PCIe.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
