Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858236;
	b=SpcjCGuYHPBX7mzYwt35XJiWoLPr9JmAXysVxsdHdR8KX1HDX8Q0BITSNXeOCxutMs09
	 FJDAMsmqLSoJHaUR7K02uvRoWcoNwcdOxP+I7JtLQJaYG9roTau+U4E0Eb+cp+Kr7SP1N
	 JPbEZ7gtvsy23WyEQ2Qa2kzIekpe773quLKEQWk1eNLvLRBnRVdYps7JEhUPQv8N1vAPJ
	 0S9jw5lzo/w2YlW0+9B7rC7xD67z9m60INevRZ1j4B7pWG2BtY+ngrrzS4T55yqC8cwLI
	 EeXnteTlGk6bbgvHy1eaHUXeS8ttM0qnhhOm8BoywJMjxdRdhZYajfUdZJV0LTM4rsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
	b=Q/od28O8A5XxcqF6+eFDZBJ17k1GW1/RvU9dy2zDGtkyRG+drGbZ+VPxuQ6ouAyMUZRf
	 AJaQF1B3qEui0Js6AQJICG3EFrcU2hlGjrVSUNG9oCRDKT+Hz8KUf4kwpGbkiKAooYrYX
	 HLwg0ZT43FIwTc7dysIcneUvR7nTwTk9M5I4UXJr4XsHw2VXsErjf7D+cN/eFeF9xycu7
	 VvaBh7M8Z9HtFOi8L6R4P4XFetFnZK6sZhVDN9hz4pX+ic9WRvGdgI1wNa/503AgwlrQW
	 lyhGGU+BTYTa3ZfvRrBNoCpSCz3iZ/y7EarBNGwL+IbGJWNJlMDwUc5PYgoKfdxfVww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=JGX1FcY0;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443D7606A336
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443D7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=JGX1FcY0
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c599d98db65so245094966b.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797858235; x=1798463035; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
        b=JGX1FcY0yCXcE7HoJD4fpNZ8isLWS4WulpelSbA+mk2iX4UB/NMWSyWMGe5uALrvuw
         ovqmsgsKAvAly73we70wDaUOAlZXVYl9pSglRBz/MXKZBAsI3LojEgFsRU8fgr4mgks9
         s57apF+ixKSR0LqVs9KzBLi99tOjbiMnUiMKxtv/57HESnLGIOh9I1fU8Igb6x9T5uqg
         +8hvVo9Rf/dBuGj9HgVF5fmuhFJGK0JTDOMQ26MGLucaNMK8p7zgTpZGZWneLlCUkeKj
         bY8N7P/YyEB0dHEZjj86aN0MCVm25aA8rQPB3CpvpBeUZGE9xbY2BiOmPOUh4tR/tBXV
         y/Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858235; x=1798463035;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
        b=I1L7lHoGBLAgddu3cUhNx5ioimaZkJii3C7N728BVKWj5bxL2WL/IxR9hSWDbmTriD
         ib09qVzUi/MNhvzrQWS55tbd5qNThkWf1jtXd8es/pRXa3sqX3lNRV1yTzjCswWQHjgY
         3oKArlZVobLuoDyxfsZBjNswAEB4y3fqIntxw64SjUhRs5aWzgiY+zjlNYrVGn+n8SYS
         TH5aJ92sSHrRwaF8CsIK/wR9zkJNCfi49DhpkDt7EVw3yp1KkDmI1R5ibh+iUpE2GN5X
         gnoi2I//cK/Ks6uf++czFlxiB0SdBrlwe/Ydwi8JMo8PVjAkkwf7YMvVNkqDhCS8YRBS
         Vf1A==
X-Forwarded-Encrypted: i=1; AL+hErGWRLgxD8ctwh1PjrLRWlMhgeJ3fQ2MtASyWIQbQqFC1zu9xAKsjqX19Hj5C5VG3CWkY75S2YEF7KyR@vger.kernel.org
X-Gm-Message-State: AB4q+uE7FvppbYPgRX7fXFh/bhv4Fc+e+0aLwLG7mVhQHvz3v2m0j3UA
	RSAlfes6T53HwW/Qf0y0/bxb9NUDM+N1dtfAWNgQ6LARJZ0+aLIgY/h7c0iO6DTWhQc=
X-Gm-Gg: AZFdTZf88VhKJe4Vom9I2nVNOzCmbD2uE1UKEPmg173++cc3clswlQwEoTYolfTmqz5
	IF5ci59loQe0tpKLquULQUsMs1JIetUbConrWBm0WTjJGOWOYpCr2ChBV/gRusCssMpteiYdGYz
	uja3tzkUAEMY9TwD+sUI/xH6+m5Nng2wsxKNRK4gXSR3pUr5kHWjACQUh1YjsKTo87SXwNe/fxX
	mbK0iQtaFDsg8KcZtUB2Aul0b8OfkTvl6nGjXi/6yrCVnmdApmj7Tzcl/xkeGoWlCRd5/oTo2sg
	xMmyBSAFjdUI7idxj8CuhfzkcHAJlcPl7xvQ91Cix610CvWo4WWIfvquLlMKtoUrwhXt1JX0ne+
	m8T/pGHoNgenln52L08dHVoD/zWb9lKkGd4saP0Jwf4WZOClnba7RIKsdn0azWu+NY/pIWYSJp7
	BRMiODlCyHGPiUH7qCcODCChc0Z9ZZuXiHb5rlVvIuvwNkFYi2tCLCr2dAirTdjFcG2Nob0beyq
	bu1SK91DK8cXY+BGTh/YdGX9VF88T82Tq9Yr2yeXFg6KYNH4ypnAvAjwII0fFWQrbAMSEL3Y8kI
	cBT0A5WuOKaPD9dLi8/TufyD2rUc/xTwhkW9wXYxLJnB7hwx2pdyTh6KxPVIJqO3hz9tVp5kgdr
	b1y4aLknYQnlYWNVbdYI+
X-Received: by 2002:a17:906:4fc8:b0:c52:750d:881c with SMTP id a640c23a62f3a-c599c71927bmr403249866b.42.1797858234032;
        Mon, 21 Dec 2026 05:03:54 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3368sm170817966b.38.2026.12.21.05.03.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:03:53 -0800 (PST)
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
Date: Mon, 21 Dec 2026 14:03:53 +0100
Message-Id: <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Dmitry Baryshkov"
 <lumag@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>, "Robert
 Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
In-Reply-To: <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>

On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
> On 12/21/26 1:32 PM, Luca Weiss wrote:
>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (specia=
l
>>>> function 2).
>>>>
>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>> ---
>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>  1 file changed, 10 insertions(+)
>>>>
>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/d=
ts/qcom/pmk8350.dtsi
>>>> index 565752af2204..b846af3f5ec3 100644
>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>  			status =3D "disabled";
>>>>  		};
>>>> =20
>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>> +			compatible =3D "qcom,spmi-clkdiv";
>>>> +			reg =3D <0x5e00>;
>>>> +			#clock-cells =3D <1>;
>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>>> +			clock-names =3D "xo";
>>>
>>> I think we can skip the -names here in bindings
>>>
>>>> +			qcom,num-clkdivs =3D <1>;
>>>
>>> This should be a hardware fact (# of instances of this block)
>>=20
>> Are you suggesting to update the bindings and driver? Both are a
>> requirement by bindings+driver currently.
>
> We can surely drop the -names requirement (as it doesn't impact
> anyone) and use index-based lookup (since there's only one input
> clk that's trivial)
>
> For the other property, it seems like there are no in-tree users
> of this anyway, so perhaps we should just add another compatible
> (pmk8350-spmi-clkdiv or what have you) and not require it there.

Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
DIV_CLK2 0x5c00), I think it would even be reasonable to have two
devicetree nodes for it, as it's probably just hardware copy-paste. And
I'm guessing they're just completely indepent clocks with no need to
manage two clocks from within the same driver.

Or otherwise have it like the PMIC GPIO driver, a one-line compatible
entry that defines the number of GPIOs on a given PMIC. We could have
the same here.

Most PMICs seem to have DIV_CLK1 only also.

Regards
Luca

>
> We can then probably drop the generic compatible given it was
> never exercised.. Krzysztof?
>
> Konrad


