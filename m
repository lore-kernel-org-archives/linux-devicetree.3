Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931633;
	b=n7LyBr1ssQRqKGCwyw6cFQaaGVtEDalZQl8fdjAs9C5vgCvBU56Dkuujj/G9LGXGr/4I
	 riKhUEzErWqyD1gmeqJmglqkpmSkQPNkiOC3+DIHFUmms8veJLhKZBXJlwskw/fjpFQj2
	 Mhx79RCvdDypae+HlltfEjDMRq1KCxEN3C7MKgnP8lfjurPLYHBU5IOqBDbrr7Ny+a0nz
	 Zh+c2vnO7zx0cCZs7OjBsm2PDp6l+NSaL6bDDkgzMuBwWiTIN+llS8yqv66fRs/QSp3Tc
	 CDMiufRC5EMWLwdloiQzQ5Crc65CC+n1KmzRS3lr/tPOA+mvzYx5/YQHrlKDNc0dtSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
	b=bpDsyoLKGtMx0OtK7Li6N304udHqO/7CBx5ctC48EiAnjEsN31k8A4dPIvLYWghrJOCs
	 9I1zHBRJhzMpRMBr+c0bbI3+O4n37JYH+Jd9sJc4yqMJI6ZuclmSn2GJqQUs00txg17Qp
	 kUwQ08caUaD7pPXB7kmkg/V2VEy9i4S8t0Amr2/kcNzHbIxS0mfqD9D/mTJeDmA4ATSVv
	 iNFDYcpS46dI3MqGH4fM6Za8BSC1nGmaD3YYS6AfPFztjwZm5/GpGoffphIPyZGu7slVN
	 PpFAANsOY3c9Ca0dgmuv7q0jsUxXgFvPExfCN+uDFKCxpetYZw9j3x2bu/ZiEsHX3nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciYPxFhX;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A77606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A77606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciYPxFhX
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so88822f8f.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931631; x=1797536431; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=ciYPxFhX1uUEBRBuAqQdEQNPIiU0e40Fsuz6yCKKG8z3tO9/wuo4QyD8nI+pu+vhoJ
         z3E+slZJBVwKJixamu3B+Xx3G+RMtvywnfBJblEB9SXlh9yCotSb39O/5XFugG5vRCzD
         fsi27cRe8pX7qEUajvW5CWufMAPWaDqA+DT4y+Jjauurpjqkj0wsAB2wJssTgdUhOr/1
         VFGbBxyg4oYvdoxSm4FPfikRMWlnXvq7Td+PPUom+cZCRi0lmo+RMEqDj8u+JxOMUVfL
         3sNdQSjJEMbkTHm021Ze+EHvhpvARmGzqmmrVAMJ3CbNL3ZVWNGWF0rhlZY9nTwqPm+f
         vvdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931631; x=1797536431;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=XpSy+qOBrPDkgZ4hElZ5f2mvpCmZYH7cmApcWsTYr96c1DG4FQRb0WkiVk4N255W7L
         qQqUwdVysRb6sR7O89xCi8QVeo7IrJ66jsUH4qM9WXaTm+s9bKZEQzuycrIPbBhTgR1P
         fldSX4Ak2dM60WL0mOEeDKCArVo4emFEILRvOeBN+G4Vf/fiGt9nHwZLi/foEJTdhTpg
         tLC/qVWsCCET8IVRfnxolbyOHtGgIvZMFKE/TG7A0NpJprJBLjTrto9cBhvBmZ/MsLA/
         kAHQQqTLHhcIjWwFqKChRFJo0EMA8i02WGMPLneYHxuLV4cXfafDvqUrkGHjO5w3EY8H
         wYsA==
X-Forwarded-Encrypted: i=1; AL+hErEB/CLoOvW4rdpMlGx8Plsfuc6jwbksJBUiRvqiUgvAquikL6MwrNFUKbXEUTq0UaHYv0a48uhnzOKp@vger.kernel.org
X-Gm-Message-State: AB4q+uGpmtyO5yPzhqo8+M/lnoE/4+fTiYdZ7wxF+ASHDBXOauQkgNhT
	AS60aAeN15C3UY3jwMu+GntzvJtGTQ/xwsL+wUO6IA5Lhmh4x2kr5Rvo
X-Gm-Gg: AZFdTZfkF317Kg1SFkoyC1EWupF2det8vosNEDZ0TCCuoZfrvAOHi2lTWBehStEA7/F
	7iAZ6/1QkkryfGxQx3OsFbmxtDCTRo0ATE+wCs58cloV1Zu3p4wZwADkXWNDwUKuK+BSGEX6uPc
	RabbqDhsnVcLRkCYjdHXzickMCjHU885gLLfxdQWn8Eiwdk+uOY9xB2mYc4PnRduXxCOiktEqYh
	dynOqMpuXaW/Eu0mx8QMij8s74RWqTMQh1BBlWWWt0jrkzefNzsprJQgwe16RMYosm35k/kq+Jv
	CiBDxV6pm4CGlEjGV9qfBhLlo3lLC2iTCaQcILV6o0RHCjIzJe+lMXyfxlGE41vWrBmax6eUgHB
	t2QocysIvXjLcq+mPwX6rAFs5lD43L45XPctO4THJzFKpMmPKb2EkHXSeFH75Uns1eYABeKoK5e
	aUSazJ+ZQkz1f5EzIGQjdMJst7v/+RqBUhIIROT5iiau3nNrHDePSAuQ3QRu0lEVygb34Db0+fB
	eKO0bcGq6DMHgFr49BVV0DyknZ0byHKa3qIh5PE+QjfDySFr5z0bI6p0QkeQ6UiQrfYSndCVDu9
	Wz+yB+8ExUCjWWyDOXJh35hS5hkA2kLuymOT1H+XrQzitJ4dwmtK92tK/ysF1JFdT9EOqlviJVv
	AN16ciR2H0wRR7boKJRAONi6Ef3nD/46eyctyMAGDsePuze1a9htlDbR4U2Uo5qNsp6ev5laUGW
	Z0Obr3sl/2HKlR/CRQQrE5Cbcv4sE2tNVWGHjal3MAEU8oiZNXCGYRV04Q7z4W7O1rdBoDMoR8y
	UCK8xrBD4efa3dwYida0d3zNnQCTSvCVIMyotJSg8gM4dpsdjbRMpGQ
X-Received: by 2002:a5d:5d01:0:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4e33afbd9d0mr582623f8f.6.1796931631066;
        Thu, 10 Dec 2026 11:40:31 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bac8sm376864f8f.48.2026.12.10.11.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:40:29 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Samuel Holland <samuel.holland@sifive.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Han Gao <gaohan@iscas.ac.cn>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Maxime Ripard <mripard@kernel.org>, gaohan@iscas.ac.cn
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Paul Walmsley <paul.walmsley@sifive.com>, Palmer Dabbelt <palmer@sifive.com>,
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-rtc@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>,
 Han Gao <rabenda.cn@gmail.com>
Subject:
 Re: [PATCH v2 08/17] clk: sunxi-ng: mp: set the update bit when changing the
 rate
Date: Thu, 10 Dec 2026 20:40:28 +0100
Message-ID: <ciz2BJlESMKw51dH9QHMMw@gmail.com>
In-Reply-To: <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
References:
 <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne ponedeljek, 7. december 2026 ob 17:09:47 Srednjeevropski standardni =C4=
=8Das je Han Gao via B4 Relay napisal(a):
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Like the divider and mux clocks, an MP clock with CCU_FEATURE_UPDATE_BIT
> needs the update bit set for new divider values to take effect. Set it
> in ccu_mp_set_rate() as well.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/clk/sunxi-ng/ccu_mp.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/ccu_mp.c b/drivers/clk/sunxi-ng/ccu_mp.c
> index 7cdb0eedc69b..e1407e439889 100644
> --- a/drivers/clk/sunxi-ng/ccu_mp.c
> +++ b/drivers/clk/sunxi-ng/ccu_mp.c
> @@ -243,6 +243,8 @@ static int ccu_mp_set_rate(struct clk_hw *hw, unsigne=
d long rate,
>  		reg |=3D ilog2(p) << cmp->p.shift;
>  	else
>  		reg |=3D (p - cmp->p.offset) << cmp->p.shift;
> +	if (cmp->common.features & CCU_FEATURE_UPDATE_BIT)
> +		reg |=3D CCU_SUNXI_UPDATE_BIT;
> =20
>  	writel(reg, cmp->common.base + cmp->common.reg);
> =20
>=20
>=20




