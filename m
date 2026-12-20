Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769819;
	b=dT0dNLGurwIEiN8qKOPaPHRFthH/JzgbMhoPuy/MXQDszjxTFYSYKhwo9xdNFJoVJki3
	 LVrieQcCWgl3QMT8g+5HsXFJ5J+doOEUTc2OHshG4/xxVHotYxPPpFeSnOetpodDD/aAK
	 5CmTCYZoNBwfMqS+q4/Oe8OdURcLGVrOORxiNpKTxz7saipkVtycmpRjNQeI6In852gi7
	 nLvsWnOj+pbpLzrAHRFjOAoI5D4in7WtdC3iUXTaBj90hOMAvVrYHqc9t5ycjOybc5U1H
	 CusIq8dod41R+JyBpCTEunAPu7scesePGqMgGewETbUw5zurhlC0Zml7jIg8ArgwYkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769819;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kUFwV+oWQ97FmCuRjDFNtYzws7xWMbJYAMGIoDmlbnk=;
	b=GcfkS6BAU2jdtUkyg7MMzihxd7q1bQuFqgZAyoA0z07gw0qjH5Au2rZIWvEz+y+qF8N4
	 9VEhnXGryUSlkS+smH1eyRZlSUQPLy0FoYQDCNUkOi7gJUfFE8RG+ZJjRW+EQLGmNh2LM
	 zD4pR75+isV4kOJLmf7MgIWuUxSbVBU3PuUCUIQjbsaZtfV5Ob7Z3mn+wJZt87ejLiC2Y
	 JSLcwKirA1e/8VWB5T63+DYztXMFU9Wk94ajo5DrKWqRadGEEEA5iswberI1zCznZa3+/
	 U3JHD5G5F7VdEUBiFwGGB1khM27x7dXwjmjpxi5+yeVxfPpaCLIRoALCnbApwlrhMwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNVn8uXX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C2B606A333
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 12:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNVn8uXX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47B8A1F000DA;
	Sun, 20 Dec 2026 12:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797769818;
	bh=kUFwV+oWQ97FmCuRjDFNtYzws7xWMbJYAMGIoDmlbnk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dNVn8uXX1uFJ1lzHt+x1amdtRcFEn34QHOwXUEtQX+HIuAIA745b/9SiN1NFpQqAN
	 6AN3CK3KoOaktdJKNwaCbTW+kagQcA2mmQeoEjU/MHxm+rC4uE4zw/KQij2wGgoXKC
	 ZBiJsSZlALAq5FX1OUh+tGH2F2Rvzg79MnqlcxeQLMb9ARQZq9m3o/R60Nz6x7w/Q8
	 /+l27/U6Fa9+w1OPYM4BdEc/UxutbYd5jNY997bgYg0bdspmhbfXI8DFwSpMJIKFNE
	 NBOXj98k4Bk/R2zqE/NWMRjnJk0aZSKS8rHUlDmZ0SUYl6Di3U19DEeAkbsEvMCXeJ
	 Idesh3MgK6kGQ==
Message-ID: <sashiko-outbox-280345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and
 MSWI nodes as reserved
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guodong Xu" <guodong.xu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com>
References: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com>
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
Date: Sun, 20 Dec 2026 12:30:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] riscv: dts: spacemit: k3: missing Fixes trailer for cc6371a7f519
--

commit def521a5c29bdfc38c735d3aad956a9290159f30
Author: Guodong Xu <guodong.xu@linux.dev>

> riscv: dts: spacemit: k3: Mark the ACLINT SSWI and MSWI nodes as reserved
>
> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> the ACLINT SSWI or MSWI [1].
>
> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> Today that is the IMSIC, and with the SSWI driver built in
> (CONFIG_ACLINT_SSWI=3Dy) the SSWI probe fails on each boot:
>
> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs=
 using interrupt 1
> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@=
f181c000 ((____ptrval____)), parent (____ptrval____)
>
> With the two nodes swapped the IMSIC fails to initialize instead, and
> the devices behind it get no interrupt.
>
> The IMSIC is the IPI device of the ratified AIA specification; the
> ACLINT SSWI specification was never ratified [2].
>
> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> MSWI enabled OpenSBI reports [4]:
>
>   Platform IPI Device         : aia-imsic
>
> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> device in both modes. The MTIMER node is not changed.
>
> Suggested-by: Yixun Lan <dlan@kernel.org>
> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigm=
oral.tech [1]
> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sL=
pwwFOXd5cg@mail.gmail.com [2]
> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech =
[4]
> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>

[Severity: Low]
This fixes the boot-time ACLINT SSWI probe failure introduced when the
aclint_mswi and aclint_sswi nodes were added without a status property
alongside the IMSIC nodes.  Should this include:

  Fixes: cc6371a7f519 ("riscv: dts: spacemit: k3: Replace incorrect CLINT n=
ode with ACLINT nodes")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-k3-dts-ssw=
i-disable-v2-1-cbae055bbde6@oss.qualcomm.com?part=3D1
