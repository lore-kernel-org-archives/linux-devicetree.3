Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214533;
	b=ELY39TvzzVLF1tO8MvQoqPL8FkerDSplziDa64W7hd8Kbiho0+IqNcU0K0vTMzCVB9C8
	 f5v5HDAB9T799X1ex1l6Abu7lqm8yyfTpJS7+YRXxznpU/pqPEFbtS5nmKIWQLP7wjyVk
	 U+w2E2qcQSY5VOsx5SXDR2MogDRQkBCm3fEFUbvfhPqxp2A+vz57q5SWM4cwTbBXp11OA
	 IMiSPlMhGB9uoVd7aA8ZpBQk0DUu3yoCqPCOy3zCJ7tdFOjVDOPEcHAbi5kehVgEJmqjR
	 qo/raEDCmX/qQpBO9FgjLamd61DoF3rfMxVyh6FyAyAbwOTPOVfpo4ynTYGV9wdwjBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4pgZCjzUcukp9wlpoBadxjHnVT+piyjbISKO9B1iYlw=;
	b=bt2EPKVbwZs6iFkg7O5klbLBqmv6Qjl8uvZ9MMA2vzTHSNmFbK4gDQRrrob5l/9Kp9Gl
	 uaQ6EEvGdwaQyx9fT3R7B4xbjj1YNm+st+V1NxabB4TAanzMBIPE0UCcGcCEPZwFUXbst
	 GNucy3fTBPvu6/UAXttPJ0uLpeouT65nnIY1KtyGU8XLbIW1o2qbyH5yuXMuY5l3fXdZY
	 MPGzYcpOmgmmKBtb9s6SYuvkNO2FTbrYhZa2Pi5/gDlEMTn6khiO/1mFW0FZJpgMu9rJY
	 4SidehOyblBMQetT34SXbdOKA3cK8o3uV2nsO9ApiPH5thTh/JmJCKsNh42ktEKUfFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dm0J+yA+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fRM4VAmz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACC0606A332
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ACC0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dm0J+yA+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fRM4VAmz
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B50Z52143197
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 12:28:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4pgZCjzUcukp9wlpoBadxjHnVT+piyjbISKO9B1iYlw=; b=Dm0J+yA+ZuX/S2vT
	MwUUkUzQrcH/zq30bu8T1+uRdrmTIglspc0AeTImwHUisWnSKV5CUPTZsybjerru
	GSG2kJsDlwKO6DM7Ofz4u40PLYgX3fTlx1DhNRDXJQbVGEPdS/yZ2zBcbQYF2+0u
	z8TR8uSxewEPwfjpkfdhA91WvAeSwXXwYeuBpQrg6xZ6NPn3v3FFe+Uqk15Vp/+u
	M5+8bwhXUTBKbhFEW2o4uyaIgNk6IhVCSHxOo7w0joW7MoVxTXMzItdewxPeKpQY
	iUpDgklcxQFqVPXDsX55tvKRey4dapMw6MuftFdcWl88txpBJIaG11UQWt023MwF
	BPuSQA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56g9ev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 12:28:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495f7e03b9so132323285a.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 04:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796214532; x=1796819332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4pgZCjzUcukp9wlpoBadxjHnVT+piyjbISKO9B1iYlw=;
        b=fRM4VAmzsXy7WF8i3zlOitSQJu5ZPU7Oc0qThkV0kTpLwEi0riNcefpdASLqgrpYq3
         UZxecj1UWj939xpnYcyqJb5ch6xyaK3ycdzjF/35DF984235q/7W2JMGToGv8/MGmFDQ
         UYt45MsYvO5Br3xuVAb9LmL4SYEXntYDCu5yF17UjxbzWTl9KzpZkMCEa1Eg5ICPjxR4
         3UtB4n3VVEVGEVUnpdqTVnu2cAbJqZTD0Z73jx7rD+1cr9axtWv7t9YL828AzHQoJQ1+
         iFM6NIQ5KRLaeDk1kD2zoV7+CoscCq6s/BtDRAin3w41O/4a5Cs40bwIVqMNqAepZ3z1
         Ipng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214532; x=1796819332;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pgZCjzUcukp9wlpoBadxjHnVT+piyjbISKO9B1iYlw=;
        b=DHuMtL1vTWR51Lt4STEeY9OK9H/1Y8Eow5kTxk6LKd8suQcGwHhT1jttrugVgh+gwD
         1zZhnyW9vSrjcOPo8rIkNKJmVBwogahMuEfs/N4VvU5IV4QmvNimzBNZvzFD6oqb1d+T
         HFE4+x/RYdTXXYySOxNGYRt+5WftHqjqZe8HN8WD5tO3bu+UoZIv5f6/m/6sIrLNcDG9
         uZPn78BbRziO67vfHg0W6NGEC+1ap18DouUC7ff6UgF+8UeQuTKVlpnI2DDdor1l3qKk
         l+Rg8PBoKXy/eqQANhdHm3EDICae+p/xvqTstXvw9fhgJTcTZWo8u0FRkzjZi+cDX2i/
         hfcg==
X-Forwarded-Encrypted: i=1; AL+hErF/fUuxjkmdL+aSc7Nl2nPULhaAGxemv8Qmi9/FQGpN0hNJoEud1Z/YpfdpPlrX03u4wuAcFhqEgdRK@vger.kernel.org
X-Gm-Message-State: APuU4Z+jfi80FC36vNdiOAYv5kN+LheskXS4QxwfAhoDT9/jGhJ70sH0
	B+ia/9WyLUjufl2e4HtMg/05uL0JC6Sp6TX5R0M3e3hO9w7HawPdcOC1gpkCurJbE82UBHt84x0
	py92gc7KN0IivQD+mPH16aqZhs01skdmV7oioNeoejlbwyuneOwKcFluuS706HE4oGjU68yE4
X-Gm-Gg: AZFdTZeq+vVxHMNTIOysP7mIMxGWFzF0l21uh5nshItBZhpOwYggKLXPonkKWRvFarO
	zQzIBD+cyQDqNIsOJjc0C/AmSMPc1MWPCuV4D0/qGKQNaMulcG6+nyGqbdheUZD/B+RWkiiqP8T
	5VLeeD8kl3PoCo8eHoQhkMgpNT4sHd+32GL6MWylcp5e4pYKf+wBHMGdH8ghvsG94sCnwE48Bjo
	S50BQltE5DzSKVZGwJGz80/BRCa1q0fdpqkzLUfEaxJ9ovDoEoIq2ukWOOJE30sTVS4XXXT45fL
	7Uz5MzkIYOePN8Gfv6+15XslmO8ZRhV2Cj88ikM07iW0j1XJxm5S35ZaCdEOgAqzJ2j0WgfLRUz
	0+NzHGGXuJirY53RtRfoyuQzDElGXGZiXHOWTj3TmOTuW2cD9OFMKRNStM0Lqk9PozZRnPg==
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr7097826785a.6.1796214531456;
        Wed, 02 Dec 2026 04:28:51 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr7097822785a.6.1796214530992;
        Wed, 02 Dec 2026 04:28:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdf022sm1322536066b.67.2026.12.02.04.28.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:28:50 -0800 (PST)
Message-ID: <833f725f-d4f9-43a3-ae27-7b54620ee522@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:28:48 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: Add X1P64100 dtsi with fused-off cores
 removed
To: Dale Whinham <daleyo@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfXzXsB63R1Nt1J
 uPPKJjVRpC+Oii4s4FMLXUgIerUY/KIe0nNzlQQ4uj1IwyYOoFNjFUOT0yxDMa6R++uv+v4adph
 UI7pFexm9S/zad1DG6qxnkYmR2RLoLHa1gJVA9dkd0nSXxHnuTE6JfhN+Fjm/oF1bDPkWw7jkLS
 OpwelEYeHxGz/6P66nG9iPqxUZl6pdS6IrRKLQ4C5axm07Nru6nAZEQQQrEhA0OrD0D5dtAad9d
 yW2YTNFLOjeSPqAuCh7y3wTPeJ/Tx7/XYVU9XPE0AbdazNcm552RdxWG6wGJHrInzqUyFFDV5LR
 U5V3thA5Uc/ucetasUrcxPQ7myC6OemOVpcgLPCC8Hj+KNpJ8ksj6GsSkfEsa98rgAzxP8ZfKV2
 TZXZLSVtNdNI/LYqYM2hTQGuB0tjzo6sCG/qxBCT4YtR/tep5s0xAQ11K4MXQZ+kle4jotOqivT
 zBmVz329OFKE44vTpNQ==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b100f04 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=4QxeJVu0BzjhmkE5e1wA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: QV1D2Vc20JPIevifkrwft2kvD5oGsRf-
X-Proofpoint-ORIG-GUID: QV1D2Vc20JPIevifkrwft2kvD5oGsRf-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX7WInlMnXt5lu
 xyBg3Qx9tu0Fo9RMqxvJr4TcffYTiDgJM84rtz3TFdV699Lj4pcFgHzyWlN4FRXSFhbkkCndkQ0
 1RKB5wZNOVqMQvsxnRw9Uer1D6luMS4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020049

On 11/21/26 1:36 AM, Dale Whinham wrote:
> X1P64100 is a 10-core binning of hamoa: the last core of clusters 1 and
> 2 (MPIDR 0x10300 and 0x20300) is fused off. The Surface Pro 11 LCD MADT
> marks these two GICC entries as disabled, and booting them via PSCI
> fails:
> 
>   psci: failed to boot CPU7 (-22)
>   psci: failed to boot CPU11 (-22)

I wonder if it's always these specific cores that will
be fused off.. I would hope so..


> +++ b/arch/arm64/boot/dts/qcom/x1p64100.dtsi
> @@ -0,0 +1,20 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Dale Whinham <daleyo@gmail.com>
> + */
> +
> +/* X1P64100 is a binned hamoa with the last core of clusters 1 and 2 fused off */
> +#include "hamoa.dtsi"
> +
> +/delete-node/ &cpu7;
> +/delete-node/ &cpu11;
> +/delete-node/ &cpu_pd7;
> +/delete-node/ &cpu_pd11;
> +
> +&{/cpus/cpu-map/cluster1} {

Please always add labels to any nodes you need to edit
> +	/delete-node/ core3;

In this case you can add a label here, like cpu_map_cpu11

Konrad
