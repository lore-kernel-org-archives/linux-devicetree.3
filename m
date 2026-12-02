Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209781;
	b=EiWiiX077pGwpfWm7nuBLK9zkwTNi9QAI3uUzd+NNGCO6ObVpQrA4jajC5Ia9WhE57DX
	 iFfJ7NCeqPxmDy7srbrYaWHzegBSjAW0szVdCEoF2iC9ECaUKGy1nuCnWOF6gvuR5ssz6
	 IyeYtmjg8viAMBo9qTLX38xMV/5TvzKb7jUdK2pJo+Xbam74I5m/vn7vabpYvb07II5cD
	 0ggNljsHkw/k+R4AdyN0yu1SAinUaGGEL3JgA53MtfUsM2aCxtysM0AlrP7vb7HOl5Lc6
	 bhdbkXGaehegNkUYq4nNHTUvDr6MYx3jeJKusNFowGzMro56nRXS8cHORPvV7gZtJZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209781;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TTSqAIlDeQ9nS5CDmJ5WoGJ0tVx9+R1LpWGxYu/S5CM=;
	b=Xmrj21Jc3dmqHiQRCny0AYLgRaUMua6IUcnxoEOJVNIJc3IsFLoKIam8wVoEusXpCOyY
	 d0NWxR8uy8kSHNU3CqpvGhW+NxQ/HgYsFcWRs7BiD9QUmoA3jg+4VwfH3nRpFvUu75mRc
	 uUq6+cVZy89h7SjpD0GlC0q142uSl6swzFqFvT3C4IykJ0SIXL2vJM+8BRoVwBk7VfEQj
	 2k0yjEgwIZimrTWwNZzEq+HmpwM6jnVkGbslJ32+yJvRNdlCcJu0TxRp91NvcbXvnCd8G
	 9df+pvi9zTVBsT7raJxK7KpMHCgg0BPCd8Ccz5UsA/zLDUW2zwWTJJ8XfU2DVVI4qSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYTRC8fl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=anOJ2dml;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7063C606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7063C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYTRC8fl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=anOJ2dml
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2dRs848593
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:09:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TTSqAIlDeQ9nS5CDmJ5WoGJ0tVx9+R1LpWGxYu/S5CM=; b=BYTRC8flkP0nm/Wr
	NjKYd+E7zrfq7UJgCC7Tf4NeJUO0yUYlH07zHSmL3sMG5fxtXM45kgygHUCJIzgO
	on9IWwsdIaYy9sZmZ9TNQNRIoZmeKSUooUD/udtsE3KWKX3RXRdeYJNfYxMI60lh
	4RvpyMKlKWKTMkNQ2RSXv/LxUmxI49+XcB8h+xgEd9m/lLfnzVNfhC8wjXrkJTmH
	7dAsQydrRbR1XHQkoNUAWlLfSVqmB6nh4K+bYW7yWztFw715s2yNCez9AayWuMZr
	8JiV96cPQmVhfOCtUnIr+WUdZ9kLb8hQ3lWLymX1pJUv3O6lPsL7RbDAg4di89KK
	NQOV5g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj430146-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:09:39 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so17453245a91.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209779; x=1796814579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TTSqAIlDeQ9nS5CDmJ5WoGJ0tVx9+R1LpWGxYu/S5CM=;
        b=anOJ2dmlyPw/HBhxkdZ9TObhGdqkODx2ecjsWu53QOh95NgXjSn/iqLwSVO2hZ/DYZ
         M1s57ZaUmtttxht3AyAcW4xmJmX8xY+Rp5JVQ4EmSYY1LFL1RF4mtUGxlsvjekphNJPe
         f2vtbsKhboXMTYKfJGY8hAze/isiNwYStqFWFfblVvwAOK+R8dKKzEd70wxgBnO+UrG1
         a68ZyYRz4QfFXiXy9bokQHj6yEXVqfNz/Nrd/OJB3TOtXqSsGWGsFTOfqlm7R8EkdEBX
         +Fal4cMePGY2I2LOIwtT1UN2UT91OIk+YgVzRPLGVdGsBXB6zUpNtB8uk4gIwcORDMBW
         /Zvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209779; x=1796814579;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TTSqAIlDeQ9nS5CDmJ5WoGJ0tVx9+R1LpWGxYu/S5CM=;
        b=p2QPkjkc2rT0cbK2lRu1IcgU6g4783Fqh3xx4gCpgQ181AT2rkScXuD4VKFtDI7zDW
         bCKLZiB5oYl9K9m5vkOMRaD+fxePwz78G6Ij7hlTW+Fz9Az6DUolCgBVSFuKgzgrY/pw
         Xriky6Ujk9X6yOe6aJKGqPDij+TUdoCDRS6rSZdaKkaqu4WB+BtwTqDSy0L7C171+0bK
         8Voyg6psEC7ztlBPZ0NmrpsRJIlmpRN3+bgFUh4UVozG89lABfTymGz3vAM1CCZjYkCQ
         OcfyjD7hNUwPPDbWlPl6nFPqhKNHSYmfxoQyXVn58ib9Bsf0JoCqXc+atQ8TNYI4pEI2
         LmZA==
X-Forwarded-Encrypted: i=1; AL+hErHKAeF9slZgllLlhKG8JFCRVzwiXSR/0fbRZxvRXrmhPK4MjDEv8Ucwm3Nm09RjKyKtm83AHaZGvZ75@vger.kernel.org
X-Gm-Message-State: APuU4Z8FKhWwzdtpZc/VtjnyDKkFy4dL+Wr8IjeSd9yc6p83XaZa3b3P
	FBYQJ9nHcBkGmqA1wtkAKds//lg15+EQgsjnraS3F6kKov9Zw9OvIixN1BQe0ZRwurE11kb2ZBg
	cjrpLBMW6XF6gCvaWFTID+lx0FEmYMueO644nsSv9KUibDVHgU8ZXpkBddw710zmX
X-Gm-Gg: AZFdTZcvZlukEIrrJxtUqFqorgJmKtGZZrtg6BY1R5rJRnV6B/RTPiQAoFwgybJTiFU
	2Xvyj6Ch0nLZ8kvdcxH6OPF8u7LneSNdSQEg+mPIhOIwWwS2Y+NS3TVu6gSeDb6OoAGsCsKJ+fz
	kfFqikrZbZx0ynANnaAj494KwJRXVdxyHDvYm2HTAJIsKycTLgJgkFVSolVQomxJeZ/1sNRkRbJ
	9YmThRgqf6j7pRKrZzq6o/Xr4tm8FvL/XXv2ZXrC1OgPlL+m9OrJfK/kmSPuYeZMQj+9ladKnSi
	wo9EwDPIIFk+minf4ltotI4CtTHdvrUmsWSLZf/KSTeWsnhYigZLUWe6nukziwtFFL0ko3rtMUq
	bsNrJJEMtcBAArYV5dO94WCOFk6ragsCQEroAjFB+BwprKHeta6uEqA7N9zIGayNGpdhkbBLY7V
	rB2R3bjptIthvsF6j+ojrULOoqx0ciZxKPTk7fB9wtbdlE
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id 98e67ed59e1d1-3b41c7e0d55mr36939562a91.6.1796209778818;
        Wed, 02 Dec 2026 03:09:38 -0800 (PST)
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id 98e67ed59e1d1-3b41c7e0d55mr36939536a91.6.1796209778366;
        Wed, 02 Dec 2026 03:09:38 -0800 (PST)
Received: from ?IPV6:2403:6200:8872:d30d:549f:f7e8:96c0:3605? ([2403:6200:8872:d30d:549f:f7e8:96c0:3605])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4efb59622sm18981031a91.4.2026.12.02.03.09.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:09:37 -0800 (PST)
Message-ID: <cb6212b0-e2fa-4cbf-a487-77a6f3826722@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:09:32 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: eliza-evk: Add DSI2HDMI bridge and HDMI
 output
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
References: <20261201081953.140894-2-krzysztof.kozlowski@oss.qualcomm.com>
 <de6d5c02-7bfe-4e87-8ab6-5354272e4148@oss.qualcomm.com>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <de6d5c02-7bfe-4e87-8ab6-5354272e4148@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX1Uwc6Dv7/0nc
 MIkserY6W2Uc7eOTO5DoGQCszE9ESZ9CEWMW8Y7TfYFfGxworU2me+mgkDsYVQSr+0FONmTkqgM
 jQhyQDZLT1RXMZzZ7VSiB9Oa6OsQpfvzmtClLJfND3Qbckvmry0HnfK989iJ98dN1MBwxJIe8Eu
 aTKt4lIru/yLFaKNILZDKfdIVfS4i2JiBnwTZyz/KfEx9s2OJDI0GkcVjq6wALAZOvdeiVM5TbO
 Qc0n7Cz9ykCJIdHOG+g6K+bI6vk8ookgO1+J5HnvZ3IGloPdt8KmfqYzRyo909gfhA2g2Rl6mEi
 C4j3k3GQq3gQzQjmu2UwcCfS2U9Z4DiSkNYbuGrxv34co/IeAEKxQAnhdDueYwIYQwvagbofexJ
 7DlmiFkzLfXiKqHRRLszNi6YKCkReZUvViRwuciUT0dZweOzoN8oK/FqGVsk4RsfLjLcOw/qygf
 ReNKuCq9XXdyzLkvpqg==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b0ffc73 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Mom_v4Tc7fsMEQkI6EgA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfXxUOkBeoCb/4E
 hyatFRcbTp3UuOiJP3Nx8D8cL28zXqISkkSKWjIPQGQY6R3Soa4U6cYE07OoLxjmWitm7Arh9az
 KHgAyG9cdtRVjRRBj/n6Xv/dE//khk4=
X-Proofpoint-GUID: 4rwSIJyJvNaNK7MR4k7875MiaZ29_dSI
X-Proofpoint-ORIG-GUID: 4rwSIJyJvNaNK7MR4k7875MiaZ29_dSI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020044

On 01/12/2026 14:33, Konrad Dybcio wrote:
> On 12/1/26 9:19 AM, Krzysztof Kozlowski wrote:
>> Add the DSI2HDMI bridge and HDMI output for Eliza EVK board. Note that
>> DSI2HDMI is an hat, which could be missing in some setups, and it also
>> requires matching TZ firmware (meta) configuring the GENIQUP8 to I2C
>> mode.
> 
> Should this be a mezzanine dtbo?

Honestly, don't know. The board has addons, so in-theory yes, but in
practice I could not find any documentation showing some choices of
different variants.

I propose to have it as in DTS till the first need of mezzanine appears.

> 
>> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>>
>> ---
> 
> [...]
> 
> 
>> +	hdmi-0-connector {
> 
> Is there more than one?

Yes, there is native HDMI, which I sent some time ago as RFC. I will
respin it, but I hope to get some confirmation of testing platform first.

> 
> [...]
> 
>> +&mdss_dsi0_phy {
>> +	vdds-supply = <&vreg_l2b>;
>> +
>> +	status = "okay";
>> +};
>> +
>> +
>>  &lpass_vamacro {
> 
> Stray \n

ack

> 
> 
>>  	pinctrl-0 = <&dmic01_default>, <&dmic23_default>,
>>  		    <&dmic45_default>, <&dmic67_default>;
>> @@ -323,6 +409,21 @@ right_spkr: speaker@0,1 {
>>  };
>>  
>>  &tlmm {
>> +	lt9611_default: lt9611-state {
>> +		irq-pins {
>> +			pins = "gpio13";
>> +			function = "gpio";
>> +			bias-disable;
>> +		};
>> +
>> +		rst-pins {
>> +			pins = "gpio16";
>> +			function = "gpio";
>> +
>> +			output-high;
> 
> Stray \n above, but I'd rather you drop output-high since it's probably
> unnecessary anyway

ack

> 
> 
>> +		};
>> +	};
>> +
>>  	sd_cd: sd-cd-state {
>>  		pins = "gpio58";
>>  		function = "gpio";
>> @@ -342,6 +443,32 @@ spkr_2_sd_n_active: spkr-2-sd-n-active-state {
>>  		drive-strength = <16>;
>>  		bias-disable;
>>  	};
>> +
>> +	usb_dp_sw_active: usb-dp-sw-active-state {
>> +		pins = "gpio177", "gpio178";
>> +		function = "gpio";
>> +		drive-strength = <8>;
>> +		bias-disable;
>> +		output-high;
> 
> And likewise this this and the below hardcoded outputs
> 
> Konrad


Best regards,
Krzysztof
