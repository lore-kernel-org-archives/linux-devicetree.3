Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861269;
	b=OFrCKLoPv1b1DnLq4ccE9cZ2xcsuYAuXWuwHfyP4ZAz5bRyxhPPC3c6HS3JpwPrT26wd
	 9yLLhbVbYVoR4UwvHN+05EZ53b4cm3MMGdlYWJnndlHB5P5a308kp5UV2SmFq1OfpgSri
	 6SYfizhbU48R1qG1PShkfEQpnRYVFfz10BOm0v1heqgeHwG4QoEvP//bo6/sMJxwt6Vzv
	 KRCWsR+6MzKctu3nnGB3ilf3UMqh16/NXSn5cTGJpYTUUTyQsmBn7c1rAWLDVHX8dw7jB
	 +5s/F8CIEigWUHeTtxuD6gxI+jXy3r8o97XO+KK4Xzkgq9R7WzSsqRIQBiS1FanrtCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
	b=Q02UfnzqHoLBjjLOorfogZHWMeKAKgzEEYt6oKpdJ4W+FtUodYo9PIo+9nuve0t17qoa
	 1UJ/OyyS9sgx24DHAhBSYBEr+6lLl92Rdivje0HPhsm/QISqS2Z8JsooZjVKIQsnQzZ2H
	 kskkNuNpg+Yw+zRpOQ/gW3XERcFnEJzNf1qJZkb7OBF6hgx3h4sMAFSsmr2RT8b+wgskw
	 +fVixMrWFP24bXaxes+0VYwAVG9Gwu32kOGxjOEn7o/+8/ni3l9X+rE2RWow9Xspd0iTj
	 /Hi5jSsXYpMlI8/wSUK58K/SxQFbEuDgWfVBqFC4ZYB8c1TDJ2n7JHi9yVy10T467Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9o5nOkd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OzEUMsdy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F04606A336
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F04606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9o5nOkd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OzEUMsdy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUsoD1288931
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=; b=U9o5nOkdZ5Pp4oAA
	Nur4ZMj61sfgykR71N01QezABPKdxiDiYe/QvcHUIU2VjQah9b7BItwG2X2NHaS9
	ryDzGthkgCQNLCcIw8s+cmT7n5LCFE1CqayqBeMuiMJ7NvjZ8x8cqX8C+p5B+WG0
	/x/VDy9kzucwtC2Zy46xZ2zNT7S5twsEMtHDRTkpBNL9ZQ4wLRppkCpCxKZqj608
	v58Ji+aogt4eVm0yDz4DAyLCZoQ3NiWqrbkII//RqAygFH0Xw23NHlNcZJmgjlCw
	OIqA2aX7DK3F/fvu8r/gGqsYuyNrIJFDpSB/yTMFtSYTCzCVyBbrGXPeeqNHhJ9+
	gjkh4w==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx90gh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:54:28 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1a4053a0eso156862e0c.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861267; x=1798466067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
        b=OzEUMsdyWJkWAoFcrB5t9kRx5vBouCLTfMQDbUblGOTLCa60OOugaEb8E+T3YZiVfg
         4FM3qleimz8GPdNAXFC8kcMumP3/ZiBXXqX6C22Bb1qhXvxRxCKnFmdvUWYjuSTM8SrO
         XtfeKhBHcx9Lj0iKKpcMBskULIK+xKobkN5cWKSD8UfYuuVMLWPqRXf7rzPfM7uvPLl4
         KyJUb8Ot1idY34fYW3nTKs2elu5+BJlVof9N93bOEX+xj3GehzZXn+xkTUbPopi+WPqY
         KiTD+pwBJy6D9mCs+TE0+j5XWkz+YKkGGwCGISwwKkDD+INpyDvh4mdYPTjJa1RYfFkR
         O1hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861267; x=1798466067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
        b=KWGvpC9Nu4CKaf1CmNLw8s8rrIudnWzcYXYb5hS73phxa4mxrSQl7f9FJF7pnc/FFi
         hkQ235+dz52gahP4MN5crfk1Df3W9rbFtPXvrDgnNu3uiErg9kCfPAgWeKmRExRKLlHg
         MZQCYvSmEJlJZ2TnnHv5ad2GWTJMD/C2zaNO3Q4LxT/tjD405PoNefY9XUO2aaB/KXYr
         kjtkMOHA1ANCm/1OhT6LDgTww9ik7DkjvDg+iTfxBH+RJG35gZ8LIY+lctngJT5fNWlk
         KRrPu+hkXw/mtqfNk3Jltu1urULvG/tlbnXMpZ4MdWlLgjZBk6B81bI6bJxnlJl3YEhz
         MJIA==
X-Forwarded-Encrypted: i=1; AL+hErEwkf8Sit3ZRIO3hLHijkYm/eyB460TeT/Awahp9mfgdPFs6gzCN4pIsiOfRHIrBhbYDpZJSxYJMcbS@vger.kernel.org
X-Gm-Message-State: AB4q+uF12xN+gWWQWwZlFMyjOavMxS+qHKXv0czRoaQUnTFImqkbnsL2
	Pd5N9DG75gOXOnyxIvRMTAJUCoDgqGPcJg5P4n1c/Q2aVzWDSOIQhSWHdledZGuhvzhP2nKBSaL
	SMD/7Aq2AF7HI6jyoGtvd7x1IrJEt+Ddl/L9BzkNYRFCJh0mZgeOAvuJ/WGbh4Eb9
X-Gm-Gg: AZFdTZc+tlmGRP8l9dNBG07OtmS6PrnkgTiZJz8ROAB230nDC/oms6V2GszoAcJ8xNy
	WndsfPlhatkjNeFsfwFe4L7nCluIbAfZsFSmGpVO/BV3p7Ojoo9tUKiWNWKFTWbM4LCNsTCDAy6
	lwBmKD13jB0sBtAvlJd9Kfk4vmQwNLtJOBhVlbFq/aoiREM2aKb6NBPIrQD0mYK8purBXssi16+
	e09na8yylntrdrrR7U3r7/w55Uv0SrFupP3V/1ujmtRIE5ADLlbKNpgX8JAE6imRaJT5Hsbc9uF
	nBMrnFQVqjE96AIcjEF6BKCDoz6Qok192g1IQMliJGLCKuoopbBP5+Oi2o1zO9Se7KpLWO3QO7I
	8YNmw4LvJ8VXFOeIeYZI9EasHNYKaajnrz6V/1tPvnmyQGJ3bz8vUVm3zNQzLWB6y6n31WSg0C5
	BNzJ0rYw==
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1658275e0c.2.1797861267102;
        Mon, 21 Dec 2026 05:54:27 -0800 (PST)
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1658252e0c.2.1797861266679;
        Mon, 21 Dec 2026 05:54:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca67esm174012066b.26.2026.12.21.05.54.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:54:25 -0800 (PST)
Message-ID: <0813f42d-5cd9-4e30-9216-dc5765da00ef@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:54:21 +0100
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
 <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX/0cUVgUwcenc
 p6HmhMikPJ5fhA828p9CGADJ5imbrm4xrcVSs02ydrU91LRIYmauCpKcAlnzCnNEPHmIAaaTFF9
 5Z1D/bgUUZe1cxB9SStrtKKVxFJ5Z3A=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b292f94 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=6H0WHjuAAAAA:8 a=h8cxa7mbKYcinOmVvBwA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: C3lQzdygkuHDwjzLPs5ek9uPkysgbCCo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX/Z8omqnBU2KW
 b+J5oZhRRHIuGsk9PCerVy9WzSCkuYNsobkoFf09YGpBVmSnB6w95uMOKZttE7MG7OCuGo/TYJR
 SYUHuisgyc4LkxrCFXU+P6KPzXj/Y5rQ6M+TZDhhXacnuUiWpLxd3PNAl8KQtaRqKyCfhMsyp28
 k5oe15Yxf+cEtn2uheGgBqN7nCJO4ejGWL9d67KTwnTUkSSU1W2rKSnzp6ojJQW3hcU74wWXJoi
 zTiqwnncsKWo/L1tdLmzo3KP13h1ORrruAIc3Ui2+LEzNcT/vyjSnKFMbxbB1fgtZr3cxs/3+Ut
 fOhL8ZOdZLD5Zh8O64RJyMgtQ8xe1ktlE+UmYcTlxg1nO05pxyxZFiUK5sHb9CCLqxFtkO5udIg
 ZZSYLMlDlDEn+EAfVLbnZ6Mv6l6jOFoSNGZ9l8U0yc8iLuyXjFr8pUyg2SR0AlrxH9DOCxUv+Ji
 VBfxSk95AnSQRScARgQ==
X-Proofpoint-ORIG-GUID: C3lQzdygkuHDwjzLPs5ek9uPkysgbCCo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

On 12/21/26 2:03 PM, Luca Weiss wrote:
> On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
>> On 12/21/26 1:32 PM, Luca Weiss wrote:
>>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>>>>> function 2).
>>>>>
>>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>>> ---
>>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>>  1 file changed, 10 insertions(+)
>>>>>
>>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> index 565752af2204..b846af3f5ec3 100644
>>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>>  			status = "disabled";
>>>>>  		};
>>>>>  
>>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>>> +			compatible = "qcom,spmi-clkdiv";
>>>>> +			reg = <0x5e00>;
>>>>> +			#clock-cells = <1>;
>>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>>>> +			clock-names = "xo";
>>>>
>>>> I think we can skip the -names here in bindings
>>>>
>>>>> +			qcom,num-clkdivs = <1>;
>>>>
>>>> This should be a hardware fact (# of instances of this block)
>>>
>>> Are you suggesting to update the bindings and driver? Both are a
>>> requirement by bindings+driver currently.
>>
>> We can surely drop the -names requirement (as it doesn't impact
>> anyone) and use index-based lookup (since there's only one input
>> clk that's trivial)
>>
>> For the other property, it seems like there are no in-tree users
>> of this anyway, so perhaps we should just add another compatible
>> (pmk8350-spmi-clkdiv or what have you) and not require it there.
> 
> Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
> DIV_CLK2 0x5c00), I think it would even be reasonable to have two
> devicetree nodes for it, as it's probably just hardware copy-paste. And
> I'm guessing they're just completely indepent clocks with no need to
> manage two clocks from within the same driver.

Indeed it seems like an exact copy

> Or otherwise have it like the PMIC GPIO driver, a one-line compatible
> entry that defines the number of GPIOs on a given PMIC. We could have
> the same here.

I can't really decide here.. maybe it's 51/49 for separate nodes..
unless someone else has some meaningful argument

> Most PMICs seem to have DIV_CLK1 only also.

Yeah I was surprised to see that too

Konrad
