Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918360;
	b=c62ZMavwc2GtUmpJVE5DM7qIj8OkjC1RsxvWGrFjrnR75Ppg9DvvyNnBAPj+c2S4FJbk
	 6jYWstyRcgmUjoaHmePCqlaSPqevMXf6qh4GChCqadFICwudY+1VS2em9bxEX+8xNe1Qv
	 9VZnYOAG7B4A9r0a8sfPyAi3pA3Mr5Mf6UKAMfsGPsPzBY4qTbSj1eEGzHpiMJC/UZ2VP
	 5Z85G7Qvv2yCl72Zxoxr0phdOioq4RwYJfbl6hmiOaoF5+aVLbxpIC8ZExnTSGG5cZElc
	 vR9efptY93MfIT0q7c62SXqVBDJslUtUBJ+59LHIFk/ZG3SFSYBo6ofMZYRwcEtyV5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918360;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QsdFR5BmmdeJJeZyWtV4Xj5lTEh0NmsNpca8QDkBRSc=;
	b=S6sM9FTKItsFvLHU281ByWYUQm/pUtWP4bVOoUoeq0GRJhumze98BzeCx3lnPzu/4aju
	 w/tHHkTDTYRemG9MLo8NmHW6V9Bb+IJw9gVOelEB7kBTTJVxKeSAqESTyhUkhtAaFBE+H
	 PuHFkTRnYYtrii+58tV+kOOCGx/CBrV9EnDTmlUfkJM4cuY9jzENe1l85rRCEDcE9tQwI
	 uintAy+NU7XNaPKiNTJtPzDToO3XIz6Er0ymKpt0bWsawcRe4k84NrXdrvsdInGGnQHe5
	 PxYRRrAgFSZJVixOgKz9t3FZCGoXoXYvsIfE9YTmXSJubDR5VL0/yTUkcZMmai62RCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9nz5O9b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E22606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9nz5O9b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060F01F0092B;
	Thu, 10 Dec 2026 15:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918360;
	bh=QsdFR5BmmdeJJeZyWtV4Xj5lTEh0NmsNpca8QDkBRSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G9nz5O9bqRt4y1BlO9FrdGUycJG1/B9gpH/VQaMO8P1qBy7NR630S6i2ATqcWzn+H
	 oGE8+IkFCbXgFVD0Nb8InBuBTmReg9UUogbfTbkktF3Kl1tXpAIf3cfavSSxd8lFnI
	 jVbhGSZISpkVNdVy0I3uzrjthLZhxQbrq56G/hM5uzorNoCJg1FLyKgBjPral/ZYIT
	 gAYK7HfCwCJOo09tlHI4KOCMjw4DJDWgXrrnIrF88l/OguytzwSQoM9LLxuFaP19ny
	 BbWS/PwcfyuM0TW2aK+HmQH7TYKSkSTtWthdKxTkKH7699DYDjoznKujpIxK9Pu0ky
	 gR2s3+NKMHphA==
Message-ID: <sashiko-outbox-261530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/21] phy: cadence-torrent: rename symbols to
 prepare for rewrite
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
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
Date: Thu, 10 Dec 2026 15:59:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: cadence-torrent: commit message contradicts diff on moved
  helpers
--

commit 8282713248a559f6715551dab3399b398bcc2861
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: rename symbols to prepare for rewrite

This commit renames structs, fields, and functions in the Cadence Torrent
PHY driver to shorter tp_ names and adds section-header banners in
preparation for a driver rewrite.

> Move clock-provider, reset, power management, port configuration and
> DisplayPort helpers into functional groups to make subsequent changes
> easier to follow.

[Severity: Low]
Is this paragraph accurate about what the patch moves?

None of the clock-provider, reset (tp_of_get_reset()), power management
(tp_suspend_noirq(), tp_resume_noirq()), or port configuration
(tp_phy_init(), cdns_torrent_phy_configure_multilink()) helpers are
relocated in this commit.

The only code moves are relocating the three refclk struct definitions
and shifting tp_dptx_wait_pma_cmn_ready() above tp_dp_run(), alongside
inserting four section-header banners.

Later patches in the series (commit "phy: cadence-torrent: unify link
configuration in the probe" and commit "phy: cadence-torrent: rewrite
Torrent PHY driver") finish reorganizing the file, so this commit message
should describe only what this patch actually moves.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D5
