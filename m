Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721196;
	b=m70UOQDBqX/w5qr1/igWF6XAQG17SLlTC09zJLBROGa1RKuwTvxKd5tw6i9Mq7wmbQ+j
	 ec4d0oL8aK5KPywEsW6IZDVKmWAFLW3h6x1fI/x55DIvoUAA8+lBamkLi1EssydknKCKY
	 mAdDoSD+z0istKVBb7DfFlr804npgUWiytu2sLP96gYNCYsmS1dVCkjU6b3kS8GS64XZD
	 FMZWQJb+2I/DNkCTo3YhMttDG4ciOw6nfNX02WjdsuqM5cQzDuIrOEekb8Ro4ZIbKnd+T
	 kLwS3i4fCFP4mi07OokghWNdvEUEmMrnad35Vv+OowvjqA0C6VvZk6Am4wJ+CxQga8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iUSdST+XQX7FekqnEEyfra1wBk3Zx7Vt4htIKtdTkRM=;
	b=RRi/mMcjrNH6SeR1BMeoPSijlIB1LSLAyxfLvQKuF8BdhMgwnCQixrhLOWArwmWSwzL6
	 qlVQTQCTBGL98w85jbPctAUw8CBS0319LHS41JKZa2MWuf6tXyO5sqCzdW4bg8DRmOVG0
	 cgCAoaGZqoar5siHz04w0Igfdkd6sBCwsOgkzvYJI3a+v1W6IEJT1eT8xEbF6BN9wgt6Z
	 8fi8YjntefJZet4Tucp11n2zSP1OEgpak+f5CCfFAf844c8QcVqi2mqGF8vbWDpgz2SWO
	 Gd+tdZAKRIsaut8OfPeBNFOowac+mqCEJ9pv7jW0lGzddHhRvR4IHj8ufVQUQ/FWK2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQFouFcu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0A8606A334
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 22:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQFouFcu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FA2B1F000DA;
	Sat, 19 Dec 2026 22:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721196;
	bh=iUSdST+XQX7FekqnEEyfra1wBk3Zx7Vt4htIKtdTkRM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UQFouFcup1PgCBcDD+y19H7Pi4YJR2NkjvX4kygkCw5Q7zK78NNXbgESA8GuW3VN/
	 oGDBBwqV7D72PdHHh/3T+pHJZeI3Dodu1sVdKkom6Mp9o9uZPtuXPAC7avxB9H/Sqy
	 3/gK/76ETluEZNdmhuYBhNVVv6PWt16bf4TYY/9c1GkAb16ty7LtdGzSJQESvfIaPQ
	 nv0Efl4rB+EiAZIJbzLDGP7f9pC1I4eUR2muvIbaodnP92MaSwDFFVaAeIlTp5+ZCT
	 118jk35FzetH3tuNvgl9IX3h0m2luaYQf44qvoRAJ6ObuPDJpGgXepeCZn7WVaDUAZ
	 SRnBipqQwnF1Q==
Message-ID: <sashiko-outbox-279900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 04/13] dpll: add basic SiTime SiT9531x
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218225925.63198-5-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
 <20261218225925.63198-5-arouhi@sitime.com>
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
Date: Sat, 19 Dec 2026 22:59:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dpll: sit9531x: use named initializers in sit9531x_i2c_id
--

commit bd1ecab7aaef137e2e118d4e4a75f47f4bff19cf
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: add basic SiTime SiT9531x support

This commit adds the core I2C probe, paged regmap helpers, and hardware
setup for the SiTime SiT9531x DPLL family.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> new file mode 100644
> index 0000000000000..5d19d9746ac46
> --- /dev/null
> +++ b/drivers/dpll/sit9531x/core.c
> @@ -0,0 +1,397 @@

[ ... ]

> +/* A board file or new_device names the part */
> +static const struct i2c_device_id sit9531x_i2c_id[] =3D {
> +	{ "sit95316" },
> +	{ "sit95317" },
> +	{ }
> +};

[Severity: Low]
Should the entries in sit9531x_i2c_id use designated .name initializers
(e.g., { .name =3D "sit95316" }) instead of positional ones, following the =
I2C
subsystem convention for new struct i2c_device_id tables?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218225925.6319=
8-1-arouhi@sitime.com?part=3D4
