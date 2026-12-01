Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135871;
	b=Ri2GtIHckcVtCSPygS+MJHO4+zS6bX5yB37nNUt35jlUdfo0bOW9yZzYIBEoOQze9rLb
	 oWgI4FL/UbFmJ5JaLgM+Y+XR2yUohtrBSM6IgXEnp3D644Jn2Pc3wP+GXH3ktPYeC/hja
	 uAjtBZU+J5dv2nctcK2YDDUAM01JjkjCHKaRmXQJ+rsAojKSPhER+6IroLs1ejFgwv4lu
	 8k6H332TxDp7MEVHfTHQve+9s/g352r/RcSLk/q1XtUHXH8siqSHpufa0znQMeVhY1yYs
	 +6DE7HohLnI8IiYBBEGgri5GKu7QT+lgebajToAwj5JudglShe2xeANDCm6vUQ6bQEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=SPRyGQhJDioqT3fJDNnmiUausCoPUutFhyAp41afscM=;
	b=NXQiQgDfdeiP5LKTmVcCL1ajL8QucRzj9lGizwaNWvOtA60WMXIStlQ9225ICU9ex+d7
	 3Nl5G980IdDkcQJ3aMCtvaE9HwAlkEwJFTQPB9PqiBPvkM0Bq8KkpsjNCcJ8kA5srkI6F
	 28ID/j2dnWuY/FwqTdfKUI7ZdU3/ewnGjvwGsrW6czf4zZH0ayJIyOOLiBDmwVnVNY/xb
	 anmFGzGmKKUi9KOzcuMKlixTlva8OHq8ZdECwxwqr26KBRzFyn2csB3QZCgHAPNbKWl+F
	 2sEmnfPSEygsqtCmTBTRQUR7NAkU9NeucaPQYgItBQMP1we3fRrqnaLXXEyEKHzPtmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="W9F2fw/Y";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF49606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=W9F2fw/Y
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d427836e9so1560805166b.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796135869; x=1796740669; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SPRyGQhJDioqT3fJDNnmiUausCoPUutFhyAp41afscM=;
        b=W9F2fw/YUpAytyKCRFChl3JqdfhJHleiGTwIutl+YiDMtgpE3jKUQHR2EkiTkIRJCS
         E7UAkZQ1x8TxNCoJ/1FlaOJgsiFE1RXUne1XYdyf088zgHwZbpL9CAGdxEX5gZuqxcOT
         HIlXq9ILViGig5Eiamqiumt9ftb0+0hKS1qFUYeQiarH9A29/Uh6KCM7fUxLek38I4GD
         vmaD50L2dr+F3q2202XGk2Ro8QM4FYO7/aS4ydwv0dgnDZyI4ZbExvoAyF9oUsDek6jV
         ZRJZUIQO9mnZTpraLsvsCc44X+E07WqOyKTVa6jGOjCucFgiYFp8S6oJtxm/PwMOIFfq
         01JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135869; x=1796740669;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SPRyGQhJDioqT3fJDNnmiUausCoPUutFhyAp41afscM=;
        b=UCWbEs9eut3WoaiA3PEHjrZGNOusmJIqcDF0+cT+WYslUbTMHVZJWMLUBZQ7B7G6df
         810pbRe4V36G8k0ubB+Um/6PEyTJuUPIqYm8h2lhUmx/lmUCjBU2TdnYzuUTpEth57v7
         b+4flSEEqteLNMkFgH46wEENLwfOYkNjjF2FLHmPHI1YiXpXaBcdKAQvil06tcYkDAbT
         I+VBbcaxJLz27IQrAxzlnvLr6ELH06gn3LpbJ94H5WUyW6r7cHRl33SHnuCVexKyQLB1
         bIfiaOaHWsn3k26wqrpxsGxnGSj3+zWxIh7i03X+fHZcwLB7qCMtCBsBs8vzd+6Qpzjl
         s7Bg==
X-Forwarded-Encrypted: i=1; AL+hErG1qAfPAUhH1H7VwpxB4O7sxuF15spb6a2LkkGDg7WNCuxWQLQ5AFPNWTRTTShGxPEFXbrUFSHlMT94@vger.kernel.org
X-Gm-Message-State: APuU4Z9C2PGALosiUxL/pTGlreH3vGqByLOPZ33M9LTUaucbfjaFmS3l
	vKDa/DnJzzw1cSxptegSqJv97UZZiDQXyHiPWba9d5THfX3HDVcw0syWAdNv07Vf3AA=
X-Gm-Gg: AZFdTZfav8qu9HsIlKd/Nrnst6spmlhyWQrHaWqEC3736F+SZ9i8YU7o9Ql2efRjGfq
	NjYsDMnopz3JIUSj/N1VRe3zGMsOtcFgn5QLV5puWvGQGwRUDKW05cKqlPqc9/fwhdMraddHuIq
	9wAEtd5sR6Wyrm2LPRLzAtqW0NPYcsXJ8L4gi+RdOc0PKkqOwR9ybZmvTWrnNe6kqdxB5Eaajyj
	gHzsQ7wEtR7+oMVaDGldgx1UZF2dtC5USmsJIREJL/x1O7eBPSyTRIYWnfmkI40XA3YPQ8mqaO4
	m8KB/iZFBcIaBurUU/jqLkcTpewn9keB9TB1XRsuWpULHFTOS9az4KGnGI7mcSrRxjoASumFRye
	KNZbSINFxJAU+qPLf5dQUM103DojoWasWKKnCOcYKLy4NjnaCvHI7mHCdw7Hzthg6eFWQiNmVyB
	kHoza7twVguZDj7lmHeslnE+elpiA6fb5w09zhMdItQodnkuje0Gxk4B3TO3nZs7KEtmOXJ57y+
	rLbpv7FA8j4Hh7C5LBLnXScHiqtG8XbS7Fx9pPqDF1jfHSUgG1VBJeEm0sN86dn3FJEtTn748HA
	K6YXOFgKs7+6bAb7JNsdIwUyN8ZWpvRkiyJCFSCczg4/5NJIVtNu16t+JfKBDY7OxZgfMncAeQ=
	=
X-Received: by 2002:a17:907:1c81:b0:c3f:7e8:235d with SMTP id a640c23a62f3a-c513a4b0ca4mr2943642166b.5.1796135869139;
        Tue, 01 Dec 2026 06:37:49 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1262657666b.11.2026.12.01.06.37.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:37:48 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:37:48 +0100
Message-Id: <DN9H0YWRWU0L.2838IJMQAII3J@fairphone.com>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Vladimir Zapolskiy" <vladimir.zapolskiy@linaro.org>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Bjorn Andersson" <andersson@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Abel Vesa"
 <abelvesa@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
 <76e8da6b-5df1-4464-b831-eee5b7e13068@linaro.org>
In-Reply-To: <76e8da6b-5df1-4464-b831-eee5b7e13068@linaro.org>

On Tue Dec 1, 2026 at 3:11 PM CET, Vladimir Zapolskiy wrote:
> Hi Luca.
>
> On 12/1/26 13:09, Luca Weiss wrote:
>> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
>> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
>>=20
>> Fix this situation by swapping the clocks around to match.
>>=20
>> Found by manual code review. Since in the current camss driver both
>> clocks get the same rate set, I don't expect any changes in behavior.
>>=20
>> Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree no=
de")
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>> Not tested on a device.
>> ---
>>   arch/arm64/boot/dts/qcom/sm8650.dtsi | 10 +++++-----
>>   1 file changed, 5 insertions(+), 5 deletions(-)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/=
qcom/sm8650.dtsi
>> index 86fbb0fd6472..bb771c95c3bc 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
>> @@ -5492,16 +5492,16 @@ camss: isp@acb6000 {
>>   				 <&camcc CAM_CC_CSID_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY0_CLK>,
>>   				 <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
>> -				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY1_CLK>,
>> -				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
>> +				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY2_CLK>,
>> -				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
>> +				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY3_CLK>,
>> -				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
>> +				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY4_CLK>,
>> -				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
>> +				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY5_CLK>,
>> +				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
>>   				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
>>   				 <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,
>>=20
>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
>
> Thank you for finding and fixing it. Fortunately both clocks are
> enabled/disabled together, and the issue has no impact in runtime,
> anyway it has to be fixed, and also the example in the dt binding
> docs: Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml

Sure, I will also update the binding example!

Regards
Luca
