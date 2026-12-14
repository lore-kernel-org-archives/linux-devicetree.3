Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256790;
	b=yzdb7T6SisVsFmiUqk8uErzMsadtC8lVUKFXU3wGbgNHhytyBUz1qNxA7aM0si58QGSO
	 v5VnGMmYbpUbh3kU7R1LE8CJnt32dob9MjULqV2EJJUgUFaOhbW85A60/vkiwfPpI1KWi
	 I/0ZJdRUfz/z4jX1UFDbeNSJOqv0GeJBSETNiSgKKPzTeAYXL9L/0wvsiUgexjn129sxy
	 fhcMD/s7pTu2DvMTZO7JjcOw+rZXOCvT/2qNQDWjI40kXkVw8ofjEuYtnv8JHahCIGExI
	 A98hycEJmGZUyt8/qm5Q9MDC8olD7YkEp3Cko+3QSxiIkcozK+Jou4m7VW/nL7y3yPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E/iNp9EhJhOnYAHwVcELjwtbiKtJcxYlosWyL0FidFg=;
	b=o3EMbdjn9k6I2czc6QxF1csRCF11P58sh0hX5cHWTYS0lENbO3C6hgaiIrS05oghqfnj
	 yG2xuon9K2SLMeOVDjLD0U2NX82rQZy2TVtYNIceQ/a0tUpTw283Fu7VifEpOgK/UuCj8
	 GmvcDJ3pBrAK5JEfzeg8F2GLjqXW8HHhM1EOLT7FXbVkl1vFN1A7BrfPKZ29vFEH6uBDE
	 y2+dtNTWGoB3DiytY8MEC7ZBjx9iA9FHLmWb68Z4SXU85AGiCCKsxjhWAlDifcFPNlgVx
	 KPkq78OCtJhDvANrKLD7JFYsENFYYWeMhlhVrk5rltcbF7SyIwInc6UQpTHV7twSXAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hT/J7C60";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZy66jBV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C451606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C451606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hT/J7C60;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZy66jBV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjqOw2324216
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:59:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E/iNp9EhJhOnYAHwVcELjwtbiKtJcxYlosWyL0FidFg=; b=hT/J7C60U4SfH5P9
	AAzmOqrAaCGbIIKY8YGUJhk13qSQzb2zt3MBom1yTxrqz2TmriblEmLgWUBnNDq0
	ZIRKNicK5KImO6VZl3hsD3CtXjgKzVTeEgxtUcOACYhLCcBD8EB2E+hPmoaagzBA
	WI2U4tzDYQfwvYxCpk9W6Jv6o2sod9zqVg9f0hwUcSRi7Q36o/8eeNaXsPLNYPdb
	xR9+9wMUNcrQ19UzO4h88B1Qf2wDwlUgbbP81Y8yqaC3F5xQRsA20wfdJLX5CLVH
	qD4eW5cEgUWqfd1UvALLzbFPzm5udsmrCEhykC4P3vXo49j+EsaLBuODNi4nrT6P
	tg0pXg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1956-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:59:49 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so7191801cf.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797256788; x=1797861588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E/iNp9EhJhOnYAHwVcELjwtbiKtJcxYlosWyL0FidFg=;
        b=BZy66jBVL5l2apir16ZrOwaNC3gfZtwRBUImYCFB1lKBbPsZCkyFgGir9DMxvwEIhZ
         ct0AQ1i4LFdI8XWB1kcw3MdwqHc7/xq6WlSl6z4HbvHzQRx5VoltXPHilYqjBfinZpwY
         dSuJwOVKHpiw/2QZlMsTLCJtUPLI4iR7Gxn8yrZlg4tlg7M5rR6MyMUUOH61P5tAWTL4
         d1nxogOqgvGgnCYbykcb2eEu0sQVKUmG15no+4KXjRkoU18a5wt+oFBB+4+0IfQnJT4I
         YMFLQnMiFBv2HmUNB1acJJvdomIE8pCL9B9QpUYPaXQwC6jQcG2vhOD8Hq56pXPCkju/
         B3Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256788; x=1797861588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E/iNp9EhJhOnYAHwVcELjwtbiKtJcxYlosWyL0FidFg=;
        b=FVFMWrmBEu/fP4/Sk/VAjG6G5p9wZEyCsXE4u/Z8yMielifVuFxPJVUEIy8DUiqfpF
         Cb008q7GK/JQF8paiiizz9zWyUKqO9HwlvLrLVarrYyw2/9AVzyqEfZ09I9n6JuHn8Hq
         XaVZ2bVPLOR+Dq/HeSzB92Res3xj46FeztIjVdzxJna/b9rVPojvPL7s4bCE3rh6ZlF5
         d/bJBsjKGw2UN9HCnNNKB9OjnWHBzIPPF0JjGfyr3QFSe3/gXeuxghMM45dpDAtWSFE0
         lhlaqLu/lEEwnhqnwb9tMgLXIasoRnsEgKgNIzSgidE+/miIWRei2LSwECrZKZdxFIgR
         vZBA==
X-Forwarded-Encrypted: i=1; AL+hErFOxm/b+YYEGXrV7xC3TrLsrdHJutC+bFX5QrsNwyQDA1b2wUWOX3v6cyvAO2zd3icSPCSm4lmV+zh+@vger.kernel.org
X-Gm-Message-State: APuU4Z/0XRbFBJkDOwjqnGnmCEK67XmHmIq9Lf2hfUgsJzcJGvFjxj6t
	1TW6efy+UWwCMtU9laIrHJaqTWM436jvoaAnuWTiFiUnBGAzuk2KM3dUZDXBlHL+q/4PIAekPc9
	UFIOKn/pAoEgx1Hco42k2nmTQ9bHSTr0Hg0DNTtle6gaKZbqDpZkyqdHYvxQ5v1hf
X-Gm-Gg: AZFdTZcLdBm8/r/JjEAGygs4hvrnbENUPXfip3/MTKTLVGbwA9VzRf8ot76Z2gEE4a8
	o/Qsd87iIQ5mKgUABlUTYBwhfacfcWk/7mzPWkrpXncDLn2a0N4X1rm0UPxnKHB9ObTg4Zd9P+c
	XG7neGWGwqNPAzU9zwdLbmeh/lLrENJg4ubknmauXY9W5bCoijcKHh52safatITQwi9ARjpaVcX
	/j3ZEW+w198fus2cXhPdOC5W0/HUmVrDUIDGWJKjwiRC8zrlh6gmSFX+qwREn40m+TSMdz2CFYO
	yn1IZF1YBDgkgABvDCPkarS8Z2qjN2FlNq8YjHdsszr/+36nSd6svzynvblSy+A0wwRCCuLoX3E
	i+xSIMOZL7YNbHUz63OALhdubqNdQEd/DqtwQ66l76Bh750FNTg/y9XY0TrNz77z32bVWXO8=
X-Received: by 2002:a05:622a:4c14:b0:560:25fb:d98a with SMTP id d75a77b69052e-56025fbe2a8mr50469851cf.2.1797256788144;
        Mon, 14 Dec 2026 05:59:48 -0800 (PST)
X-Received: by 2002:a05:622a:4c14:b0:560:25fb:d98a with SMTP id d75a77b69052e-56025fbe2a8mr50469171cf.2.1797256787510;
        Mon, 14 Dec 2026 05:59:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b8631sm179251266b.61.2026.12.14.05.59.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:59:46 -0800 (PST)
Message-ID: <f8b20d50-795d-4068-ba29-af75fd011825@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:59:44 +0100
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
Subject: Re: [PATCH v5] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Rajendra Nayak <rajendra.nayak@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-mahua-surface-laptop-v5-1-352393efb125@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-mahua-surface-laptop-v5-1-352393efb125@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: do_3l7v66K0vz1VyYanVbdnhr9NDy0QE
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1ff655 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=TuWqWgRIRCgjWOJVHjEA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: do_3l7v66K0vz1VyYanVbdnhr9NDy0QE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfXy6qLBZ/cIu5E
 laOKBcw3tCGV5QYReULTJWcekAsBoDKYUepyjjpE8nrHk87sIEH4kLbJYMcPEJL/kVgEQWXmTUL
 7LGM3BghmXQdelCAIWkYmvVKxU5JBV60GVdWIzx5mmZGjwecuZIoh1Q2FHsW2H7e4pMlaYfumQj
 mKRIVCafB/0Ch+opUHXz1ysbRokJjEtHTalW8qpwoJsPFuS9nhwuAQmgptx3kO8gJIiisq7y2DU
 J8oBPsu0GWs+JqExqiYnzjxt1la+Rl5zr0xhdZNd+1/QHqksgxO1H67WiEztYnRlzkPqPC3mdR+
 KZKs3bn1mW6qcjrpitF7f1zBK+IJb/B8dFIrpLztTl58DZF72uljkZABPIJPD4Tnw5IJPrWfqYv
 QuIhmgkpCfOJ20ZUCnc6Vl+x+S+WsrHNzHIBnYT01534vgSwIep4Q8v3xubkh9hM1RPAFyjbTkY
 L7l28fO31GhIN9tVlkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfX/MqPlHKptqf0
 f9rkhKg2iUZ5W20M3Z1r2y6OCiJeIwVgKJ8Ve6H+EDUX2YLE2B9MI5WUCIrFpB3lpNOw4l0Cngb
 mtEAxbVb89KDZMQ+chcEuKlSslww1RQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140055

On 12/7/26 10:18 AM, Gopikrishna Garmidi wrote:
> Add support for the Microsoft Surface Laptop 13.8" 8th Edition, which is
> built on the Mahua SoC. Most of the board follows the Qualcomm reference
> design. The keyboard, fan and platform profile sit behind the Surface
> Aggregator Module on uart22, same as on the Surface Laptop 7.

[...]

> +&remoteproc_adsp {
> +	firmware-name = "qcom/glymur/microsoft/mahua/qcadsp8480.mbn",
> +			"qcom/glymur/microsoft/mahua/adsp_dtbs.elf";

Sashiko has concerns about "microsoft/mahua" and so do I..

"glymur/microsoft/sl8_13p8/qcadsp..."

(or just sl8 if the fw is the same?)

[...]

> +	ts_default: ts-default-state {
> +		int-n-pins {
> +			pins = "gpio43";
> +			function = "gpio";
> +			bias-disable;
> +		};
> +
> +		reset-n-pins {
> +			pins = "gpio48";
> +			function = "gpio";
> +			drive-strength = <2>;
> +			bias-disable;
> +			output-high;

The output-high is unnecessary, the driver asserts it already

otherwise:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
