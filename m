Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391150;
	b=qVvHmNTcfGm8FhrFWgr9f5l7UjZej6OigRrJtHHJy/HNzHWMp8lKVkxPE9MO19AeysBf
	 4lLT2h8XsQrgr/j18BtI0Tbb5mGYZ4dTV8ax4Kr4vHVYth/U8W39luxN+HSRr6Y/peZ0O
	 0/Gi6uj4gn/RGG7zohnVO45sgSKEGgXdWSQajTzevC+yq5PVu6ecRWgFBg5eIo8q1qZGP
	 /vk+67R2iQ3XA3cJzbGKmd0ySZOYcy+rH8qA4YJWEbZkHjsfx1il/Vvc5VT9iRRxHXa3U
	 RWqMtsKvc6o7MmKkdqjPOy/XRQuEzKyA3V5kwqlHXaRGnxYpOeP+s6uv9enonXn9w3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3AwQxc8O2++l47sw/OXjTpbxDLPohhUSxzCxkeEJg/U=;
	b=OxecdaSuX2zqu3cjuhKLOMakLRwgemlSgQEXiFB91/QBpFAegZHH1noMgiZlfQ1OLQav
	 lUs+voA76Ha8Myp1+CMa399B0koSIZhNzaLgE+rQwEF6HzRa8rDT9nWyS1/WBxZovA4xt
	 AFgp8ycRtyF081OpCMHSvLW4163u9loBdosHFAxFH4wQuTbNWdOsptIym9awq2x65CsMA
	 v0xSuEXHTXvH2wmreG3wUzD/kqKEgFiWFIxEtGAsXAyvfTfab6A/MH7HAcyhEc8CQqMcS
	 dM8mETbp12rtdzP3Ol4ch77QhU+2Er1P+qLM3YZplMz79WXXmsIhd3nGKutCm2xZDGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8yunQ3w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88077606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8yunQ3w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D791F01562;
	Wed, 16 Dec 2026 03:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391150;
	bh=3AwQxc8O2++l47sw/OXjTpbxDLPohhUSxzCxkeEJg/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E8yunQ3w9R0LD7aGGsy0pLIzLPZ/ealqPMdx+3Sz7Vh0qimoyoZkXuh0IxCZG0pZV
	 ZSm+/Emt9zonpITY8o0M5tnrtCPMDrctLgVglCuaYF9Iiz4O6qptCW14oHrDYakqNm
	 oW4Ct49YtYg+fDx6jbWpczE1n44FboOfSTo7eXqbkuS26h7whaF/0HBKQv0Fgb4XW2
	 cXNFzaIM4Q4uTZZRmStFYIpLOp6PONWXUSy/QdG6G+bWhlg8plVPDNolrIr19egFOq
	 477iup8azJqtB5HNQg2v01mvBLLfMoX8pfDQJJHjInS0zovWcZkVCHZGAbFzUDgSj/
	 yJyije4r8sa8Q==
Message-ID: <sashiko-outbox-271943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] arm64: tegra: Add the fuse clock to the Tegra210
 GPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikko Perttunen" <mperttunen@nvidia.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-nouveau-fuse-clk-v3-5-9985d8d6ced4@nvidia.com>
References: <20261216-nouveau-fuse-clk-v3-0-9985d8d6ced4@nvidia.com>
 <20261216-nouveau-fuse-clk-v3-5-9985d8d6ced4@nvidia.com>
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
Date: Wed, 16 Dec 2026 03:19:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: tegra: inaccurate Fixes trailer citing p2180 enablement
  commit
--

commit 3ac86b9542f099dcb55e58d717639421e766f5bd
Author: Sasha Levin <sashal@kernel.org>

> arm64: tegra: Add the fuse clock to the Tegra210 GPU
>
> The GM20B GPU on Tegra210 needs the fuse clock running while it is
> powered. Describe it so that the GPU driver can keep it enabled.
>
> Fixes: d1b725476104 ("arm64: tegra: p2180: Explicitly enable GPU")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>

[Severity: Low]
Should this Fixes tag point to 742af7e7a0a1 ("arm64: tegra: Add Tegra210
support") instead of d1b725476104 ("arm64: tegra: p2180: Explicitly enable
GPU")?

The cited commit only added status =3D "okay" in tegra210-p2180.dtsi, where=
as
the gpu@57000000 node in tegra210.dtsi was introduced without the fuse
clock in 742af7e7a0a1 ("arm64: tegra: Add Tegra210 support").  Citing the
2025 board commit can cause stable tooling to skip older LTS kernels:

  Fixes: 742af7e7a0a1 ("arm64: tegra: Add Tegra210 support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-nouveau-fu=
se-clk-v3-0-9985d8d6ced4@nvidia.com?part=3D5
