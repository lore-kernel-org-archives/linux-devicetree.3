Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607602;
	b=YrRsgkw39P3352KWMNawJ+PLJVYs0k4+gYjMWl6eW4w8/H3MHhXH/+3+ywA6g+jwlrU9
	 BZ6llShlzXFZttauXDXETzP9fTmelv40m1RtKt9t/1mtCrYUH51XTbbcchzBZyejqa+rL
	 jzzArOPYMtuDU/NRF8FTntGLjPwq35lX8QNOT8hBfXhvrXsCLoF8CuiLjUDKKsGOcf2ng
	 dITkkYOzIY0gvBDrvtEEsLA0aCM2fS+D0NumEcHlAv5daMohvEBvvLwUgGLLLqqGyWF6S
	 8SQDD7l7Dqb2EI6onVC66Rc0xSW0iWB6jNhpsBELGb9idHNY4nhm15VEdPvwfRb7klw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=0xuW1fZzmhf1fj/VTO+3kpkkQSPJ0+EgcKAm4fFQyFM=;
	b=S+veBj0vqpF/2LAwTOdhQZsh5W0QTThr4VyCrLHSK8Ru8ym2hyPINRDKivR+/Sacp7+8
	 cgsvN+W80ZeRkztrY6luqoUACpw0hlY+/k2Onl7AG0yyXr2crPIu/gHzONVxuzgMeb10S
	 AkkpA8e+9Qx6d13ZAq06to3XUZO1QPAG6XD5sYKf3JlZ+h1u421mjgAz+NsnpS+EbLRCu
	 fSB4xGORTLOilSauULL5YQGFYJiIndfOs/qMPtg5VsMzyJAIOQvMKSnMJPMRqsdanCZTQ
	 HAwlcWc9pvENS1GczHL4hxcxX2raBVvyNpa8sN5KXrMn1MsMT2FXQEvXErgb2rgXY8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=AwhxnQup;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C59606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C59606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=AwhxnQup
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so2321571a12.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797607600; x=1798212400; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0xuW1fZzmhf1fj/VTO+3kpkkQSPJ0+EgcKAm4fFQyFM=;
        b=AwhxnQupcC5nigCUtuvI2/c/Q8Ae+g8UHJrhS4Ak1QVu3cbpWpdUmATRYJ2Z8JWl1m
         TGUMGiPPYWYAlVhSsWboL7JbRxv5Ocn7VfK7SJZIs5Xfy0m/JzLOZQvYqE8sAoNBRq/i
         IWte8zglRRSGkWof0RIa590tYsdGc9LwQgcObCPw8YuW/hzI3N7Qg+drSJr3dfBffzYD
         fblPQwnYVRH2i6tC/CaRBPVk14vua7MOpHSQgFLsFWffZTj/FfSp95aUilXPEoMQlUjF
         DhIrSJPL51LMpNnvy3AXSXVRHArmyKZBqesdGlfbdyfC8rtKhVVFDeA2+dpEEi35ytBy
         UCog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607600; x=1798212400;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xuW1fZzmhf1fj/VTO+3kpkkQSPJ0+EgcKAm4fFQyFM=;
        b=QYObtjvCvF64b+jfypx1SeB2cInZher+jtlVTOe4+ISpKAeCr3OHlJUJBVkt/AVOPR
         jOVezyrJ9OZcL1jltk5gXP17K3CYxtnwD6bK6NLEIiSOmuSo1nd5ZeLdJouNS5YsgF3F
         Mxha90xq1WI9Q9a9/yM3heCkffs+ij0dyYICLUrIJPtAMVm3SxdW8nkMxt+SFYObDZ8T
         6qpve+Ttn80+bSRwFaFO0Uw4jh/QiPZKx4oOnDA4fddbVrW9yj9z7en3LTYCXyWDHeov
         nC7q1alY6ipMTHMUYa6DiGGPpTG44htYZqL8pp/4BgQrn/peGhmy3VWv25DBeI6WUiKx
         EmSQ==
X-Forwarded-Encrypted: i=1; AL+hErEHgCDFrH7ZWwJSy/Wx2L7W3sPN2GpRehulE3LE0HeV8fjrpX7ST1IHSgmrSwzZPEexeMyU4hU3Garm@vger.kernel.org
X-Gm-Message-State: AB4q+uHzt0BxT0x4SPV+9J16BW84m4ufK3nfWg3HHIyWLtW5qoriFNd2
	m5hkIC72SZyC6qlC0vM07MOAkjizliS/xy3SJ1bTFsLcM3+C2ugAqlwOUuhfXx5kMg==
X-Gm-Gg: AZFdTZciCpOzmo4hMXHqkKXLPRJ3On4kRQTdoejnSVbYkjwoPqd/TTdO9p3PLf7EhjV
	7JWAYVU5IZAyXMeYfL2/km/Sllmjo/P/GeWnPF78+XSifxkbqagqBgLZywkzvMtJ5HqPpWUfEtd
	rbP5yHiFd71VtwKaep8EIabOSZIvsR+swQQDPY0A+5X2Ie6X57cH8CWp7ivsQSffXDumHiKQUNq
	WCfkXSJ7+aJsSXBPZor+FmfebHRfpvuRG6oiP+Fkc22MkSRzF/EucmMVtSQDKMP6mO/N8ZOZqX9
	1ru1CHaW29DKt0R7gIktgOW+OTy4s6mt+gkxFyPPMh3h2qAVOZou4eKaPqoxX/681cbGbFRMxxq
	6GcISDN2dzDf7+gmgERxDub2QPnQjWxlPeu1I7FRkA9N9pfDrTaEhdytpJE4yukXWlRtV9B6+JM
	HyUc90bOk705De8Hd9oahDHOLaXneAXVfwiK0pbn+93cTqHHeKir6y87t3mcIaKahtTEH/UmCls
	AwsIogZzvRP1nR2uRLckqCRJo/r2l+h2L/CqyXxQfoLZoVsiYpp3ylg5tEyZssnZZ1rOuVD9yAm
	nrww5nCFpWgEJ5+YWoFI/Cib6VcDVNacVedlfo6I6UHpY/OmESVyYxD002iz2l5ag3PdP7ITnKq
	KFNSGbA==
X-Received: by 2002:a05:6402:3553:b0:6ba:583e:8ca6 with SMTP id 4fb4d7f45d1cf-6cb3557c5b0mr3485070a12.30.1797607599893;
        Fri, 18 Dec 2026 07:26:39 -0800 (PST)
Received: from localhost ([2001:1b81:8ef:a200:250f:209f:fdf4:5c77])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e7asm3959797a12.7.2026.12.18.07.26.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:26:39 -0800 (PST)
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
Date: Fri, 18 Dec 2026 16:26:37 +0100
Message-Id: <DNNYPM2C13TX.3E0XCQFPD1H5A@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Po-Yu Chuang" <ratbert@faraday-tech.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <81851d45-b24d-4931-9d3f-b8a64665235b@lunn.ch>
In-Reply-To: <81851d45-b24d-4931-9d3f-b8a64665235b@lunn.ch>

On Fri Dec 18, 2026 at 11:01 AM CET, Andrew Lunn wrote:
>> +    ethernet@c0005000 {
>> +        compatible =3D "hpe,gxp-umac";
>> +        reg =3D <0xc0005000 0x100>;
>> +        interrupts =3D <11>;
>> +        resets =3D <&gxp_rst 7>;
>> +        nvmem-cells =3D <&mac1>;
>> +        nvmem-cell-names =3D "mac-address";
>> +        use-ncsi;
>
> Shouldn't there be a fixed-link node here?

Yep, will add it.

>
> 	Andrew=09

