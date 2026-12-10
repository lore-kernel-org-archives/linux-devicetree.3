Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897748;
	b=OiUx1W97tLowYIjO74nzCZx5C99vu/7q+jPoU8KhxLqlzn38J0egRiWr/2cK1AolATPf
	 OpsrFkRKXLhTeTbYki7HKb01konXl6O7TILZ7UEEpNzd1CG3qJugpEBJW7HERcSv3TZXc
	 WJZJUZXDMj0Y7szvKwYvMZE/EqfaGq3SLI8baDesqOe0P6OHZ/EvW3t33vU0ZTorZJeRa
	 p6DJ4HzIZOEqgLptG4H3D/Vb11K0LBxl8Xou/bwXv836p2oJiDIQMb/y9Le2VhSmNtv96
	 AItNI02VHOzss0haB/QBOPhqZQzmcXSBWNsRsWXYESNRV2xoLsAIGzNFCNeuP9KFuXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mJ4QfA2zUDMdf4M15FFQwPs4+6tx7rCErhamQJ64C9A=;
	b=siG5Snl2DJXnF6kXNDp/EzcBY/Oy/qmCjLdItL/ffe3byhJatoxHndJwc0koVkOG4QgB
	 EhX1Gj0A2mxkHUoz3Ja8yOIZ9iC5DiqLMrhR9H2gDthyxK3X0yWWG0UhMZ4E6SG61QBHJ
	 aCw0WRc688KrfkbgWuWWcUEP/vP+YWR+d8wbccq+xIWYpXAeYZBuAXQyFEbdU/Zz2pbgT
	 0EKpPvetQuv8t0BQNr0Zusd+x5KsAWVyLf/ZMHjfZtI6vKD4skGabHmot4f2zcqbn8fYK
	 CVG8flsO5UHtmF/4qxvYZ+2HRF7fCIeXqk9BSf5gP3IEq4dkklCPe9jpwGJxcxUsZ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jnSe9WI9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ShsTrdLN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18614606A682
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18614606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jnSe9WI9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ShsTrdLN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6ocER2749104
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:15:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mJ4QfA2zUDMdf4M15FFQwPs4+6tx7rCErhamQJ64C9A=; b=jnSe9WI9QpyAh4ut
	6iZdPT67sc8a6to8Sv8H3aRjyixT6p0t5bPPmdWbIObmkT9cILhcvDQpIrdHYLg4
	i+NTuoEpCiNIP19xqsnBhkI9RXJHl5r+quIC3CkOR8t77de5lLQoWKMCcai6SQau
	ghC8gpWnSQVws5slnQsBGdQpV1B0rfaEqzFlSJZ0VtJD0syv8YZO8fwUaAqcBpNQ
	Mvcj1frHAkniufWpCQxZ5+D0YRpDRIv59hHnw0VG/7f1xln7E9xh8D1bNPm2MA6Z
	ZqkuTcXjhG7xV/sb90SJYUQuWbXW0wrjCrB6XvZ06waEzAmsuH7lQTkcmTd5i7Ei
	UB/v9Q==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbq03-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:15:47 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce14038fce3so1336562a12.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796897747; x=1797502547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJ4QfA2zUDMdf4M15FFQwPs4+6tx7rCErhamQJ64C9A=;
        b=ShsTrdLNhPMMsDGdpGTeTYPwGJn20W0QtDHqxX0jqw29rDztT0hZ/rHjrm2YlpDobj
         gkToHE7UcSIKLSeSvb1IPmrZk1uVEk7ffVKYziqVXxb+1Rdj2aCaDvggEJJwdb5CohmJ
         8Z6OhjUZ+vG1uzWi3EdAmI4bbNWUQ40wpjCoH1XGXYXYj/xGyVF2/LdLTDpGNmM+fSRl
         y5ZcE5j8wAvmobULTWUtAPe/3o7Y810kJRCbDi5hNganN6TDtQSusPs4vPuHMyiErRRG
         c8jRC8YLPKALfydXhPv1zJwmFwsCfNtPdjFNPAzVyeEgWOdiaVRBKjcppvhhvu5iagJl
         YhAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897747; x=1797502547;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJ4QfA2zUDMdf4M15FFQwPs4+6tx7rCErhamQJ64C9A=;
        b=VBuc2mvbL4oyXM+/Jx65EyInE+4F1WlWuCxIxNbAkrezsacujes37u1CFlW/xdPFNX
         kFzgIrFCgogBIMAWDf3If8Zo0gjzgdx4KRilCHqN5JMj4Zk0qY4MtTFeXw7GF0Glbw85
         GlXcItZh9/mHu+hovmvSVo+dwUZKMHqDb7a1fEWf4Ftmj2R1AwlnFND8bJlXHFXyLo+O
         8h3cHj0swlFci0avAqdVuhqjmF+ywQ+mfRd2nqX5Nag+BzuoRIG92DnCZaSDnrQgHcy3
         1sOyKDP/q7toCgsJAwViXsZhEIZYehu51CY7R7TbGIwbCQTzMTOzQ6VBSO0aNlUZuGVd
         qWkg==
X-Forwarded-Encrypted: i=1; AL+hErEa2N5LbZOV7+m18fXtNP6I97zKwMvaoOj7pgXwjZ5816dZhVyPnsi6fKOCr1dDrJ9xDAQCrJTAsWBa@vger.kernel.org
X-Gm-Message-State: APuU4Z+DevUudopKRcB35LXDyVzfHcPuzF4bnEM58T8zyyEky+VID58J
	H72sdwup4TOvZkyWvft7Zy5dNOlHpeNkBz44NJ5NmRptIb76T9916JGdkXM+ZWYXMCvigU1bMBR
	qdoUHU0ZMdErDpcY/QL8/JzBP1k9MfjeQz1Vtthedn5YBgEQw2O/DvWhR94I970/U
X-Gm-Gg: AZFdTZfbOXIw+QvlmKRn/+fh2sa6o3fwyWfJudNKZaWnWkIwy7Oc/N9ebKvLt53/Dvi
	RlJgjCcWTbmqW9REe0LvfxNoiqNpj521ZsIkTU7KE3zqgaFu3Ht3pOr+d013VFiK8p8Vh7tX0U8
	aRsoAZiTbiQqyNtxPm4+V1LJTzqk1u2Tq3qEVQZWK76EA9RYc1d3ppOezbzaf2oqPwwjAiFhlCl
	xk1ul67J8bepSNhAISqpKQHNVor187VP+URXFo2lDfQajYe1qqv2lE/sr+QomG2EpN9ZDoPxFdm
	pkTQwHHnCwor0eo0NxMgI5FNS2JtaHXC23EpSpK5uZ8Gt+dEbgflhkMW+TMt74t/eNUhY9YOg7W
	TrWAjcT5Vw1jcsD02+PjD+dgvuHr4BimoSMrUI/QHmAhr7vyRM/EAYUbUWYmWrUqcDnVgPxPZyk
	iW
X-Received: by 2002:a05:6a21:7991:b0:41e:20c0:9dad with SMTP id adf61e73a8af0-41e20d0262dmr1034711637.47.1796897746509;
        Thu, 10 Dec 2026 02:15:46 -0800 (PST)
X-Received: by 2002:a05:6a21:7991:b0:41e:20c0:9dad with SMTP id adf61e73a8af0-41e20d0262dmr1034683637.47.1796897746051;
        Thu, 10 Dec 2026 02:15:46 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746e7242sm3336857a12.9.2026.12.10.02.15.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:15:45 -0800 (PST)
Message-ID: <3a71fa8b-93a3-48d1-87aa-8549ff441bdb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:45:40 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: kaanapali-mtp: Add S5KJN5 camera
 enablement to base dts
To: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
References: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
 <34c67dc0-597a-46ff-a323-f5e3c4399916@oss.qualcomm.com>
 <5cdc8f7c-47b4-491e-ac4c-937619588e0d@oss.qualcomm.com>
 <1ccb4a63-2f6b-4061-920f-5a487a1204a9@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <1ccb4a63-2f6b-4061-920f-5a487a1204a9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfX8yOop/uhp0LF
 iElhGtomAOuK33ancWofkdM7zZE/In9jYvEPhx0Q/KDNG3TKJSzGR565gz7GhPIWGadqaCXIwO/
 i6trBS7UwHtm0eiegm4qMSoWChENpuo=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a7bd3 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=mZYBD9t_keiX5yo2uYgA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: 1jjdOtIxDwqZwLjs4_WwgcHmZ4Awo76S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfX9t+vxr6MvVj7
 XjLdEjDv0pa1twTS881m+Jc2vejU/JkIaJe6MorRmS2aZ2PzJZ/c56qwnonVujwSKGWr5fk5fn7
 vp22IRS8vBaJiU1j529u8pkOwheF1aYNd1jUkMszYu0vI7z0OgRsp4LZvV4EV6a0RhC5y+fZIQt
 FRjPiXeSK7UANnfGyxnpaZk4oA23xpIHG6bsRg6K15f8QHMXcSHCY7w5eLVepUra1dxU/oRpcEc
 aAjSufFb7D4OFmq5OEnTH/AgccJgcCeBvR8173kDprkpTB05YAknEgBR5gB7KVwLIjREzlhGZVJ
 3h2W9GzDFd/KE9Bzvk7N81OEspqa1n7ra+kxV5EnEH6wfKwyPQEdqyNzGDB5EvnOggePu4bgPZ8
 Q6sgrTOOmpetjTkKwVq9BCYsP9Req6yrns77PC71ryCYO2sFPJ5COl2xpNY84yAYr2sZlSxxH3Q
 f84nhB9GOT+H7alFeTg==
X-Proofpoint-ORIG-GUID: 1jjdOtIxDwqZwLjs4_WwgcHmZ4Awo76S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100040



On 09-12-2026 13:09, Hangxiang Ma wrote:
> On 12/9/2026 3:08 PM, Nihal Kumar Gupta wrote:
>>
>>
>> On 09-12-2026 12:15, Nihal Kumar Gupta wrote:
>>> On 09-12-2026 11:22, Wenmeng Liu wrote:
>>>> Add the S5KJN5 image sensor enablement nodes directly to
>>>> kaanapali-mtp.dts. The sensor is controlled over the QUP I2C bus
>>>> (i2c9, QUPv3 SE9) as wired by default on the Kaanapali MTP board,
>>>> and connected to CSIPHY2 in four lane mode.
>>>>
>>>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>>>> ---
>>> I agree. We should have enabled default QuP I2C in the first place instead of overlay.
>>>
>>
>> If JN5 must be enabled in the base MTP DTS over QUP I2C, should the
>> CCI overlay be removed instead? Why would users rework the board for
>> CCI when the sensor already works over the default QUP I2C wiring?
>> Hi Nihal,
> 
> I'd prefer to keep the CCI overlay as it is. The two setups don't conflict. The overlay doesn't affect JN5 over QUP I2C in the base DTS, and we still need it to validate the CCI bus. We also plan to add more CCI-specific features that QUP I2C can't support. Vijay is working on that now and he can clarify this for you.
> 
> Camera daughter cards also vary a lot. The overlay gives users another way to match their hardware, and that's part of what this series is meant to do.

Sure. Thanks for clarifying.

-- 
Regards,
Nihal Kumar Gupta

