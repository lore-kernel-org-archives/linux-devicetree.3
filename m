Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183301;
	b=ziGBNz6zaGWlkchBYDRNr9ZKA/id/LTqCN8Tc8ccyydIxX9MumL079kNaKrIBmuqqqF/
	 t4XExMpeWvwY0Jj0WoSB+Ud8musYWOsdxRj7tRYfaDsJVoeqkJLkzSxGKVOoPwC115r4c
	 Dv2QF75Y8L//2NjCj+rdY0UhYoOrv5N2ezOgcUOXJhO5lsY00lRh9dz8+98sYH0vRnIPi
	 uSnMgctFqmtI9vwN0d+OKhdrEJpzOlNwAUEBL4lGU+cPMHyTP3uZc2dECyC66ECTT4eLm
	 +DKzYkYi9dgUeLf5fs2NnXFg0JlBY7hgQbfR4Qdrr7WUvbQpBsg/l7t9imAH+3KBRrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kgJhUxBHoi8iyi64Ac0CzNIpP0UYsxJQiL8qsdYK8Wk=;
	b=h8IPhDf6qqW8sqTGhtTb3dTNHzb3N6i4W6t3rT5ar/LK4UmsQ956zJf51lI/EQEawCQT
	 xGGrLcpktIW5JDQYDclwpVALIuv6lY6J5STlPar+UI+3CkYV0Ib0QUKsJN98faPnK5yCx
	 WQk9edttXOoLeQAg6lOAuWjpNo6tSgYtMb8anArt7Z8b+dajditEM8Xpe9hOM6ZcdUDiH
	 QUNLCymgvGoJSPDWo7TXUwfo3epytMv+Xy16LJctsizWbRmjy5r3IS8JctGrNMrT2cIcg
	 Ot+S11334Kkgi4VQB34V10O0jjW5M5LArc+NhHZ80Kmjde7rpFD4Ah2tuFrI+dOnz9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/OQkQ6X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF6D606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 17:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/OQkQ6X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1C41F00936;
	Sun, 13 Dec 2026 17:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183301;
	bh=kgJhUxBHoi8iyi64Ac0CzNIpP0UYsxJQiL8qsdYK8Wk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y/OQkQ6XWXMkAItOG3H/V2AJHRkqh6S2GHbvS67n/2tfekOgb2iQ4bjAOfdHijgF1
	 w798eWsNSEFFsnN1tMmCy+fcXGtWUjS/9gIjNqQLz0f2V4H4yxG7icK8Dcz0XL3UtY
	 FRf56XdGiDCqcSRwX2vq/UvK/XbbPP3B/f1TEt+rhzTs70O0Nfwqft0eAbAAFT+mXy
	 ZxH/ZZK6vfo43kH5kZIYZeqKZ+4xd1MYVbWbmQk4Nde6Dl+4cKoMW4XfiLnUdIVT2d
	 fO/G9uehdKbt8y8JFbJUsZKWkAYhvQHF4c0znXOg1Y3KUfucR9ELdp2t5/PjTLRBIC
	 vMM/fyvnf0TlA==
Message-ID: <sashiko-outbox-267095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] arm64: dts: qcom: sm8550: fix the swr2 port
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213172722.9618-1-zy349931@163.com>
References: <20261213171731.26596-1-zy349931@163.com>
 <20261213172722.9618-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 17:35:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: missing Fixes trailer for commit 0d3ab4b8d41e
- [Low] arm64: dts: qcom: ephemeral v3 and folding notes above tear-off
  line
--

commit d635f8f6ff5d27983f8295260abc77c3557af7f7
Author: Yong Zhang <zy349931@163.com>

> arm64: dts: qcom: sm8550: fix the swr2 port configuration
>
> The TX SoundWire controller at 6d30000 has one output port, so adding it
> to the port tables shifts the DAI indexes by one.  The capture links still
> point at <&swr2 0>, which now selects that output port instead of the fir=
st
> input port, so they no longer reach the microphone.  Point them at
> <&swr2 1>, matching the port order introduced by the sm8550.dtsi change.
>
> The sm8550.dtsi part of this fix is already in your tree as commit
> 0d3ab4b8d41e ("arm64: dts: qcom: sm8550: fix the swr2 port configuration"=
);
> v3 only carries the four board files on top of it, so that it applies
> cleanly.  Feel free to fold it into that commit.

[Severity: Low]
Should this paragraph move below the "---" tear-off line so git am strips
it automatically?  Revision notes and branch-relative folding instructions
do not belong in the permanent changelog, and the SHA can go stale if the
earlier commit is rebased or amended.

If applied standalone rather than folded, this will also leave two commits
with the exact same subject line.

>
> The same change is used on the Xiaomi Pad 6S Pro (sm8550) and capture
> works there.
>
> Signed-off-by: Yong Zhang <zy349931@163.com>

[Severity: Low]
Unless this is folded into commit 0d3ab4b8d41e ("arm64: dts: qcom: sm8550:
fix the swr2 port configuration"), should it include:

  Fixes: 0d3ab4b8d41e ("arm64: dts: qcom: sm8550: fix the swr2 port configu=
ration")

That commit already carries a Fixes: tag, so stable trees could pick it up
without this companion fix and break WCD microphone capture on these four
boards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213172722.9618=
-1-zy349931@163.com?part=3D1
