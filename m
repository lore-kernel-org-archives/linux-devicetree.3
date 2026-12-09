Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826811;
	b=LvgbYpoxhVrosYG0As40tSQ44VjTlZGUF4NZek2f7A7ckDa4Xw2FZy3Oa5Pt3DCHFnjj
	 +FuLNc30t/ZXzSIhP7m47BsBhRcIaVlmwgiofSkmFx8Tz8HeS6VBMT1oFiKG8+pXbwW42
	 tj5XdyCB4N2VOr7OoZ8Vh+byIHpFzCiF0A7Kfp7pBRfZ/cE3IuObBhHmA2KCRBeLCWqOR
	 8/9uebDDrPddpdaC8b/o+ftyknJXsez4OxZ2d1gkivxJf8++xbBpVHXc0z0pqKVsecqRV
	 46XUcQnIFhhRqPVdnbuDq71fF+r5TCWYPy7FhRRAgu25GpGJZOw07hPsxkby401/L1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GgHdm27/WU85o5EUqvUFWJQ4uugo2FyWsAhcfbovyFc=;
	b=3XDuXGOtseF3olhUZ1RHGDzU9hnTzMPIlx6HDhinN8IKLsCbNnkoLmWw04+K1bLNwGAx
	 s8Uvdj9wp1QaNyQYKFNKnQtDS9YJj/EBXgVsS0UkaKJ/9Explj8kaHGac+jLTVvG/es0c
	 lcbONJn3I/45mHr9H0AGB6rX43fEj8SBCnnidJOXXk+Td82xSUc3Z7zweuqNebfFF0TMp
	 xXxxrSxhaMVxCrR4fgeyhGMvbFM+r6nT2Gruvmm0QNHc35s3xyOHMi+c4yu+1RpZho8BP
	 rvIElAAcXsW4kYB0sMEbkUDraGDXTtQk6f/HQ70MG89u1DmseoeoCX5xI8xEJqs766g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SIJ/ou50";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959C9606A334
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIJ/ou50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41CA21F00A10;
	Wed,  9 Dec 2026 14:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826811;
	bh=GgHdm27/WU85o5EUqvUFWJQ4uugo2FyWsAhcfbovyFc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SIJ/ou500IsHo560orzrMAk4uCXkp3bQeu0fK0n88JC4TvKRm2BvVtO7aVr1ue34G
	 KXPpOatKbkoM1pi8LXpcuizDWGAmGIv91IzgkSERWiQUw79Hsxb+OqzLfT3h4Fvnim
	 HJL2fSL72lrGq1ipYJmt7gvlLBYDvV3j4V3At/T/wpSqoyqR/Wod/ZfVJPt0N18WIf
	 Kr9sACMTD0Tu/H8zksWUOSDXrJKX8yI8wFPFMQImSWicqFuTQvbZz+OoWFbkuet3Jj
	 qpyCFhjBWUAM3T5mhuW4xTd67lJN9IqzABbHzjv+36orLmtpIteUrpcdmiRi/3td76
	 nD4H/fTQEfmzA==
Message-ID: <sashiko-outbox-258923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur-asus-zenbook-a16: Describe the
 IR LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-topic-asus_irled-v1-1-1272f0e12ba2@oss.qualcomm.com>
References: <20261209-topic-asus_irled-v1-1-1272f0e12ba2@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 14:33:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: commit message claims camera link absent from
  diff
--

commit 220c15fc9d1124b9c42ffd1177e019df562d2ecd
Author: Jesse Casco <jesse.casco@gmail.com>

arm64: dts: qcom: glymur-asus-zenbook-a16: Describe the IR LED

This commit enables pmh0101_flash and describes the IR flash LED node
in glymur-asus-zenbook-a16-ux3607oa.dts.

> The Zenbook A16 features an IR LED, intended for use with the nearby
> HM1092 IR sensor. Describe it and link it to the camera.

[Severity: Low]
Does this commit actually link the IR LED to the camera?

The diff only enables pmh0101_flash and adds the ir_led child node, and
there is no HM1092 sensor node or flash-leds reference to ir_led in
glymur-asus-zenbook-a16-ux3607oa.dts.  Either the commit message should
drop the claim about linking to the camera, or the camera link hunk is
missing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-topic-asus=
_irled-v1-1-1272f0e12ba2@oss.qualcomm.com?part=3D1
