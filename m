Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427347;
	b=Ku/xmPAxafnGq1zO/7VtZ4yGY2zTCN5p/6oY+Fq48ZINJNpfrFakYTEDXRADEKd3JSJ0
	 7vGvLHpHgcacYYDaVo8M8nl6kuYBFz1o6XnCDCXJuzbQT6KU4d73WyptYEMOvuEifL7PM
	 lktOjbkc8N7In9gDRfBtP/zp285pK1az/mMwghvCNT3g7Vf0J/wRJgCdkzQaVyVARQc8M
	 DTNFBAMjR7ukkFgsMJ7J0OSlzulB464PuJ5whIzkIp//3HQAe1XBCMgfIK1+mJlrqeqCL
	 AO6Uu1MPo0uln5+uKF45ZsoZOFgldnF6ojZ1BSx3NuFuAOT2JOrOUYnKLzEt7MdM6Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=NevzDyBRPn8pQSLtGE9Zegskh+j6HrFXuJRJev1DOt4=;
	b=KU+LRVfY2FFN2rCpV/QkP89heWaBkKHJdFoQOHgQvEcUpVNIBV/v3F19l3+X/ISzOotA
	 EruJepsYm1Yv8aFvsfrbJ7YHuAtgunO15VCNS+GpV59xb0sTvvfcczW+eInDzX+uHQsqi
	 YQbjoJFA2ccjCotQk15HGTNCHIwESK3Cdui//39QgUKtosLsjy25gLByweeCt+ABTi8FA
	 2p16L1jMuQeByfEGwB7o91Z2+VUJeLKpFfQx3LrsP6Qo+pzvu1/qEzyS2WEEGokS+uDjA
	 QcEOQ1GJnMYssz94Q/jYiA61j0GXvmAH3woMutMJZm0tbba0aGXmRInF6WE6PC10zWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="Ant/SXEM";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3015D606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3015D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Ant/SXEM
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eb32d2d94bso191515f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797427345; x=1798032145; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NevzDyBRPn8pQSLtGE9Zegskh+j6HrFXuJRJev1DOt4=;
        b=Ant/SXEMAqO/O82pEF07Eqhw6O7megXFpdJe3s0KWKlPGjKXD+nWEn8FZj825+t3ua
         +TnjOu4h5Ig98NmC8VzVOvCpdFmY0M07w+pHMDMAK73adN6O60tmCOgH9vh26PFfnnzL
         xxCJMqmh3RE/6jEFQA+2TkCZJfIozxhjtYMopnU6Au22+oHXtmlwaioK1QDyR7D52qJc
         QETgPz7j0I3hEz4wMIpZp2pNQAG2j4GyDbpZqZ+5kugBEskwPQ60qgN6GO2JM3lhHqIv
         Y2P1xhEpnlBVSrTYps2NJMJ9qcS+HVzqe0Pw+TrZ3aPONjTQZcZFNxSci9Qn5PS9vJtr
         dHnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427345; x=1798032145;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NevzDyBRPn8pQSLtGE9Zegskh+j6HrFXuJRJev1DOt4=;
        b=Prl2fe87mIK4Pxn31gh4FbI/lLYHSBmkxVBuItKFmIDoCbLILE1+2rRpLChTNApslS
         i89P7ivrVJasHoseafokZDhhpBSy0lgwDbjbEApWB9k2GId1WIf8zsnl3H+Dxysq7zMz
         BPbvFIa72MsKDfDfUqjYjtTz4umZUgptyZ4eSLUENZZ83s5vdC9YFb9dsS2+3mPe3P1P
         LqZ93uaAxmczoo+1XHrjycJS7o9q4U4ob7DLjcxNvWAzMwu9uk0vbz+4Aaa9twqNeoGy
         eFWgiL/2uvvzhYHCXtRtgzBUSWz+lQxXGVlluOfLEBoKZkkZS4QyHuXqIepNEUcYH5jw
         cyyw==
X-Forwarded-Encrypted: i=1; AL+hErEVdFDUVox41p18giuvuN6GvbJc/wRaLF+JpWjXwUpG3VLHL0C06GDBvee8ZqJ4wXVtEnw55XMYVeKZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGY9fU+H2mFAdz+fhetrpkapWfDHsyaO1doiNvpFnpB4VoUMd74
	0qmyrQI7DY9gDD73T4g5CvFfxyruKQukryKU/UHSc+srL/fC7xxGnzwNAlM5pt86lw==
X-Gm-Gg: AZFdTZeIlOGggjGs5UuuRxMiHBwMXatah+dJJjN1qmAjRX7EDrr+lXIaoggoknIcECR
	etus4NHn+HoUaY5NsDqQtTBUMKDJNm04xrKuWNdX20hxc6cQ8r/adGkw3YdrutZkG3LFf6GkOL3
	4sC1iXQPwx9tZxMo+/VSP0oEdPakfX3YLUkFdDDtZCKf9ygRdVf76mh1RlkEWcsBkdR2/SuX9Ws
	vNPtTtMLLidDduEJBSzwhasjsKvUj+ug1Fr/phMxQa0VJRbIwwgTFawPr14sNTKO5MW5K4UKXgK
	Bnx56kIjEVczTaJQuXES/WOdfK5N9APrRoxj5VaJSb3hmw+Yjk+bcW0UOG/Rnxs/QtwDNWLz7J2
	baITMsNLgnJbM/KyJuNXqNxsHmx/XPd8f/qUQ8qRPwmLTPVp5Vg8XfKrF6KQnx8teAxYnsy4IK4
	C27CbI+g13oSyY6NeL1tXkD1bEOlWA8+zl2YXe0vYcwyK+9qd0Tu4RYdYFlp7KI9F0NOqhbtLBf
	Hu6RYpEmnf9165+5DSnUGteSzchyQNa+9j+ylcQndWl+YM8lVRX1tOw66G7KYSThFH4gX09jsl9
	rqDxNMaTwHlbHC+YM42bGok1vNU1keJzTEMIgKb7bggh64U8+DYoaWXgZh+11mYP1+r8i2aadLk
	8
X-Received: by 2002:a05:6000:2012:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4ea5cbc9d14mr4535939f8f.51.1797427343149;
        Wed, 16 Dec 2026 05:22:23 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm5590360f8f.11.2026.12.16.05.22.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:22:22 -0800 (PST)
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
Date: Wed, 16 Dec 2026 14:22:20 +0100
Message-Id: <DNM6TD3O8Z9N.MAY03BYWQNPX@9elements.com>
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>, "Andrew Lunn"
 <andrew@lunn.ch>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Marcello Sylvester Bauer" <marcello.bauer@9elements.com>, "Russell King"
 <linux@armlinux.org.uk>, "Tan Siewert" <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, "Georg Hackel" <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v3 4/5] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-4-8197af91cffb@9elements.com>
 <69183c0a-f326-4f94-ac74-5a91af0f4985@bootlin.com>
 <e8f0db77-a7ea-4282-8b98-4b8864be90ce@lunn.ch>
 <f5d14265-6f39-4fee-b2dc-29af6575fa70@bootlin.com>
In-Reply-To: <f5d14265-6f39-4fee-b2dc-29af6575fa70@bootlin.com>

On Wed Dec 16, 2026 at 9:13 AM CET, Maxime Chevallier wrote:
>
>
> On 12/15/26 20:23, Andrew Lunn wrote:
>>>> +	if (!umac->use_ncsi) {
>>>> +		err =3D phylink_of_phy_connect(umac->phylink,
>>>> +					     umac->pdev->dev.of_node, 0);
>>>> +		if (err)
>>>> +			goto cleanup;
>>>> +		phylink_start(umac->phylink);
>>>> +		return 0;
>>>> +	}
>>>> +
>>>> +	netif_carrier_on(ndev);
>>>
>>> If you use phylink, let phylink handle the carrier state, you
>>> should only call that in the non-phylink state.
>>=20
>> I fell over this as well. But take a second look:
>>=20
>> !umac->use_ncsi
>>=20
>> If we are not using NCSI, we are using phylink. And that block ends
>> with a return.
>
> Ah I missed the return statement indeed :(
>
>>=20
>> So if you hit the netif_carrier_on(), it is NCSI, not phylink.
>>=20
>> Thinking about this again, it might be simpler if the NCSI case used a
>> fixed-link. You then would not need to special case it, phylink can
>> handle both and carrier management.
>
> That would simplify the code quite indeed

Alright, will make it fixed-link.

>
> Maxime
>
>>        Andrew

Best,
Michal
