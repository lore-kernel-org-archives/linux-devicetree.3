Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953801;
	b=URI+T7Xi0Ha5Ht9aKxqU+D7BCFOUStr+9477RXEQ4la9A3wwiAX0tDpdFm9wUy+4TmPU
	 rhwMKAofNYidz7fdNh/fmJnqYDW5PSyk8UpabwOQPtmyIw6wxjfeYsSmAtzo13Ws0ucG+
	 dc29f+K0K1auEUShsMdozl3ag/FpNeGhrp7037dw7PODbAkfq0rqiiNFZ1pXArUWg/75J
	 UODnX05j07iPXDpp8OVs92MnXO/rRky8/xWBVltw/CcjQWIxQNNy4Tq3VQk90PHDQG1Yx
	 E1WWgtZkJxQTc99NfYp2VFMBiPTUj4BbOqv8QWOvY/XBg/HRKoKELZev8d2jxP3jWHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=XFy82n+R2n3pL1TtR4emaEhh+Ycv6d0WT2tdlKLliO8=;
	b=cJ+635M/fMh1dUZ8dIAmXm4dXCHvqkqvbvHWujpXDBzY3/xpZ4inJtz5RjsbCjeLxIox
	 UNIr0oJ9ob0M4jLSCBaEO0wehk+/a0FE7dfeUVydGfYMVbmVarijBJevp9LYNu+5FQpmS
	 RNrBVP8JR+fHwUWtj0hna3r/Mdi7L4NKp4co3FxaPnYCaWH9rsF/6VOiTBL0rl4U8WzaN
	 UG6LCwKl/Q/JcWorFd4o51uo3A8uGk4WasF56yOUXCO5PmFOW0n6lPbgzxu5/BdEushes
	 SVI9BEJRlZ/DqR1o4Ollu7WKTz5Z0qEn1S0MZrKiuO2UYS2k+T3I8wgv4px05Wjjuyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=NwPL6Rtm;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B68606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B68606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=NwPL6Rtm
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so507654f8f.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797953799; x=1798558599; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XFy82n+R2n3pL1TtR4emaEhh+Ycv6d0WT2tdlKLliO8=;
        b=NwPL6Rtm5ZYd3aX+RmZ2lLNNhiM8hvBdRqj7ooAaz0ekJRmymrisIFF2kJ8bJDKE4y
         2pmtE4ZnyV7S844ElQ474pb9rhgBKG4/W6MI9jRG9eqN+ODZbEwy8JjJbce7oy1OJkC4
         vz3LEtpANU13XAAmZduKZQE2EtJQlsCDxIxjWouzk1dlYVhjdOastdBWsa9LhBXu0bDe
         Ty55FY0aUqb6KNMvybTPRwVzC/eekyUfwMEgXGWZgfbuMiuH0GTdhFxOOLNVFlAdEeeJ
         7JqTNHkjTTK2f22nLH7+CREKXITfRBpaLEmopeOHcG1tgeJYG6EsjscePYv/0Vd5X+04
         l/CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953799; x=1798558599;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XFy82n+R2n3pL1TtR4emaEhh+Ycv6d0WT2tdlKLliO8=;
        b=Rhtih/DyUqgkazdDKFogxV1ZHwV+1E7/o4SJFnsYEb8IO1cWS3SrG6fCABM7iOOFzi
         SQDZ63in/u0tQ80hnNDoCoX7bq49EEDCaO2aUDAzIsuWUWNCX1+CO70cPk+6MCrmHp5+
         upKthO9W0ZL+lae/kK5VLNVq3GpzH+bIi445eaO9NrJS3b4Vl4kZXdFZXWtTuXAuEYFR
         SK7OhwhP0FfPiBpzrhkgyNKh5wYsv5YQ/yP0ui3PrtgHkqKvAkn0ejw60vvDxx1cluN5
         6LdreYSTBeEjUj5u+VbXuFBP26oqHOWRtA2DHAWpK4l8DjxkC/opyVCbpbx1ocnAnPBz
         ikBA==
X-Forwarded-Encrypted: i=1; AL+hErEVxEnOS+9amIhSQ5HQz1pOJTr0EMuJvOvP/OEMROhhK77f7eSVk8gCjgA9UD5y/ye4SD8bVs1YRnHk@vger.kernel.org
X-Gm-Message-State: AB4q+uFxpK7+8kbbJcsZsvP3yBnWfj59yh6x7LOJk8DxJo0IyAwQBzr+
	T8uTXrIE6EPYtkFS1AwXiBGMV0OSuM9V1esflYKC0GN7bgrif3kkbrPxWJMEv6yxmA==
X-Gm-Gg: AZFdTZcnFRFDar+j9noJn0+NFrp96hlHxiIPLyl+6i0RvSRYy05PjNYHO36wykUBjmM
	4Wop+JUA0Gza+41dL9Lg1kAnQbqU8w0tDjTOF7IGSOEjIwEPBXqTEfcQ1LB2ODFWNv8SA4Vy4ob
	e2lfx3ZiEQm2EDgztR9sYL7UQurbQ/k+P0nKjX0mEvnjtF+2iYzKBqs1sFPks7+sZBSU5a5av2t
	mRZbkU2cXV+6hQahrdD9dlpix+WkWGI5dwlYuiZUEowom8/QqANvEzdRPjxExkKjr65yid3jDXX
	ofC6tA1fN03dMLGiD6uB2zBQ6WSKdIE2ie/L8H5t9ry16rjeQl5lFT1p1c6kv7gY2zuf0zPJ9vI
	hmDYefCYfGTTSnjrcJV96aQa8Bga+85snx9cXhWmdk5cvdsMTPahRS+0YTg3eyJSIhvtznMRoy8
	rucYWMo4Bs2niUmR4wa/e7BL213BEXrOEb6llxm+4SCpp62y9bLtrZt9ceVJVun0+so6WOdeGMG
	+EBLZdWP0HAk4b8aIDTNi7ujmzGi+b7FAXvl/dQLmPSjbBjortwRi5HrH6Cu4r/4kF0BK/C6lAZ
	iiFdzd5yBhL/uncU13Q7O/7VSMQtd2JU1Yns0nv+ND0ibA1XPNnpRQTFBCO40exwEcle8w==
X-Received: by 2002:a05:6000:41de:b0:4ef:21d8:f24b with SMTP id ffacd0b85a97d-4effb7a2484mr5486235f8f.3.1797953798981;
        Tue, 22 Dec 2026 07:36:38 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm4025418f8f.7.2026.12.22.07.36.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:36:38 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:36:36 +0100
Message-Id: <DNRDFFK56LWU.3USPL92JU0SUK@9elements.com>
Cc: <netdev-bot+sashiko@kernel.org>, <verdun@hpe.com>,
 <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <hkallweit1@gmail.com>, <ratbert@faraday-tech.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <179787964602.3147.1865819792049186051@kernel.org>
 <DNQS97RVBW38.2T8Y0GJN7PB7Q@9elements.com>
 <e10fb559-4ef5-43d2-a1c4-c69caa7fe58e@lunn.ch>
In-Reply-To: <e10fb559-4ef5-43d2-a1c4-c69caa7fe58e@lunn.ch>

On Tue Dec 22, 2026 at 11:20 AM CET, Andrew Lunn wrote:
>> > [Severity: Medium]
>> > How would this binding describe a board that uses only the dedicated-P=
HY
>> > UMAC and has no NC-SI wiring?
>>=20
>> Already answered in the previous revision, there exists no such board.
>
> The review bot tends to consider what is possible, and is not limited
> to what has been done so far. Are there BMCs without NC-SI? Would the
> magic smoke escape from this BMC is such a board were to be built?

Yeah, I get the idea.

>
>> > The PCS for the PHY-connected UMAC can only be described as an
>> > ethernet-pcs@N child of the other UMAC's mdio subnode. The MDIO bus ha=
s no
>> > node of its own.
>> >
>> > The if/else above also requires every enabled UMAC node to either set
>> > use-ncsi or provide phy-mode, phy-handle and pcs-handle.
>> >
>> > Suppose such a board sets status =3D "disabled" on ethernet@c0005000. =
Its
>> > mdio child and int_pcs0 are then never populated.
>>=20
>> *If* such board would exists then, this assumption makes sense. I believ=
e that
>> I have described in cover that this layout is a consequence of the "weir=
dness"
>> of hardware design, i.e. the internal SGMII PCS instances are both reach=
able
>> only through the MDIO controller of the second UMAC block.=20
>
> I'm not unhappy with this, there are some FEC based systems which have
> two MACs sharing one MDIO bus etc.
>
> But what i think it wants is something like having the MDIO bus as a
> totally independent device, so it can be instantiated without the
> MAC. All Linux requires is a phandle pointing to the PCS or PHY. It

The MDIO as independent dev was how HPE's fork modelled these. Tho, the
reset line that is used for the umac also covers MDIO buses, thus I modelle=
d
them as child nodes of UMAC. What I *believe* could silence the LLM is to a=
llow
the nsci block to yield only the MDIO bus. Not sure if its good idea (my gu=
t
tells me its kinda dirty). Do you think it makes sense? Or leaving it as is
woudl be fine with you?

> does not care how the MDIO bus was instantiated. That could give you a
> cleaner architecture for the oddness of the hardware.
>
> The LLM does not keep context from one review to another. So don't be
> surprised if it brings the same points up again and again. You can

Was not sure that this is the case, but it makes perfect sense.

> however extend the commit message, to try to give it more information,
> to avoid the comments. It is just a tool, so don't get

Sure, I just didnt want to make the commit msg overly verbose.=20

> upset/frustrated by it.
>
> 	Andrew

Best,
Michal
