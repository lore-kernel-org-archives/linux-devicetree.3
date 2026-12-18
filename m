Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632729;
	b=pRhx1nTyhAI5+YAaHGItlb1HLfuDp4e8xVNnlD3pk+Bx5UUKizbSeTYj5oRSlIQ0E+dc
	 7JPQs75Gawguocw1tbLE+rDJFI1zJkGdKiNUKiPt6enoxDOapDfI8ijd0NDHejvd8BAoY
	 PRfCe4BrjESuFnbwzeLWudaum7FlMTqxfzLejcUN0eIDqEXfFiH4OUHVkxGqwfEzYOzNz
	 s0U/NnBflJ2+JhBqhplVmpmtt/OMw52prqrTDdayNcoBKvHpJU7ZMQzsx20LbXWnwlGpu
	 RqC6mfs0L6JkxHsH0sye9uHP/7bR5N3xuue+JF+pq8t38T/a2zTsO6ht4iA0obddXKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632729;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PKRU+ilHF8qqalW4VX5zCfnGeskgjBOdo+dJT62zpPw=;
	b=kNVaVdJoqOpW2/ugkQJhgK1LyNInZnW3sXsQwIKWpvz+3PqW374n/OliDZydaVXyCosG
	 CZXRT1SujQ/c/udUwybclZtO2KkyHUxePffYuyQ+J/edLNJC+2ci2yaWzn4g/mAWGPNkE
	 J9tyM1I3MYOaxXFe3Kdl66upHIe7LfifbCHToiHbyYVpGWZgEx80jWBXcFqwvgYmYk9Cn
	 azfPWLbAXVnrfe4AoYJzRdW9v0KYtiQOdtd9FKRbowunGt6+cC/h2poUd85YABv5fHLO7
	 pWRIsLQid6tGdkscmNOzpkV+g0BkpIIgJOxr0Db8fKg9WrLuNgPf3qqyUJmjvgnLukg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7LTmEwh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F2D606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7LTmEwh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4C91F000E4;
	Fri, 18 Dec 2026 22:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797632728;
	bh=PKRU+ilHF8qqalW4VX5zCfnGeskgjBOdo+dJT62zpPw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f7LTmEwhzp2Y1Y8cktdbyyjjzSr2fnWGUwSTKyiE0dbraQldEPItXt51XWfALLte2
	 tudm60+GX5hbgwmzyZiirsrdKA2LDsCsywAeaTf0apWWh7g7CGtCJDLbB1k/faa7vH
	 efaoI1L/y9EpNnlkCQLZgIbjRukGJeTu8R/Mp15RYBeIkfSooPH+AoDIaWhhISrFy3
	 LCbQurTnsoFYCbauQhBwtZRsIfAQgL7wElh1zw18fomLQWcyHE/Gn2hnMzfbtc5GZX
	 SJZ+IHls5onQQNKUrzBTIWALr2Z0JjdXdK8xlkmDadJ34+JW0l6coOmfWHNh2O62PW
	 6fGxesentlwug==
Message-ID: <sashiko-outbox-278732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt: dt-extract-compatibles: prune all hidden
 directories
Reply-To: sashiko-reviews@lists.linux.dev
To: tokenjunkielabs@gmail.com
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <CAJdSjCyhKPp8MgHGdScQhqdyAE-HP6veEQ8OD1PqHbtXLxd6Ww@mail.gmail.com>
References: <CAJdSjCzo_ha-xSSHyekDxwHe8Q=F8O9vKGgZn9bZ1x2a2C1vdw@mail.gmail.com>
 <CAJdSjCyWiuMGQpHJmzyg3A6g=LxHzywfzbxrrEsoSjNPNRAQfQ@mail.gmail.com>
 <CAJdSjCyhKPp8MgHGdScQhqdyAE-HP6veEQ8OD1PqHbtXLxd6Ww@mail.gmail.com>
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
Date: Fri, 18 Dec 2026 22:25:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] dt: missing Signed-off-by trailer and invalid Author identity
- [Low] dt: malformed commit message with raw email thread and inline
  diff
--

commit 25ba002006c4e1fa9b9426ef4064f31e9adc72cd
Author: tokenjunkielabs@gmail.com <tokenjunkielabs@gmail.com>

> dt: dt-extract-compatibles: prune all hidden directories
>
> The git-format patch is attached.
>
> On Fri, 18 Dec 2026 14:17:19 -0800, tokenjunkielabs@gmail.com wrote:
> > For credit, my GitHub account is https://github.com/woahwhattheheck.
> >
> > On Fri, 18 Dec 2026 14:14:06 -0800, tokenjunkielabs@gmail.com wrote:
> > > The extractor removes hidden directories from the os.walk() directory=
 list while iterating over it. When two hidden directories are adjacent, re=
moving the first skips the second. The extractor can then report stale comp=
atible strings from the skipped directory.
> > >
> > > Filter the list in place so os.walk() prunes all hidden directories. =
Explicit file arguments and the existing symlink behavior are unchanged.
> > >
> > > Tested with CPython 3.12.16 and the in-tree leds-gpio.c from f9a8dc78=
1b30. Two recursive CLI cases failed on stock; all five checks passed with =
the patch. The controls cover visible recursion, explicit file input, and d=
irectory symlinks. Python compilation and git apply --check also passed.
> > >
> > > Fixes: 8f51593cdcab ("dt: dt-extract-compatibles: Don't follow symlin=
ks when walking tree")
> > >
> > > diff --git a/scripts/dtc/dt-extract-compatibles b/scripts/dtc/dt-extr=
act-compatibles
> > > --- a/scripts/dtc/dt-extract-compatibles
> > > +++ b/scripts/dtc/dt-extract-compatibles
> > > @@ -98,9 +98,7 @@
> > >  def glob_without_symlinks(root, glob):
> > >     for path, dirs, files in os.walk(root):
> > >             # Ignore hidden directories
> > > -           for d in dirs:
> > > -                   if fnmatch.fnmatch(d, ".*"):
> > > -                           dirs.remove(d)
> > > +           dirs[:] =3D [d for d in dirs if not d.startswith(".")]
> > >             for f in files:
> > >                     if fnmatch.fnmatch(f, glob):
> > >                             yield os.path.join(path, f)

[Severity: Low]
The commit message includes the raw email reply thread, an attachment
notice, a duplicated Fixes: tag, and an embedded copy of the diff.  Per
Documentation/process/submitting-patches.rst, patches should be sent
inline with only the commit description and trailers in the changelog.

> The extractor removes entries from the os.walk() directory list while
> iterating over it. With adjacent hidden directories, removing the first
> skips the second and can report stale compatible strings.
>
> Filter the list in place so os.walk() prunes every hidden directory.
> Explicit file arguments and symlink behavior are unchanged.
>
> Fixes: 8f51593cdcab ("dt: dt-extract-compatibles: Don't follow symlinks w=
hen walking tree")

[Severity: High]
This patch is missing a Signed-off-by: trailer certifying the Developer
Certificate of Origin, so it cannot be merged as submitted.

The Author header also places an email address in the name field instead
of a known contributor identity.  Both the Author header and the
Signed-off-by: trailer need a valid contributor identity per
Documentation/process/submitting-patches.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAJdSjCyWiuMGQpHJmz=
yg3A6g=3DLxHzywfzbxrrEsoSjNPNRAQfQ@mail.gmail.com?part=3D1
