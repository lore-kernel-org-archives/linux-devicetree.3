Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086132;
	b=2gtclKdMFFWifDRYWEe/mJjeF1uMFymI6ofDT8TeCUvyG75SGl4/OelDZHZdDnSLTb3s
	 qoo8kaGfMbTJdp02F+x6dgiBR6NWEpint7pUf4/XkuhvS31Dql50jErcz9GvJfaI5hAnk
	 uR7oaEtmcmxT86dISwv9546ifVr2IdulQB2PfLkpnCJmJbY6ykZDAkAcWm7v0IAfZJ+kg
	 t+NsEH7ZrqI8SfK+vtJV/otIbgKnH4iPUMTEu84f6S4FidbP7Kosi3tFNvLOlMOddZFK4
	 1rlqZpOgehuG8Q9wSzTvxAQGUFSumwJ7IUF5teT/Q3/rMK6goTzeZqTv6YHokQt+Qdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086132;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mVgn2rwzM/wFHja1w+DgBs1QM45rGrK/8XGrqU5dZok=;
	b=DBdB7QO4XBt36wY5S56gviDFSZwbUpc+u2BE1WMwhggtPN0y4mA2nXcjcp8ig3eTuyB9
	 1xkKUzDD+w8KkzC/XMzaZfp5LxeNeMj0IMj/nfW3DesO38c4UQdMbq/MCrUcHmNGIVSWQ
	 e6FNOslYdXFK/3x2WBqbIQ44fN1pOECpyQGsKBT3qStWbM5RPNWC3amMWPh9YWVV8oahJ
	 t0TL1ee/3sJw6DdKM0/SUVT1lrfq14gVjA3Zm0DGy+L6G81dytIZhuu+569v6TcqtCPcU
	 ROhQ/VrjzJ4VkVJVf4dCTSm2sQCUhsSIC/VQFGFNoYCvqNwIaEnCkiRHl9bP6cP2KPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayLF78dF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8026D606A327
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 14:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayLF78dF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15E1E1F01564;
	Sat, 12 Dec 2026 14:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086132;
	bh=mVgn2rwzM/wFHja1w+DgBs1QM45rGrK/8XGrqU5dZok=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ayLF78dF/SRectcSHyJs8bjyUYIe+yQb2LszoKQVTiR9FDnNUU/LJthcgl8IYLbzh
	 PjRtvLfha478Eo4EO7A3Dyh7BinlyL7HSTeqgmfsCy66i3SdjtZORGsix5gQ/8ds5Z
	 ZudHn1Fh6ogY1LmmjGOVyFb3PsUH9EKxvC7MSyzUpetZw2lrQnIBwPrxE4wHbTzRvD
	 BBuupFW10sgveAuFnNxJbBcTsn+NLM9MI6bVd+lHmDpz1N8KVXSHp4qUtYRIZ1dnZB
	 zcFHERjwGzLWAfvnOXUbjHR0Kp3wjKSn4sPHNl/jMGBTDFT8zpaGSxhNBoc5pxYwAh
	 rpQu3kcX86pgA==
Message-ID: <sashiko-outbox-265658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v9 2/3] net: mdio: Add Cortina CS7542 bus
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-b4-cs7542-mdio-v9-2-a51569316896@gmail.com>
References: <20261211-b4-cs7542-mdio-v9-0-a51569316896@gmail.com>
 <20261211-b4-cs7542-mdio-v9-2-a51569316896@gmail.com>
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
Date: Sat, 12 Dec 2026 14:35:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: mdio: commit message re-adds Sashiko and review Link
  trailers
--

commit 813a998e6cab5b5c9ed23483dd7c55242d9a4374
Author: Fil Dunsky <filipp.dunsky@gmail.com>

> net: mdio: Add Cortina CS7542 bus controller
>
> Register a Clause 22 MDIO bus clocked from APB. Set MDC from
> clock-frequency when supplied and retain a nonzero divider from
> firmware otherwise. Scale the poll timeout for slow MDC rates.
> Read the result before acknowledging DONE. Use one bounded poll per
> transaction and return any timeout to the caller.
>
> Require firmware to leave the controller in manual mode. On Almond+
> switching from active auto-poll stalled subsequent manual transfers,
> including after the slot maps were disabled.
>
> Serialize system sleep and transfers with the MDIO bus lock. Reject
> access while suspended. On resume restore the divider if the
> controller retained manual mode. If manual mode was lost, report the
> error and keep the bus unavailable.
>
> Link: https://lore.kernel.org/all/09627779-b27f-40e1-b93a-6092d267e3ab@lu=
nn.ch/
> Link: https://lore.kernel.org/all/sashiko-outbox-261883@kernel.org/
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

[Severity: Low]
As reported by Andrew Lunn on v6 [1], review-bot tags should not be placed =
on
new, unmerged code.  Should both Link: trailers be dropped from the commit
message?

Per Documentation/process/maintainer-netdev.rst, links to previous review
postings belong in the version changelog below the --- separator rather than
as permanent Link: trailers in the commit message.

[1] https://lore.kernel.org/r/2049d255-3438-4862-90ba-af4fb93b50df@lunn.ch

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-cs7542-=
mdio-v9-0-a51569316896@gmail.com?part=3D2
