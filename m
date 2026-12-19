Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678395;
	b=N8kugaqwv/R9mtPBY06lgHjRxOIULizcwBwqYnXZ8eQDC587X5+sRLBxotYYbBtHR1+G
	 p7ACQCUboHfokD9kM/E+v0v6QrMu1cUuclDfvTmWdskt0WeRj73oj2BNCHsJ1PgL8SyxZ
	 +GUq+9bax8t1AqQhyLgg6WOI03wH3Fiwwl8GVP890D6485BJIIqUWCe47rQ1AUb+8219X
	 Fg2SYR47K7YVOdpr4tFZg8bP+htgi2mvvdMPtfjAhGgoWVomZzLG1WibWjEImW+QAncB1
	 rUHJ0s0cLZ/PJtfoluatRcJF0/Hmz+J77cu4+oB0DOZDPRCCQlLbAR0pCusw7R58jmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lcMTFBfkoNNle4y17WojqS8ejzheN9v8ZN78n8hsL7s=;
	b=hY8W1QAysjM3d+YTBpBeTmeP8KapOiQ+06H91P6NQjv3y5nm3MX2XSuASMqD7NEOW0uI
	 4ynlOROQjrxsAZGqg3uyRgIb4sLr+Oyiwbrs15uFttaOWg/wL05bK2s0PkEEJJvZ9Z/Be
	 j+rxtZelPnB7oP1CFe+youQqOstRIsqEMXgII2OHD7wHVnCIf0GAmcL4FqxQyS2qHK72H
	 vJLgYB+mLGVjPH5KF9ox6MenMice9gVN5sRjKtRraLkWRu/2ayOHk4usBNUncL4MkAOD3
	 gsEZxQ5njZ5KyLx5q0MjWpJYoR9Gdu8EL97KY2pcSM+pLJZ3P5/Y4xN5hrzU+MX0PeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9CkALB6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5868606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9CkALB6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66B7E1F000DA;
	Sat, 19 Dec 2026 11:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678395;
	bh=lcMTFBfkoNNle4y17WojqS8ejzheN9v8ZN78n8hsL7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F9CkALB67FwCN2PksKABVIvKQ/UCPhWK61MIjDyUE65P0cb02fb9T2qI+IfoPqhaN
	 KV+d13/bHCMMvH2TCG9lijjSLSOlxeQe9SyJEjiQ5NngHu/tISH8z77su4GeVWqNNU
	 JionY3ZDvTRE/IVsP52t29/D+3IhRoELl0jygcX1DnuEoJ00wGrnpXtoRJJ5H/l/Fg
	 tveinFObcBvWLTseE3eXvaIzl2m9F0DQQgWApCJTER7M+cumyt45Aasha/tRcnDQdg
	 soFtbTW7ems/IqFQQKLGNHxVQHN7Kfc/GV6HQT7Roqx7m/eVs3WgMlOZGgVFQY/HH2
	 4Q24DGNHFrhZw==
Message-ID: <sashiko-outbox-279373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] reset: amlogic: Add SC2 reset controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261219-sc2-reset-v1-2-74419932c585@gmail.com>
References: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
 <20261219-sc2-reset-v1-2-74419932c585@gmail.com>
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
Date: Sat, 19 Dec 2026 11:06:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] reset: amlogic: redundant SC2 match entry instead of S4 DT
  fallback
--

commit 9616aa620ed60722d34ca7d8e4b7642c5463f223
Author: Mayank Raut <msingh2127@gmail.com>

reset: amlogic: Add SC2 reset controller

This commit adds the "amlogic,meson-sc2-reset" compatible entry to
meson_reset_dt_ids[] in the Amlogic Meson reset driver, reusing the
meson_s4_param configuration.

> diff --git a/drivers/reset/amlogic/reset-meson.c b/drivers/reset/amlogic/=
reset-meson.c
> index c303e8590dd68..1243aca35b95e 100644
> --- a/drivers/reset/amlogic/reset-meson.c
> +++ b/drivers/reset/amlogic/reset-meson.c
> @@ -55,6 +55,7 @@ static const struct of_device_id meson_reset_dt_ids[] =
=3D {
>  	 { .compatible =3D "amlogic,meson-axg-reset",  .data =3D &meson8b_param=
},
>  	 { .compatible =3D "amlogic,meson-a1-reset",   .data =3D &meson_a1_para=
m},
>  	 { .compatible =3D "amlogic,meson-s4-reset",   .data =3D &meson_s4_para=
m},
> +	 { .compatible =3D "amlogic,meson-sc2-reset",  .data =3D &meson_s4_para=
m},
>  	 { .compatible =3D "amlogic,c3-reset",   .data =3D &meson_s4_param},
>  	 { .compatible =3D "amlogic,t7-reset",   .data =3D &t7_param},
>  	 { /* sentinel */ },

[Severity: Low]
Does meson_reset_dt_ids[] need a separate amlogic,meson-sc2-reset entry
when it reuses meson_s4_param verbatim?

Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml already
pairs amlogic,a4-reset and amlogic,a5-reset with an amlogic,meson-s4-reset
fallback, so neither needs an entry in reset-meson.c.  A standalone
compatible prevents SC2 DTBs from binding on older kernels with S4 support.

Moving amlogic,meson-sc2-reset under that fallback block in commit
"dt-bindings: reset: amlogic,meson-reset: Add SC2" would preserve the
SoC-specific compatible for future quirks and make this patch unnecessary.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-sc2-reset-=
v1-0-74419932c585@gmail.com?part=3D2
