Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150456;
	b=HU8buJZy0IJKlHcuyJslMXYv968zDDAXny8AxyAF9t7lRVHo7Fkk6PNYKq5XMymBjK0I
	 gnKDrmW9ldpoKb8fDUVede+19cSBGMOoOujaQe04Y8IRR+sfkSJtm2xiiyHAxCGxGGCny
	 IRaoQ4rmWetuelnd/vZESUtDKEkWXxyOIjiG8sQKzMEwgwWCnYT1LldteRiFhUlcTd77G
	 jwwGBpkg+9L69Hv5SAwYgltmYp521/O31gmr0LZ632KqXyDIBkeYZ33WaP2j/PQZDgl5u
	 xFT2K9MSlDqZ5MBBS7yLrEg17UvfewHB0YIIrAS8mPVGTWKB3LnbkMgax9EQdYWHCGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150456;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x5uQ8bGIYBLx739OkBnlISPdVijwdC4yvOqtUaCI0eE=;
	b=NY9zyqPYNktpXRjZDNbVL4jcyIgyDBAs67Pj1SiKHaVo3l0qiKGrW5QKyyPcwwEj2G+X
	 1/y5Q/BcKXoXdyEldQ11cC7uCe5z4pWqMNemLQuARzI0ScDvdwysVsjSdVGXTE6Z5XdRB
	 0VUAS90B2a4vYO/jZ/7h64fcnB7JIMCuwGNMVB/Rv0YfnIeBMsIv2BTN2r0KIWry3tCjT
	 z2yNdpYNzlL3apKP+Se9M+c+rn9rscucgd5ZUDrcm4Po0CqxHJLtTuaXDkgbpLjwnFxdI
	 EQ9et2yI3nWlfvQn9u00Eo+k3JEfpgETF4FtvUMzL8Hi4ioEDjUtab/tHEUCMEknaxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUcfxxmn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B68606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 18:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUcfxxmn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D7281F00919
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 18:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150456;
	bh=x5uQ8bGIYBLx739OkBnlISPdVijwdC4yvOqtUaCI0eE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BUcfxxmnoHE+Ox9l1efcSxVtQ2BDFFKsM19f8EoAeZVKjDr76hTjNhtfnPjfle/p3
	 2RBh4ECdEJ97krW4lMrA0MZtQ7QQTXtlRT6R2BpWbr2SkO8DQSWubnuOcpglsm4l+z
	 3x5elbGDkuhRQHTnps/WMKYDHLbluU56wDXo4KwY4SDS4/hVEKZPTJmWhgf6IJsxVl
	 zrPZWiv7eLqa4DxthSOAktMIDxZrjBOFBeVIXgNWy1LzKqyLFd9/kIM9NDiHPYX/pl
	 rhNu2FPmlXwDEV7Zsqdrs8hrTgjhNrzV+rbdxl9AeAS3OQNf5GB+fcaxSjP/JJMsk1
	 fgzuZZ6g3PzwA==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3afdac6a41eso10749591fa.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 10:40:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHDJbEpRT4xhT9KpBdb2e0bP6B8dVr63Xuu9RpVciyoecI+0MZ9OQNn7+weIJW3hMmcTmCKeGshqUM7@vger.kernel.org
X-Gm-Message-State: APuU4Z+urBugE/kVGvoeCWnnID1AjkyHSCVGhcUvnlj3SGaBF/ZUJI0V
	p8Q5k/D3VY8Vsq9w47kah87oG1IS/dmmnkpsQ7mO4AtQjAC/e8i+Y1/bb0l/kiSqAES+odgvnOU
	Ahw17U4NAm+dCtcqJpLuyv5Ci/l9q1P4=
X-Received: by 2002:a05:6512:2c06:b0:5c3:5bd9:4b70 with SMTP id
 2adb3069b0e04-5c35bd94fb4mr2261828e87.62.1796150455382; Tue, 01 Dec 2026
 10:40:55 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-b4-initial-upstream-candidate-v1-0-0cb9bde1bd30@arm.com>
 <20261124-b4-initial-upstream-candidate-v1-13-0cb9bde1bd30@arm.com>
 <179559694752.14607.4218343265884065337.b4-reply@b4> <1757ee89-1c08-49d6-9a85-e9b516c889df@arm.com>
In-Reply-To: <1757ee89-1c08-49d6-9a85-e9b516c889df@arm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:40:41 +0100
X-Gmail-Original-Message-ID: <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com>
X-Gm-Features: Aa3M54pQAUKAqKhxOmFuER_3IKbB2j3GdrTs_kxYSE_kZ0reCIvua2YvAo1Ps_8
Message-ID: <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com>
Subject: Re: [PATCH 13/24] media: mali-c720: Add Mali-C720 ISP driver
To: Anthony McGivern <anthony.mcgivern@arm.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Nayden Kanchev <nayden.kanchev@arm.com>, 
	Konstantin Babin <konstantin.babin@arm.com>, jacopo.mondi@ideasonboard.com, 
	kieran.bingham@ideasonboard.com, laurent.pinchart@ideasonboard.com, 
	dan.scally@ideasonboard.com, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Rob Herring <robh@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 4:54=E2=80=AFPM Anthony McGivern
<anthony.mcgivern@arm.com> wrote:

> Although the documentation mainly discusses hotpluggable devices,
> our device is not hotpluggable, so this is primarily to handle
> the case of an explicit unbind, for example via sysfs. This was
> added for completeness, but I would welcome guidance on whether
> supporting this case is necessary or whether we should simplify.

I think you could simply set .suppress_bind_attrs on the device driver
to make the AI review tools stop complaining about this.
It's probably best since unbinding is not intended.

Yours,
Linus Walleij
