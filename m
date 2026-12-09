Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826382;
	b=jIPozetw2uQ2djWYxl9aCrIRhxOFyhlVDTD7fbNYwbTou4VFs9NSUD2KAzwIxdk3WheR
	 8Z6yn4pyxPhlK/8O4VQ4CuKK3liFu5cM5pjKkFU34+DZzaqsA/Ah+HAOYU0xPpx60Q/ne
	 ySz3Z7iH18PGP7zRfXg5SugmJuJVnV71lJ4anYuHH1X6S5WvTfItEVP4+Aq8OBVQCUBRJ
	 wX5uVZV+dgwVBmjvd72aN3QaFgJHKmWs0nKNA1l5LQwNk09psndPZyPK66MronlRklYaZ
	 CDYbcdT6gGvpiVVblx5lnGkCXNxFI4iFgm6cEU6DON37iccoKjqYs7402Z07nyU1ieQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uGdpJT6TgyakeUe+oO1ydTJdjSxC7h1o8uqf0umN4es=;
	b=uJMrOBki6JCxnhuU9lZJB9rbl6V1ooPe1O+Veam0JMkBY89sQ0YNNmfMLYikYtu0+I60
	 +lfTzwrGodU0+5w3udE3vfjGlL4jpvSnMenWkv7jMsbFbgC1ERvgdsFpb7EfXP7wJUjzq
	 bV9QNV2dBagBoCMDh2Sm19GvxiU7L8Ft52mJd0VWIJMgCAFtnXKdd9WNohvWdcEaKUjCr
	 NA4NWF07bufKRqRIH+/9u3+fUJZj8IhFa+ZxqsrtL5nFNVTo1MQ2IW71botznEuUlpobk
	 XHlM8JowJDMKKF9mHn7m6ZjWQFKbVMvvUS0bSdgsi8oXeLNqJWwjkuzT2qwOqagDjNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gf8v9YKz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZvHVgCR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF5A606A335
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF5A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gf8v9YKz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZvHVgCR
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMKdc2019614
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:26:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uGdpJT6TgyakeUe+oO1ydTJdjSxC7h1o8uqf0umN4es=; b=gf8v9YKzgOkN1cYq
	Up6y5ApNPXKYNaYfAiBUb5GnbzCbdnoAVB2/+5b0Jc7m+KHAQLMlpXc4qcAVXAb4
	waz/Gnao0wF90J4Gy7w4b2k0FyNf4ImbUKORrL3Au4NK3IQ/XqIq/7vOO21pJTnq
	HlIcAjWaYJILdnQ+Q93u2/FOgGwR2Y0kEifwATeC+U0UU9CZqrE88gt0aw+42+28
	Jn3o9SNT7Deld4R4PS1ADTPYV1S15jOMdOSazWSqcuS1Ozaki8PJm3Za4h3LxYzC
	UPDYUjYnPrNf9nEokwlZFhCt6PAkzzYTwcFs5gx2URD3PHYMw2wEKCaQs070wsK5
	8pUhsQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn80py-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:26:21 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0ac2d8225so7823285ad.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826380; x=1797431180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGdpJT6TgyakeUe+oO1ydTJdjSxC7h1o8uqf0umN4es=;
        b=IZvHVgCRuzaZ8jJniBB5L8xO10sYLFMFLkDSTBcpNJIv2WF4IVviUVZzdG8Y3MxT87
         JjodZehv1Yniny56sZjgXxiaPDhn9+86s97EAwL1+k64U/fUuP7iHsCI2GFOKxkcD8rA
         AGYD0Z7TozuDwjiChATL+NPlFfKhegGPmtO+LsLjCuzOLPlk1jP/tPjDlUQXbakWNMPT
         U66Txuw5rhqMGAiP7gWMD9M6a6DeDjehdsePJMT1DroCaitjZzAhBdC2sQXbC2BAaM2G
         DWBDSsXQjNKDyVOs/04v3ISwbMGgK/FF4nOK2z8OcaPReDz5CxIt+IgjdndXxNsA2/x3
         t5hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826380; x=1797431180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGdpJT6TgyakeUe+oO1ydTJdjSxC7h1o8uqf0umN4es=;
        b=WSlzPhx9uwJo1IlFivYvd1NWm1AN9LUhVfV+geaRIaWqVEa8Dw2YO9RNu2INbADnvN
         AevnqMa8C6WcrrZe3QsFUstqXe3JLzmIqKLNgRsKVR1Bc4Rvf8irnXPCu9wpi2+iZAm0
         FWIIXB6BO9KoZR3Pdf9pYZ3tb9osRBGkKEcirbKiThXNdRycD+UdHRU251yvRBnN6Q52
         wwiowu+5ej1rMuxbBwJUHDgrFQB8Xf9OUyV9iwq4bPzLKgsiWOrQLAsmu2i+42DXIkea
         V0X6b/EV0KCi4/6Ek8K+CpOyRjZyybcMK5gggbYLRW75grRZEabzqScGjz/wmCZHNpz2
         fBiQ==
X-Forwarded-Encrypted: i=1; AL+hErEUQ6KUsvExe5Y9wXm3498DLXAaO130uRtQ6i8JiPP3fkXXT+hVjTbos5NuwrWEzyreE6kcj6zTH6dH@vger.kernel.org
X-Gm-Message-State: AB4q+uHKo9fYux0IJBDOm2awWFwcHC1/GNOPCVMCLY8zcsqlIlCUpvaH
	vYNdv9HqadNRrhGVeDbxKy04hxFBCSkweVUIzJ3CmQSsR0t9DoBYYXh/y/vom7lATcdvO2QJO30
	FNUrQ1OF2Q3A5M63nP2pxMe0bzJxJ/pNCOp2m6nhWVrgVmvTkRVgfRewYHSEOLwwu
X-Gm-Gg: AZFdTZeRGfVdpB5oMhojkbWwIR6XoQc5lxwX3dgr0xRPHD5MZuqo1W8iDWKcKgnW8s2
	5UyctRlCyVivUfFcSap+K+Bh8DuQMTFxdi/NYpdHppaGMsbfL+bS7nXRb9+FApTReIZ3oxIsl/3
	8vuGlDfZ/QMTa/apvHk2bmaHgpUnuC0J6y4xZ1qjELa/tqCT5mp3RJzSvgPjy2PK6pyF6EuVAh1
	U+r0sptrKDf29pkCivcQ/AdEYVZhdfkoiI3EsmHoTbg7Dm4TKgccLPi0UErA0h9+LhAac4xtV7/
	pUpZ7Wqe7qc2TwZWAhBfTMqgD54AfaCB46M+ku/RJxRmb+xIwSPl+oY+Pj5lUtkv/zxqA1HxYVS
	/ZtLFCQcDYBJI7emIAVoqOaWYCi8dsaz8gARlRiHkm4E8URuEDjUzgla+95VnXz0szbd3yYWC+G
	aquiDm
X-Received: by 2002:a17:903:4590:b0:2ed:3057:4f79 with SMTP id d9443c01a7336-2f42c55eb59mr28632055ad.20.1796826379763;
        Wed, 09 Dec 2026 06:26:19 -0800 (PST)
X-Received: by 2002:a17:903:4590:b0:2ed:3057:4f79 with SMTP id d9443c01a7336-2f42c55eb59mr28631655ad.20.1796826379164;
        Wed, 09 Dec 2026 06:26:19 -0800 (PST)
Received: from [10.217.218.134] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f9584sm17348105ad.62.2026.12.09.06.26.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:26:18 -0800 (PST)
Message-ID: <29afe56a-8887-4f17-92e1-9c86529141aa@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 19:56:14 +0530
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
Subject: Re: [PATCH v5 03/11] usb: dwc3: qcom: Keep wakeup IRQ enable/disable
 balanced on failed resume
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Thinh.Nguyen@synopsys.com, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, krishna.kurapati@oss.qualcomm.com,
        peter.chen@oss.qualcomm.com, krzysztof.kozlowski@oss.qualcomm.com
References: <20261123104727.1539149-1-faisal.hassan@oss.qualcomm.com>
 <20261123104727.1539149-4-faisal.hassan@oss.qualcomm.com>
 <2026120322-refreeze-shortness-edf5@gregkh>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <2026120322-refreeze-shortness-edf5@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: rD0tBPKtTkokpMsctSwM_1LHhUfv4z4P
X-Proofpoint-ORIG-GUID: rD0tBPKtTkokpMsctSwM_1LHhUfv4z4P
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b19650d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1U5MBqgrOuqY4A2h5xsA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXx83Wd++O2ks+
 Il1yAOhxHGprF9Y1VTTVL84ry6K1YjUydsCTRTnhJ87FJodBbTJn2AuCmsngb3oVpdbm8EqRoIC
 6CPKUc2eD3lOU8I/awT7G49XO45xAI0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX60XXAqPmOTG7
 NmnreQ/wc2TwNGHVxwjCG+Pl9jTka/uSOXQ/6CXHzyBhWbOkiQyuJIFwviA3TJd3+8n62Nd9vba
 /QLZsmKlAqsE9NTjIwbmXyngD8XJ3IECJzI7MsRrQtxHL6cSZfZNrE+q3kpmF+U7O3v8SBWsva7
 fsTVWxS3rtm7rudS60dTuJxZRGf3iVW7RAPdVI6zRxZvkzb0iHHbNgl+u5Iv/53KsRCzs6Nb4HY
 trZLaiw4vb1KXxoC4XyxnEIk27kPUbNAp1AeAlA22SHpgR+SEKrnm97+rxNNwRWxhKSyecgmBY0
 PHLwVcJeHh/4PAz7Ub4xJytlorVqbY0sC1FTIq0zA7OpO1Rfs7HfkuFlAjm8ltE61xrI5MjByJZ
 3vOGmeYqOfoo3hcxIBZm0j8967TITby/YLNUAgHSCujEH18cmFhR29o78thTHHB0TO1PmsDs8r0
 nr5mpEIRv82xO5LBTlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

On 04-12-2026 02:46 am, Greg KH wrote:
> On Mon, Nov 23, 2026 at 04:17:18PM +0530, Faisal Hassan wrote:
>> dwc3_qcom_resume() disables the wakeup interrupts before enabling the
>> clocks. If clk_bulk_prepare_enable() fails, it returns with them
>> disabled. The next suspend returns early on is_suspended without
>> re-enabling them, and the next resume disables them again, so every
>> failed resume leaves the disable depth one level deeper and host-mode
>> wakeup is lost for good.
>>
>> Re-enabling them on the error path is not safe either: the
>> level-triggered ss_phy interrupt can stay asserted, and the handler
>> can't make progress while the controller is not resumed, so it would
>> fire continuously.
>>
>> Track whether the wakeup interrupts are armed and make enabling and
>> disabling them idempotent. A failed resume now leaves them disarmed and
>> balanced, and the next suspend arms them again.
>>
>> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
>> Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
>> Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
>> ---
>>   drivers/usb/dwc3/dwc3-qcom.c | 16 ++++++++++++++++
>>   1 file changed, 16 insertions(+)
> 
> This series fails to apply here on my usb-testing branch.  Can you
> rebase and resend after collecting the reviewed-by comments as well?
> 
> thanks,
> 
> greg k-h

Hi Greg,

Thanks for letting me know. I have rebased the series on usb-testing and
resent it as v6, with the Reviewed-by tags collected:

  
https://lore.kernel.org/all/20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com/

Thanks,
Faisal
