Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831426;
	b=t6fOFq/F4kHIwaBosoEm4dqdTo0CAM8U4mZ32Uw1cpuv2wGWybTvuUhy68wZp8L9J7r+
	 Xvcg1dUHM2MaEvjMxLX95TYphm87o+utu/2WTBq8Z/1t0y+YmjKFP848TxAxNH4AhDWyD
	 CuVRFoGtP9TvRMnyHHBjXH8K72bEHTz2+sKb0n9b0S0DTPhyOEM/asVQHpN3/Y88fJKE6
	 BBjukz2ywjNuog1AcW04J0ZHyzC5Eg+Fi7fN4Ccp0sbuQlkLzsT720SCd/8fcHk2v93KE
	 l1IQAuSa/WkpyfFKqen6kS1VYKzpXtFVZwmG493Zf19oPkri+Am2Pyfs2+lulFdMWaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nPK0LQXeyDwMctl/CqX46yJDvjNIS39P+sV37Ys43gg=;
	b=ExErPMfcRct78YRqIyDmscIVh5bFFpbcqf/ercfH54mnZ2rEqfQhhWhz7iV+b2s2YUul
	 tZDemjYmBH0U/uESnkCX6o83ydeKbs4G+jaG/L9CO4equfQReSWt10i2vW25SGEJ7vTVm
	 LzHgAseVzLA+V3xU8yjn34+Lx8m6/z7uUCh5yYe8Q/B+kMaoe3QlGNeOJ0Zu+tR6TypcY
	 23x79yyBM4JThukT8yu0+6vE80wQDyNCl7PVAplDqhSGDtfrGLI83xm+tC/o7n/L/n2Zs
	 7UYTUODNaou8+mcjj5mABtRc7rAdunQpYjbPb128rpVcphKvoxjffnWD2K/tpQDycGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3O4ZncK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C31606A335
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3O4ZncK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E1C81F00A12;
	Wed,  9 Dec 2026 15:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831425;
	bh=nPK0LQXeyDwMctl/CqX46yJDvjNIS39P+sV37Ys43gg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R3O4ZncKXlUkSgiAFqXU9TkCXqSb/sD1KS+QbTuS/EPrUUGJ17mYa3MnnDnIfeOud
	 KIhzZEAt2EU5fH0yzJyDqTmS67s3d79hRlbbaWRNLD3/kctQ3UYCs7SZDX8AsL4FfI
	 8JZgFbP5/ynd3Njuc0m8LyNw27Q3hakLg0mGI9sTK7BEHPObpz9t7cybKj3ETU+/zm
	 GMg0VvIagJKt/CYnso3BuSWwD/LPVB8HiRn1hUxjzd7TvUs3r98TMunuaHIlyCkHPs
	 60JQtMqNhHTABoMKf1/HBKjpCbw6uX2AxT9P+HgQzcIif1SAqSPT2tfoadPGa17ZZ2
	 2rOG6jppV0tBA==
Message-ID: <sashiko-outbox-259103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: omap: add kamstrup am335x emperor
 platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bruno Thomsen" <bruno.thomsen@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209154559.19743-1-bruno.thomsen@gmail.com>
References: <20261209154559.19743-1-bruno.thomsen@gmail.com>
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
Date: Wed, 09 Dec 2026 15:50:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: omap: Acked-by retained after adding unreviewed
  compatible
--

commit f60193b85c0dc4bd7a4c7f86bb92dda4c4071fb0
Author: Bruno Thomsen <bruno.thomsen@gmail.com>

> dt-bindings: omap: add kamstrup am335x emperor platforms
>
> Document the kam,am335x-emperor and kam,am335x-emperor-mini compatible
> strings.
>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>

[Severity: Low]
Should Conor Dooley's Acked-by tag be dropped until kam,am335x-emperor-mini
is reviewed?

The v2 changelog notes that the ack was given for kam,am335x-emperor alone,
while kam,am335x-emperor-mini adds a second platform compatible string.
Per Documentation/process/maintainer-devicetree.rst, keeping the tag causes
Devicetree Patchwork workflows to skip re-review of the updated patch.

Once the changelog below the --- separator is stripped on merge, git history
would also record approval for kam,am335x-emperor-mini without explicit
permission per Documentation/process/submitting-patches.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209154559.1974=
3-1-bruno.thomsen@gmail.com?part=3D1
