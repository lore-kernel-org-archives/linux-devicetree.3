Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854469;
	b=BNWK25Z28U/eGZnl0gvB58v3QBXlUgdZH5axYbYmYGogYtEa6kK71vtGHSasxSIEkGjs
	 r4bOku+C5WQIKAcaUNnLo0ynqGQgiWL+PcivLFyCoUroivlfvxIHVwrg7+1eFEetFUpK0
	 J82w1Gk/2nbLIMciNH5hgynvMHMFMHeRvNOBqdynXvdos7NvFF6nkzi6V4L1O11Dw/Lbl
	 zGpsmbkeqIXLiJUXdodttIdftrDShz01kBjouM08PdbN+cYy/ovWUb/NxL/eSoOXIV02d
	 bGTes5Hrlv1CbiDLPE1SOHyuIwYOinbR6V+4WeDbTi3uHPGTbQCFOgp+7od4qVnFvCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854469;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zU+oiOiema295SYSQWG3Gg+jtzOqyd+ZxOKEbqrZe5Q=;
	b=d3JWSZ8l0rHZowRW3K/kuouvHAxNIdEouo2ynZHBF3YEq63lPm4oEeu4qDz23v7yXoII
	 NBFb5cXHjJRST6dQE/ChXXv4Bs2eN0Lj4sJGrT8F/NmFXyU28bGAOh0WE/ScE+A7uweo6
	 fbFiKyiZAWrltxqRZb9fZE7vgCiiQJi7cdPBwSymuA2Xs4V/Dkek7uC3MfLkAobjfcoNs
	 FCLxs4cqggqSHmdUqxM1kcbhbXuo3iQJDRhoDKPpygErHFYGVKi6yDKm0kKqBsV8SIY6h
	 sA16KLE2n2YWHtYL/K3+vt0H/qQ7QezyT4clJhtM0C1SgqoPHCJy8sr4RucK8qHlqnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EocPguHW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B536606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EocPguHW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7790B1F0092B;
	Wed,  9 Dec 2026 22:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854468;
	bh=zU+oiOiema295SYSQWG3Gg+jtzOqyd+ZxOKEbqrZe5Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EocPguHWEJu8g5r+bGDEF8JhsbJ5Sm5JLk89ZRoQumx/bhMGwHe8NIT1eszv+T/0C
	 PX8nfXJjy0cn7p5t/ic0IH+kzqC8qVHSnPyqNsNVLoASa/8aq5S9GVfoR0FHZO6+vR
	 kk0ZSUb4f/OXiOj3LCYo5uMe36OheQ/TrNON15RkXxYM4ZngDNt4PldIoLNNNDnCuY
	 41jUzIthFO0EbyLNLCSHSTNBFQ/zbcQd+BMFD0UP4Z9hDnigyg9d2lL8s2tgwIJ8fH
	 7ET7thw7TS/OglSb5UtEmHSJJXssPweJ21enEhay18Vjq07a0cYk+Vh5GEee1QFiLS
	 6FlZcYGG+hNFw==
Message-ID: <sashiko-outbox-259776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/7] soc: qcom: pd-mapper: Add SM7125 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erikas Bitovtas" <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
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
Date: Wed, 09 Dec 2026 22:14:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] soc: qcom: pd-mapper: Author and Signed-off-by email addresses
  do not match
--

commit 4fbabf95f868a19383302eb8e475ad0c03cbb7ec
Author: Vitalii Skorkin <nikroksm@mail.ru>

> soc: qcom: pd-mapper: Add SM7125 support
>
> SM7125 uses the same protection domains as SC7180. Add it to the list of
> supported platforms.
>
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>

[Severity: High]
Should the Author and Signed-off-by email addresses match?

The Author header uses nikroksm@mail.ru, while the Signed-off-by trailer
uses nikroks@mainlining.org.  This triggers a checkpatch.pl mismatch
warning and leaves inconsistent author attribution compared to the earlier
commits in this series (such as commit "soc: qcom: pd-mapper: Add CDSP
domain to SC7180"), which use nikroksm@mail.ru in both places.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-sm7125-sam=
sung-remoteprocs-v3-0-1362e367ffa3@gmail.com?part=3D4
