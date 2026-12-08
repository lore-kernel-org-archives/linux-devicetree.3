Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735411;
	b=kFQa3YmFgV/RTibtisv4rSxB69CciasZ3DBPRAd8Gw/A0g/Su8ZWcwtsbx1kZKVeUNqt
	 Ugdn19VqYyAwZO0GlXejG8eH8R5UdNla1NpWTHlgE+SA1ITycEy+Z3PpwfEnhI/ddFt3m
	 4CdY0v3zGzMNbVna5H2kB1s6Gm6Zypn1pBBHBo0+BTg3+ytxV+7/8s1gLNIwrjoMrvOBO
	 sBEvzF3UC5H5Yk33lc7zwT22d6horjCW0iJwzHTShthS8Zi00NwgVOS1n0IN8MSi1Wx0x
	 CoZjakt61dZii4GDzntm94f121qGfy0UluIFpT2OYavlbL7KOYSgvpWuwvhjiRpziVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dif+aV5xCRaq44UalDhZOFFCLAy+cUZTZFA0Pgw9YnM=;
	b=NakGXtO99+kgMEkiYYbGZI2M+YGL2y5ocCJES2Q7l9AHmjxIn9vA3IYsgku/N/gUAuw+
	 2UrfCWwrIPgD+B0JvoAdOQW6rq0HNOySD4SkpWQHkHI6l+S0jDgQlMFw41389smhkILyC
	 tyFwc4n4abq3t3nx/QXwfNQkjUBj9itd+TA6tgQ670kjYIBILpD3/7DCrfUepvZ9JoFL3
	 9lQw3HK8wZPaTdFErHSF9GkcgoHH8xlswDV91JQQh/8fQJw7huu3guaZkmlwdTYuS4RoL
	 5IUVuOsnmgOazk+JKNQQPjJGi7JdBfBX57TgHRZ+dtXAkGFnZbCnk/tYumeDbYrE0Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pqwkiy+y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692AC606A336
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pqwkiy+y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DDEF1F0092B;
	Tue,  8 Dec 2026 13:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735410;
	bh=Dif+aV5xCRaq44UalDhZOFFCLAy+cUZTZFA0Pgw9YnM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pqwkiy+yVTA8N6Bpt9BUlC5H/OB60FLobMSIWvnpkiRyFPS5WgSdgWdyGvMdrzNYB
	 Yl+yCpeUJr8upXl+/n7+PcABNChY45B8L/lI4P/IUgIi0uVx6qlAIay5mk6aKdAv9x
	 9FRY6rDZb+J9Xe1/DT20atZqVXhg7zb88V+XCOMtCDHHjv1aH0VZ1fgQXG1E2PR7++
	 yKU/Y+iSs+NbY+9HO6mGfjdWr2HPH8lpdU0zQKxIskJZL3jyqm+4n0gaeb5g0hr/5H
	 /8xn1qckyV+lBhW+CjL2LvKKqQYXvCVOi2G4KnlWwbTnCCljJsQ+3kUjKCfvhkSyD7
	 vJ+bv11hJDg5A==
Message-ID: <sashiko-outbox-256583@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 2/8] net: pse-pd: Add helpers to convert
 between mW and uA
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S29yeSBNYWluY2VudCAoQWRkU2VjdXJlKQ==?= <kory.maincent@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-feat_tps23861-v2-2-56cd36af4767@bootlin.com>
References: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
 <20261207-feat_tps23861-v2-2-56cd36af4767@bootlin.com>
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
Date: Tue, 08 Dec 2026 13:10:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: pse-pd: commit message uses outdated
  pse_to_mW()/pse_to_uA() names
--

commit 790314af154d0e311468652692f9eb0ee9de0515
Author: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>

net: pse-pd: Add helpers to convert between mW and uA

This commit adds inline helpers pse_uA_to_mW() and pse_mW_to_uA() to convert
between power in mW and current in uA, and updates pse_core.c to use them.

> Add pse_to_mW() and pse_to_uA() helpers to avoid duplicating the
> conversion code.

[Severity: Low]
Should the commit message be updated to refer to pse_uA_to_mW() and
pse_mW_to_uA() to match the helper names defined in
include/linux/pse-pd/pse.h?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-feat_tps23=
861-v2-0-56cd36af4767@bootlin.com?part=3D2
