Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796447393;
	b=NjYoT0IBcyDldfhbAjidUGYk9la6rPowNYIjVwMod0r32oLEuITGmz7NOzZOey5XOGPz
	 +N6HnhTN8yiIQZ3g6LZW7UBe+sp3O3YnFpDO1jcLdI7KPueUo0jM/ClzhUb+sce46D1qN
	 NicYn0RyiZ9+ndqKzOOOqSGMjGoDLG7fkiOtfwk1Sr0f6aeqe8X4oH7YSk8cZV4lC5ckb
	 QoWyzz3SKG0uMP2l4zc/mcoBUuCTvrhtKgELh35ZX3ySmGzlIXsGXiCm8r51+1KNAuZSD
	 wQLOhCw52/+eqHyEi1GmYLk4+/grtlTMRg+uP1m4RMwwcWvfRoYx6OjphqXGx334osw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796447393;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=PnqDsMrcA6GWVqiUOi24jBcprkRVa/6yzq19RrZTp88=;
	b=rm2uQxhUnpWnbQafk/KNtgY+kIifo1Nqu8iwljnxPtbesviEDjXs6B74t//OYne9xNvX
	 5etKwa/gStxwk/hq95LTYfCnWP/MFQT8SRyCRlBLT+UIdrnBaBIE+tSFIFQM6tQ3NmZyp
	 CZwMWOPt1OMH4Rv5jYwOGW+NTSerT1gUcj9tLq3LS68yZJcopPYQzOYE7OW3ZcZp/kEco
	 kKjYv5RDUSVMH26tF9miQ2xNEaX8RD1qS9051PFacl81E/Y5UUKBaIQI0+PRSjUzUbgoM
	 Z0NTpTSN8vRHen27NVhLKhc7YkvN8ivLTHragZb+aTYPMkF1r8zBcgAuVOnewEp3uzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGneWVjZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9F2606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 05:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGneWVjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A63511F00A07;
	Sat,  5 Dec 2026 05:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796447392;
	bh=PnqDsMrcA6GWVqiUOi24jBcprkRVa/6yzq19RrZTp88=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gGneWVjZBh2y0WrUWPFGpRhNKr1K5cm8vAJOEgFd/0ZqL6OBKixBqrNIv2cj1JYRd
	 eKLJboyFaNkYBxbCOM1ImDtk2XeXwv/VXfPDR3zVDopiR7B/fW0+7y9HGR5p3eDhSZ
	 xAoKwKx00Hy4UHn/OYAoZ0CZ8Z8OsIJTildFgyYIa9CIOr1qXGIDvh7xF9gsjrvT01
	 NxRslXawz+eBdQmX5p91v4mUqcWcQscPZfxE51G6Z1LQ9oMzMWVs/lodhOpVLrF+i1
	 u4RVUAI7chvy7kDiRAPNonSz+KH4NXZPvto+fYJf/GJ9Ym+xuZb1UtJRLtgfinS/Go
	 AcNkTLDG6NIOg==
Message-ID: <sashiko-outbox-251108@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ARM: dts: marvell: armada-385-linksys: use rgmii
 phy-mode for eth0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205050417.61345-3-rosenp@gmail.com>
References: <20261205050417.61345-1-rosenp@gmail.com>
 <20261205050417.61345-3-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 05:09:52 +0000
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
- [Low] ARM: dts: marvell: commit message misstates eth0/eth1 wiring vs
  Turris Omnia
--

commit b8dc038100a0fe8fc038b9a456a8ad034263d621
Author: Rosen Penev <rosenp@gmail.com>

ARM: dts: marvell: armada-385-linksys: use rgmii phy-mode for eth0

This commit changes eth0's phy-mode from "rgmii-id" to "rgmii" in
armada-385-linksys.dtsi because switch port 6 adds the RGMII delays.

> eth0 is connected to switch port 6 through a fixed link. The RGMII clock
> delays are added by the switch, which is described as rgmii-id, so the
> MAC side should be plain rgmii. This matches the Turris Omnia, which has
> the same eth0/eth1 to 88E6176 wiring.

[Severity: Low]
Is the commit message accurate about the eth0/eth1 wiring matching the
Turris Omnia?

In armada-385-linksys.dtsi, eth1 is not used; ethernet-port@5 connects to
eth2 over SGMII, whereas armada-385-turris-omnia.dts wires ethernet-port@5
to eth1 over RGMII.  Only the eth0 to switch port 6 RGMII connection
matches, so it would be clearer to refer specifically to that link.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205050417.6134=
5-1-rosenp@gmail.com?part=3D2
