Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341189;
	b=ybfsuwSMbs8vkKiSHbTJ0MkxWFMXb66u+sa44gRoWxfH10XF8BVzYMmXFZbB0KmHqC0I
	 c4qikAQMG+Vrs9caqCdCIb1G4I0oj4j++FyJXmRrqamNOGJxPuF6ZLcN06PUuotsce/sq
	 KqZsxn8/49k8NRrknEmJ/MnpDsZfdw/BZKFkka952B0w5THhKZm49ZB7HlqWYeb+zsBOh
	 +kahnKVsv4xWB1P3tTKsXSW0V6UuJxsXK5YUgp3S2VkL7MvtvQq6AauX1WQ9T96Yos4yx
	 UzeALnOdFA6xxqxIbZ2deSQD+hgFiokBG6XQkOU5j6R5ngZiIlydot1o/1SFmxbD5pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iFKuYrlnjo1R7ga8DZzb61n2zx6UvGJV+eqggRj1axw=;
	b=5HD+txlW63FCdH+bONGh09QFIrkOS/5lprYTr3QCZXsKjtUTimDWgIwfcnKCya9RzFU5
	 Ieo4RPfDcWSylaDOkY0PuvG8xzFZweScs1pi6ayXQm+vkzk10DD98E+Lk7cdERjLr2e0I
	 4YBEgpkEmmKKJ2D4+Cp8l++dW7yr+oqoKIMLSPX4w8EbUeOx62J/mEIuI13x23VQ+u9+X
	 BPOQpI3jpGLAkPfs/E7P7bSf6FfkYNX5MoFa/3U6XAjMNdZZiMEFvcpBw+mnbMTfoVeeh
	 WvHCEzUaNllKSmirc2BMcJ6cqhbbiwRLUR3h7F3m9M50A8Ls8RoPK8mQ8ct1+/gN3hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fU/DXDJe";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RpIeNjZ4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DDE606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2DDE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fU/DXDJe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RpIeNjZ4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Y3k1263461
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:26:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iFKuYrlnjo1R7ga8DZzb61n2zx6UvGJV+eqggRj1axw=; b=fU/DXDJewHqlBgKp
	2PKtFUxd1xY2TCxCS+nklexC+mTvjy1y44jXA5zesn/QSGzrwrFhCioAdwTF7a59
	POfLxnz0QhYofQBx8Rw/iB5uml6dvPWDv4jBLgzZUrPea2H5lKmYK61RIkJy5sXM
	OE9ny171vOevOHize+ExDzzY2JZh1oHrxCQtj3mAXD/D0T2SITd3BfiewpIcWvhL
	4+af+oe9v5qCOdv7iZOzpluztXrVJLkw8TWD0IPHVr8cF7kMheQrB0yG5r6YqkAn
	BujlSVjMoJ6Zw2kxXB2gMDV5D/FT6BUyHPVxih3OEWey+Elh5PkzWAc+f1uUyZ/1
	rtaNHA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf30ey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:26:27 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f02539bed9so16123e0c.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341187; x=1797945987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFKuYrlnjo1R7ga8DZzb61n2zx6UvGJV+eqggRj1axw=;
        b=RpIeNjZ4FxgDVTp8dPbZFk0rZb2GwUIrexgh7slZhYuG2AzTx/j2uRMAP9n8e8TBxc
         GCbn7mfih+x5ptxM8+7PxnW6YygBCLqrnFn+pPAFrObddrGeyWtyKsa9iuhhqKAR82Ct
         NX2mhfLSeJIhMILVhNXKjAfjHR/Iupk5cBKJsm+jylqFsC1yXJzvCvVlA0u9I92VDsrh
         NQNksXHIWYopELaEPfIpKG9RIu0RPET6cE1ksgTupDLjy1Ml1FuBpu0HNArmL/qBg/O2
         vkWAT5KOWJPqnQUPBXtLlve/CO5J4qqhuye3hOm8QW8vQfdIJ9AtMZDzvSROQ8K/bxVb
         wSDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341187; x=1797945987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFKuYrlnjo1R7ga8DZzb61n2zx6UvGJV+eqggRj1axw=;
        b=bC3HOqIxg3DDeZ4JSyOtcGgw39NcYRsmBq/6p5887W6GEvJIxnrlQaf21iX+MmSyvZ
         iLSFCuCnbigl0lBiAOh2Jw1cbInruq+sg0UtpDW4EsVuYmZDdMuo3S5yOyTMjJxnDPIv
         waAjjtgVZTKN5mtMjWYtl6Wrc2VDgCzt7jnJvdoTW20TGwf5PoDlkyValpbq+phyW/K6
         +z6fabwEGt5GftDpO1hyF2h66RZrtbymaT3fuZgFQ2OIhKP+qBK9GeyakPiAAdgPfYTD
         nf2TY+wgcXeRDsbo2Zi73Y7QbIxGTa4t3TIYDj//NsFaroO3zwJ4G3bnuYwh1EV4h19R
         25cA==
X-Forwarded-Encrypted: i=1; AL+hErHo240VcsYJCcMMpGsr4XFpPXI6rvnbLXdL309Fr9wAha4swBj5g9q22QEIpFbrjiMXTofQWLEfKXBj@vger.kernel.org
X-Gm-Message-State: AB4q+uF7IgDWblzR7YAdEDreLO4aA324rixO2qPrctFjiWS3SLrSWxHv
	dRyaHOF4uc0Je6L0CNgzHlVqHs8/vPJwkk0TJzyyfI9z85XPdlaaKrwQT5oZDaPlzqh+Ib1pQHD
	qT7kgcTr0l/lo7auAY0tC/vLNxppvFzKSpaoYW8VI3DBRNy3aj6SIknGK0QdzJDBC
X-Gm-Gg: AZFdTZc3I1Mi9eM5s+rRxJibDfro3cuL8s3Ywy4edp7F6ZmtvsmVkgzQ57nf/1L/Qi3
	RaRHCscimNsgzVjRftl1hns8DdBJ3Bwo3fwc/3OCaNoUjh4aAH1sEHAgGdIcjKY733ZeBbX7i7f
	uGUws247V+avELhyRajCoE7yRnnxgXr4FpMg5VRVUkyfP50SYo9hc3qTsj2d/35gdFdr7nlisxP
	Mp0a5VuV07HR2jslYWu5UJlNA2bwM5k09UgxaVTUGjCcSzKPd4keQHk99nbTv6nTg6wptYI8TcY
	8cmQYFasogPamJgWTW/u+eW7Bm7QQwldwTUdNibfyas2FelkuCqpnoipSYuqF/B7kHIM99JPSg0
	3iwTT6BObVgx5SLgHkJfhxm0Q8VsdxXYTHd67JZ2VXTPmSTLKfKeZrNldW4/0l99L911xKBk=
X-Received: by 2002:a05:6122:a5c4:10b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1a1773127mr779207e0c.3.1797341186829;
        Tue, 15 Dec 2026 05:26:26 -0800 (PST)
X-Received: by 2002:a05:6122:a5c4:10b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1a1773127mr779186e0c.3.1797341186426;
        Tue, 15 Dec 2026 05:26:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d48e5sm57907266b.74.2026.12.15.05.26.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:26:25 -0800 (PST)
Message-ID: <0c59dbf7-7762-4557-9c95-77be6c909b92@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:26:22 +0100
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
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: nord-rrd: Enable USB ports
To: Bartosz Golaszewski <brgl@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Sridhar Kovuri <skovuri@qti.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
References: <20261013-nord-usb-dwc-dts-v3-0-bcaaf3faae24@oss.qualcomm.com>
 <20261013-nord-usb-dwc-dts-v3-3-bcaaf3faae24@oss.qualcomm.com>
 <ayEwQDyMEHBOSlkZ@QCOM-aGQu4IUr3Y>
 <4aa62555-cc45-4d64-a494-f8dd8053fc2f@oss.qualcomm.com>
 <ayEzBAA7oAjBbyXG@QCOM-aGQu4IUr3Y>
 <nlmvpgdzup4tny6c4rjyrewpp4kxt2fpqww4mnq7v3t4fqaw5o@4viomfzrlol7>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <nlmvpgdzup4tny6c4rjyrewpp4kxt2fpqww4mnq7v3t4fqaw5o@4viomfzrlol7>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b214003 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Oc0SUC3R9g7Pyr7gsVUA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: fe7EZ-2Axbnu1C64KbKqe60SzBM7gXVU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX1+B6JHB2GmHn
 xcBOathkoLEpPTgIZFOLXSmnFpoZtPhbCplvzImq1wGwnCqqMpN8I4/2pUlYPfbmpBaL9PcYOIq
 2yfg15r/vb/TNZnGPrS/Updbh9W7eXZZoJdIGKRiUEEb4eWD9mZfz7h4I1s31I8/xhvWlIuTAMX
 wLcIX2NFbssNMk4k7aCdv59YK7FqFCtVmc7Bc9pnkpIC4Rczqyq4SOB7Vl+WYXHw0mH4U76TE0A
 spo36nUvMCr573XWwoSN1/v/ickNPu4Fn38653nYIkt8fVd9AwueJD/3qvKFlKSIVRcF8UeT7Fm
 68Wmjv9AHeN+iR2JnSh5A40wBG8phmuzClN6/GiY9w6J6s5nyPp5uBaawBoJ4T5+koJdeOYUEF0
 tIBkP9Ld/w9EiZHqJQi8uZtbocvMut/AmtKkDeECe5dLpJSGvEyvXj99Rm/WFbY/LPllLuqOfHt
 gFnfC1Uuy/mUOXhdxAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXzG2YRW6O4hGZ
 ecGLN+/dfEYyTNHz2ariZlwawNH0FFQf/p4zQA1JhJ60YKZ90VOzb1dXyBSKiVteq9/45qcFzI6
 YUQJU1uoqP8/jvdcOUsHEkRws59glRI=
X-Proofpoint-ORIG-GUID: fe7EZ-2Axbnu1C64KbKqe60SzBM7gXVU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

On 12/15/26 2:22 PM, Bartosz Golaszewski wrote:
> On Tue, Dec 15, 2026 at 08:31:00PM +0800, Shawn Guo wrote:
>> On Tue, Dec 15, 2026 at 01:22:52PM +0100, Konrad Dybcio wrote:
>>> On 12/15/26 1:19 PM, Shawn Guo wrote:
>>>> + Sridhar
>>>>
>>>> On Tue, Oct 13, 2026 at 01:34:48PM +0200, Bartosz Golaszewski wrote:
>>>>> From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
>>>>>
>>>>> Describe the RRD USB topology. Enable i2c9 and add the two NXP PTN3222
>>>>> eUSB2 repeaters for USB_0 and USB_1, supplied from vreg_l3l_1p8 and a new
>>>>> fixed 3.3 V pre-regulator, and reset through pmau0102_i GPIOs 9 and 10.
>>>>>
>>>>> Add the onsemi FUSB15201 Type-C controller at 0x50 with its interrupt and
>>>>> pinctrl state on pmau0102_i gpio8. Unlike RIDE, only port A of
>>>>> the controller is wired on this board, to USB_0, so a single
>>>>> usb-c-connector is described and port B is left out. USB_0 is configured
>>>>> for OTG with usb-role-switch and its HS and SS endpoints are linked to
>>>>> the dwc3 HS endpoint and the QMP combo PHY SS output.
>>>>>
>>>>> USB_1 is a fixed host port feeding an on-board Genesys Logic GL3590 USB
>>>>> 3.1 hub. Add the HS and SS hub pair as children of USB_1, linked with
>>>>> peer-hub, with the HS half reset via TLMM GPIO 170 and the SS half
>>>>> additionally supplied by a fixed 1.2 V rail.
>>>>>
>>>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>>>> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
>>>>> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>>>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>>> Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>>>>> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>>>>
>>>> Hi Bartosz,
>>>>
>>>> We found that only USB-C port 0 works on the new RRD board (v1.1), and
>>>> all other 3 ports behind GL3590 Hub are broken. Sridhar identified a fix
>>>> that is to drive GL3590 VBUS detect pin (GPIO 169) high explicitly.
>>>>
>>>> 	usb1-hub-vbus-det-hog {
>>>> 		gpio-hog;
>>>> 		gpios = <169 GPIO_ACTIVE_HIGH>;
>>>> 		output-high;
>>>> 		line-name = "usb1-hub-vbus-det";
>>>> 	};
>>>>
>>>> Could you fold the fix into v4?
>>>
>>> Make the driver request the GPIO instead, please
>>
>> The level never changes. usb_1 is dr_mode = "host" and the hub is
>> soldered to the board, so the line only stands in for a host that
>> is always connected. No driver has a reason to toggle it. So hog should
>> be a good fit?
>>
> 
> Yes, I think a hog should be enough here unless there are objections.
> Thanks for the report.

Guess we can go that way

Konrad
