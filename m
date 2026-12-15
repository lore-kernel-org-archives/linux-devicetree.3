Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331990;
	b=AV4mEaMyAcy8o7daR2tuH8S6DUSvKrs9rj+Hj5FXGhdt5TJNVjDqF8pva8zHifiab/XF
	 PFFetkG7mMZvziZbWtv4/S5AAyKyHdB3tK5St6rP0NNU9kiCbei7K08fvowEMHRCuZVQT
	 2VoSUJlJIZm7smikr/JiK9/wfWo9RHDUyRFaX3z6b0etQ/8zhMFQBiqPvTj2FSZiF5uV5
	 lM/NTORDVbKrTU1YuiJ5ETyvYMla7cbzxWHcissb7KSbJxRk3mqefbTANEsGcZlyctcpW
	 1iaCW3VYTxLbaJ6EB1xux0G6HSemfRAadqFQ/jfxP2Z91124Pft8Twi87h97LAKXpVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GYAz1N1Very1bi9FvD1SXamao122Bihm67miY/RCFgk=;
	b=bYcMb1PocfB0ejnxLV8XfTXX5UNa/dVUxwnVbF7nuI+l6/93mToNbaMvmOE2AzYpPMCI
	 tt+9U5Nu+svSpgAezLqinQsc7V0+vm1FLhIPBBP71xkfyQVBL7i3g66SphNcCJX3ld73P
	 DQvivfeP1rNCFufx+bgMlUjzCNuc3V+lRthRW8FHHviDpp3vTmerHlDSCm3gm6ssHdPr7
	 ZJrbjBMHFI309ZYa/43GARnZFGUJThobL1hZ3uAYbGwMzLvvPMskLUsj4ypuff1hkngh4
	 xzlE7lz7kzzTOKE7nSP4ZdTegOARVfRErhVFwJ8Aep9+Txs8HJeJ9sSxSYIDj0aDjfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpDBwJ91;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BFB606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpDBwJ91
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5EFA1F01566;
	Tue, 15 Dec 2026 10:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331989;
	bh=GYAz1N1Very1bi9FvD1SXamao122Bihm67miY/RCFgk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FpDBwJ91REmZtF/nSLDVsccLHsxb1cWiE57ybipzAMFXl2Q6tDlkb1J98HTu0m4OI
	 vP5YCA74urr1lNoyA5IpBfLc5LUdUlysZKfJNK4ZLuxfBklQaqZwIEQKfGReez3Klp
	 20uz93rb09JJThludZKoghoUGwYHEGW6mpq7NPlhXdmUIkNn5VpcpRGH3jdHEyGzND
	 gKM9NK9TbRZwMDecQ2pjLii9lgN7wjT8RA38lckjiijdvdsokx+B2VTBLwHCFoEbZA
	 YnBlB/sFXbxshgI+uAz8cGKTmiqWI4VaNblAdedGFdBcizlDyJsL2aZK5/vvqeuAbs
	 6DL0woz5TabHA==
Message-ID: <sashiko-outbox-270429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/15] accel: rocket: Introduce per-SoC rocket_soc_data
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-2-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-2-midgy971@gmail.com>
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
Date: Tue, 15 Dec 2026 10:53:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] accel/rocket: unused struct rocket_core forward declaration
--

commit fe02779c3d3426c8a8b088656ca429ea380ccd8b
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Introduce per-SoC rocket_soc_data

This commit introduces a per-SoC data structure carried in the OF match
table to hold the NPU AXI address width and uses it for the per-core DMA
mask instead of a hardcoded 40-bit value.

> diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/ro=
cket_core.h
> index 0b7e82ae7ef28..f9939cf24af26 100644
> --- a/drivers/accel/rocket/rocket_core.h
> +++ b/drivers/accel/rocket/rocket_core.h
> @@ -12,6 +12,16 @@
> =20
>  #include "rocket_registers.h"
> =20
> +struct rocket_core;
> +
> +/**
> + * struct rocket_soc_data - per-SoC configuration data
> + * @dma_bits: Physical address width reachable by the NPU's AXI master.
> + */
> +struct rocket_soc_data {
> +	unsigned int dma_bits;
> +};

[Severity: Low]
Is the forward declaration of struct rocket_core needed?  Nothing before
the full definition of struct rocket_core references it, including
struct rocket_soc_data (even by the end of the series).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D1
