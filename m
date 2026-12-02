Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222784;
	b=we1ZCYOuf/C0bcoYqI+k0PAJzBqUVG0bY8FKu42pp7ZC7tVkr8kMFAn8x0ysstxAqf/p
	 eOhxhdMGuNp4C5IMJX8/03jiFibEmxX2zGx7mRPdv2+4tJaaxwpxQ+d9Hf6QsSh1UqsZe
	 F9udZzG5/G6UkO18q09gp7hByj0HNxYA+RQ4C/E5FJvHbf1vYwfkmEElq99K5vjvb4+PF
	 WhZXOjtT6TV3V0Zif5i8RAQ5BAq/u/TXS5ZPT8XPtLgMxK+jVb5ag2AIVj5CM42I8TBfG
	 u2kDJR/ytq4gKnzWIZ3zO/C1NNk3UMMdolK1OLvYFW1WYIGTRAyXJD1tXu9eD/qY0nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222784;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rNOuIZpoKKfnkTbrWhtrZiMJC34bJUkd9ZEfR058Bug=;
	b=qAYLyiPslbxsjBakhAQyB7rZLm6jefeSBe7mJzbM/hxhdGKrGyoeAdHLXXW79cK6AC+Z
	 H/u8LIvmReEEAf+TOEDoPomIbwVEwbPzxFGuqqny5zygF0r+l6281yN+I709UOyrI1X1H
	 m4er52VGJ8zQ+x7NkUmAm3m75mtSIga+Vm0CpHe1LgcmMKILaZaNtYbYpHjooFiRwN0kt
	 UB7by2CsCz/TAywlu03Zfp6M0jAZvsNp716zbaUZqVI0vWxm5LzIFMi8UKJTyUIRG/yBk
	 tLv8NtaXRWuIcYG0FJc1vTTnMTmmsyQH+ptbd58x0izbybIH20c5fWrSd5YlmxOmVXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IynC3hlx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iw3dS7Sr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E059606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E059606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IynC3hlx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iw3dS7Sr
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQKLM521980
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 14:46:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rNOuIZpoKKfnkTbrWhtrZiMJC34bJUkd9ZEfR058Bug=; b=IynC3hlxJS4773Td
	rF7V/wEzPnntBxRcoF1R550QPNoO0kPmcxpIVwxOgfk3oj5AoNb5471UsUk8kLtr
	hgbpTsKqJjfzzKYv/L1PAUIfbMfSmBKU/der1SxdoWbJG7gEvO4XOKWXRwyw+ISz
	VJcPpQh4QUwNPVuGyRp8+ZYZRCGgu8gvDRRJa57iIo/hiIABsqQES2pP9ObgpANv
	pPpYjBTYulKxoQDs+D8olSIx6JReeeiyEZmhQln7waibb4vY7qnlWv5nvh/hYFyI
	5Izws6Ynf7sQQHv3srlIjUZIxHSiLGBBP38H/0myq4IMHk8r3Fu3/aQC4B18aiDv
	KHS8Gw==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamyp86dq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 14:46:23 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4a8497ab546so909541fac.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222782; x=1796827582; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rNOuIZpoKKfnkTbrWhtrZiMJC34bJUkd9ZEfR058Bug=;
        b=iw3dS7Sr+z5TE4krViXMryzcUCDLUiJ/M2BjABFeuur6V+trbpPboDDi3uV49y+4Hp
         H5lWxrCq6bvZs8Xt6mR5sNyqypTLZeKpJJNbURqA0Kwf61nKx+PWaBi+UrkRSafXxh0R
         yJMFmx9HcOPSxPNhknCLVAip184Nkq5cKFmOAwuj8B4b2EymSBJlThz4FiQX1dCY2xIT
         sTz0MpDnew465F8tYpQLJBHzekGJfgtHSlWgIMF3LPeu1Qh9hCY/ce3UP5VtuKN6d2al
         4PKJbOHLdihDaMVGTKMAxNk1gnrh37rlg27GiR3GZd0rTG8gzmT8eP6LCiq3iMe5D3yV
         uSXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222782; x=1796827582;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rNOuIZpoKKfnkTbrWhtrZiMJC34bJUkd9ZEfR058Bug=;
        b=E/Pk9sbJhrqtauqtUxOErP13IGtITp/WRKVrhFYYLyju601Yhed8bVhNNK1leKntPv
         dBBPqdjk7sCZLyDofDHd0sq/m5Qev8Hm2Ce7kgWoovFsaU3dTCs64CE59oYUBHJLjMJ+
         MX4w8t4xK7Nr3l4CW1eYJNqPwOvGwcf4KQ365nzKuSu8wwIjYZPadHle4k7qp6T34D/w
         uKEKlpg2CBIdVjFz90PJtRCMzaM0DdOXqK4h1We9UpdXC1OaliKU3oA57OaaLFR+w9wE
         IbVv+ecqwdtwhvOlfr+YgaM3DRc5X5vjN805Y0O1FIVVV6OH3XObAYcNJ9UBdA0A6IFN
         n3tg==
X-Forwarded-Encrypted: i=1; AL+hErEYtlqQBEOY2krl954irt19YDOjXWfqex7ejnLBdhkJjqzYoudVz/7ovFd7fsVWco83x5GAif8kNY1e@vger.kernel.org
X-Gm-Message-State: APuU4Z9q3B4aJJxbPuNo+aza53vbwL9u1VCJk/KQnTKovGF7lh4c64na
	sM+C/0EN+U9uoQMdhmWThasxlRqgluKrAelNljwzQgnUngfHSk7AagHqTe8LHCnE4fkz/TD+FYd
	uza/vVlPHR9W6QFOafOmb77hfTjR1BMj+1alcHus5FdBsvNLMJ6TJTDrKmf+ANey44l+3dIxT
X-Gm-Gg: AZFdTZeje0R0CgigcyNCGMJo7nsDRPKTCTuwCD3pBQyzjEalXLrWhd0lbSKY/5fxbWR
	o5Kb2QAqE6ZcDFpCk/Mry6Zl/i0hHZhNJqU5WuptCS+ElIORIl9076ecMBe1Aal6tc2ZKMON0tV
	7hXYs1xMNifPdfqcnp8WVCRheFRml8yoyZucozK1pGbl1W0c2WdnaSMohUhQq0bALcPFs+eX/ed
	pxLjbQTa/GTVHzhRaH1ysp9ulhB3Gm2Fg0mvCERowHPG6gwfLbRgtPmthge1NzHzr7vG2lt3COJ
	irheZiayZ6VhdBDO09/2VIYN2zBaIPx4OyAv4R20KwhsS7qhN7azrrkdo9WX/1zFDQBoxzwOHQl
	5/ag+V3aVBKIZUWIpi7t6hAn7icPww0e0CtI1AeiWJ01S5a0x9VWd7aM=
X-Received: by 2002:a05:6808:1910:b0:53a:5618:af49 with SMTP id 5614622812f47-57a068166bcmr60639173b6e.1.1796222782533;
        Wed, 02 Dec 2026 06:46:22 -0800 (PST)
X-Received: by 2002:a05:6808:1910:b0:53a:5618:af49 with SMTP id 5614622812f47-57a068166bcmr60639144b6e.1.1796222782121;
        Wed, 02 Dec 2026 06:46:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm16155880a12.25.2026.12.02.06.46.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:46:21 -0800 (PST)
Message-ID: <f7f9ac19-8142-4a8f-8eac-5616eb27295d@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:46:19 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: seca: Enable Seca Ride board
 support
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <73f8ad18d65b6a6c5ad22d8a9730d7213f03627d.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <73f8ad18d65b6a6c5ad22d8a9730d7213f03627d.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXz4WNMZkj5UUq
 i1BbxKMM4JFJJmyIJKwXJqsfX+M+NDQQ1m8O/s1TrgJit+N9XyMgJDKsv/GsmD1TAGLCRkQrRYi
 eYPBV0/S7Lv2gVImJ0BGzICAtE8pw2A=
X-Proofpoint-GUID: pBiaPL5npa97WBz5mUQppxb3Ls9Vwcl1
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b102f3f cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=X2OQS4sHIiFKpONtPjwA:9 a=QEXdDO2ut3YA:10
 a=1zu1i0D7hVQfj8NKfPKu:22
X-Proofpoint-ORIG-GUID: pBiaPL5npa97WBz5mUQppxb3Ls9Vwcl1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX74Bp0psU3cug
 5UkpRvH2q9OG5RL1ckELuhj/kF5zm9kcRyzAzofjg/gzR2nIc0imtl1+Tff69qG9FBL6DKPIGAa
 rQdrlwDA7Pj9NHjYvoBYS/rGIFei7xqUU18XarDQ65Mz3FKD6HdvKhOCIW2GbwvwsjxcjtIUg8X
 iqXy3l9N3eyV8phmR4MXOJSRT6oIB46Mo839MbcVZ8N3SyZbt2DnSnH7SK2oV0/WgJi7fZ/kKhC
 dXqa4gaH2nws/dFdTjJgwBUcXcY77zP2B9M1iz3TF7kTUexiH+MIEoK/x51+lbqmwyjVphkUhpA
 FFS5H226BOqJO6IKIddw7R0gf24fko3vHL2evdD9OGVgpgropbBkhBxW0+k6BBplDfinWxc5Ifo
 yPSiGTEXv2f5PXfE3wCTN89E1l6gnABf8woPDPeZIQjKLT1jd70NQ6EPNEGLyW78lUKUK9JSzVz
 HbAK7Yn5GXvSBfQ+n5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

On 11/24/26 11:55 AM, Yadu M G wrote:
> Add SoC-level device tree include (seca-gearvm.dtsi) for the Seca
> GearVM variant, where a VM controls platform resources (clocks,
> regulators, power domains, etc.) as SCMI server. Each client gets a
> dedicated SCMI channel and Tx/Rx doorbell, so resource requests can be
> issued in parallel and aggregated by the SCMI server. Communication
> uses the Qualcomm SMC/HVC SCMI transport. It currently covers:
> 
>  - 64 SCMI channels using power domain, performance and reset
>    protocols, backed by 64 shared memory regions reserved at
>    0xd7600000-0xd763f000
>  - Four QUPv3 GENI SE QUP blocks (qupv3_0/1/2/3) with I2C, SPI and
>    UART controllers using SCMI power and performance domains via
>    scmi9 (I2C), scmi10 (SPI) and scmi11 (UART)
>  - UFS host controller with SCMI power domain via scmi3
> 
> Add initial device tree for the Seca Ride board, built on the Seca
> GearVM variant, to boot to shell:
> 
>  - Configure UART15 as the primary console
>  - Enable I2C18, SPI16 and UFS storage
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---

[...]

> @@ -0,0 +1,81 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +
> +#include "seca-gearvm.dtsi"
> +
> +/ {
> +	model = "Qualcomm Technologies, Inc. SECA RIDE";

"Seca Ride"

[...]

> +&pdp_scmi {
> +	status = "okay";
> +};

This is already enabled


> +&qupv3_2 {
> +	status = "okay";
> +};

And so it this

Konrad
