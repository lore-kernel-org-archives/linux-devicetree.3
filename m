Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485115;
	b=hGRmDyXBUQCvElUhchy9kHlIzHcKLQOQ3ms9h/jiWh9OYrNDXFNUO0PFIUiFJdbP89EI
	 1QPB3i4JNb1kWIimFg0d4/+2RxAU8H8bjwxF0hoOGVwXG7Ael7YMxzIX654yv/nXa/bCc
	 6niBcl2eKRfz5EYrN8gaFbgrlB3z5fnvXvwmDpfsJzyW9Kkd/y0vdKR9dnf01JO01Vio1
	 UeraB6pmw5Edk4lt7AEkYfQfawmjGauQmvJytNyjuw9ANtSxEekPitne2ADlTghCdz3iC
	 hWIP3+o7hcbeBJtiKRjGRR5bd1O5Frlumw18uA5BQyeBhSqtaI664kYBC0mG/hlrOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=B4vmNNV26nKA4qowxE7o/ZHEKx0H+ermUqWkEyxXsKg=;
	b=2zjTRwukAX/lBAUVhErRAqnJXwkpF3u+CZ/V+R4D5PFoGEbgsOrY3wiS1oIfE7XPd3cC
	 rfvkDqoZOyPK+zHS94Wn2TfZqbol2AD63MGiwpAYyfzyJv5I0n1SqYGQgUkVyBuG7UwO+
	 /aoTivjPk6jyAl4kaQqgVDz870HMCBHDNpZIxHnIDtg2H66lpIkjATTGChdJA+/fkqHyB
	 kRYbq3yM/7ogwvOJuv92ZQJxtsHxUBedQogSjHLmZRFslrOCI1iVNzew02b4zGEkWROrU
	 pIbLXY0ZAk3OSwR9JJiltLXQiPgE0zqKWGM5pTsoTs/Sa2bnxgdskbMeGJCNPORZnZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yx4eXXwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB80606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 15:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yx4eXXwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CF0A1F0092B;
	Sat,  5 Dec 2026 15:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796485115;
	bh=B4vmNNV26nKA4qowxE7o/ZHEKx0H+ermUqWkEyxXsKg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yx4eXXwvHqBIPFayVE3wchsm8ceV98GP8XpFNwxF+h4glSyvseQ/CV09qEFV0LYss
	 8YebK67wO0x7RiWiPEHhcTkotVyvTgGrsqrFDd+/9131X9VQLiQ5gA6v998uakzkuT
	 O6YqTqIfnHCHjvyLAmCwEhybftgHSOlMiHhCQN4EoTla/wsGkF+XXP+JAFiOQ0XhBZ
	 Ndnb+qupqMbN1BrXXGoNI3sTvuyfMp84tBK8XmrK39TjAzajUUr2Ft8850ane0WvvN
	 DK+a4FZNgLjZC9hqSRzh1fWq0H+s5f31F7CyXMVl9F+lRzilXD3sJlucfKkCyQ1zIV
	 tPamL2xI955uQ==
Message-ID: <sashiko-outbox-251705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/v3d: Remove V3D 3.3 and 4.1 support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWHDrXJhIENhbmFs?= <mcanal@igalia.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205-v3d-remove-33-41-v2-1-b87873c45c88@igalia.com>
References: <20261205-v3d-remove-33-41-v2-0-b87873c45c88@igalia.com>
 <20261205-v3d-remove-33-41-v2-1-b87873c45c88@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 15:38:34 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/v3d: V3D_MISCCFG_OVRTMUOUT exposed on V3D 4.2 in
  v3d_v3d_debugfs_ident()
--

commit 65147bf2622012333ff6969f7b4c3c0a5972f6fd
Author: Ma=C3=ADra Canal <mcanal@igalia.com>

drm/v3d: Remove V3D 3.3 and 4.1 support

This commit drops support for V3D 3.3 (BCM7268) and V3D 4.1 (BCM7278),
removing their device tree compatibles along with V3D 3.x/4.1-specific
registers, reset paths, and performance counter handling.

> diff --git a/drivers/gpu/drm/v3d/v3d_debugfs.c b/drivers/gpu/drm/v3d/v3d_=
debugfs.c
> index 634cc796ba232..938622c730d04 100644
> --- a/drivers/gpu/drm/v3d/v3d_debugfs.c
> +++ b/drivers/gpu/drm/v3d/v3d_debugfs.c

[ ... ]

> @@ -210,8 +194,6 @@ static int v3d_v3d_debugfs_ident(struct seq_file *m, =
void *unused)
>  		if (v3d->ver <=3D V3D_GEN_42) {
>  			seq_printf(m, "  BCG int:      %d\n",
>  				   (ident2 & V3D_IDENT2_BCG_INT) !=3D 0);
> -		}
> -		if (v3d->ver < V3D_GEN_41) {
>  			seq_printf(m, "  Override TMU: %d\n",
>  				   (misccfg & V3D_MISCCFG_OVRTMUOUT) !=3D 0);
>  		}

[Severity: Low]
Should the Override TMU printout and V3D_MISCCFG_OVRTMUOUT be removed
instead of being folded into the V3D 4.2 path?

Commit a7dde1b7a5c9 ("drm/v3d: Don't try to set OVRTMUOUT on V3D 4.x.")
notes that OVRTMUOUT was removed in V3D 4.x, and this patch itself drops
the V3D_CTL_MISCCFG write from v3d_init_core().

Keeping this printout under v3d->ver <=3D V3D_GEN_42 causes v3d_ident in
debugfs to report bit 0 of V3D_CTL_MISCCFG as Override TMU on V3D 4.2,
and the "Only V3D 4.x" comment added on V3D_MISCCFG_OVRTMUOUT in
v3d_regs.h contradicts that history.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-v3d-remove=
-33-41-v2-0-b87873c45c88@igalia.com?part=3D1
