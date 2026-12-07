Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633127;
	b=K82X6E0A0LHICanSa6IaF/20KOBn8pOCJZuyKiiC6dQ8qL4QN3ffKKIzZ9I0SwH8lPBO
	 5TneYR0Hm2C4G6tBQmJIk8EWV8cuJ5inHOuidaCuj12rL+PDwlAY50vh+rNSMbbHyIYKa
	 SNdpf/T/bxWUYAlYSPkFwIoU5Kjgm2Saw+x0EPmOb7fF8rbvSlUf4/48SNVe0i3GYsIQh
	 cJJmgRMSZNuLDE7Ev8Z62it2+ulK/1Opw0L5rnRFeZ1n8xa7GLIjlC9n7M1wB4crsF5s4
	 5YyE41lzrAgETOLfKSfEQ+pvF/mAP2pwLyZ4vjnhKsolzcGmqY9Y73r6elVluqelIDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=smun5LiNNT8BpJXF18geoz6yiQQwWjzy/oAzQNaLJ48=;
	b=uMmZbBmosSxtsjkRboFDfPnsLb2b8frhq/hnhwglDRC6yFIk8M0bnMhBGd5XDPPeiyLm
	 b7/eYAB5N8CBB2dN9DR0jHYB+TozDR0cNPCbnRYPAMKMPPHBf39nQF2MUaXkFYW4C3Die
	 /Cqino8Ieq0qFQ9IdaSWXbroK9H05xez7iPuKBM9XRQ4UU/OwJJatt2vIrJX1sK3viqQd
	 8hbnlV+MefwSIxsW0pklzSktuEIFE2nT2jQfdK+akJzd5ldtsTnMCoOjOU3TttAN7CTSS
	 85iLmSa87gVqWk7hG+o0d1ymOL/VWOovW/AsQfqylC3ZXABa4qKkFs7jjh21fzXFYiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ot7VuByX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0CD606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ot7VuByX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA1261F0093B;
	Mon,  7 Dec 2026 08:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633127;
	bh=smun5LiNNT8BpJXF18geoz6yiQQwWjzy/oAzQNaLJ48=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ot7VuByXLzg7pl1RBrcT3PmDInZD4wMpceRMJoEieRPdek+4ZS9IP6yPBG+hA03Nz
	 NNPsEueeoNcO8GD4dBcgi7dXwL6YDxS2As0RH+7+L1/iNlx+/vBfIP9FPOB5Vrqq2+
	 hEgP8TPC6q3ynGSOAaD82U+QJOvXc3PzhAlcRH87ylZxTR/1SdCowXCXevp94NUu/K
	 xnUjijBYcD5RhLGsp/EHnG9L7CUtSNHmuzn7nS1xbTaUMsg+cQK7zIaPOk5hycJdIn
	 9E7i1YsYP2r+JRWP22DgUa2CuWRSo8XFeAzaq4yS8aCZ/WRQJCqQbyhGxROLp9OMLo
	 n6/RnCq/CRG0g==
Message-ID: <sashiko-outbox-253614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/22] ARM: dts: samsung: exynos3250-rinato: sort all
 properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Henrik Grimler" <henrik.grimler@axis.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-9-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
 <20261207-exynos-arm-cleanup2-v1-9-d703c6e16ec3@grimler.se>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:45:26 +0000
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
- [Low] ARM: dts: exynos3250-rinato: commit message overstates property
  sorting
--

commit b9b988e7c015f127cfca843f69c5aa50b99ff844
Author: Henrik Grimler <henrik.grimler@axis.com>

> ARM: dts: samsung: exynos3250-rinato: sort all properties
>
> compatible and reg should be places first, the vendor prefixed
> properties be placed last before status, and the other properties be
> sorted alphabetically. Fix it up, to make the nodes easier to follow,
> and to fix warnings from dt-check-style in strict mode like:
>
>   samsung/exynos3250-rinato.dts:50: [property-order] property 'label' out=
 of canonical order (should sort before 'linux,code')
>   samsung/exynos3250-rinato.dts:72: [property-order] property 'reg' out o=
f canonical order (should sort before 'interrupts')
>
> Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>

[Severity: Low]
Does the commit message accurately describe what this patch changes?

The subject and body claim that all properties are sorted and that other
properties are sorted alphabetically, but the diff only follows the canonic=
al
group and pairing order checked by scripts/dtc/dt-check-style in strict mod=
e.

Even in the modified nodes, properties within a group are not alphabetical:
in power-key, debounce-interval stays after gpios and label; in &mshc_0 and
&mshc_1, bus-width stays after pinctrl-names and samsung,dw-mshc-sdr-timing
stays before samsung,dw-mshc-ddr-timing.

The message also omits the pinctrl-0 before pinctrl-names pairing change,
which is the only edit in &pinctrl_0 and &pinctrl_1.  Updating the commit
message to describe canonical group and pairing order, or sorting the
properties alphabetically within groups, would bring them in line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-exynos-arm=
-cleanup2-v1-0-d703c6e16ec3@grimler.se?part=3D9
