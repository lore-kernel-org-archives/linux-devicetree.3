Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246825;
	b=jbZ03qj/2JZ02VRWl73brY/7psHK5ziwPhyaDlgvyeKpBDUQIY53VcK8lpdjUSHnd1Dz
	 4XJNzRTALVqU94MKZdck9dxPJyTad8CiBimhpgJZ0YDoSHjZpp09XpyhKoOPB2ItZNnTq
	 6lxRDwKyi5Lb4HhEKL0vB+MReUzcD9GBrzHwl+T8ch/XpiSU53D/87GODX2r+PnA8ONhK
	 syPNGMk4vRDIpPbTEGkP/vi1SBPE3GAwcnWF6BcUDgSugq1VmACUiDLufwoLajLg37/YL
	 D9HIajvGoYQYl+eZnRmk2n8XhXbYYlWzjywruXEIMfibdWzmQP3NKar34Sni0FiqjdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246825;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=;
	b=MqAG4pkqPTPgMWnFVqoKzrEov7B2wci8HSgfbrCiWDEH1Iq8is//tYeE+IiKgglGgnED
	 mSjeV55XgTfdCirRyOenoiR+Hz6OFvgMFbc6A5RSGbo8RaTGCiKiTyaQnquCn3c9BdnI4
	 ADEXNl00NAzU74keN3BNq5yqvvGFqnNOleK1kDpuKPUi2sh+tZRpkyNB64wYQW2vQCPWq
	 SijuLdDGN8IMVukwhEcTP4RQ8ohRFntSLsFpmKaV/uBjYdYAWKUzZgxkIwSZMhAbGdrMa
	 qjOq5eWdXjyjsYpiPbys2HGfzjIYEGfvZ6AKXcTVZJJVwvPbX8fqYAceMxZ3sFbLItg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kp9VZ8Ha;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLIjVrMM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144E2606A6A2
	for <Devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144E2606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kp9VZ8Ha;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLIjVrMM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh6Zr4154835
	for <Devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:13:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=; b=kp9VZ8HabGxDZRuS
	CJ6kwK5YIZwTwAcnpSt6ToZeJ8B1MynaSX1wOgPpHbmbZPLZrl1tyHNE0ZP+hyBU
	sJ5tF7pEpv28pvr/6zbVITl+0dOJX/G6EiukmmQykyWo4eZncKs7eoCo3qysAWpk
	DtXDQhmf+2svW/Z3XfBxGybz39TojfGxnYFpkrzWmR3qsPWw8d0ktYzI802z7Rhr
	mWO6hOmCCxY8P86UmDFCs/ahDtTUsc+tUw0B1VGLn3eCZo2tdiPwL+rkGm9djOLS
	wKoYPNMLPaljC7uBBtNH6600EHd9swzH8UKagHyQ80LuBvLsM2C8X5sWZy+WxhKo
	Zv95RA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gjea-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <Devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:13:41 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f01e2352aeso76479e0c.0
        for <Devicetree@vger.kernel.org>; Mon, 14 Dec 2026 03:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246820; x=1797851620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=;
        b=OLIjVrMMbfKyHv2RX54dhaxS3KWnzy3S4+87jfhozvFWVavPgGCBorrlbiGR7YgM1G
         ZZ4AiFssoDDSkN97zbjKXdsj+8NmKKvazgzTHRIux/LhnKJPoRIq9NkyXLn/+Ya/ALa9
         J8SXgsacLoyCLkamQpB3p6lNbNnWw6JcZrSpc7HKMGjdFlbnBKDF8WIE8JyPqidzxwcD
         tXaMp0/zpew9syJakqjv0oUNsrQn+OI9TpL9ighy1t4UmLB+n/oBKHdA0cC/D7VhlnbC
         Ji3ahuGYkfUUq2/49nEgam7S+b2TDhzMFfAsHOZmDtmLrrjXeLEIPeMWcJb7Pp4+/wvd
         t5RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246820; x=1797851620;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=;
        b=ilAP8ojpKzsDboj10wZEZG3cjz/RinF7EplA/bABrE7O0pXDVUpP2K5c8BZsVdLfTi
         Dg1tcOB0O+wMEmk1hXvhJ8Z6/7XAwp1Xwts6AvC7+8xQS7JVdjurmdH9bxvXZr1fJ1x/
         OW+9mCi2qcRIvkIZB0yQcNwOHYqDaysXg4HaLAKtbaT2HB8N7bI4GIx8w6blAUUMpTsB
         Xu9b/cJoFkdS00qRkZGAbJ5iXUzK8D5V+mG1sdmzKVS64p3ufUrw5BGWz1hM96H2J3r1
         bjMq8gUZGrjv90ts8ozQKa+rhypl+UkpspsxrCV7Xqe4iDlakW/maD4IQzQHl+xvcG/I
         PteA==
X-Forwarded-Encrypted: i=1; AL+hErEiFVOfYVfJiAeIpgOjDtpYjvAVvESlZFaxD0iXq6Z/HZc2W2eALMFoC93tPCNZX5S4ZMJ2GPPUYNqa@vger.kernel.org
X-Gm-Message-State: AB4q+uFtmkoFnVS5yEEi1y4T2csNfD9P8RmBZ1kwACbT6YF5sNXKbWxV
	lO9d2/cCnX5sI/gEmheZIJpNSfnwZn6pV7VzNCFxGixjls+dbKbJczVWwVI6bBktpKabtG0TRhH
	yTISWpDzh84XTU25pM0XQZh4s5odbeJ/fXBND95JBS+MKvLb+FIhsQ9U8X+bLxnhi
X-Gm-Gg: AZFdTZdZFYDn+uwyVsL4TjxtI6oTv2f89Dmi2xylRQcaco6GeT3SYeGgh7Jh5DOQOAx
	Z2a2YTgmpJYP6v2GhAnzqzCvUtLFZY7DA27svTXKMo19DLMxX7O+zopv5rtPgWkGGzmFeXeGwMg
	9WFQxAyYWRhhaAZ6DVn5xrUjWCSLGQx0Z7kLfaKr0K5Z65v/KbJb8qgn9yu9KYkqvtF3avPCQNT
	1HKfkK06NT4JTQD4C06ou9skJNwXBCvrN8yV3QnlHKG57wSaP7S9nY6SHPisnAz9OSCZKIWZbTZ
	9b3c29MZGttgKhi0krrP/um5gLWoYq1JraAOeu/ILhxECSbTBHXNffNg4DglOz630KO0mfLrayf
	WW5T/sZZry2shPc44cuZZC2NDbSF4yq7PoyU9/78TKz6VLq+0FL8ygN3qePMhbHMeERWo7GY=
X-Received: by 2002:a05:6122:c107:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f17c966a52mr3191110e0c.2.1797246820049;
        Mon, 14 Dec 2026 03:13:40 -0800 (PST)
X-Received: by 2002:a05:6122:c107:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f17c966a52mr3191093e0c.2.1797246819583;
        Mon, 14 Dec 2026 03:13:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm169988766b.52.2026.12.14.03.13.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:13:38 -0800 (PST)
Message-ID: <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:13:36 +0100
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
To: Doug Anderson <dianders@chromium.org>, Michal Simek <michal.simek@amd.com>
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fcf65 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=cm27Pg_UAAAA:8 a=jDBUbZaDFEpTUDD5nVEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: FZnQCL36fQttQUJ62JzMlrC3INwcRUtz
X-Proofpoint-GUID: FZnQCL36fQttQUJ62JzMlrC3INwcRUtz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX5oe7sWhOLsPf
 4B6VKaGwBDuwu6/KZTdPI9ymAXnRI3HmBmTNuMo66HBZ/R2NOyjWfO9jxYuP+EglT9OjNvWl+zl
 lMgRUN4zgTLjMsJQewYTCqEynV9nsEnb8F52A7hnQ9GsiObXwwI2LvbwNsXH9crTU+W/MezpeWo
 //IFbO+A377H8Nyns4z0Ssfccj6r1wxlBKu241xp/iOdoYctRTcb3U/p9nKj55gs8WpIWyMvszR
 u+lMl2hJI+NDzlFX001qc7RXsyO8jky6mhu15lYVN3acK36aLpuDHOs371FKNwc4AGDyug2BYaD
 wCB0JmpAk++PdBruTm5hUs6mzyS6xaH4Mr3R3Y/X4C4DtPxg+OAXA1ld2x0lOYskbbHhcypk5rZ
 oCXN27AeDXC4jcJyuy8y8XCCG4p7H04Wd9jHs5r8TVpZGeVX4pZjzWeZHES8C81pR687cFPHohu
 6K2U6KugnTV9q73Jy2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXztbH5+jvs87c
 qVV1/oNRYAf168mR8n9clf1N+3jjeU+vMFrw3f9WAAFjGb312fETCzP3i7M95NMgYUrsVRUsZ3G
 Coev0/yHMwilWVQrDlsu2ROWFELYtjA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140044

On 11/30/26 11:48 PM, Doug Anderson wrote:
> Konrad,
> 
> On Fri, Nov 27, 2026 at 4:13 AM Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 11/13/26 10:09 PM, Douglas Anderson wrote:
>>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
>>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
>>> FIT image to be built with:
>>>
>>>   make \
>>>     FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>>>     FIT_COMPRESSION=lz4 \
>>>     FIT_FACTOR_DTBS=1 \
>>>     image.fit
>>>
>>> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
>>> FIT image matching what downstream ChromeOS build scripts
>>> programmatically generate, makes it easy to use `fdtfactor` on the
>>> Trogdor kernel image, serves as a template for future Chromebooks (which
>>> could encode board/SKU matching metadata in configuration match subnodes
>>> rather than combinatorial `compatible` strings), and helps community
>>> users building upstream kernels for `sc7180-trogdor` devices.
>>>
>>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>>> ---
>>
>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Thanks for the Ack! One thing I just realized is that I messed up and
> totally disregarded Michal's feedback from v1 [1], where he said:
> 
>> I would consider in this case to put it to any folder. There are a lot of
>> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO better
>> structure.
> 
> I don't have a strong opinion either way. Do you? If I put it in a
> sub-folder, do you have an opinion of what you'd like it called?

I'm not quite sure what's the subfolder supposed to do here - just
hold the ITS file?

Konrad
