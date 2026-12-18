Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593948;
	b=Ha5J+K2PT6HtIGaa5Dj9RvAxvO8266t32pqNX6k8m0gXy8AOVQnJbCXrFzl9E7Umy3sC
	 1LoTULp15CgExyFLPufG7Xd6LFzy1TazBh/GRSyBcTSJvl+fIRveCAPkcY9+OAslTbIJh
	 6g3emXFT6Hn7lwUi3rWJImEQM+O+ETMT/Ts5jYWoFEyToL1SAPMOmg1di/82yDhsb8FZd
	 KblW6wi0r+MRYfdBDeU0UtMh4K4Ia+Kd7xc5d7Kt4QqjbKV7cEESrkMsgKqk6AQ/V/tD1
	 lxzoQlI9QZeo8tQEnh3sFX8+jG0ljF23KPUNrDbkV9+9F9YBpANGG0KYvQ/Mfbziotw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m/aJdVzm8bC9uyUoWfbNc7tbr+r58dIJRh5mdLGHgc4=;
	b=1uKPz81slkNkeCdC9/M6y+zuogLcKj8ODXqaTW0yaVqVffaCrTXzvr938mG+nBPn2ekh
	 9bVL9r8L8R/6X+LYbyGnD9vbxe0uxNCg9zXr51ZADg0DcGTpUpxDkhdmjh03d7Nd9M886
	 l1gPvRPqZcmg6YkkMyEVknFj2hDezdxcLTsoq6aq0V2XKUMDMAnPKwmCdwe+Zvuw3nQ91
	 ke8exRAVyWZerRo4z3vcPEHRDvUvtgXPOYeO6MpckaJn2fyvTs8Vxz+jrNdyHVxCbwcN2
	 BfWzglPVT6LzC0mwHAiRhXaU66KPQuyYG5/luv4TRb1txNq3T8MS22EBCpHaawjfVsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z1Aomd3S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ev72QPOW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D5E606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D5E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z1Aomd3S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ev72QPOW
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBDA1837228
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:39:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m/aJdVzm8bC9uyUoWfbNc7tbr+r58dIJRh5mdLGHgc4=; b=Z1Aomd3SPAHco8/X
	31ltd8bHOzyRKjs8Whp3zzo1eREx0oqrZ7cKsnyV7ZPC3q5C+jhZvKbTKfdfD3ST
	Mo1ls0vcTbx+26P7CUD+uGb/P837UmYhJ8tSoytcnrXHMre9a0oy2ubXaY/zdYJG
	xT6ztnyE9WTtzAspPtDBax86CCcEvJA5bLQCscTCl+6OKYz3awwekj7psLUqMLy0
	EimikDam/BzvEvEjz/pJjIFU+681NN0TUYNVz5uk7poP70NQfwPTWdBTaZ6umtNt
	NhxGTog4U2yhLE+10vdHmMN4MNU8fovW2BKEB0YG2RGGQn4VbQSFTUiysxrqQlrz
	B14rJA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2cg0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:39:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso4489311cf.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593945; x=1798198745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m/aJdVzm8bC9uyUoWfbNc7tbr+r58dIJRh5mdLGHgc4=;
        b=ev72QPOWOSqRn5aQELMf9TgHNqo7T1Z3yxmRj9lqWLj8QFMXo16Oi7h7Bz6+T74B9r
         90ty3xjX+m88CaQNuSt9A3pqU9a1LDNRREffg71vPC5eprQWbA+Ffi6y90HYJUpvVz9R
         HZY1zRFosFqt9tp/n0VGQNUO4juqkNfdDCjoA3txMPTFCsL6zPTSxzwu494Mq8qNx3za
         lgHVFAwakQ/XgkqJ1EW+8GttobomhnnXRrCVplWh6zlh0uPLb6wQ6a2NgNzBjGGdfu7z
         kXnSHE1hqtaV8ZvBuyH8zLTyv+U0nNPbiROhVYE2Kv63RA4FG+1apjbQkevvdIeECjIH
         TXxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593945; x=1798198745;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/aJdVzm8bC9uyUoWfbNc7tbr+r58dIJRh5mdLGHgc4=;
        b=pbN8m8isuElUf/bhj4NKWJ5N0bk43IQWxnx6AqDOFcNYbmBtUlGrWk8t2nQOL538ig
         th6M14TbNOHwUhy+P0XDydXKAzHkeeiwJMI7V0cMsUjmzvp+R9aq83AOckBhZd1GWi3D
         wpmcV/Z2HQ9B8Lm/1zxcRiLW9FCY+m/KX4iXGc9qCK0wkfIxFlAHdqFyOwk9Fq2//VBj
         lO6YYnWizzoB2CFwxS6SLcQYAsPtCKu1OBfvf6g7DgABg9f9rLdpYLELoL2aTI1sr3SQ
         nuzG1OudkCzSYaQuHtQteRI2qxVfnqoP9Xf4Ifi2Oa3Ktevg+QbTE+rOfe/KuAzLakAm
         PLxQ==
X-Forwarded-Encrypted: i=1; AL+hErEPgkLtLJPXO3MkjG43eUohv1+0mHv9o6DRnaup8q/ZqAu6FV+zQDE9EcT9wiohf9ksUUzG2JQMKKzQ@vger.kernel.org
X-Gm-Message-State: AB4q+uF9V4rcClWxfhMfcQc+Ab6mYRmvwFW5AJIZ6a5QG0jgGNoTyL17
	KT2kc3j2KuGBDckaWaEPAiW03uk7s42PD8UCpvL+LXiJc2f4QU8gvZi8i0sFVmLJtV68dNnaZQB
	XwtczJyDxdCYTfK2SeSLEOq88GqftmDGtuMwlKuwITV268aqoJWU9cX/kVv9J2oUo
X-Gm-Gg: AZFdTZeeIUCUUfZwunviLiOjIpgm7XWVrSSEn/3Ez+Jtr/vpI9aRh4RLZvUGxPQoUUy
	svq5ZRoEwmqcb8iUUobi7OBDpIj9gGR1hcICv//pQXFHhuP9o0Fx20EcNIG1+YhQ61a4+eqIzde
	J+Rje3aUkeQR0nfu52+Ky0XJxtMHKOtWg8pxs6QI2/wXflvptBQSYJGTHrQC9fJuXOM/mR8UkDO
	dhuR2qluXCReUm5i+V5yHwV4roQ5z+d39qPlF+T00r0xnK/89o4mgWD/YHoFkur+gfistcmbGG3
	DvVMaKmJnu1CgKQpTc9RX+2zYQojaOFjxAK+ONxgZyCFQ+hfk+lBwtpWtZiB0mMZnl+A+qixZwb
	nkk7l/NbnWurYXHvP8MQ55ScRFPJp37/uBRfwB4qnU/Tt/4xqdPFSvd/FYS2Wf70n9+rms84kaH
	6oAIiQjQ==
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr89047731cf.2.1797593945072;
        Fri, 18 Dec 2026 03:39:05 -0800 (PST)
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr89047351cf.2.1797593944392;
        Fri, 18 Dec 2026 03:39:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada2esm258754666b.1.2026.12.18.03.39.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:39:03 -0800 (PST)
Message-ID: <179686a7-02fb-44ce-b31b-807ffd72fc17@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:39:00 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: set
 chassis-type
To: azkali.limited@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-pocketds-additions-v1-0-f7bb09360b0a@gmail.com>
 <20261217-pocketds-additions-v1-1-f7bb09360b0a@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-pocketds-additions-v1-1-f7bb09360b0a@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b251b5a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=YG64nluAAAAA:20 a=pGLkceISAAAA:8 a=nCjAOWs4XwwIlWePY-kA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX8d2dsonWOe3q
 OzNAOKCOF9VYm0ykkrCDVQ9wa6pCh4ZWQXDFhrbCgcewboA9MbF1KO/mZ9/OH5Vuy5AKQWs09Po
 Vcy7TGInu8zPTrqf9gbAusrCahrjE3Zlf3td9WBgaVj+iT5yT3zVo2hknewYHl3+cJtYH9m9lgm
 BbkYBXQyIi0z2Kv3DrBHDQwnALnZfYTgAdYWhJyw+B4c64KcCi/Xy6yk4YnI0oBldTG5Y7yRwmk
 +IM8WugKGmLUO+pRbY7Fyh5/ghNvS0Q+yMdheDKyEiJqaVigtRoQ37//WeL7sv/eQwTpwivUDKI
 zBSIyPK0DY6Ayd199Hml4SInxKWEIZyXknsKhAlJVMm5Lu1VgkxOrNzGYgTissp8A1nF9pjQ+gF
 Qib3afrBjsbIGFukxai7X5KUB7CRbs5FjaJxpifNL7lzrEltqpkdbntDXNql7OGLPVlW11OsJFf
 Bn6f+UfpUJt4SOwonOg==
X-Proofpoint-ORIG-GUID: vIgZknNImLn92gEVwz_6Po_xDFBZgolk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX8/oqJIqXsZHc
 F1+pPPL2YL3kyH4Uul+Xkiaj9imNBVirztT3HuvR0wbHBUet8H9UNQaBSeuvvZLnCj8fgU36utK
 SiQoxv83bKmkfFrwSS9szLLkP1lddPY=
X-Proofpoint-GUID: vIgZknNImLn92gEVwz_6Po_xDFBZgolk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

On 12/17/26 5:13 PM, Alexandre Hamamdjian via B4 Relay wrote:
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> 
> Set chassis-type to "handset", like the other AYANEO and AYN boards.
> 
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> index 72c81667c085..044c25ef2753 100644
> --- a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> @@ -30,6 +30,7 @@
>  
>  / {
>  	model = "AYANEO Pocket DS";
> +	chassis-type = "handset";

Out of these:

https://github.com/devicetree-org/dt-schema/blob/main/dtschema/schemas/root-node.yaml#L21

this one is more of a a handheld.. or a laptop? ;)

Konrad
