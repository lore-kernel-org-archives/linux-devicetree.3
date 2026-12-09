Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854501;
	b=rJlOPOPIWzvKDc7ICq3/mA4jtnh/2uDgixw9E2t54yB6rFIUX1x/xuGfZ1PU2CSWMLvR
	 XDR0Yzp9FmtPtduT/5x9yqw0CAt6UgRbWFgdXi28iVeh2u+rnubmML2eEXUjMrQzLTWep
	 yGyGX1RiLVRV43lFS/GBILpYCPu9m9BSwLHyQc1XekSaz0eDGwTSY8Xj6GVOsOOVJ9cXW
	 XfY//eH/HCMT1ajGL3z7zPc+QXiiegeb4jquTpZWgJQD3jgc7CLx71pzwp0xdAv1b1sBv
	 kFMbUxfo4d7pNh5hM40m9w2NoI/v3iNBN+O8ZjowSt+Cq0aTRUAcftrqDxanVIgJXiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dc8dwHN6d4yL1tQCRtMyAGyK7bDlmQYhmz0ARLN31sc=;
	b=qPUx8XqANOSVC5g4fe3JiHBmT3QuRCpY2f1hZA8D1XKE3CeuBhYLAUBU3HxZt0kUx3II
	 m2JkDd/87x2a9aJaQ80tl4feVWDkDzGbgq+ZAOhH+WID8VCp1MUvL6x06DMkMguk9bAUs
	 CwNiYrMXCsEAn2TYYO0CSH0itovpmmZFp4dK8wpPxp6lQrs4ILnBYVCFeFHPLLqXkSNIS
	 CRDE5kzL2DT84NKgI9nP7ZmBU0Zf+nvA6jnCeISsyIiiPei7rU7OMjY7q7irbaXTzhxcD
	 8oQ32BXgBU2Bsbbi/sPV/1bhc8nmJfPwEfJ+LkSCWaeLgOXIv0SrSTtZI+J4e+rVLEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V10MQTt+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11CB606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V10MQTt+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 563CF1F0092B;
	Wed,  9 Dec 2026 22:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854501;
	bh=dc8dwHN6d4yL1tQCRtMyAGyK7bDlmQYhmz0ARLN31sc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V10MQTt+UW7py2h8DgbqRQaHah+LY5UY1NHuu8KNHYAA+SgVkMhH7qoK0Recti+gi
	 3tXnKjUCIZC6QTRZa2u6y4k5SuMwQYdvZ8hnq2+RBiSRcLEezETytd6J0rTii+Hjr5
	 rH1Y5ITLTUY8/+vlRaEV2alPeB6moSRqSQbkSbk5YBe/7TF1qSkaMZ9OZgTv+6MXYM
	 +ixPxlQTkf9D2ym98OCIxMvfySm1pm6eUiy8rWil6oQXvmWq4tetXyxy/8pATQNt8p
	 VsfYVlukjCoeE6pyJGMevurFgq7oat0k6FJ9AhJzQSfsTBk6fZ/bokQ8cIDwjLNxIx
	 C4RLvppen/pmA==
Message-ID: <sashiko-outbox-259779@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/7] arm64: dts: qcom: sc7180: Mark ADSP as
 non-secure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erikas Bitovtas" <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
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
Date: Wed, 09 Dec 2026 22:15:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: sc7180: missing Fixes trailer for ADSP fastrpc
  node
--

commit f1eca95584d0fc88f5b80b43f99f38fc06a35032
Author: Vitalii Skorkin <nikroksm@mail.ru>

> arm64: dts: qcom: sc7180: Mark ADSP as non-secure
>
> Mark SC7180 as non-secure so user can run arbitrary programs in
> non-secure contexts on it.
>
> Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>

[Severity: Low]
Without qcom,non-secure-domain, fastrpc_rpmsg_probe() defaults the domain to
secure and registers /dev/fastrpc-adsp-secure instead of /dev/fastrpc-adsp.
Since this fixes the ADSP fastrpc node for stable tracking, should it
include:

  Fixes: a3d5fb3b084c ("arm64: dts: qcom: sc7180: Add ADSP")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-sm7125-sam=
sung-remoteprocs-v3-0-1362e367ffa3@gmail.com?part=3D2
