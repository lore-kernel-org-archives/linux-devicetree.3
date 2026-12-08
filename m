Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739723;
	b=EucaJSOkx7hV1kKz3d0xK5fDGE6xX7e1EvUEkRyJckrabevyzvBsVss3U2vJp4vUWx29
	 v6VXHym439+4CreIMPHra8cVB2L7AoFfhsNW3l5VvvR16KTK4OIpPy/N3d3imDkXLGv3h
	 s85XhuLu88rAHdcYWjngh64LeQwGu2JvShZglJORQXRWL7soxBSf6AA8llFOI1Wmn1DK3
	 yoEJZ9GKjy5v1kkZwUnS5CA+7fEk5GlWKDyw1DSO/53UBofYfG8/QdJOdBUBg0cmlIijm
	 0wvyGOcOySK0Elkpk3f3qkaBxZPHjAkqBcPIKoSrMk+7oehm2hkFmP0eBYoX46NhMtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9S9kewvCHdEXCIt8x279StmsB1oml3w8lEUXLS2rkjo=;
	b=wNptDSiPaWWi4fMOT2aw90ViYcHfRzpSKntML1NGRm3nglCP+BVVo3U66ox+GryC12/r
	 yuHZOOoETTuKl1uTpZqU9Zl9H3fmtpBN0I0IghJgUlvt22Q98fEw1PymFOSozEffjzfoY
	 eYppYCN6V+o3rcAtj645A5tbZZ2gI9OwVq8lTCbxN9xgI71cdgpX5NkhEZEpEBf5hLTl9
	 zHhLfekS11CCluamO/vy/WIBHzPxmuaZ+dokOlX7kByQC4K5t9djNPtQ3I7CtVlWehIHQ
	 0V5wIFjb2FY7QVrMM1egSk11wdUg+6fDEqnrf1SnF7tkPm3/sWLqDUn8RzgIFPZKEog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQVjUFgP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE91606A338
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQVjUFgP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636721F00936;
	Tue,  8 Dec 2026 14:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739722;
	bh=9S9kewvCHdEXCIt8x279StmsB1oml3w8lEUXLS2rkjo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kQVjUFgP8j9HWi0k1e43t66dAygQv4atn26z359vqEokxtaMgjBEr22Y47Kxj5M6N
	 u3w8YNcxBef/b8q9uIlgfulU+32v0QHn+OVRTYcl6wIgJnlt+uny4CkS8Is2dkljpd
	 3wHsvB31/iMuiLfwS9BG5FNWuJ2/ICbTFXwu4qrEMoYWwk2Gtmqu0EsRTvUAoPnaYj
	 8Rn1e7jTc3Iy8MY8COOR7VoC3ip+ip/6mzNooJxZsgVv2/jojX3+quYgGM96G7sNGw
	 bHWkAhqo5gd45oJNE/LG25JxkPP5bW26ffRqAV7Pe3nNOy03S0dUGg1fos21g3mB1O
	 Kh3eunxS1SG/w==
Message-ID: <sashiko-outbox-256735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 01/10] dt-bindings: nvmem: add STM32MPX TAMP backup
 registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-upstream_nvram_reworked-v7-1-d525bdd0b66b@foss.st.com>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
 <20261208-upstream_nvram_reworked-v7-1-d525bdd0b66b@foss.st.com>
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
Date: Tue, 08 Dec 2026 14:22:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: nvmem: unused labels in st,stm32-tamp-nvram.yaml
  example
--

commit 846df6a8013739074a54543ae719e505220f93d4
Author: Simeon Marijon <simeon.marijon@foss.st.com>

dt-bindings: nvmem: add STM32MPX TAMP backup registers

This commit adds the Device Tree binding schema for STM32MP15 and STM32MP25
TAMP backup registers exposed as NVMEM, along with a MAINTAINERS entry.

> diff --git a/Documentation/devicetree/bindings/nvmem/st,stm32-tamp-nvram.=
yaml b/Documentation/devicetree/bindings/nvmem/st,stm32-tamp-nvram.yaml
> new file mode 100644
> index 0000000000000..ae0027c77ce88
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/nvmem/st,stm32-tamp-nvram.yaml

[ ... ]

> +examples:
> +  - |
> +    nvram: nvram@5c00a100 {
> +        compatible =3D "st,stm32mp15-tamp-nvram";
> +        reg =3D <0x5c00a100 0x80>;
> +
> +        nvmem-layout {
> +            compatible =3D "fixed-layout";
> +            #address-cells =3D <1>;
> +            #size-cells =3D <1>;
> +
> +            /* Data cells */
> +            wakeup_sec: tamp-bkp@0 {
> +                reg =3D <0x0 0x4>;
> +            };
> +
> +            boot_mode: tamp-bkp@50 {
> +                /*see boot mode selection feature*/
> +                reg =3D <0x50 0x4>;
> +            };
> +        };
> +    };

[Severity: Low]
Can the unused nvram, wakeup_sec, and boot_mode labels be dropped from this
example?

None of these labels are referenced in the example, so running
scripts/dtc/dt-check-style in strict mode fails with unused-labels errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-upstream_n=
vram_reworked-v7-0-d525bdd0b66b@foss.st.com?part=3D1
