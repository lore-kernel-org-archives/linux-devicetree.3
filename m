Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317410;
	b=PFch1ATXCwmXm0cxSeos+BgTRVjDt78muqChjSkc1kPBAJ1LQUXNFIHNm9g8VT9nnMI0
	 4tB4VTxjbeMjoAU0C+kJ+YS+1TiWTQ6DX4u/rsQgT7mqPqbOTZ1nOGO0+T1wYTEHGp0PU
	 bXSPNOD7WWv1dVmcPndoFs6EFCD6qU7mw0dNL+AYmzMEP3Ht/9o7TUA4s0P0xY4nbjrfv
	 NYo88hhhgwqNSoTk1R7u36uJyLW6caXyqUFuFn22Nza8BKf2rhB1mwlyywWPHx0TIf7PN
	 YLKD5ypzcia/7H0WVaWGNrw7V0GBvuh3sjPsDfjWIm6m3k9tU+Oi2bcbBF9GwchiLfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317410;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eduZAHsrPkTYtuE3AtMDj3f6pis7hrCBG7tWP8j9pOM=;
	b=2sUxd5X6lFGRNjWi9xYMLeb/8+J2PFHrMfx0+5Zg3t2FLJ6NjAVUTXRRlo14576dl1P2
	 PSlnf7y+HAr0mmplT2uHFPmsN5UKpr0PXZ1kl7NwQOU2/r2xKUfslgwB6Rku3tspH52QR
	 lXRX774j5uWcrQpfVr1SdBjAJ8MfI4HaB4Cm8agQFLdg+tdkW7LYFRfd9JbVtxPH/spVC
	 qMc9cTPlTWv0dWCeL+kqlXLy5JNFZoINEhM5IqhgU71YuxzQl8NjYn6/Cg7+5bJH3BU9X
	 Qo24dXTwJTRO39oUA7aeVKd5382Az3HFT7ht/FKyDEw3BhSM6UvAtenpNnchDWEJ6tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlonY9Qr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C16606A333
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 17:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlonY9Qr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EAE41F00939;
	Thu,  3 Dec 2026 17:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317409;
	bh=eduZAHsrPkTYtuE3AtMDj3f6pis7hrCBG7tWP8j9pOM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PlonY9QrqPAEAwHhXXgfSAgwPd8so2CV6TpHDwba3VKI//JJCuJ3KhccCd9Mdl56V
	 8dpwZNIMHh65MdB12uG9SerNqtlqfe5a1PtHdUVewerWL7pNSBVoENaunvkR7gmWYr
	 PAIAAQHk1iK1jCkTw6gK/qsyVEA/2I8taMT2wfoX2rcSCEBL/3UI7hW/1qonTGEWhv
	 AZbQov3B+uilz9SAKBsR9ScSNUujhpsLN6jAfAIeSUi/ldx8h5OEjsBuA7D+YNHA+Y
	 KVxK+wxYFLFPNd6AymZzz2U1TOokJ+t0PK46T4uRDfH+D71e5lKDMZM8/+jT9Cpk8R
	 GCmnkMdC5piPQ==
Message-ID: <sashiko-outbox-248233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/18] iio: adc: ad4170-4: Fix sinc5 filter FILTER_FS
 range on AD4190-4 and AD4195-4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Janani Sunil" <janani.sunil@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-ad419x-release-v1-11-18578ab50524@analog.com>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-11-18578ab50524@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 17:03:29 +0000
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
- [Low] iio: adc: ad4170-4: commit message misstates pre-patch sinc5
  clamp lower bound
--

commit 7f67ff2acd8dd94156add9685cf1c1fe794da48d
Author: Janani Sunil <janani.sunil@analog.com>

iio: adc: ad4170-4: Fix sinc5 filter FILTER_FS range on AD4190-4 and AD4195=
-4

This commit adds a separate sinc5 FILTER_FS table starting at 4 for the
AD4190-4 and AD4195-4 in ad4170_chip_info and updates the sinc5 sample
rate calculations and clamp lower bound to use it.

> The same table supplies the lower bound filter_fs is clamped to when the
> sinc5 filter is selected, so the clamp does not lift a FILTER_FS of 1 or
> 2 to a value the part accepts.

[Severity: Low]
Is this paragraph accurate about the pre-patch code?

Before this commit, ad4170_set_filter_type() clamped setup->filter_fs
against the hardcoded AD4170_SINC5_MIN_FS macro (1) rather than the
table.  The next paragraph notes that this patch moves the clamp lower
bound to the table, which contradicts the sentence above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-ad419x-rel=
ease-v1-0-18578ab50524@analog.com?part=3D11
