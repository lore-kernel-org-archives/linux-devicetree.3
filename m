Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519474;
	b=eDKV8HTb1sn4Mp5YLhHr3FDQ/sqLO6eRR6rOj/D2mtKUD2nRR4cgzREudy0jwU28uGX7
	 PJnmhGYWD32yQ++/xlRu9HpZKaCJD9xxWF5eQwIc9awuEsbVXAZt4rGsuz3IVpBoF/Ncs
	 3EQ66UpTRnoO/CSM63a064HtqzjesTw3NtkNra2I6GCQLqE1e9O7svo2A5avhkhuKGaEZ
	 Y6LWKLs5d3ZpXaO9uOjY7xqubw36VtQVmHZ7tHnQJlLYEBwa8v6ifM0QqiXsBY2aUFIKK
	 qjuDpUZEH6b6uiEFeuzytsvHGN4vzZIj5XVpsQmF4FGFPcL2wKHzDagp9cTOKAYN/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
	b=hscKiv/45nJJmUm4IqfyA6G3oukqPy1MzLmDOeWWwK61OoarFe8gcDK93GNKM3K7jXvI
	 th0ySETz6WaJkWHDi27cps9rhbNb2mvPmcJP/+YT7MPhlzJgnh5NgOOk5QQNChDW8wqrK
	 oqceXDKBdxDe8Z/a2vPZdTufBJzNQ699l9RJjHMtozWaXs40dUms9ZV2g419nlZlwLbCw
	 AlRORHdBD7GXCh61YeQjtk0r+Ps8abnN7PB8E8QboSGwgYABObrbLT4k556rSEEv5YINS
	 TJZ7/1ibo9PnxnBUa+9zuPQ3Nk2vCWI0vPtV6BuXPFdPDeeE0Q7PowV3mGSMrfJtJyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I0POC1vZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZtHMLVVH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86249606A32D
	for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86249606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I0POC1vZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZtHMLVVH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQPEM3289103
	for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:57:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=; b=I0POC1vZbIS0k984
	ehTaNxQaoU2acWiMlFF+JbGllalAz8vu+NeYd1zCw5/YTvsiRqp5U3oQfWu5meOn
	QJxbDG6wwEIsyly5lg94X9wI4F+B9xOY4FFaQh4AXisfFjx49rgRW7j8mcnoGiGh
	HlgIW982mmclv02/jSxBip+SSj0Vq80jgm/AvJzD16x5deKS/sotxygEiUEfYvd1
	stociBVUaYoCui/xUr5fR7L4ygeaekTqqG/DoMP/eftFXV9WTp+guh1MNMT/bMjA
	vnZzNzJLqnwZpgC+Mfk+lyC8w3weuj90cmfDn18EI+vzh19YhAsnequaN1God2vp
	FxYJ2g==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhs69-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:57:53 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a18a302385so36407241.2
        for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797519473; x=1798124273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
        b=ZtHMLVVHCfeO3B7/gxULvM3khmwE9NN22fhRBn7jJwtUjyvBqQt1e2f9lUaf4qC+pJ
         wzmDzvSKQoATasKwDF97BvDxb7LQ/1Cv4MDzM+kmEUUO7UFBXWymoNtkMeIJxDFZRgbI
         jjcDS6cnqznpfp65iMiEhE1+IW+uvCzPM1cdMPAh/2rhHpl54dICHAjqZGA5SAZpnyyU
         BbykM1CfAMrhbnBE1TW35UvR2H8+RcCDW8r01yu+W/SZbTkQmS+1fGLQT1/WUdBZeSGC
         Q/H5DfUy3XpX/Yq4G1ZiA42cnEq5+gpMpZJoYrSSj7qw8rm0YY/zQ3MqfgX8qrLrlqK7
         bL4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519473; x=1798124273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
        b=HB6pGY0DvLxpMUeLX0XzFQ1hU/YVTn+M+DXVxWZWsw10m5iAyWW4geEJSGfAl2Qpaf
         2Ejt6hWlj+sXI69C3osO53BOJ8wvtEq5l3D8uWEeAaATf33h9yDu0PFWT6xOzsf/3w4F
         RZ+FEJIukj0EWAaWbJBjIipsO6RjDsk6M6JKcLRwSdofVlPnHqwOKUdEdOx6fJgA+IfF
         TIWNDNfgWAgTioP2fLNg2ZsCc+7YLc/ltOZRD5jDtI301XwDAtA6kykIyqqP/zTfbgh9
         +iySo4hwBZfoZI5oxHcK3zq5LZcjzvI/y8mLE4hgSM9acC277OkGKgsvH7GOlgKENqJM
         d05Q==
X-Forwarded-Encrypted: i=1; AL+hErGvpVnyEDBQi6qgItY9fK8xwqCbzQn0Q6M5GzndNb0l78lSeyV6H3x3HsWh+V4tY047VyUz8CAj/u8L@vger.kernel.org
X-Gm-Message-State: AB4q+uEmEjT0dsSYZwW9SvPrkSKbRIMvMakXq4sY92RiMcxHiJBbSxsK
	helXc2nEhHuxHW1b1RuPuYmeDqjozWCFMv4I8qYctQhkPi51puNGHS947RX2PQfKT18M24LM3Sf
	/7njwVyFcZCKgMZBCZcWFQkIr3c4jUte3NVGv0NeAWsOAEMq+ZAp14+ASnbY6qXbt
X-Gm-Gg: AZFdTZcw3+0N1E6F59i8CvpqvbBbTIH+lOk9+C0H++DvbYSnHxe0fwIeD3Ungx8reoM
	dlmhvI015rQx9Gu+kEQI3wG7ISbrL1DTGain0AcUaA1HDupIA8iTiCiDwUeqe1jdrmbB+HuOFfb
	fpupXvLxItvqfBR+jxvTFUgCaT9FUN3+xaFtAH3VlnVDeWsSw0d4s3GDSm0EVL6VLaugsA7r/FX
	VY6Q8qFeCJdVwLL56BeAm6ily34qOhn+ks1V4bZ/PCEGAjZGbgJtG2lyF6Lv96+mPbpbHpmYIC3
	J0mZCG6WwqXcTd8txZjeJ6LS2pYwu4OO4sh0hWRUWufmbhV2tv+kIAztVX9/rTsPXIca4kDM07j
	5WykYjiiASTG3NVKwzuECRKoNShPxfMc1cbhhG7M4uOhdzR0fJ//vzcmaKrbG2DXmY4L1F3Y2SO
	PjmU3buA==
X-Received: by 2002:a05:6102:8643:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dd6c1c16bbmr713142137.3.1797519472528;
        Thu, 17 Dec 2026 06:57:52 -0800 (PST)
X-Received: by 2002:a05:6102:8643:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dd6c1c16bbmr713126137.3.1797519472025;
        Thu, 17 Dec 2026 06:57:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm2923749a12.17.2026.12.17.06.57.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:57:51 -0800 (PST)
Message-ID: <eed1da5e-a790-4448-89d0-ff64831c0d81@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:57:47 +0100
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
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Michal Simek <michal.simek@amd.com>, Doug Anderson <dianders@chromium.org>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        Julius Werner <jwerner@chromium.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>,
        Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        Chen-Yu Tsai <wenst@chromium.org>, Will Deacon <will@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org,
        Catalin Marinas <catalin.marinas@arm.com>,
        Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org,
        Saravana Kannan <saravanak@kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        cros-qcom-dts-watchers@chromium.org
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
 <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
 <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
 <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
 <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
 <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23f871 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=cm27Pg_UAAAA:8 a=66ue7kCFh25jMv87FVwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfXzZpy6iygdvfP
 KidB2tWhZUR2UAwMP5zg7RrZ9MOvcI+MX9SFyBRLBmxcRFRBN8OJ+1d7RpO3UHBcYaRV16y39B/
 7TKCqzxid7HUT6h4HkBjlC5pW7NF0MY=
X-Proofpoint-ORIG-GUID: MFDxyDssqRqRL3nZCxOcfyTRqyW81rNh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX69NVtcK0Mi45
 sMwE+8I4f2hUYGSp17nJTfVVnacikFMK2T8oMBk/Zl/aabPSUh4xncuMGfeWEw58UTz19sggEIb
 yu1sbY62gyXE6SHCIevaUT7tO8/wqkWz8n495NiOcQxJDTXXIlaebUYa+PoJD3JgWSlbMN5TgO0
 WsJwCuU7xJ5kHKuWImD4KiuHTLcT3kAmIga5Ci/QBFLsBiF/JL7Fo46Fuq7AnFLEdsQt1clIwzS
 N1jyB6aiy8DNV33n3Gaat4L5af1NGsdP+xgBO42wC1ph6Sj1lVV7EVMq0SoUrd6BLUarv1iX+68
 nw6TILPIEgvbqsHVcoIeoCYHU9go1rZ4hvnBaHYtAnszFnPZJRZt2nlPrVDg1kIiWUEdVc+tsVw
 pI58SZrJlpnYzXXzC5z6f8HPK9xVze5lhJvtn43XthbfKMUzk7GNlstvvn9ocygufSy6uEHxzK8
 5cLNoqvjUYSkpqg1X+g==
X-Proofpoint-GUID: MFDxyDssqRqRL3nZCxOcfyTRqyW81rNh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170059

On 12/17/26 3:55 PM, Michal Simek wrote:
> 
> 
> On 12/14/26 20:34, Doug Anderson wrote:
>> Hi,
>>
>> On Mon, Dec 14, 2026 at 3:13 AM Konrad Dybcio
>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>
>>> On 11/30/26 11:48 PM, Doug Anderson wrote:
>>>> Konrad,
>>>>
>>>> On Fri, Nov 27, 2026 at 4:13 AM Konrad Dybcio
>>>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>>>
>>>>> On 11/13/26 10:09 PM, Douglas Anderson wrote:
>>>>>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
>>>>>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
>>>>>> FIT image to be built with:
>>>>>>
>>>>>>    make \
>>>>>>      FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>>>>>>      FIT_COMPRESSION=lz4 \
>>>>>>      FIT_FACTOR_DTBS=1 \
>>>>>>      image.fit
>>>>>>
>>>>>> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
>>>>>> FIT image matching what downstream ChromeOS build scripts
>>>>>> programmatically generate, makes it easy to use `fdtfactor` on the
>>>>>> Trogdor kernel image, serves as a template for future Chromebooks (which
>>>>>> could encode board/SKU matching metadata in configuration match subnodes
>>>>>> rather than combinatorial `compatible` strings), and helps community
>>>>>> users building upstream kernels for `sc7180-trogdor` devices.
>>>>>>
>>>>>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>>>>>> ---
>>>>>
>>>>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>>
>>>> Thanks for the Ack! One thing I just realized is that I messed up and
>>>> totally disregarded Michal's feedback from v1 [1], where he said:
>>>>
>>>>> I would consider in this case to put it to any folder. There are a lot of
>>>>> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO better
>>>>> structure.
>>>>
>>>> I don't have a strong opinion either way. Do you? If I put it in a
>>>> sub-folder, do you have an opinion of what you'd like it called?
>>>
>>> I'm not quite sure what's the subfolder supposed to do here - just
>>> hold the ITS file?
>>
>> I think so? Maybe Michal would want to clarify?
> 
> Yes. Just its files. But up2you.

In that case I think it's fine to leave it in qcom/ itself. If some
day we face the problem of them becoming too numerous, we'll just
move them.

Konrad
