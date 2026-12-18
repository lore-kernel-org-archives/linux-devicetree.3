Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588553;
	b=VCrejApILk6/ljxzMuc/XeMPOmEbWDdtxTlIJXI7frRFGA8QmrHEJwo/DbuWaAy9RV0m
	 0pjf92rAq+a41rls6LrqZUi2fHcy+++S1lLy5UgJck7IJveEoGh9i+nmJrYts5L5e4JvD
	 +lTzLTHxyDBJU9nwtyEj3KDDbslEyXFtgHNaJ/gsexN+lAQllKjKp3oPvTGyGgQlT7DDT
	 bTQbGVxrR5vTZ3HsJfaI9CLQkzNTK1S+8O9j6fQafaPMBdbBm51iMVNhWDJGwYwbCOy8o
	 12ctAU4vFXAmH8cXQSYAzGwXbmf+pCLn56JY22FLyhU9BdQZiLnBrOcN1foCoVs0RiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588553;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=9Fm+avDdbHpW7Et0I/Fhy3PWIP/3p1jZqS2O5DcGo6U=;
	b=SKqAI1lH1Gz//JZGino+oVBI6NZg97zWSorvQvUkVbDV9mTEHNk1TfTcDlKEWEtSJ7jC
	 Sdio7YRxPz6enNm9qgtIW1rG7L0MC0hRTZKk1zMrqTl4lPZXtXy5uywbYxY9FbuvWNQYN
	 20XHu7w7LhUlHqnCbKAejmDobtpg/qN9mJva+vIWeJrfezXAqMX3zqKBC+HS4F6Xlwymw
	 COsrL1/XHb4geQYw7T44i/LVyY2wN4tDqpTqi6CDNMEC0wTowhUzbtn/r2NSKf9LQbOBb
	 xUgpMAQFEDVlF7dGzc3pWbw2wMeepb9wwoSssOKcHLBtNxQapZswpZ2CX1Uf9xSoHaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mwvKdBYZ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D852C606A334
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D852C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mwvKdBYZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2309C1A1B1B;
	Fri, 18 Dec 2026 10:09:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DF69C6054E;
	Fri, 18 Dec 2026 10:09:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5154D103C10BC;
	Fri, 18 Dec 2026 11:09:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797588548; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=9Fm+avDdbHpW7Et0I/Fhy3PWIP/3p1jZqS2O5DcGo6U=;
	b=mwvKdBYZ4e5BamAoonbyUGEkbIMmKHYSAkp/MyOl4wKDNUWyUblnIjmGa7NBGcl015M7rt
	ZbBY3qIuem+PaTksC5pU7/tfMEG2NEN1749yQQQ8Ktm5J5VlcPaOg4jkTB2v5+n45OcOKA
	xVey0CdRh4MvXhMpSebCKUKGZw7HZk4BnptmxhHz/0Gi4CLCGVBMbKGJA5eIQis4yk7Lzr
	7tfY/QlKQ2VMua8nBXj94aQH/W679Bk7PWHdpFffNzYr2yz6IfTtnnBKiCnHD9GE7CTfNh
	PHUvbBI+4RcqbTAEc/G7VD8JLsRhy1onY7vt2fjgpz8jl5DAroDNc8djhfeZXg==
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 5/7] rust: drm: add bridge consumer abstractions
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Albert Esteve <aesteve@redhat.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Igor Korotin <igor.korotin@linux.dev>, rust-for-linux@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, mripard@kernel.org, 
 luca.ceresoli@bootlin.com
In-Reply-To: <20261216-drm_bridge_bindings-v1-5-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-5-6d6239c260c0@redhat.com>
Date: Fri, 18 Dec 2026 11:08:56 +0100
Message-Id: <179758853675.846452.16436137284901992024.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hello Albert,

> Add a Rust abstraction for the DRM bridge subsystem, covering
> the consumer side of the bridge API.
>
> `Bridge` wraps a reference-counted `struct drm_bridge` and
> implements `AlwaysRefCounted`. It exposes consumer-side
> operations (attaching the bridge to an encoder chain,
> filling connector modes, and reading EDID data and notifying
> hot plug detection status) and provides the `from_of_node()`
> associated method for looking up a registered bridge by
> device tree node.
>
> `AttachFlags` wraps `enum drm_bridge_attach_flags` and allows
> combining the flags passed to `attach()`.
>
> Since `of_drm_find_and_get_bridge()` is a static inline stub
> when `CONFIG_OF` is disabled, add a C helper so that it is
> always callable from Rust bindings.
>
> Following patches will handle the producer side.
>
> Signed-off-by: Albert Esteve <aesteve@redhat.com>

...

> +/// Flags for [`Bridge::attach`].
> +#[derive(Clone, Copy)]
> +pub struct AttachFlags(bindings::drm_bridge_attach_flags);
> +
> +impl AttachFlags {
> +    /// When this flag is set the bridge shall not create a drm_connector.
> +    pub const NO_CONNECTOR: Self =
> +        Self(bindings::drm_bridge_attach_flags_DRM_BRIDGE_ATTACH_NO_CONNECTOR);
> +}

Just a wild thought here...

Maintaining the non-DRM_BRIDGE_ATTACH_NO_CONNECTOR variant is annoying, and
getting rid of it is a painful work. So I wonder whether the bridge rust
side addition would be an opportunity to enforce
DRM_BRIDGE_ATTACH_NO_CONNECTOR for all bridges using rust.

That would be an incentive to migrate drivers to a
DRM_BRIDGE_ATTACH_NO_CONNECTOR-only implementation (or a disincentive to
write rust bridge drivers?).

Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

