Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974381;
	b=WuhcRTLFUOc2jQeH7LVnfdj7TPs/O2VfYUdV0jGl63ed20IljeblxKEKlX7hIeoaV4mX
	 DIdjsbBjTnUbes8qicap3i6klj24JDqujaovlXnWjDC5tMPFJiP5xMIGMZd4PMPR/KMLS
	 EHB53H8kQwEYoqYz2TL2qSbCsqNEz/d/TvYVAPUokYptJ8RHJvjgRNBAVlH+tLbyH3RAT
	 h8uM4wGL5vNRKldaYB65ptWZW5xWh59AEXyUVh5GHJcWiyt7N2l/zAXAfUzXG6ICz0cCo
	 2NKGDSqpZSsHCqX65jgMvyEL3C/I3Seoy3hgdrWOX4sSOpiAm7t2zvdll4sB2hXao2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974381;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=tH+tRkaa5kzQoowk5pvK7JDSVHi30A9mZGIdwS2eHFg=;
	b=VebMH2eJrIYaFbObTKBS99tQCjfcJe8G+rgXQzykeEJYBaca/Y9z1BZ5vGy1ZANyX1Ce
	 BtacRHn02S9ineFQOsHWo4zFK2rlolG5Vuc731roSdAEyOGFnkdNlI/l5H1u3IQEyLAG6
	 ZdzHTTOnJXYP05I53MKaZ6iFaPuInwkAd2Gm5WI4uZkvB/GIeyIEb9q7mUIYtSdVo3Kdk
	 dKsiuzWANqxxcCX0dD9Ws0YTE8q1kIFZWN9+EzDh/KSTSngegg6A3fVVjd896qBbhwezb
	 vGgXk/zFk3CkWh25B8r8Nd66v64Z9v+rSEi0RLvOEPPXmo8JOrxIEFEo8fxGC8ipSYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkBTBqE8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DB6606A323
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 17:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkBTBqE8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7D481F00897;
	Sun, 29 Nov 2026 17:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795974381;
	bh=tH+tRkaa5kzQoowk5pvK7JDSVHi30A9mZGIdwS2eHFg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YkBTBqE82ynjVI8CJ/rAxmGZEXjz4HtB1AlZkyJDgdMbE9u9qYpajG4rK8tEsvg+5
	 qDgrg7JUynDUEL6nmDUrBJ74PEZ1s6uedApc1eJNoInt7cmhDy4ONe8hRFY25opMHy
	 bl3QQMmtdxTosCIxmx2LDgpgwVqH3HWY1BRLrWRd4FrkWZ9qvvZv546jW8w3DKDmT9
	 LiNyhnH0h+IZ7vQXHD5dvQLld/w7F/+4vx/f0QzKv+Dz+b6quCAPfx0ua75lVpiRXK
	 pJ9ipa08wjYA4FHDIgOHBBVUMhrtjN4SMSJobcIBGxcaMD0WZiD8jmBTrxRxYB8Fgt
	 Duexg1h9RXyuw==
Message-ID: <sashiko-outbox-239849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] phy: renesas: rcar-gen5-mpphy: Document how to
 obtain firmware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261129173739.282027-3-marek.vasut+renesas@mailbox.org>
References: <20261129173739.282027-1-marek.vasut+renesas@mailbox.org>
 <20261129173739.282027-3-marek.vasut+renesas@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 17:46:20 +0000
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
- [Low] docs: phy: index.rst not included in any parent Sphinx toctree
--

commit 0620f54604929db5c8b313bfd373635335e0e036
Author: Marek Vasut <marek.vasut+renesas@mailbox.org>

phy: renesas: rcar-gen5-mpphy: Document how to obtain firmware

This commit adds documentation on how to extract and verify the binary
firmware for the Renesas R-Car X5H Multi-Protocol PHY.

> diff --git a/Documentation/phy/index.rst b/Documentation/phy/index.rst
> new file mode 100644
> index 0000000000000..f61cf6f1c459e
> --- /dev/null
> +++ b/Documentation/phy/index.rst
> @@ -0,0 +1,10 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +=3D=3D=3D
> +PHY
> +=3D=3D=3D
> +
> +.. toctree::
> +    :maxdepth: 1
> +
> +    renesas-rcar-gen5-mpphy-firmware

[Severity: Low]
Does Documentation/phy/index.rst need to be added to a parent toctree, or
should renesas-rcar-gen5-mpphy-firmware.rst live under the existing
Documentation/driver-api/phy/ directory instead?

As written, nothing references Documentation/phy/index.rst, so running
make htmldocs emits a Sphinx "document isn't included in any toctree"
warning and leaves the new page unlinked from the main documentation
hierarchy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129173739.2820=
27-1-marek.vasut+renesas@mailbox.org?part=3D3
