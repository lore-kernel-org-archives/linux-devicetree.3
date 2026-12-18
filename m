Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583600;
	b=48tXCYxBZ9ti0aVNaqOYX9VmSux9JSkH1nN2y7PV9QcnUSN0xHGKvBFbN6G4K3x4qjCh
	 BYUKTnoJWvEn7f1t1/oWaJMoxKKx2lMtSEJCTLWS4pOp6AGSRKTdef4vv7kYlumT8E3ar
	 xdAcscBM7APdifwcP7jlGIVvE8Apr4YvTSWFT2/euF1KMejpY9zXvN4Mjmfv3NGE7vgtw
	 tSGxupYAm+UiiG36MJLCrTfljeHSvvVHpaAQPWhI8tQYYOFuBvpUqRcetwzLXz0EHVH/3
	 JbndS9o7fabsY6OUpgDDMWvg7u6GPelvIexjmMRMmv19yfOsHmVUhofzQ8pIfvb59+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=meQYduZZjCe7wEQIwPsGUjttUIEV2s0/fpgkGbw0M/o=;
	b=EBOwKd0F98/+xwrSgPIofa4B4hiTgecOzsIRs20je73wRVW2jXBoHH3rX3ACs4cBiOs4
	 l1Q+eOna5kGNLoGoyc5Ml8SQHNIpCBWvOQyBX76U6xILcu+CJDBBBAfqvyRaLz9kdP0wE
	 hU7xUPZmrS+0WI8mDDGLE2rBCyX4JPYDBLsw5OKw4To2g9a+R22ykYE7qSv4u+c+kDi6o
	 XhXYgfo0VoXhyXtkUAwMirOKUpIpsUGHnlq8QgBkT3KSSqL5AkgfNLoVtpStpJRPw+dAe
	 HRTGvREt6IOi5Hx+m5ThwBI4j5PzMqBgAKrfjJBdHaxpeHS8j2fzJr83YDAnwQcMIYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ozBRqkWe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ccK7ytuA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1C960A2625
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA1C960A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ozBRqkWe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ccK7ytuA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q66Y479447
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:46:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	meQYduZZjCe7wEQIwPsGUjttUIEV2s0/fpgkGbw0M/o=; b=ozBRqkWeEnMHwsA1
	0aGQ6yxzX2lqgL7c8TEnlqVw1v9cAS8KS2eGZ5nd8+4MEofnmQBxzCLp7Z0VpReP
	iYtmxG7gbu4z9bqZKXdAQJz8iJ44ZlONJpSx3TPiVQTQQgPLl/TN1E1e0m2svdVz
	kWp8OXmFlF4yACgVT5mmxC76M2GtN3mc7BOty8me6hZy39brCvXqnuss0adNSxCm
	W3YzrRvkUbSXq9k21Yw6nxIrivaKrL/+2Oj8KrN0JtvmwH+BvL1FYhyFegtu0WYe
	2FFMYmnfPQ64qRPZD3OXt/55t8gvnIIPgzCOFDvs3qSRpbzbnMmJT7Ivz8wypY0e
	nNfrRg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hat4k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:46:38 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5360b8cf8f5so4033651cf.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583597; x=1798188397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meQYduZZjCe7wEQIwPsGUjttUIEV2s0/fpgkGbw0M/o=;
        b=ccK7ytuAg/n7U31Vooth7Hru4bCIrGNKzgJ59pfyU5vXXmGoVA0cZMX2Krt7q2NZkW
         UlCLjx3vP0NzONk5rTh3af3KXqEEwqUSgTorlUEpT2cMdECoHEyXph7SaishkjXeVpw0
         deWooij3niym6mHZ0x9f6p0hVPnylmIP8pe5PWcR4/fpB9bZVmrRm++VcsH53fPu+iSP
         22s/pfZ0GdRDbZan/KMo2l9BiTPJ3E7n32UYSFopvlCcAWOL2iW7N8eFKCFOvC6scxm/
         YeLVqrydzWKgjnX6vZZc8jhzM2MVq/WAGAGAtZlv+9q0GHIkc/2OCaxJmf3Cy1T89EGn
         HrEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583597; x=1798188397;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=meQYduZZjCe7wEQIwPsGUjttUIEV2s0/fpgkGbw0M/o=;
        b=ip599Ps512DmmvJj65ZnAaZ/mjmCTrRQZhfQ3ZjLpB2mWTnJNz9JKWSXwBtPQNfDBO
         uhfETF1gIveLrfUXYfyrd7GLC4HvMSrnBRvoPoHosll99aAIkWVY8qbMEDtw6trdk0+E
         Gt5/SuhPcEwEOjk2an+AtmkZRg2+3GXYVsjZppkTK5eN42tljDbDV9HCYExYXVnG4yJ4
         qKn3hGvzAwFELlhOhMC5Qv8hUFzOjBqTYKs5Xd+VfRzpgw2XduD7ar49FD7e7piZY5OR
         sQ0Ct/U4PbnxfVv2wHPYMKFlffv1F9P5zZVogj0fbxfzToylqMcI9fBcAMLGqU+D6ee0
         hVSQ==
X-Forwarded-Encrypted: i=1; AL+hErGyAmbn13FICf9U/g/xRhpQ9zwEYR12bGI4DlDYZs1FqhK3VRGGtDukW7k2hLurAk+6PoqEdlQ70Cb1@vger.kernel.org
X-Gm-Message-State: AB4q+uFm/erb/SbAFvxf90dAIa505YlCB+NcXIp5K9FXDR+QrxJPw9QA
	o3qFNqYfcyLMO9U7qdQlEL1iP9+zN4L0HqiSaEGLfTYd/vOgEgDQF8DSfFl8/ygPSxTdgRcl9Mb
	+fl2mJr5uNU3h2jmrCarx46q2iWsIt54ng/bx8YBoMsx1TwsBabFm6UPyiwac+2QE
X-Gm-Gg: AZFdTZeoyRfkJAlnRejzd0Sm8hI1mARHG0AEOAAesD/aDz3A2vC5T/PHICtAUjNRyH4
	DGmE/r3QwwhQMkL6QZK1yzVUk8zwYOGyzcXZnyZqZrTTo9ogwBlriuVnjE2ctjfwzfmMLyCy9K1
	MC908a+FlH9a4NZ1f9IOyaIt6+fbgWhRJAwiuM5WxWBkOAw9A+JBn0zgMPs+d4Rqk9RZAZqCcn1
	oK0PevYTYYgYcKc40Jppkme7aY6SsZzOOcTZ8k8ngipFLXoXuL3oc5+K7hbYHrp3S4XcKjatiMQ
	CaHgFe3jZDDEDWe6xfo+HFDQPHPDeRtHgQGNHxyJrw1RDZ6xNAYC3HffYCRjlVOVIJrJjY2om6F
	orAnizRH2UwMxYmY9L+cPSvZGqQpwJbfI/SCHuTh+LTOyghboQ7mrz4KPsb4HoAT7k37C1+x6pY
	pehlCJEg==
X-Received: by 2002:a05:622a:ea0a:10b0:55d:3123:cc62 with SMTP id d75a77b69052e-5605085ff11mr73150481cf.1.1797583596956;
        Fri, 18 Dec 2026 00:46:36 -0800 (PST)
X-Received: by 2002:a05:622a:ea0a:10b0:55d:3123:cc62 with SMTP id d75a77b69052e-5605085ff11mr73150071cf.1.1797583596417;
        Fri, 18 Dec 2026 00:46:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c1cf8386sm34362166b.60.2026.12.18.00.46.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 00:46:35 -0800 (PST)
Message-ID: <8a66536f-a74f-44aa-8bfd-8016cda9c403@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:46:32 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20a95d24-d112-44bf-ac99-59d0eeb371b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX7xw8hJo5jKKQ
 hk1m7xaUkRupmmc8a79J/BmKPtGqEkMg3p7mvK9+lJDsMrwQinDLu2hlrnxXk2MYmyVXbJcr4Wk
 j9qgcS08L0uRaBEbkiPETLuH6ywUqy34QpxNBk1Mbu9Z+A+P88frnWo2bC9YExjcqWp6E58Ehy7
 6vNvo6r8OtQk4j0LUkDU/bVjAhH2empieI4MloXBkc3BwC7FRJpTa11UHMtTCLD0vWwpcyHxhgF
 7+lyo9nkAa1MHZPAHRHPO78muL2pZ5MZ+jhUOpN8q8PIGAI5XIgWKgBdfeZrTmHe2cpNK7EQkKP
 N9zL+acRmww2I/1yskfJNcOUZul/SqyPPwZ7Oznaj2xZW0IxtnI5pC9CUiCGVrrGDrNGTkWV1fz
 owOpv2DcxLIlfxXYQ4MY2W8FbrdNkxzlnBWXyRDa709Wyj7JnKNsuwp49t0ACHW+yQa5TEMUjJT
 nwFWLw1+6Hf3+C8Yj+w==
X-Proofpoint-ORIG-GUID: 9_vyByTo04XHZ8HhsOJy27AmDHVYoy22
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24f2ee cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=hmnSizhBLX7zFj-9Xz4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX4fssh+yeEonw
 R0T8l1QaIssOVMT+WPcfHjSCCvfq6RDF6Zri/l098/cBzg5wtv5DktWhGCXhKLc/V/gXf2rU6sz
 moz/JXMWnnKaCKbfw3nh37U4NxciCLM=
X-Proofpoint-GUID: 9_vyByTo04XHZ8HhsOJy27AmDHVYoy22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180034

On 12/18/26 5:59 AM, Praveen Talari wrote:
> Hi Dmitry,
> 
> On 17-12-2026 23:00, Dmitry Baryshkov wrote:
>> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
>>
>>    Bluetooth: hci0: command 0xfc00 tx timeout
>>    Bluetooth: hci0: Reading QCA version information failed (-110)
>>
>> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
>>
>> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
>> considers the default state to be selected. Selecting it again on runtime
>> resume is a no-op, so the UART doesn't receive anything until the port
>> goes through a runtime suspend.
>>
>> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
>> platform") depended on uart_add_one_port() suspending the port before
>> registering the serdev device. This is no longer the case, as probe now
>> holds a runtime PM reference across that call.
>>
>> Select the sleep state, which has RX muxed to GPIO, before requesting the
>> IRQ. The following runtime resume then switches the pins to the default
>> state.
>>
>> Without a sleep state this would silently change nothing, so don't use the
>> wakeup IRQ on such platforms, warning about it instead.
>>
>> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> ---
>>   drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
>>   1 file changed, 13 insertions(+)
>>
>> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
>> index 123d1395c7ce..6b476b0471e3 100644
>> --- a/drivers/tty/serial/qcom_geni_serial.c
>> +++ b/drivers/tty/serial/qcom_geni_serial.c
>> @@ -20,6 +20,7 @@
>>   #include <linux/module.h>
>>   #include <linux/of.h>
>>   #include <linux/panic_notifier.h>
>> +#include <linux/pinctrl/consumer.h>
>>   #include <linux/pm_opp.h>
>>   #include <linux/platform_device.h>
>>   #include <linux/pm_runtime.h>
>> @@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
>>       if (ret)
>>           goto error;
>>   +    if (port->wakeup_irq > 0 &&
>> +        of_property_match_string(pdev->dev.of_node, "pinctrl-names",
>> +                     PINCTRL_STATE_SLEEP) < 0) {
>> +        dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
> Even if pinctrl is not configured (is managed by firmware), the device can still
> register its IRQ as a wakeup source. Therefore, wakeup IRQ registration should not
> depend on the availability of a pinctrl sleep state.
> 
> I suggest checking for PINCTRL_STATE_SLEEP before calling pinctrl_pm_select_sleep_state().
> 
> if (of_property_match_string(pdev->dev.of_node,
>                              "pinctrl-names", PINCTRL_STATE_SLEEP) >= 0) {
>     ret = pinctrl_pm_select_sleep_state(&pdev->dev);
>     if (ret)
>         goto error;
> }

select_sleep_state() is inert when there's no pinctrl-N/names

Where this would fail is on platforms where a "default" state is
defined, but "sleep" isn't

Konrad
