Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691944;
	b=Vdegga+knOhBAU/kH5ouciEIJSAJPgkKMGYHfHuWotUfAJ2Eafz0gX1R4h9Q2/YysjTb
	 hTH6mW2yiux2QZJJsH/VNlXYykX7m/lwnBKH/OYzgnNpwTI/zx3LdfAED/tnuP3FWR6cJ
	 GbcICipf5mBqN+vbPe2tOtIJa3iSe4NtbO8ivKCbQh/xHadLXkRxO+3ggEmrRwVDsCS24
	 FSLX3kBdfHYBNXkKLYvA81j2Av6JhKhOR8sUBc7nr9giEr0e1hYfaG6fVjaeNTXy/VAz2
	 mYWY8hBng4Ae5IDzguq/jh8MdOe/dRTKFW95KLrfTGtQwq8QSAv17hN3EpEObExJx5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3HQSaAMzKmuQ3wqw8KA/uMrYXLYnprccw0j5IkJpUbc=;
	b=Vc4HGG5/+13e4YiwVFkRj8oI5ULPhn1CTQg7vrapwJwv0e62TO5SDVlRyruC3miOB5Rw
	 54QnHP33SwOj54Jzi/EiCebzkyDdSlOxFx2j2jj1QXpk7EWWzyCsu65Wz9aVl3xEZAX7r
	 e3+lxYafca6MPtMoXLCDvTA5hu5YcNIUv+ixz3McsQ6y1j5Ijs10hgE2fzwdpRwQgEnAS
	 ei5AXSqJVmkma8OZ65xk4dbm0OmQvboqeSPaIeIAaUSUvTi/w1D7F3ToE9qedKMz40srl
	 48bH4flfsThPxNBBCdrHEH0beAX1ORTvhUi741WnTi+r8TnzlrlU/uJzHMbrQNjrTVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRtnS02Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C66606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 14:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRtnS02Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6F31F000D9;
	Sat, 19 Dec 2026 14:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691943;
	bh=3HQSaAMzKmuQ3wqw8KA/uMrYXLYnprccw0j5IkJpUbc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YRtnS02ZJlo7dChQQQXBqgoczQCT3CufuopVej+sSFBZg4CUAMdRWLHQm2dPGPDrD
	 /iuadTM8WJTshoHMYJIbfMtGem5gjbbvWcB1q079rOyisLUK1cJH0Y5PL9u2H619jz
	 RBIBB01tocoB3cVhJ9abRKejBaGwaFudVBYEe/mEjbo3ktDP/ERPN0QZn/RfRWkiYM
	 t7m2thqs1nYBa4vr4LVi0H45JyrpJtK9Xj1pvLj0SFL8PnIUFpCobhjH6YX4KFl/qn
	 429Q+h9iPYysxzxwohjMY2kC+ON4QK87RsNKneETr+G4l5CR+PNf/sYjYkGoGwMXgw
	 3pOxgzb1Crprw==
Message-ID: <sashiko-outbox-279550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 4/7] mtd: rawnand: stop software ECC on raw read
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Arseniy
 Krasnov" <AVKrasnov@sberdevices.ru>, "Thomas Gleixner" <tglx@inhell4.tec.linutronix.de>, "David
 Woodhouse" <dwmw2@infradead.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Philipp
 Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <20261219-b4-cs7542-nand-v16-4-76c5fac6bae5@gmail.com>
References: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
 <20261219-b4-cs7542-nand-v16-4-76c5fac6bae5@gmail.com>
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
Date: Sat, 19 Dec 2026 14:52:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mtd: rawnand: undisclosed change to cont_read warning in
  nand_do_read_ops()
--

commit e5bca06ec96c16dadc926c46d126e7e2ba413fdc
Author: Fil Dunsky <filipp.dunsky@gmail.com>

> mtd: rawnand: stop software ECC on raw read failure
>
> A failed raw transfer can leave part of the data or spare area
> unchanged. Propagate its error before calculating ECC or updating
> the correction statistics. If the read failed during a retry,
> restore the default threshold before deselecting the target.
> Keep the first error if that cleanup also fails.
>
> Fixes: 90424de8d064 ("[MTD] [NAND] Use ecc.read/write_page_raw consequent=
ly")
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

[Severity: Low]
Should the commit message also mention the change to the continuous-read
warning in nand_do_read_ops()?

The patch changes WARN_ON_ONCE(chip->cont_read.ongoing) to only warn when
ret >=3D 0 before clearing chip->cont_read.ongoing.  Continuous reads are
enabled for hardware and syndrome ECC in rawnand_late_check_supported_ops()
as well, so this alters warning behavior beyond software ECC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-b4-cs7542-=
nand-v16-0-76c5fac6bae5@gmail.com?part=3D4
