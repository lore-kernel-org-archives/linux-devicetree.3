Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740811;
	b=Bxem20O42qOdaC9bKE1jpROG0O9k1JrxRWuCJmOXznQN7gblctQW4ec3GrlGZ45xIvNN
	 WqLhIX9jFLtcDveADb6Xn2yD0yLkT/c0yRutKcETdjBiWEv2NWF6yPXhpYcRFc7BjCeSY
	 eNKkGHaHEUXJ3YGpskcLlH4pAEFeNtpAMN2V9s7NQ7YUK8GllJO5c2ONt07g79nLtVdor
	 UUfTHVjG5q6zdn5uLcohuZC31l9aOtlN3zrxfXM4GjseXSxRQXcd7g4G5WFAmgwt8E9NO
	 6yMpUuwTpCBMbJkUJY71Q2Eq+sdbBw+WFjmLD/vn9UBd2hhY4FDTfidEamrWjU7p64Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
	b=p9txu2hQp5pa6DhdgTYoaqqQKv+9hC8z6qdJd/mgRPVTHtwnpDSYsXWBiKfcdOwBg3QI
	 VfXpxNFhDZ68mRHnvJ/uOlN+DBjOvMo33lBHSEYaLvSAayBQ7WqQbUpGFEZy6TOOgO9ON
	 y/qhwcA9df2fX8KWxZg1833m/ZA4NtpeaKne4+2nW4KpAmn0Cz0iafby9t8Rj1m1kv1ad
	 9juDdMT2e/MEDoirQuB2NfNm2otzdn+O8zHvccYtJtMAIJ6imExHYNCaBE0jzfxPSdOgH
	 dnx60HCbu2JtZZbk+QS/oJWP0ya56XE8ERoX4o3SbUwKPbbJSS8tj41PAgpwSiYrMxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fSwXdIQA;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CF9606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fSwXdIQA
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4aa5833c263so3338612f8f.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 06:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796740810; x=1797345610; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
        b=fSwXdIQAtuVnELqmGk0sKogh/Q/VFkZrTEn0eT/rBKPy1hWRNlSo4nWx1Gb4tfy8X0
         6w02f4WPjm4I9uEDdtbrXEnGfS/BapQL0D5IoIgUQxRjMDNBTrCUSEudGu3TJYyn60Cd
         9fdWg5t8KuU0F0Bci2bjvPrP3eP5bwtdiRAf3ot6WoYIMv7BwpSXRayE1iNQbsQVSlgs
         OTC1pUw/2UHCkv2yFXGrVTQkboE0nxJF5Jz7OiEm2NXAL+nWaEgVJQVQutRBb2wkFXuP
         G+Z44ZRzioXeXy4YmyOlLUcffDFypys9bQmt1Lxusq7mCkLPt9xZ4G1TDP7QgtZwdcfi
         1i1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740810; x=1797345610;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
        b=g+DqFcTj/9tTxh3IK1f2EiekMOe0maFztOlZsssjrm0aUZbuzNa24K8lIb7RvY/sn0
         1PN8tfqRV7mQ2dr/hCa5tadxU2bn7hz80BytVj3KLYEIj0FsLmbmTWToHkguESCWhqXl
         aGKsPcJoxD2VHuj++RwF7tjhIezgaobRlRpIlkXyVRiprWl81bmLZFnQ9g9BfFXDaH5n
         2xG4W+NAoHU5WZ5GU+I/4RO/kkzg1Ywa6fqcHU2i/qK94QCgIXMjl45uiDfYWMx5/VGv
         ETgVdRULD4YdrIAW/6H2by8Dy6CMx1pKtXmc8JuZRooKv6W6VS6aML4ZFPvnJS0Z7NAQ
         iXMQ==
X-Forwarded-Encrypted: i=1; AL+hErF74JLg15h+JZTpN9cx2zp4Sq6mtv9Eb4jsBXjBPbc1V+ln4M0+QlToWz9R2LfAD3o/Gcj20G6Mm6yX@vger.kernel.org
X-Gm-Message-State: AB4q+uHrwTCH59//q+1AF6sVsF2ykO3O1JT7gBJvcc6JWLDBB+qRcWOS
	zQdkOEto0cWmhxt24wA7iyz2NRzCWD6Dn0KZ/ogEqLhLSqWJQSJbfxWjw30N3rMeirk=
X-Gm-Gg: AZFdTZcXVo7WMDkAczJ2rEXJaV9N7TusYpgEJrNEn9of7RfYCsIMAJoAgVswbHxJUk/
	SNiGbTwl/492EARfZmbaH7hHTJlE0Dtjcu3nai++ZmoxS2VdHxOhz7M13riExj48KEAPC4gaApP
	bW52WMY/I0ShRx+znTL5vD1QccGSGhXl88RM/YraBawu3sMimAQzXEIuo7Nm8vSTuzzp7OJaVzo
	jOn5wJ0KTI70qV3C5kKaqxV9aUTuJPM5VIY5HBEVUc/A6cd0FZOi2nH1+zZvDX3JFJ91fBS0UQe
	fOKMwpFDeJdocpKZshHqlzaQsK+ty4i6t0yoSz5ClA56VzrjD+U1jQUJXCbnMTxQjAKZtLoDJQz
	Btc0r4UvJpyYP467cBFBYcJk8w1fFA4Vc3v7QWAHWHcawuTfBEobztwWdzc0y335H1RKNVEL4nm
	Myr8KhI5pFpKhIUafa6jVJLjlW2tfYFmi+0wnR1FLbPwJQu4BulJgdPczNc5+WpVYYb5bzu+PNW
	aPk8/S1LYs3ASrHjyNKXm4jOuh9SB7jX3DHOMAxTvnprFMY61SAt4x8jtAO0F8rn1hYQgpzfyh0
	KEeACu/ygm0kpcQglFx3rrqxO6GBFv69laSlpOcewEyGqBcFYhOFa7v3PcF7dDiQOo0U00Ccv0g
	w1TCEuGmM2hwWSWEp/PczDEIYXVjdRbZNc3KsOaG359aIKdAvs5rWUEPo91q4wKiCTWPVgTy2b2
	tLIDLC
X-Received: by 2002:a05:6000:2b94:b0:4a6:a704:4b72 with SMTP id ffacd0b85a97d-4d1eb03039emr17267495f8f.35.1796740809578;
        Tue, 08 Dec 2026 06:40:09 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm32681115f8f.51.2026.12.08.06.40.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:40:09 -0800 (PST)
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
Date: Tue, 08 Dec 2026 14:40:08 +0000
Message-Id: <DNFFGKACNXMY.1WNINM6YF719M@linaro.org>
Cc: "Tudor Ambarus" <tudor.ambarus@linaro.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Alim Akhtar" <alim.akhtar@samsung.com>, "Peter Griffin"
 <peter.griffin@linaro.org>, "Sylwester Nawrocki" <s.nawrocki@samsung.com>,
 "Chanwoo Choi" <cw00.choi@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>, <linux-samsung-soc@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: firmware: google,gs101-acpm-ipc:
 document Exynos850 compatible
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: "Sam Protsenko" <semen.protsenko@linaro.org>, "Sam Protsenko"
 <joe.skb7@gmail.com>
X-Mailer: aerc 0.21.0
References: <20260929-exynos850-acpm-firmware-support-v3-0-473a69fc8a3d@linaro.org> <20260929-exynos850-acpm-firmware-support-v3-1-473a69fc8a3d@linaro.org> <CAPLW+4m57BbhsuVaJb382af6b9Ek-raHoftEO9m8z62Z=DEzkQ@mail.gmail.com> <CAPLW+4=gpnHSSdZ1SWaYz4L_U12vo-OTwUvEYCt=SOSexJw+Gg@mail.gmail.com>
In-Reply-To: <CAPLW+4=gpnHSSdZ1SWaYz4L_U12vo-OTwUvEYCt=SOSexJw+Gg@mail.gmail.com>

(adding Sam <joe.skb7@gmail.com> to c/c)

On Wed Oct 7, 2026 at 1:27 AM BST, Sam Protsenko wrote:
> On Tue, Oct 6, 2026 at 6:47=E2=80=AFPM Sam Protsenko <semen.protsenko@lin=
aro.org> wrote:
>>
>> On Mon, Sep 28, 2026 at 9:11=E2=80=AFPM Alexey Klimov <alexey.klimov@lin=
aro.org> wrote:
>> >
>> > The Exynos850 SoC incorporates an APM co-processor. Communication with=
 this
>> > hardware block is done using the ACPM protocol, which handles IPC mess=
ages
>> > for clocks, power, thermal management and PMIC control. In this
>> > architecture, the ACPM firmware running on the APM acts as the central
>> > supervisor or arbiter for shared system resources, handling requests f=
rom
>> > clients or agents such as an OSPM. In this design, the OSPM is one of
>> > several clients or agents communicating with APM.
>> >
>> > Dedicated compatible string is required for the Exynos850 because
>> > its firmware utilizes a different initialisation data base offset
>> > (0x7000) compared to the existing GS101 implementation (0xa000).
>> >
>> > Additionally, the ACPM firmware implementation on Exynos850 does not c=
over
>> > all clock management operations (such as clock rate reads over ACPM IP=
C).
>> > To allow the OSPM to resolve rates for these ACPM clock IDs or sometim=
es
>> > called domains, add 'clocks' and 'clock-names' properties to reference=
 the
>> > underlying physical clocks.
>> >
>> > Add the "samsung,exynos850-acpm-ipc" compatible string, binding define=
s for
>> > Exynos850 ACPM clock IDs, clock property constraints, and disallow GS1=
01-
>> > specific PMIC child nodes for Exynos850.
>> >
>> > Signed-off-by: Alexey Klimov <alexey.klimov@linaro.org>
>> > ---
>>
>> Reviewed-by: Sam Protsenko <semen.protsenko@linaro.org>
>>
> By the way, we discussed earlier the reason for ACPM clocks:
>
>     "PMIC might be controlled by different masters (cores), e.g. when
> Linux is asleep and doesn't control PMIC via CPU, audio co-processor
> can still be up playing audio, thus it needs to control PMIC via ACPM,
> which in turn means some clocks have to be controlled over ACPM, so
> that power supervisor (APM) can decide how to handle/arbiter those
> requests from different IP-cores."
>
> FWIW, I think it may be valuable to have this explanation added either
> in the bindings doc or in the commit message. Otherwise one might
> question why this whole ACPM thing is needed at all, as we already can
> control those clocks via the regular clock driver. It's just a
> thought, and can be done in a separate patch later.

Thanks. Yes, totally agree that it is worth mentioning.
I'll update it then.

Best regards,
Alexey
