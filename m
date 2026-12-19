Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692081;
	b=LHYpTLnPoX44Fufyp2xIU3dBnYjbesqSQAO0IUJFIyWbAMTvRwqGVFgNdSSNTv13Ie7b
	 /noVQG72IWC/0UQT0W9KbE+CSCM1deA6iIe8T5h5EWcyGsMGVxLW4tlaDWXCKD7WVw8zS
	 X31I5w02kFdp4Ne+5XOEUGEIULYfhi3/hx5BHjmnzcWgfh+iNDmT7kgOQcaDEIlVaAZTy
	 4eqd2o4mHXQawWTljtUbV3j2XO/SadKqaVdIyLWwgZ1otyCeWksF8iSOvIBnjoUI5n2kP
	 T990W6UOJE9kHKpaQAIQWq1A10kT6/sctX9ZV0Mun63nnb9uLVckI6jvoRJj9JrF17Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GamTLP/raWxlidIP5/dNNXXFpg4W/mxWuYPE3514JVo=;
	b=o+t4YGS/PUgyY81PsQ6P8r7FLSZfXHdI7ddIQev8Nu4PsmHpvPYCpyNwiD81r1YzQXAb
	 mhUmy8VmOLwC1IKlfaM0ea9eATcyyktqivPR1k7BzLTdCElOOQ/vO+qtBWx8M8WKkKDla
	 0MyRNgudX2GpDieQ71VAybMlfzQqvmZaO8KNlSl2BL1gtbbhK0QRJPhvsGXUrmEcQ/xe8
	 mgfv1np+OVECYx8KgXelSUIQOSTKC2lGIpll1gYaLzLAHNW86R1frv5eydvTy77Y0QoPT
	 vYbJCvYNv4GdA23izTNJabq4X1ERQzcI9ycFskd4RJi5rmvN+yMv88cmANt7NbDLN4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PM7Ty5NS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F0A606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 14:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PM7Ty5NS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA3F1F000D9;
	Sat, 19 Dec 2026 14:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692080;
	bh=GamTLP/raWxlidIP5/dNNXXFpg4W/mxWuYPE3514JVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PM7Ty5NSs2qC7SUpJLVdq2PRfop7w9EwzMQfZQPOfb7U1Gf0zfrXhKiexH7m2P3qL
	 LhuJjFsJ6XDqgum3AJGGHl41My4jeMdH8E2NRkpwF9R0IOIy3HHuwb4C4JNpIG3hsA
	 mgfMhIvi2nj/4LcESpNPymDiw2/KovVma5EeKpf5jVDi2IAOv/lIvE8AW4PsYm/F24
	 9SjvV5CN5oXcLJLESpvz3moD1Dri1M1Sog9/dsBoVTq8f1jMVfS3EzuHHBm/bzTYHw
	 AlTN4orB+CCc+joLQutRwNO/z0ySk2fXv2cHo8risRiDRqZjcvO6idzDmWl6UIJcZK
	 0poNeWlMvE4kw==
Message-ID: <sashiko-outbox-279552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 1/7] mtd: rawnand: allow explicit monolithic page
 I/O without ECC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Arseniy
 Krasnov" <AVKrasnov@sberdevices.ru>, "Thomas Gleixner" <tglx@inhell4.tec.linutronix.de>, "David
 Woodhouse" <dwmw2@infradead.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Philipp
 Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <20261219-b4-cs7542-nand-v16-1-76c5fac6bae5@gmail.com>
References: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
 <20261219-b4-cs7542-nand-v16-1-76c5fac6bae5@gmail.com>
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
Date: Sat, 19 Dec 2026 14:54:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mtd: rawnand: missing Fixes tag in
  nand_monolithic_read_page_raw()
--

commit d59a218a862fbb74955044bfbc114b623e5b713f
Author: Fil Dunsky <filipp.dunsky@gmail.com>

> mtd: rawnand: allow explicit monolithic page I/O without ECC
>
> Some controllers need a combined data and OOB operation even when
> ECC is disabled. Let those controllers request the standard
> monolithic helpers for normal page I/O. Use the same functions
> for raw and normal access in this mode.
>
> A raw callback alone does not imply support for combined transfers
> in every configuration. Leave existing controllers that only set
> raw callbacks on their current path. When reading directly into
> the destination buffer, skip the redundant copy.
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

[Severity: Low]
The change in nand_monolithic_read_page_raw() fixes a pre-existing
overlapping memcpy(buf, buf, mtd->writesize) when oob_required is 0 and
buf !=3D chip->data_buf, while the nand_scan_tail() change adds new
opt-in behavior for NAND_ECC_ENGINE_TYPE_NONE.

Should the nand_monolithic_read_page_raw() fix be split into its own
patch so it can be backported to stable trees, or at least carry:

  Fixes: 658beb663960 ("mtd: rawnand: Expose monolithic read/write_page_raw=
() helpers")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-b4-cs7542-=
nand-v16-0-76c5fac6bae5@gmail.com?part=3D1
