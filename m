Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428750;
	b=1FClQhFGrBMQZjuzmPkwChroRFDtFgWbGCTgWbiIk1UuRSKwLoNbgl7WxHGFckQTbG3k
	 n1gDdYfvfJ95YaD3Jf8UrDsmbdqXaM7eSGeyW7KJa7SlKrw5YNx6W21ozktfoBYAWYUZl
	 Sz75aA5gK1lmWVtT2nD25qUlNXNwa3yUmM6aC3LIwPc1ix+zxdQGowSb2plqBFoUxBC/s
	 9OiABH4tGOCvcizjfYyzCu4I/Hzdqk3h/AMA8tkzXg822rI7CpD9YWT5e89+I+OAJ4iim
	 kinzG0jS5hhhAqWNpXGbKw48GWLU3yFdgZXbZaq5etfTvQhLExoevqnzYTN376vAgAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=9BzBf08ArEo/6CnaFn9DQnYkiIcSnBoFTWz0j200fN8=;
	b=V4nuuQTz5xmvd361zlACmUx8/lykrBjgzlzSFpg3vSIzvsC7PrbXc6kenm/7STa/3Wj+
	 MJ0x6nXkFlda1454FfWMK4eiQ63kdD6OiRFoaPcl2H245mtPUlgjS00ka7O9/scZhjNq0
	 ri1NgTD6i/WiiPgjOA/P5onSadDxycQU9j6lgBFa4v48YehZHQVyzIcJfPdRSiY/cpYQj
	 HpywBk2ziF8FbnP1arjb7QdIPK5966gwQSgEeZx2uVxttUHGFbLYS2ti3kzHTRnwB05Eu
	 4jyZqfACQ/FvvMqHnUy201Artae+QsuMjML9dXwY/NsmGBRbUkUE8ZvTvHTOxi5LQYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KweAuqYP;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAFA606A32C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AAFA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KweAuqYP
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so16470125e9.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797428747; x=1798033547; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9BzBf08ArEo/6CnaFn9DQnYkiIcSnBoFTWz0j200fN8=;
        b=KweAuqYPph4bIjBaRVKybWB0bEDTnrxuu+PLvWTyBwNEB6ZCWBgUJDLPJp7QCKcxZt
         9FHTCXL1kFGepaFVhDdhqQQMfrH5MaGwWKXeSL9QR2OOqloNvZdmxrwlHGe9uHnMo6QY
         J6xBjn6IQRKbsX5WziEx0jp98rReYxwsSxEll63siQOHJUX5n0JnzjpsfScaXcwEN91R
         Sw8Bh1auAO/lYPGi8RUnN7JTGADrWrms4MyXGbbD0EOCam1MwDDHMZ84qVQdpZWni4PW
         1BqF0BNu+U6TDm5jKGRPDW0kijni373bIpSmkeIpoCaG/p2D3JTYy+yGIi6sUbQ7xm9G
         45Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428747; x=1798033547;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9BzBf08ArEo/6CnaFn9DQnYkiIcSnBoFTWz0j200fN8=;
        b=QGjxJyxG3N+O6wrNHE5BzwQp5K0dpin+9gk83eN4DJod1H6dNXK0QM+SkspkeXhe7g
         4AbQyJQyvIqb308euiWsVyhhLLhYyBAv7kuOOZyRpHcH8YvXNzUOW78xjk783dE728B1
         ryGUi+Dulu1Rh+yWTovDjqTOJb2y0KWGj8S35tcmMCSVJiI713xu2V+G96uC2e1t5/ZI
         /PrYbU6BWpjRQtr0F5bBT6Up2Y0zd9ETxIzUYiFovU72baRv7LWxe/pPslBy2GdiYjsz
         hWaUIppFX70hIbU0AiiytKDNDVDCaqTFgic1UYn75dgxJKHki1sKW6HE5Jgp6Z25Dfuz
         7Uxw==
X-Forwarded-Encrypted: i=1; AL+hErHB9QfWW+swwLFnxN+vS28uBdkr4RNgxo2pSwB+sTvdAVRThhb3O2SuPrVijG3XILh9ZD5EfPAshI1t@vger.kernel.org
X-Gm-Message-State: AB4q+uENK+kXJ0F/GcLVRSM4H+z+jAj78bNSMyLX0ZqJpeGIgQMK1d0X
	88mb+ayaqIalvFyPcgPGEHDuZA/v+TsuSx+xv2BMJibpnefUFRb3IKbqKpu2CttaoQ==
X-Gm-Gg: AZFdTZdwnvnGdBr403MMULZBcQ7dEpddnBF4ngTB0n0jFzBPDkLbj3yv/pCXE98Zhje
	mNWzoy20mSzLkQKJ10H7pwGBThRHH0mPiQfYhUvrJR6Ftz0lGw5rKeXT+DNNCWe3i1+OW+onknL
	q2QZtPwcGC7hgQKy/QeBhQon68MRgM5iA9uCfUhQLyb1/rIQmV1xV5cQgJfjXp684nknsdl+e4b
	7wLFxnQQCkInzfS4LjJH5+AOL0Xn9hpdvI/CQ/0yl88CneeCXS1cxtqPsu1IHiCz7+P32f7tHzw
	0Ew/BkvJMlcylQgSz0q3Z0OUyrW5fs/SEIf47IaoKtekda/m8Z9ApMriaH00h141bGxakBmasq2
	vUGNGTZmCzbv25eEvNYZrzwBuPjG1pXeoSynEWjGm8bVQm4Y4zqz0A+2L9OARFoo6RykGv5Urmf
	lTbcvhOms1sXwtH4y5Ri74SoP7GFnEmJdHEF6YJ5k2CuFg8ELqkkpioqQOSM36PeDOdjUwhG571
	wlm/1per67ju54SBARtQ+TzGzRvrjiyO0Xi5ZsEPeBjvsXizr+NIBcLw8zL/CoI8hdpMK49KkaV
	okhyJX7Q48P73Noy4+Pr0YmmZDIe3LFg3xIqo9u3UpQw4PHBzui5DCA=
X-Received: by 2002:a05:600c:c171:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd92bfb86cmr44773075e9.0.1797428747311;
        Wed, 16 Dec 2026 05:45:47 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm169632165e9.10.2026.12.16.05.45.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:45:47 -0800 (PST)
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
Date: Wed, 16 Dec 2026 14:45:45 +0100
Message-Id: <DNM7BA7W4XS5.2MDYJ1BHQL5L8@9elements.com>
Subject: Re: [PATCH net-next v3 1/5] dt-bindings: reset: add HPE GXP reset
 controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Conor Dooley" <conor@kernel.org>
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
 <netdev@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-1-8197af91cffb@9elements.com>
 <20261215-modify-reward-0a509c68da6e@spud>
 <DNLKJW41MC02.3HOBSABL6Z1BI@9elements.com>
 <20261215-gazing-train-2627b7a8d0e5@spud>
In-Reply-To: <20261215-gazing-train-2627b7a8d0e5@spud>

On Wed Dec 16, 2026 at 12:35 AM CET, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 08:55:34PM +0100, Michal Gorlas wrote:
>> On Tue Dec 15, 2026 at 8:21 PM CET, Conor Dooley wrote:
>> > On Tue, Dec 15, 2026 at 02:56:04PM +0100, Michal Gorlas wrote:
>> >> Add bindings for the HPE GXP SoC reset controller. Consists
>> >> of a single register which holds one reset line per bit. A
>> >> line is asserted while its bit is set.
>> >>=20
>> >> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
>> >> ---
>> >>  .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 ++++++++++++=
++++++++++
>> >>  1 file changed, 40 insertions(+)
>> >>=20
>> >> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.ya=
ml b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> >> new file mode 100644
>> >> index 000000000000..715e26f8fe41
>> >> --- /dev/null
>> >> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> >> @@ -0,0 +1,40 @@
>> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> >> +%YAML 1.2
>> >> +---
>> >> +$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
>> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> >> +
>> >> +title: HPE GXP Reset controller
>> >> +
>> >> +maintainers:
>> >> +  - Michal Gorlas <michal.gorlas@9elements.com>
>> >> +
>> >> +description: |
>> >> +  Reset controller of the HPE GXP SoC. The register holds one reset
>> >> +  line per bit. A line is asserted while the bit is set.
>> >> +
>> >> +properties:
>> >> +  compatible:
>> >> +    const: hpe,gxp-reset
>> >> +
>> >> +  reg:
>> >> +    maxItems: 1
>> >> +
>> >> +  '#reset-cells':
>> >> +    const: 1
>> >> +    description: Bit number of the reset line.
>> >> +
>> >> +required:
>> >> +  - compatible
>> >> +  - reg
>> >> +  - '#reset-cells'
>> >> +
>> >> +additionalProperties: false
>> >> +
>> >> +examples:
>> >> +  - |
>> >> +    reset-controller@c00000c0 {
>> >> +        compatible =3D "hpe,gxp-reset";
>> >> +        reg =3D <0xc00000c0 0x4>;
>> >
>> > Highly suspect offset and size, sounds like something that is actually
>> > part of a syscon register region that you are neglecting to fully
>> > document.
>> >
>> I will ask HPE again, but AFAIK it is not part of a syscon register.
>
> If it genuinely is a device of its own, and not part of some general
> register region that starts at 0xc0000000, please note it in the commit
> message so that you don't get these comments again on the next revision.
> I see other devices with pretty suspect looking offsets and sizes though
> in hpe-gxp.dtsi (e.g. serial at 0xe0, 0xe8, 0xf0) that are genuinely
> their own devices which lends you credibility.
>

Will note it then.

>>=20
>> >> +        #reset-cells =3D <1>;
>> >> +    };
>> >>=20
>> >> --=20
>> >> 2.56.0
>> >>=20
>>=20
>> Best,
>> Michal

