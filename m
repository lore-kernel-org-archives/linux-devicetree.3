Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591162;
	b=je8udoBAURi8nYun6xSlipo7riTIGzbdukjmTljkVx0/8awCpEKR6oVeBzRSwTeh4S2a
	 aHZOTfV+EpQlLqkT614h/juSdEPUfgfbSxmInn6RYCrDO8M/mpcFf2X5ccbxsGjcvfBo3
	 rVEfQtD3S9Ufram6Pk5kZHmiBbn2AjCQMbqH7h5UJD5U673ra/zz0Ebhe27Mkl80N0jFA
	 rKPgWvpiv/reJxMpOO+O4pUau8udjOKn+7suUjWH4MaOq1hWvDbqZ1DhC9uR3NYsg6J+B
	 jSwnCOYBQVYmIykjZ6qxF5JiXq6tW6mR/KFYNkaH45AK+IgjG6nf6O3NNMLYB0kEPbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=;
	b=s2R/UB0ayVV+ZnNKIsw9hg7sl2JtEN9Zq8G7m07RUAZsmvX6jAx3iUnlfmsjCZnpHoQj
	 cVlaHWEWhEmipqPQcoSZz4q9dvRfR3/DEIV6RsrlEf1Z02I2xRDOPE09db9HLthiTa0fC
	 GvIWiWXaYNClTMqSdtxKina7VF4k1Ss66rDHs1rlGDJUmgEQ6sZTd2Ot48l3nFOI9ogSk
	 lvxg4qGG00FcmQeVYzg0Yztv8J/BkVHlSmrqSZaSjzypQVqI8b5qVHOyNPmkfI4NYMOYQ
	 SFw0sUfuUa5rNy9YG/uuZPzzKI80BRzxfWe78xiEYhvhAfnML6VnhAUoT1lF4vIaa/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtxRyITO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUfHyUm6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D6E606A33D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D6E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtxRyITO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUfHyUm6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsmJ2852072
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:52:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=; b=DtxRyITOkood/ddh
	f3hcPYcMeqztUTguLvsVMYMS0BRveWWQPrjMRhvaOVtlCLlMBwrcvJnnuuvggdP/
	3doSuCOzl1LmDmaL4LcQTOqKpdMbmPl8ZcGXpvtTGR9lTFJOMCen68++qzOkpNr6
	jZIoYAAo5BzHP6AZUDR/VOl1ZfUUIFMxT+pMiNH7p3BPs/+lQcCq1Vy4/cZ4OfrC
	q2TrUc1GojE3L/6/NJ/Cyt+Aal92C4I9wI+3xytSGYV0JF8I2yTMzUdhkbJ4X+1y
	QCcI1tW5kMpOqLMotVruqDUxTTyH6bKynLF3yBBNxlksUb7yKhdrEkwXqu12achp
	VKIryA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb928m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:52:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94cb06009daso31726385a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591160; x=1798195960; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=;
        b=EUfHyUm6FfP9CO6ncex2Cp4O0A22yq+KYbkGeUplE7QbOYQWQZ/7TVhs7omhdCCH0Q
         ZEdLP/JiMrKGuXGNoX/08/O72R04cPU+ni0urLv7XbZk+TOWiLZJAf5kot2US4yx16F/
         biOeMjLWM7r3oO3kEuVjgmv2sxvQxFVHkIMlocBoESVh+AWtGeg5fO65r7k0SCeFEoCa
         gYO1umD0ym8B/tnABluCUy+5VYMfrSpEngotu/r1VyhifXD6NpMMLL1pnx4F8sDb7zp4
         WuHEwp41TPceEpfmYkR99Do7ovFDeGWvC/FjUNbvEzQFSIEywgW5C/BLIB6G0MxE5kxv
         d4UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591160; x=1798195960;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=;
        b=IkTrgQHL8hrX56FZY581fHjLTbmu4yG9J0sXZrsNCKyiEoEqKAdfz7Fuz/2KroYzrL
         ilHi/leU5zjZk4zaFrMFU+np4jkg2z3mRJZYF8TFHPId/IVsPZQNb2AssThlGCsu8tvz
         XUf4om/04JijnpLAzT5enpOu3PdxiTrFlGbV1kOBT1kawblr7W/q95jx1YazcH/joC4b
         Or2zTsWV+HAizzbvY/HJ14qkD4f+3jlhmSXNym4r1RkL1fqqdJ1+sbSxORTlNUAQv6Mq
         A88ofbKDH8beLuvaMxf/TkLwMDHuARfox+IE2YKCVF7XxbdrRBA03y8ItXR5oMqST0nl
         cOoQ==
X-Forwarded-Encrypted: i=1; AL+hErGBWvSZ5jBjS2lxl2MlpGrYeK+6lQk1nRVv2c6PDoRUZXD9TDzT0VHbyPB9/KDuT2v+Snli7z/DpMyP@vger.kernel.org
X-Gm-Message-State: AB4q+uHIbLBoamcins0s2SYGXhfFdd3nNYJK5eVO29DH8yhJY03MPQt0
	68L1c6Tq4YCer5te+kD/QE3nlnbLYTa905jmqyMmE1m2r1LaUD3pC047tN9GC5kC/DiOq26So8/
	vUwvqvu4ZxU/V1KxMH5KWAPkLIf03WLRSPBHS5B012a3tYzayHAMWeXurbmc8stzs
X-Gm-Gg: AZFdTZd4xLTPdTY2zo6nkGz6iSsIi1SgWCN+pFnqD53cnQia92kyWsT7bLCbWikbeyo
	Mbf3r7ALQ2Uq/5aL8OO0zLCjhF9X2Xsx/aAuD7/5ooSjswr9o09p51PhXMKty68V5e8SX9wcv5J
	viObbJOjRpreuwtr76omDIchIBOagCrVh+DEK1ArytMW49u4gikO7322RyaLovyf+ZsT522baro
	KoNxmU0w14VTmRzc6xy8SmKvihkJiVxyfDUCIvhvOuHYrNzyDiBaaRumgcDEmqE3q8N+juZzr3E
	b+XGdYWwjCnwD+8x8nVR9Je0klSOgqaPHajB0MsDMKCGoG93OsR+8GD/18oOS0trMoPBGNAjbyD
	zihV0Z44D65sV6q/9u/KDcaaeI97JrzO64Jyk1dG5OoX8dhtAOBKs+B2ZzFlSlmXrP4TgluSvYW
	YPtw0cYQ==
X-Received: by 2002:a05:620a:3ac7:b0:94a:7c46:8103 with SMTP id af79cd13be357-94f0f51742fmr712287685a.1.1797591159696;
        Fri, 18 Dec 2026 02:52:39 -0800 (PST)
X-Received: by 2002:a05:620a:3ac7:b0:94a:7c46:8103 with SMTP id af79cd13be357-94f0f51742fmr712284085a.1.1797591159046;
        Fri, 18 Dec 2026 02:52:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm5834966b.37.2026.12.18.02.52.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:52:38 -0800 (PST)
Message-ID: <adc67b12-b5e6-4cc4-9806-5e1858ce5c9c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:52:34 +0100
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
Subject: Re: [PATCH v3 1/4] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
 <20a95d24-d112-44bf-ac99-59d0eeb371b2@oss.qualcomm.com>
 <8a66536f-a74f-44aa-8bfd-8016cda9c403@oss.qualcomm.com>
 <051326f5-ad1a-47a9-bcab-b2a60a60e155@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <051326f5-ad1a-47a9-bcab-b2a60a60e155@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: JGA10OV1QWHz23dTZVfxX7N4ulylJTjR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX0ePeW+HFDUhu
 pL2lgyAOvG9V/FZnzROnSIcAA1j8RyRaGb8JDQnLYVBncpiFlnwXyH9wn9YgOIEldNlMtKCdzBI
 8pXWMu1S/NRVkF9ZiQ68yMUXretLa/w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX+CpnFBRaiTrP
 V46YaVEPaEgnroubeeLRexMyu/Bto/7qVCa8KvMDym9rHco2mY7nn1nZeRwIo91NjmC/H0D7M+o
 Vq30BeKkUqiXRrWVmvX/pLPQyeJaVqyhw2w9gIchJVsTci19IQrT4nNQTw6n+ZbTSWFk6Z40b/s
 1ICcj4KTjYKsFRAiOIUVPKHqMJH0wZ5NNYDDlQExpkJh93a7hv098naxsSQSi77aOV3Jn3mpH/9
 sgwvitodknGU3m4MmFrip+X9KJFoq4yhfOmEvPDAQWwuWtDemdT0/JUEpQ+pUlu0q1aw1T43355
 1W83mHuqOnBlHKm/Eyz1Bnjvh10WeBrSl9v96kqiyOrvQ6prK3VYJ9DadzlEzVqiqoI7M9Pgelt
 U0jfUmnIRO2SliAx5Ka7jHY/JTxmuka/Wkguq1+Y0jHxEFwjq0zR4K+JYkWvss/mil0UnzNk84D
 VICHKOBMXTFgE2I8CAw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b251078 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=4yrI1F8Dn4W57O4727QA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: JGA10OV1QWHz23dTZVfxX7N4ulylJTjR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

On 12/18/26 11:47 AM, Praveen Talari wrote:
> Hi
> 
> On 18-12-2026 14:16, Konrad Dybcio wrote:
>> On 12/18/26 5:59 AM, Praveen Talari wrote:
>>> Hi Dmitry,
>>>
>>> On 17-12-2026 23:00, Dmitry Baryshkov wrote:
>>>> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
>>>>
>>>>     Bluetooth: hci0: command 0xfc00 tx timeout
>>>>     Bluetooth: hci0: Reading QCA version information failed (-110)
>>>>
>>>> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
>>>>
>>>> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
>>>> considers the default state to be selected. Selecting it again on runtime
>>>> resume is a no-op, so the UART doesn't receive anything until the port
>>>> goes through a runtime suspend.
>>>>
>>>> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
>>>> platform") depended on uart_add_one_port() suspending the port before
>>>> registering the serdev device. This is no longer the case, as probe now
>>>> holds a runtime PM reference across that call.
>>>>
>>>> Select the sleep state, which has RX muxed to GPIO, before requesting the
>>>> IRQ. The following runtime resume then switches the pins to the default
>>>> state.
>>>>
>>>> Without a sleep state this would silently change nothing, so don't use the
>>>> wakeup IRQ on such platforms, warning about it instead.
>>>>
>>>> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
>>>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>>> ---
>>>>    drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
>>>>    1 file changed, 13 insertions(+)
>>>>
>>>> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
>>>> index 123d1395c7ce..6b476b0471e3 100644
>>>> --- a/drivers/tty/serial/qcom_geni_serial.c
>>>> +++ b/drivers/tty/serial/qcom_geni_serial.c
>>>> @@ -20,6 +20,7 @@
>>>>    #include <linux/module.h>
>>>>    #include <linux/of.h>
>>>>    #include <linux/panic_notifier.h>
>>>> +#include <linux/pinctrl/consumer.h>
>>>>    #include <linux/pm_opp.h>
>>>>    #include <linux/platform_device.h>
>>>>    #include <linux/pm_runtime.h>
>>>> @@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
>>>>        if (ret)
>>>>            goto error;
>>>>    +    if (port->wakeup_irq > 0 &&
>>>> +        of_property_match_string(pdev->dev.of_node, "pinctrl-names",
>>>> +                     PINCTRL_STATE_SLEEP) < 0) {
>>>> +        dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
>>> Even if pinctrl is not configured (is managed by firmware), the device can still
>>> register its IRQ as a wakeup source. Therefore, wakeup IRQ registration should not
>>> depend on the availability of a pinctrl sleep state.
>>>
>>> I suggest checking for PINCTRL_STATE_SLEEP before calling pinctrl_pm_select_sleep_state().
>>>
>>> if (of_property_match_string(pdev->dev.of_node,
>>>                               "pinctrl-names", PINCTRL_STATE_SLEEP) >= 0) {
>>>      ret = pinctrl_pm_select_sleep_state(&pdev->dev);
>>>      if (ret)
>>>          goto error;
>>> }
>> select_sleep_state() is inert when there's no pinctrl-N/names
> 
> Agreed. However, port->wakeup_irq is set to 0 when pinctrl-N/pinctrl-names
> 
> are absent. This is incorrect for SA8225P, where GPIOs are managed by firmware.

I think we can leave out the first added hunk and correctly error
out if there's no "sleep" state then

Konrad
