Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482125;
	b=HDlsQDbN51XbqbBPOQ7pBqIZkmfljjirK8ZBivu1oF3tTSNbGRY41UDQ1wmIuI/n3KR3
	 5PmZVeP5oq1f2eE8cY4HU4TMJ2TodRO32UqSheMgVznZVoMNfQwM5WWqigzNAe6TAD7ZS
	 FVdnnAQAwlrqVLVe2vR94M9yddXmleZNrboRFtk2blvK/tR5ZfbuU1QrHz7IM6xv7pG3P
	 /eHl/HuCqlDLaTvZNx6rMi36xvZ8VH8deEIpV8aUYWKcpX44+MqSLj70z8Ffrf818qREN
	 Wr3FrQ8aYXytR2dXyXIVqWW9yqUxrlZvUvEFFIGMIoLUxelKEayZuX+0+pMNkxrH6Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rFmG1PEbeqO8HoQ4ORBByxulJV5Hu+AFLeZZ7bJnehQ=;
	b=hCYasARQmj5n2ohhzFlRzMyrZhPb62OGKBnmXGdRJTs6whYSnTogf4+JvUaeMXxruQgS
	 qfACvOUeLbwbp98ZDQbrTOYVu2nOsa9sTs/Ed1lqjXrQ8Mh57yUSqXFZe27VIg/Yc8aJy
	 xeLzc2nFbAzOMqzkigSWd10OxS55n9SdEvHY/qPGiqhqPmMKY+ncuafEJiJHsfDstnGfv
	 B+2+IbjUptEF4yygQezKrL7Xp/jzpq8p8QdR/AyRdRXVNUrVPLmuXyqKxekTNdvtBEaOx
	 xKRkmRbeQjzP62UEPIaImorLbDYSartaXtNOm8/mlgYYEq4d23TP8kuZ/okqpzZ86kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKoCuRvQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A26C606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKoCuRvQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F36E1F00936;
	Thu, 17 Dec 2026 04:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797482124;
	bh=rFmG1PEbeqO8HoQ4ORBByxulJV5Hu+AFLeZZ7bJnehQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UKoCuRvQ9zETjRC1zazKiWPzWt9Xb8EqkFdS7Tmd57ugPnFOZTDtXELrtjfoUcBME
	 9c3o5192qG58Q3wyCtNhxzOXYd/8lrwT23paqaU2cw4HKKfrokjx5WnjJtNQrFQr2+
	 s3EBRoIFxW44ki/55TqZUeG/HVLrci33Sffb0vKIHlo8uch6qiOO5AcZp32Ht/ii3O
	 abhK9t3C1P25upN3sYumF2815C549mDK7ZHS/7WJ8rTAfaJN6e+bOVOSIpnghxGkcB
	 SIkbIs5uSU9xstlsIAmn7uZhXX0bE5+EgXyVQY/rYWX9Z8DYPBmbkuWPgo6Z7ZW5wj
	 mYtl4bYh8Dt2w==
Message-ID: <sashiko-outbox-274468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: iio: chemical: Add aosong acd10
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhilesh Patil" <akhilesh.patil@linux.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <7a740caba51bce5a6015d679829b993fe5ed047c.1797475662.git.akhilesh.patil@linux.dev>
References: <cover.1797475662.git.akhilesh.patil@linux.dev>
 <7a740caba51bce5a6015d679829b993fe5ed047c.1797475662.git.akhilesh.patil@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 04:35:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MAINTAINERS: AOSONG ACD10 entry inserted out of alphabetical
  order
--

commit cf197feb5cec23d65e71c9f75914dc244a654dac
Author: Akhilesh Patil <akhilesh.patil@linux.dev>

dt-bindings: iio: chemical: Add aosong acd10

This commit adds the Device Tree binding schema and a MAINTAINERS entry
for the Aosong ACD10 UART CO2 sensor.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 3ee846e37066d..1aa87d3b9837f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4087,6 +4087,11 @@ S:	Supported
>  W:	http://www.akm.com/
>  F:	drivers/iio/magnetometer/ak8974.c
> =20
> +AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
> +M:	Akhilesh Patil <akhilesh.patil@linux.dev>
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> +
>  AOSONG AGS02MA TVOC SENSOR DRIVER
>  M:	Anshul Dalal <anshulusr@gmail.com>
>  L:	linux-iio@vger.kernel.org

[Severity: Low]
Should this entry be inserted in alphabetical order instead of in the AS*
section?  Even though the existing Aosong entries sit after ASAHI KASEI
AK8974, MAINTAINERS asks that new entries be kept in alphabetical order,
which places this one between "AOA (Apple Onboard Audio) ALSA DRIVER" and
"APEX EMBEDDED SYSTEMS STX104 IIO DRIVER".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797475662.gi=
t.akhilesh.patil@linux.dev?part=3D1
