Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270043;
	b=PxN01NfqrIw91/lWPy8tYj5mwaC1o412QpMtSZNKYGt5gU/eEn7K3nq5cA3AUUFDYR/e
	 4UjFYmlUUzcZkHDLGGcgjRmVry2BK5V7FPc+I/skImi9tKbn24hiiUJrlTvSpD5PxiH7X
	 fq2+4I8HswC7uBraJernIB5sKGm1+EyLv7ucyol+RukYlD4T6zKEaIUYkZGVHAa12bk5U
	 0Pv+0SyZqUHt2teNuLhPpuuiJq2y4VG9zaSHI2Rd5Fex9PtwjMaT3YHXTguY9nNEgoYMe
	 kDq11suFoVrOY6i3+e4bSGtY6/nt4QT/SYC1FRxL/heAtHVva3EojtsbY1Ey+57OgFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m7RfDH7vL1Qpju0MTlO1GrJcGrqznAkjrWyeI+KBweY=;
	b=H3yzV5cwmUNGnV1jiS+XFLj7mnHoFDnQMqwLqLVGZYV9D97qpC5oueyz6kwFiV/nJigv
	 y8RBLcnLMm2KM3tQyt2p7Hn8ti4jNMT9nKeau7zT+suY32eXd6CKTA20ljt7D2b1yMtWJ
	 OmcyX5xZ8Dk9/YEj/1wj1zC9nCQrWl3UD5vtJF8kYfxX0jcEfFo23JLllLBSZQZ4Gza56
	 YnPE7rVW4THhlmR4lOWqgz4q2plVSHeux8iMOpzBMvvTTHdtYvPNbmpkvm2n+FxzSm6NC
	 AyaTHTueleNE64nOXUXXLI6BzbD4fMk3DdMunzjQJX+QPq5u+IiwfK6D/s2sbm3k+7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBabodJh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4264B606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBabodJh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C691F00936;
	Mon, 14 Dec 2026 17:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270042;
	bh=m7RfDH7vL1Qpju0MTlO1GrJcGrqznAkjrWyeI+KBweY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UBabodJh8/c7oY3JFan6qV0YXF+Axuj4WObkDG0uKsaqZZ+djdgFxEcoWqyObOwH8
	 vKP/bbBIKVbaBkSyuIV5wrv/nrMC/bt9MHdEUUr5LDQ2EqikqqG70oMslRC1DsldJl
	 EFuyOOXVqoSrDRcGbCp3KB9CFA9PwDCnbrkjuzfxsdpkYeoJ9QgpM3rYql6g6NYxrd
	 ADXLl8sEMgsJZltktuFw25d4Obp+eLNVIciq73XX+AIUFhU2yQHqe3wOUoho5+vsOd
	 LkjIqBOTa9t6zAB4pZ+2byF1CHEFMeN5E52U/oFuBJH3U2vprU4qvlVDPzAiQDc4vW
	 9vBRlxOsDFNBg==
Message-ID: <sashiko-outbox-269181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add CSOT
 and Tianma DT variants
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stanislav Zaikin" <zstaseg@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214172723.674944-5-zstaseg@gmail.com>
References: <20261214172723.674944-1-zstaseg@gmail.com>
 <20261214172723.674944-5-zstaseg@gmail.com>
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
Date: Mon, 14 Dec 2026 17:40:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: taoyao panel variants share identical root
  compatible
--

commit 6aa8b6cff51e90778d6875424476a8e5b29f8ad6
Author: Stanislav Zaikin <zstaseg@gmail.com>

arm64: dts: qcom: sm7325-xiaomi-taoyao: Add CSOT and Tianma DT variants

This commit splits sm7325-xiaomi-taoyao.dts into a common dtsi and
per-panel CSOT and Tianma DTS files, moving the Goodix touchscreen into
the CSOT variant.

> diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts b/arc=
h/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts
> new file mode 100644
> index 0000000000000..cf9645cc3def7
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts
> @@ -0,0 +1,37 @@

[ ... ]

> +/ {
> +	model =3D "Xiaomi 12 Lite 5G (CSOT)";
> +	compatible =3D "xiaomi,taoyao", "qcom,sm7325";
> +};

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts b/a=
rch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts
> new file mode 100644
> index 0000000000000..c3be1a2822e73
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts
> @@ -0,0 +1,13 @@

[ ... ]

> +/ {
> +	model =3D "Xiaomi 12 Lite 5G (Tianma)";
> +	compatible =3D "xiaomi,taoyao", "qcom,sm7325";
> +};

[Severity: Low]
Should the CSOT and Tianma variants each declare a variant-specific root
compatible ahead of "xiaomi,taoyao"?

With both DTBs emitting the same root compatible list, firmware or
bootloaders performing compatible-based multi-DTB selection cannot
distinguish the two hardware variants, and changing this later requires a
DT ABI update.

Qualcomm panel splits such as 2f7fbbe5931b ("dt-bindings: arm: qcom:
Document Xiaomi elish panel variants") and 486016647782 ("arm64: dts:
qcom: sm8250-xiaomi-elish: Fix compatibles") give each variant its own
compatible while keeping the generic board compatible as a fallback.

Updating Documentation/devicetree/bindings/arm/qcom.yaml to document
"xiaomi,taoyao-csot" and "xiaomi,taoyao-tianma" (falling back to
"xiaomi,taoyao" and "qcom,sm7325") and using them here would allow each
variant to be identified.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214172723.6749=
44-1-zstaseg@gmail.com?part=3D4
