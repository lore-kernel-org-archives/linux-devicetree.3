Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020345;
	b=OaBkC+Y5rVSPHOPAd52VOBZDmxv1oTfEHnKMonQ+ubJ4KItalscXAEGY3X5+qFGuLO3q
	 mcpd6hpmkivinuejjnPdEo8Nzd/CD44dSecvzAmF/Mv4hcHe1vK3ayHx37/UM5kajmCbR
	 eyrnraWZmxVZsAYGd12la3NmQLjbYa30niIyXor8Caklxm5YmXGOZ1zBbcXZJx9C7hFjo
	 8GqUyiSYcx8964JOTDX5LTRr7c7hq30S2J+H9tmxlL52vrxy+ObWiQmoyhFzsJg9zMfAH
	 Y1Rp+BUopQAyBopELp1gnBQYArVq96SwPXn58mF1bDX1lkCEyQFXB0YtAukDLg/1ZGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020345;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CMOi3+yDqwCxMGnd8tUNvL33tw8a4zmXdgfGA3Az+ZM=;
	b=ywtqtWeZG2x0tBEKXSBqpTZ0YVJ3ej4WdN4hxX47AyEw5qgsR0PJn8PwRb0WldzusflG
	 l9WSUwbw4qsgh333RHOfDoWqm4FBYpQYqcs9CAgAhgsFXf3pYFYiyrdNVIZnUdtvNBYY9
	 IBqI4sEfZBP2AUdt+jel/dyytb5GbNc9df9Q3n0VOangtgy58GqeYXKp8e2829kipyqTu
	 Gb7lieAxBPrkZF2GnrozVZszRH+XK4djoXn1OI2DeIgxOrZhKSiqIojL3DNGb6a6TfinW
	 EdIgX0P4jE/mkWbFe0VDfkMz9utCupON4bQqiR0n4DJcihNrnd8GBrcXM2BT70JE77g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQ38EN7R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D5060A2625
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQ38EN7R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76C631F0089A;
	Mon, 30 Nov 2026 06:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796020344;
	bh=CMOi3+yDqwCxMGnd8tUNvL33tw8a4zmXdgfGA3Az+ZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dQ38EN7R3h2jhFyYR2d619FAvJyxjUqJ7Pi4QoGOiYLRkTi0UL3GxciSGmfQ+evta
	 plk0US05JGk3hzZHUCT7PkyyL5sr3x8DxZxqjp3k9YAWtnfw2lhb6qZ6PSi9H+mHRo
	 Awv/xWXjF6xcPVUB9XskR7rgUWznvIh/E3CbcOgIu/oThqKAg3BXoiBDt05wodBM3M
	 2yHomKQCrVYwgXHph6WPuNYR8lCtmNnEDHfsT/m+491FaRrvTLuGALXl0Fv5UWR4Lt
	 romjNAVJULRZmmZdyX88shTtjFdQqWnSqB5RZfDnPuvwhYRQYyTP4c9mwV4gwcFFiK
	 5ooZwDroj51JQ==
Date: Sun, 29 Nov 2026 22:32:23 -0800
From: Drew Fustini <fustini@kernel.org>
To: Joel Stanley <joel@jms.id.au>
Cc: Paul Walmsley <pjw@kernel.org>, Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Anup Patel <anup@brainfault.org>,
	Nicholas Piggin <npiggin@gmail.com>,
	Michael Ellerman <mpe@kernel.org>,
	Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v4 0/6] riscv: dts: tenstorrent: Add Atlantis platform
Message-ID: <aw0Yd6ZI10_Xwt53@x1gen8>
References: <20261127061432.17306-1-joel@jms.id.au>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127061432.17306-1-joel@jms.id.au>

On Fri, Nov 27, 2026 at 04:44:20PM +1030, Joel Stanley wrote:
> Add initial support for the Tenstorrent Atlantis platform, based on the
> Atlantis SoC featuring 8x RVA23-compliant Tenstorrent Ascalon-XG cores.
> 
> The series adds a bare bones device tree with the CPU, interrupt
> controllers and a UART.
> 
> Patches 1 to 5 add compatibles or extensions to existing bindings.
> 
> This version drops the aclint mtimer binding patch, which will be posted
> as a standalone series along with converting the relevant boards. The
> Atlantis device tree omits that node for now.
> 
> The series has been boot tested on QEMU and internal development
> platforms.
> 
> v3:
> https://lore.kernel.org/linux-riscv/20261109051050.105623-1-joel@jms.id.au/
> 
> Changes since v3:
>  - Drop mtimer binding document, will be posted independently
>  - Remove mtimer node from dtsi until binding is finalised
>  - Reorder properties to pass strict style checking
>  - Use the correct value for the timebase property
>  - Add cpus label to cpus node
> 
> Changes since v2:
>  - Fixes to prcm_rcpu and aplic dt nodes
>  - Drop uart1 clock override. UART now depends on a working PRCM driver
>  - Drop bootargs console=ttyS0 in favour of stdout-path
>  - Justify aclint mtimer bindings
> 
> Changes since v1:
>  - Rework mtimer bindings, fix reg property, update compatible and use
>    priv spec as reference
>  - Drop Drew's sob from bindings patches I wrote
>  - Add Drew's co-developed-by to dts patch
>  - Correct aplic num-sources
> 
> 
> Drew Fustini (1):
>   dt-bindings: riscv: add Smrnmi extension description
> 
> Joel Stanley (5):
>   dt-bindings: aplic: Add Tenstorrent Atlantis compatible
>   dt-bindings: imsics: Add Tenstorrent Atlantis compatible
>   dt-bindings: riscv: cpus: Add Tenstorrent Ascalon
>   dt-bindings: riscv: Add Tenstorrent Atlantis platform
>   riscv: dts: tenstorrent: Add Atlantis platform
> 
>  .../interrupt-controller/riscv,aplic.yaml     |   1 +
>  .../interrupt-controller/riscv,imsics.yaml    |   1 +
>  .../devicetree/bindings/riscv/cpus.yaml       |   5 +
>  .../devicetree/bindings/riscv/extensions.yaml |   6 +
>  .../bindings/riscv/tenstorrent.yaml           |   4 +
>  arch/riscv/boot/dts/tenstorrent/Makefile      |   1 +
>  .../boot/dts/tenstorrent/atlantis-evb.dts     |  29 ++
>  .../boot/dts/tenstorrent/atlantis-soc.dtsi    | 467 ++++++++++++++++++
>  8 files changed, 514 insertions(+)
>  create mode 100644 arch/riscv/boot/dts/tenstorrent/atlantis-evb.dts
>  create mode 100644 arch/riscv/boot/dts/tenstorrent/atlantis-soc.dtsi
> 
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> -- 
> 2.47.3

I have applied the series to tenstorrent-dt-for-next:

  [1/6] dt-bindings: aplic: Add Tenstorrent Atlantis compatible
        https://git.kernel.org/tenstorrent/c/6ae0877463b9
  [2/6] dt-bindings: imsics: Add Tenstorrent Atlantis compatible
        https://git.kernel.org/tenstorrent/c/ddda07bb444d
  [3/6] dt-bindings: riscv: cpus: Add Tenstorrent Ascalon
        https://git.kernel.org/tenstorrent/c/ad5afa11a6bb
  [4/6] dt-bindings: riscv: add Smrnmi extension description
        https://git.kernel.org/tenstorrent/c/981f71313589
  [5/6] dt-bindings: riscv: Add Tenstorrent Atlantis platform
        https://git.kernel.org/tenstorrent/c/0b33e00aef78
  [6/6] riscv: dts: tenstorrent: Add Atlantis platform
        https://git.kernel.org/tenstorrent/c/77d9e5c06412

Thanks,
Drew
