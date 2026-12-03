Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305953;
	b=eLUiszpSuUr4sTwcZ70VA2bDRvFofKi9XeiGEQrZxDnNZ8JerqAXmKeMICb7wY+bBhPe
	 6hjnP/w1xSj4c0SqAXsimKYDoVg8qULxvGtTNpFp22dzBD67n9Q5xCr2pTsEuPjpfXva+
	 7yzi7oAVBHDx3GzIf2KG4yFe0Gw8PkC0g4FhzJCIuCxbFC2jekSY9wDbdWcx7u6rST8kQ
	 9oH629yetPFzUd2aDAdUg5nJAIox1fQHIz9HHKcAwFzEWFQjkUQbcChWhUyRHahG4eUM5
	 vH7LdP/qe4GUAaXZoicplL4pCWA8e0Q6KxFIv5zlFKoweQXAEUwfs3bQqP8hTgOyKFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=;
	b=CxEoR5iK2XI3gOWY2Y981B+D9XkWB6OV24ovZJrO43VcDit7jZXBn/tiDvtMCNhKnDdc
	 v6bNHLIC6JXuqwPfOrxY9fhJRPAMa2C9t2ipK6fxWRi9Ks/RJQbdvQr/RO9QHx4al9wPO
	 btzt0Ikk9KiUVUeBUlzv9S8NzthrCehXbmux53UfHvrdCro+g9ARRirv1crfxZKc1XjTU
	 KJ+c/L/V/2/V9NYV+lbCfZx6skFfQB5hdgE4cQuK1/Z/MepyVOETnS47pskOsyxcFDD3P
	 0Btl12do1tt8QsiuD3QKnkEgglgQCWfucw6Q23jbP43GP/mH/1wkK3nOChzcMuCQtGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TiJKuc2G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwLD+9NX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7C1606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TiJKuc2G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwLD+9NX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmAlR3646754
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:52:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=; b=TiJKuc2GMqi2wx+k
	FGtO+jXs4gZoJ6iOiFZtWg4q8ktCRgiIulrUEU2Ca22opKaVvIdce3D4HQi9eVBk
	FMl2H4Qn6qfxpXY0i7+BiLNl4Nh88UTP8N7pK/AWTjuxtODupMXJWgzofdUzHYed
	aaetOSi8+KWq7GlQO5joTDbDjOKvrglanNlrBE/IUXSvqyUyWuhFLVp04mE8/Od4
	vEoVvFjAdwwQQQiNY96Mvl5o6dtb6JmIhmFOO0ikolTPEKXTk3gsiZQKJTOE/bEL
	7a4aleGjXlf274jM3xecUFuRBO+OoZhBXfUdSquVvgL1tQ7s1dloCZaLO9AQusBv
	LFQ+FA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq0dj7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:52:32 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5ec78f43e7fso781393e0c.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305951; x=1796910751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=;
        b=DwLD+9NXuWPIwgdxWvRufLQc6bDRkfAoXPanZ+rSrXczXFwJ2YJEJfgBg7K/znKWMp
         tUwBFoOgMC//nCP4kQhIYfqDHUHhHLSbf06u1/bHYHHrbUHBifPcHEEb332gcM3ASbjl
         fkSP4EwiwkoZzUIcmHflu04QHW65FB4HAVAMvEKSwE/6xb61Kf7UfhHXJFe8Xqv4Xf0a
         zCsI0N/acfs6Tq4rHZU+P+lHiqMjV5pxH9usj6KTZ/JyL5rmcBTJadOH9NM5109wZHvP
         t90ISqvPsPwPRdw3JjTTNqS6thfNqLTUyD1tvbHaLHlg7Lrs0sIEqxBv5plQ23SziTqL
         N1IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305951; x=1796910751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=;
        b=nlZ/9EC4KogIl0zI6hc1Klb1HuFeqdS3bChGuLy+XRYlC5wf97Kf9aV+yMSF+8Oioh
         eNk3lQZJ0tD7Po4xwRJRCEgi4OK+YEpRdJQ83tmYYSSZhG4j3Nxkv5ERoXmTcL+remEl
         lS7WQAFDfsbefm/1B8X9yqolDveDwCNRNu4O48DqBYmyJLyLuADLX5+tC37RcwuV9ziI
         xeFBBYMqef9pC9BR2Q+BJo6CIHpFeXFVzrh5WxkQBRm5rprScBtoBhz6tXdZcCpuyNaV
         E+MazfnPPsOVHqakcem5qOrWUOIGATDcXavEW77mFMEaM0qmu/ilUzIDxJHzETGEhBJa
         +9qQ==
X-Forwarded-Encrypted: i=1; AL+hErF9QNedMrOdgGTqBUuuR6qsTamvKAlpN/5P/tUPJ0Ij8T49Ao7Z00Ih9UHJFA+p5/Z1GQsadtrwNhZG@vger.kernel.org
X-Gm-Message-State: APuU4Z9W08ErUP+xwThXok/W7v1d18NRpAo9QpAqkhRlV+JQCtEyXyOb
	ZRNlEampvZvJx3Op5Rudb/VGFNfQVV+vh82iX9sgyQ1arhaa/rt4N/mwVeBR4Ft96wq7u212JKt
	cXY4pLMIP6y4wsN+qSwY4K/TAxNz41vu2YSuGHVoktHH7lIiR1SVzba/E8+rLxiqp
X-Gm-Gg: AZFdTZe3fKzvey0yGQj/2SCAN8RN2cfC/YhJt7+vEYju4A4f9D77IHmB6mpXyAZoDcW
	sW+t/opanTVGOyJizv16cyexn5pLELwZZhL0jXcuhBTXQ46Q5ux+idXi/9+3o89iLK+iLESkhnc
	i3R+95BQVzQXTyHTmIIxTsc+Yj7+MHwUcCH0byh+urTt+yLZK0XqenDPNVRDvJeso94rXONt/sT
	qj94hBkAoeDcmVfwDMK04crM/5K6LN9ggmT2lgtDl5fTO31IlRIcWOPF8LcuxV1UzAiet1QYj5K
	HpDmYmXqleQizbSDyesfUjREHIdyPrj9FfOBDoxc0R9Q/hK3441pYwSpCltQqAvRyUj/Ai3Ddol
	1oV8+USGkup2Jwjni2hBF41TxMHS902sZvW1WZzE3vcYoc6Le77wx15eKgDI41Pn1J27fpg==
X-Received: by 2002:a05:6122:500b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f00f7a6597mr950894e0c.3.1796305951306;
        Thu, 03 Dec 2026 05:52:31 -0800 (PST)
X-Received: by 2002:a05:6122:500b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f00f7a6597mr950879e0c.3.1796305950804;
        Thu, 03 Dec 2026 05:52:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe3b0sm1468510566b.8.2026.12.03.05.52.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:52:30 -0800 (PST)
Message-ID: <e0be0b6c-6ac8-464e-9556-4505211b3f79@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:52:28 +0100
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
Subject: Re: [PATCH 6/6] arm64: dts: qcom: sm6115: Add Motorola Moto G9 Power
 (cebu)
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Michael McAllister <me@michaelmcallister.org>,
        Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht,
        linux-kernel@vger.kernel.org
References: <20261109221453.658316-1-val@packett.cool>
 <20261109221453.658316-7-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261109221453.658316-7-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX+vAP4lD9gwIA
 +UOMC5hWmV9xHPmc9vYP1HItIxlIV1oflc9zipjCFAbQkqceSepGX6pSER7p8YM2RrwNi868cqa
 3XLn4NGdXIXMdMSNwhiB/7n0eyRrOPg=
X-Proofpoint-ORIG-GUID: yUvkX0qBDhLkFgXPuayi38pf0tNI_gQH
X-Proofpoint-GUID: yUvkX0qBDhLkFgXPuayi38pf0tNI_gQH
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b117420 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=IYARjNXci0ppEEgDRxoA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX4pRFo5J0N3Ao
 M4Q4tAHMpaR0QQyPt9G1xuEAwMH4ynPRkIo5n+JMn7tODVFjKgAeB2pbrQJMDYsGFCFPUlJozCq
 iqhEYkCtUzJox5xRzQCcvJX0lFKg68w0ug40L+/mCjvfB111PeAMZIoIE9F8L8G1Dypb0uHUP5E
 j/mF3AH8ppezphDWt3XMH/d5mbGjwBoDQbhxbKqnPASZ/C7TuOGqsu8jj/GP0fAyJfI56lmxh4K
 b/7YQNjy49iS6tTQThkQyYo4gytKjyN5t9B9kHB1rIT1icdOEi5C5G9CSHAKpS0VLBLWrW2plTS
 uN6JkpY/ke/Vf08RYwZG/oYuEQRmoAPaLabFqBL64luyzJMwIIFIG6tKtdPXv/E+XoAnb0V8psG
 tanIg1yZxKWqeVeARsAf9DAmEF4Vl47NpBjueNr0UB5PVtAZJqaRYacgDoHpgRGHMvPsJqakH0t
 N9i/kJQ4j4t1qJMyyPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 11/9/26 11:14 PM, Val Packett wrote:
> Add a device tree for the Moto G9 Power with the Tianma display panel
> based on the Novatek NT36525B DDIC. The panel driver will be added
> and enabled here in separate commits.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---
[...]

> +&i2c1 {
> +	/* awinic,aw99703 backlight @ 36 */

I have no idea if that helps whatshowever but I see there's a
aw9970*6*.c

Konrad
