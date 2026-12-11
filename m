Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968844;
	b=2qHN+FpkR9BydEWgrmisE6aELw/zwUuhYNIkCkJakd9mqYw6qfFDFwkbFKUrdwnnVUHn
	 XJEFQjbQrIHgLwGwpY7T+Yl3ThSYuF6N5kuB52aHHiGTCY780mDSx+nna5LRYXkA7zv3G
	 0vvjmmWX0MxJNXLvy1ZJAoGvY+0InZWiEzf40PmeLaOl5IVex3c6ERzRSY329XEcLWuDd
	 LPBSBEbSVc+Dob0rSnOee1FnEEfDoQH5q//HltOPoYJ+N+GOV65rNujnfYR2TNVCsWxDA
	 udIhx6RN7HsBr6C4jDgEX1YnDBcNlUzgU13POSx8x1So9GRsVrICykcCSExJAws7yqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nqbKQ1eq9Z6qL2st1crkhG9Kwo5KolynB9Z4yvaxBWI=;
	b=jGarTYobU1VQ1Uohddk7YFfdzYktfnUrVM/+N/5NpjdIa3dZ0I95o/cDyS5qN/pc2B+F
	 bFsRxCkUB23n09JBgIzuvirUbq0eSJm1uC8mpVNDObZmmbqShpov/LmGw3ULFoyngZpOu
	 b9qN/BR1z20Xi+8Us0gOzK7JfgFrpL9oMvtNZ5xemnj9XtOzHGUvBalKskfNndBVubI1x
	 pD9aJ9ntAC4Ex/VnDj9DtQRztCLyuyl4ZX3RrzxKLa5UEYgRKoNIaxvpkK5EDOjDF9p9L
	 zmrUPZ9MQLJ3C+gX0x8sCT4vQ6bxYtPFeDPr4JvPuRQf1JPMvi+MYE0TiGl3bgi2Avw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8LHBhXJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A42F606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8LHBhXJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05D251F0093B;
	Fri, 11 Dec 2026 06:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796968844;
	bh=nqbKQ1eq9Z6qL2st1crkhG9Kwo5KolynB9Z4yvaxBWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G8LHBhXJoBsxd7ZsMUcVwwfiHHKBoDwMYD0GcoJyewAIdY/TWEIqMq8naiKqhfpbi
	 HvBDAqBrFY+wiTBAgMC4yW/wiRrLxvpErxdkNkFh99auivyImgQwdQCSfK511+6nTa
	 z0Rni76qws0E5+bnYsp6nFNxl/GxHLabdOT8+kzfjH1Dm3tqLZM2abdYlWsGc4P0rF
	 HDIUc288ORUs5qMDY0CF/1rN/ALATjRpxZfcdSxtiLXvfmRlLV8ukmK9AZJQUXL7Yp
	 unm+b6HATmJgzjWBDLIbbmA9eOOrCTC11qgWHIxpba13q3jHzj3gf7hUgRdSFaXjYR
	 G9JoOuFGsH/FA==
Message-ID: <sashiko-outbox-262623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] of: reserved_mem: Don't report a freed region as
 allocated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gopikrishna Garmidi" <gopikrishna.garmidi@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211055331.4080549-1-gopikrishna.garmidi@oss.qualcomm.com>
References: <20261211055331.4080549-1-gopikrishna.garmidi@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 06:00:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] of: inaccurate Fixes trailer commit reference
--

commit bb5c965483b12915d99899cc65fb3e071cc33945
Author: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

> of: reserved_mem: Don't report a freed region as allocated
>
> early_init_dt_alloc_reserved_memory_arch() stores the allocated base in
> *res_base before it marks the block nomap. If memblock_mark_nomap()
> fails, the block is returned to memblock and an error is returned, but
> *res_base still holds the freed address.
>
> __reserved_mem_alloc_size() only treats base =3D=3D 0 as failure, so for a
> dynamically allocated no-map region (and for the last range of an
> alloc-ranges list) it goes on to register memory that memblock may hand
> out to someone else.
>
> Only set *res_base once the allocation has fully succeeded.
>
> Fixes: 7b25995f5319 ("of: of_reserved_mem: mark nomap memory instead of r=
emoving")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  7b25995f5319 ("of:
of_reserved_mem: mark nomap memory instead of removing") only swapped
memblock_remove() for memblock_mark_nomap() and did not introduce the early
*res_base assignment or the rollback free.

The allocate-then-free path on memblock_mark_nomap() failure was introduced
by a7259df76702 ("memblock: make memblock_find_in_range method private"),
while assigning *res_base before the nomap call originated in 3f0c82066448
("drivers: of: add initialization code for dynamic reserved memory").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211055331.4080=
549-1-gopikrishna.garmidi@oss.qualcomm.com?part=3D1
