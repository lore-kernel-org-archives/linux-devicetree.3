Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833419;
	b=gbWbMBt2CaesKneRy/hn8d6jXWwwhbHTU5gqS4sBaUdcMUxcnsjAEbbQe18jgB52h4r+
	 KS7z3OIlSIIFaeJXEEA+cUmVXm0k21bnVKg/c1l52zYpkG4mDGTB/qstVkvdQ58wq+KpD
	 t2whHUpLOAf7Yz8hRYdV+ZkQ/ib3M2mdtpj/Dkc5Jmz5pQKOia9CAKbsDPav3cl1KhkWy
	 5O5VhuLDy/RS+m2v5ZSsUcKmX72dZ/dmpPLB2X904HrKJ00RzV+N7P0wZXphafFa6iNgA
	 domjGO+BggKhMJOK5wfZFEW3zc23Lx4TEMU2JtUoIqSJEmNpVPax6pM/rGaP7PEzlHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
	b=lUa92gdd9K2GrJwYVHd0t/KVDoMGF5eEoqEP6YEAZ+4hVBZFOqvwffb9xlp1yPMR5Cz+
	 i3RdOpQAl1P/t41WGmVucpKSsHqpBPMrrj8G8O+DgrqLV0f3+bS4quR25zdkT3sVA8USM
	 6FAkF/vn3GQ7IDagOZK0GO73SeUE9ojTZA9DK3q4RjybVJkzcuEeIZlmPk9Jozd8KD/28
	 OQv/L4NVEC9THqI0A1jKKZLF3iw26w3MkoFKdXmIrS1ZU1IeWBNgfatIa5HQlT1AQPuYZ
	 q+EwghUmMpRLmCNKBa6q2u2stcnh0YVNmciKTK7DD5/2VlGl1HzCN91WfoY55YUEtLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIYwcKvO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMmqMzA+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7217606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7217606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIYwcKvO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMmqMzA+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FsvmX2119027
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 16:23:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=; b=PIYwcKvOTRKA8/II
	uS8UKGxyGwOwX2hA+ZVjMkCeqTB3bHn+PGZzVA9cG3dfWt56RN5T0katzsiAR743
	5JqIM49E9NQ+Lh38Z6DJJOtdvP8PeyL9asOdMA+hkK0NX6S0uWkEXFrqRhwB5LbP
	+cqzKIg3W6Z7yUQNv6C/d//rUo9MAoXhy6A4b++ExrVZ+X8jWQgWhw0r1y7jLv6F
	Jyby7y2nlUgf0CrL87HVBL1jVaMUD2wtMKz6+j0Vgwf6cQ7QFpE8QKY/WuVP8S/g
	X+6BEvqlE8s9mbNtcV61tGNVlLKnKnZfjdrvXyc93ovv0o1QFYYQj9sB78XK5uVQ
	5lDaMQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mugg0h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 16:23:38 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso2138481cf.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833417; x=1797438217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
        b=aMmqMzA+5vs+qFprajQMkKsjMSuLz/p2OKiXjE3gmOJbgURBqZ1F6LbgMAhEN+BUlE
         DI5xDmEAEzXBjFzvngF3mNOYKuGiNQqo8KOG8HGAlZM6WdDrd6NWtAmxWZuysf5rXJsH
         M+NNZwMDdgf0xuAeajZA7XnqGpw+VXqddKl7ukxnpg7ERg+SIb97gZbCOfj6KCLqss15
         MO++JV6EYPiOnkQWPI3Tae9CT4XzH8rQzHfjZp3ZT3q7zRj3Gm+UHZNhEaIoYQtALCpA
         jOppzBNLf65L6IhWsPThS7qzNmFxQt71Puca4XfzOJO5dI9sRFjW2Kvm07/Ef/fVQEe+
         3VJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833417; x=1797438217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
        b=l6hzdWYs5kcOfqHGCLzq5XdGLYJo67YAmqKQWY0W5WVQJH6/XVmdLZ8zPL2yAel0O9
         PckjZTjgpkmKJhoAFfSboD3mU+g3Cw56y/Sa5mx202QPllwq4TvYj8eh8enkY0l6S9dj
         pfeKva6QeVub61Xrw0xsjdUaatEXVmPmWVKPiKsFYwzYGyaiHKeMuFzmx3kJ3sa8V55E
         GZcY+PbpeeRxMCoLessBnkYEmS2rBlDw5cE2D9BB76iR7Yuh6NQL0jDWj8ZCNxB7DqAx
         HjkD2k64PhxLSWWNtMtuduYZ8Ej+NHQSfXwTvqzskrG7u85fUL2McmCiE3gIqf61EIiW
         sdwg==
X-Forwarded-Encrypted: i=1; AL+hErHOiiRqxJEI+RCj8/c3lTvYoCjaycE5L9u9RjkwwKdIRaopgJ+BhW9zJyip36Ih4/Xq+cOS0Ufczd3L@vger.kernel.org
X-Gm-Message-State: APuU4Z/n6dshOrD8pOJq+jnbK6WC1/55W1wOkyvR6F9VxQczLEH5zGvp
	BsVlbGJcwmGhcHVZKGsgxsdNzLLWi5yYLUpKt0x5L6OFpEmA8UHPlHWsuyibyoQiSlzSDMnMVqq
	lEGoQxu2+Qs+rWwJTpO8kIKHz6blxk/cOMWRtPxHkAUCRKFKRzqpKRzq9bvEPVsV2
X-Gm-Gg: AZFdTZceR8mTYyRg4uH72ipGZUwMsCBBgI8PbtEaNAzTPLs9o4n9EkWFiZMAw6E7AVK
	zcT7v7go/W3TpkTfh8lfsmgZFr05ehOMsSPfw8OcGlrEomf//nN5OA81DPO8SqWmG+2lpGdHTz5
	yXUPgyl/dNaWCnDYLBepAt+cqtgF2M6IuivBpLy9auNdBOBQ/PbuWOwjS2q4srDm8ujJGBwzg2Y
	S9e/8ROkUabGxN6Z2nTOgFQbkp2JAYiRdTnhx+fc9yJTWJod0115iBN+dgs0huJ75Zcn51EkKWZ
	vrAudUaYlQOS0CsODTT40HSSXdDsPNQXMEoGIB3LegBQuvuP5FKw5gpP8cKkjI9P6QT+KyE4ISH
	E+67qet7Kn17tsuvCc8EqQ+MlwB9WEJ5D+NVaUdVI0UnKscxRDPpqe+DOB8YyADEDswpzZA==
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr27407271cf.1.1796833417180;
        Wed, 09 Dec 2026 08:23:37 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr27406711cf.1.1796833416443;
        Wed, 09 Dec 2026 08:23:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c52d36sm92145066b.61.2026.12.09.08.23.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:23:35 -0800 (PST)
Message-ID: <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:23:33 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: power: supply: Add
 qcom,pm4125-charger
To: Raj Aryan <raj.aryan@oss.qualcomm.com>,
        Sebastian Reichel
 <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b19808a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=-Vrl9hGkI0eceBTUBAoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: OOHKntb9PG9kXZfYplDy1cynmb5RtMeh
X-Proofpoint-ORIG-GUID: OOHKntb9PG9kXZfYplDy1cynmb5RtMeh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX6vyUcO8bQdJ2
 t864Uzq1/rLOp4ePPttMrScagmUfpl/4uLN3lzBYXGO/i0iIf/SkCk0rvE55kKwOc0V2u8ReZ0t
 3LrQvmqey5nHtNmAtg2PeyQ0f6MPfiQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX12DlnqpYWrD1
 qeTVAETMMp4FVQmQCAk198DdwgDVCliffx6B6QaVJ/lfP/XtTNTdtWtamAgIUYiDxq3cNuyftVz
 N2PG80EWnEyYds8pQcgjAUaF2TIEmbyjKpT2X6LPIQC+zBjVXRVCjYxrshMqOIkcR23bn1vT7oS
 Cepg1PMc/xrsSXCe1bM4sKHH65F27aTohCQTuuoFa2GlP3goyjcFDbM6mYzRMkRZ7rLm8nVXgXb
 uXxOeLt6nyDSMrNVPZvVVe2WAZM6lHEnHtI0htOJi8V4J5zAYXrgj28+bC8hjubgfDXJmHl7Ox+
 afFEYX2O11HK5hQ7BShWNexDbBJ7AX/6d5OiR5efFXNhayfXHIOa2fe/B2kzEDPGfxG86xvO+m0
 Nv9IEkjT8OO/LtTa7e8a1KpZdYzp/YK9SoERf15mijQUhA/05GEBs70SPlkTatxgoMkpWRpoRG9
 xOXzjLMYv8ZafNzgUMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

On 11/26/26 12:00 PM, Raj Aryan wrote:
> PM4125 integrates the SMBLite switch-mode battery charger IP, which
> differs enough from the SMB2 IP already supported on PMI8998/PM660
> (separate SPMI peripheral bases per block, a different interrupt
> set, raw ADC-based JEITA thresholds) that it has no existing binding
> to reuse. Add one to describe it.
> 
> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---

[...]

> +  interrupt-names:
> +    items:
> +      - const: usb-plugin
> +      - const: bat-ov
> +      - const: wdog-bark
> +      - const: usbin-icl-change

Downstream lists a whole bunch more interrupts, plus the USB ones
belong to a subdevice @1300, please describe the hardware
completely

[...]

> +            interrupts = <0x0 0x13 0x0 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x0 0x12 0x3 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x0 0x16 0x1 IRQ_TYPE_EDGE_RISING>,
> +                         <0x0 0x13 0x6 IRQ_TYPE_EDGE_RISING>;

The second cell spanning multiple IDs is a red flag

Konrad
