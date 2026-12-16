Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411054;
	b=ZJEBF7M32foWYsZt6lEDlSe1ditgOSVUUp4JDwoORdJt/SqvoHZZMX9yiJSidCOYAnQf
	 WDNI2gQXfBoQtUQkHakGm/HO6IW+bk3lzN/KQ2GvJCVPktOlpnQi9CnwcQ7tkvbfWbgX/
	 dnRVj92JxPohHKuJ+MFTp5OvkPEZZc1+nJz4nBttNOVNjpkQSzbUXaxIh6K7hRC846f+r
	 S5gEbm6xEMI4BMSQiYgRv6+k/OoHaT2j5GoZ9AO9nkZWYj3eNUj35I4WsAKAeMSZ581aY
	 OhmVu5uw9Lak7oEaPiMyb1F3xB9W6d1ksxTJJ8kPcejgca2ci7cxkMHbo8c/K7w4bjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7x1Nmf5KONMJQ8n2g1WS4nB1dUWXYB53ozc9X7nXuLQ=;
	b=2fvMhW4E3EGY1l9zHtBW5IQO+CwpeH5K2w658Lcyc3KIFEXEFppx9c/62SvK/zTkC1q+
	 7ZuVxmRq0uZOBczT7Nbq1aF41YKzMW0K2MdGCGrkFS9iD/W5suIbwPkOikAgOUrrvEtKu
	 RS59hSgLyLYKxekgDcJ/DcW5w6RYeXCjPQN3ZZcfOzN3JGw1nNIvctgL0Y9CDLlHtRf4X
	 gSd0yJdidardvwd1oK5soQiaHx6fuYMmO2J9B+1v+TVCyAmznqxdHCzPVGJ7pxYAdNEO8
	 0td/RRqaXzxVMVfvtGCc1B3bx3DzXZ91Q5Fm5e66EH3MpOIm8smT/3uicmvkv+rAZyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olxY9+ZO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7046D606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olxY9+ZO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F2D1F01568;
	Wed, 16 Dec 2026 08:50:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411054;
	bh=7x1Nmf5KONMJQ8n2g1WS4nB1dUWXYB53ozc9X7nXuLQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=olxY9+ZOqJSeqfGVQ9qzIDz8KnJZtIj3BkBnhdM5p0Q0fMXWctfXoxCfdIsvvALYt
	 95BJfpzy3zR4t9DcIJuhOUimjBTp918HBUMxWJI377vzEc7XZi6ROUoMvgYDbylWF7
	 9gmvQ9U6ATQSH+AnQKE3nbI53fAIM4eSdlfXkUMcE4NCLeIKff3sR3jxf30i/pMP7/
	 jkPCwNjSv5Q5luut5oND+rjB+jlqRCdCmmpw7ivdnaro7Za/Nroq+c4xHQ0l7dDabp
	 WwNFgJL4GRDwbLf1R7gJAhLaVlGtcmSQE6aT+aFpLMSEBZhRiDZ1Gkih/fDwsX+ck1
	 noXm9Ghohr9ng==
Message-ID: <sashiko-outbox-272569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] rust: drm: add encoder abstraction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Albert Esteve" <aesteve@redhat.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261216-drm_bridge_bindings-v1-3-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-3-6d6239c260c0@redhat.com>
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
Date: Wed, 16 Dec 2026 08:50:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] rust: drm: non-vertical import style in encoder.rs
- [Low] rust: drm: missing #[inline] on Encoder::from_raw() and
  Encoder::as_raw()
- [Low] rust: drm: inaccurate Encoder invariants comment claiming an
  inner pointer
--

commit 038650c25b224bbe729963a9250383dac5059f6f
Author: Albert Esteve <aesteve@redhat.com>

rust: drm: add encoder abstraction

This commit adds a minimal Rust abstraction for struct drm_encoder in
rust/kernel/drm/encoder.rs and exposes it from the drm module, providing
from_raw() and as_raw() helpers for DRM bridge attach operations.

> diff --git a/rust/kernel/drm/encoder.rs b/rust/kernel/drm/encoder.rs
> new file mode 100644
> index 0000000000000..bc176175d1e27
> --- /dev/null
> +++ b/rust/kernel/drm/encoder.rs
> @@ -0,0 +1,33 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +//! DRM encoder abstractions.
> +//!
> +//! C header: [`include/drm/drm_encoder.h`](srctree/include/drm/drm_enco=
der.h)
> +
> +use crate::{bindings, types::Opaque};

[Severity: Low]
Should this follow the kernel Rust vertical import style from
Documentation/rust/coding-guidelines.rst (one imported item per line with a
trailing // comment) to avoid merge conflict churn when more imports are
added?

> +
> +/// A DRM encoder
> +///
> +/// # Invariants
> +///
> +/// The inner pointer is always a valid, non-null pointer to a `struct d=
rm_encoder`.
> +#[repr(transparent)]
> +pub struct Encoder(Opaque<bindings::drm_encoder>);

[Severity: Low]
Is this Invariants comment accurate?  Encoder wraps
Opaque<bindings::drm_encoder> inline by value rather than holding a pointer,
so the invariant is that self.0 is a valid instance of struct drm_encoder.

Encoder::from_raw() below also casts the pointer to &Self without noting the
#[repr(transparent)] layout equivalence in its safety comment.

> +
> +impl Encoder {
> +    /// Creates a reference to a [`Encoder`] from a raw pointer.
> +    ///
> +    /// # Safety
> +    ///
> +    /// `ptr` must be a valid, non-null pointer to a `struct drm_encoder=
` that
> +    /// remains valid for at least the lifetime `'a`.
> +    pub unsafe fn from_raw<'a>(ptr: *mut bindings::drm_encoder) -> &'a S=
elf {
> +        // SAFETY: Caller guarantees `ptr` is valid and lives for `'a`.
> +        unsafe { &*ptr.cast() }
> +    }
> +
> +    /// Returns the raw pointer to the underlying `struct drm_encoder`.
> +    pub fn as_raw(&self) -> *mut bindings::drm_encoder {
> +        self.0.get()
> +    }
> +}

[Severity: Low]
Should Encoder::from_raw() and Encoder::as_raw() be marked #[inline]?  Both
are trivial one-line helpers in the kernel crate, and without #[inline]
downstream DRM driver crates may not inline cross-crate calls to them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm_bridge=
_bindings-v1-0-6d6239c260c0@redhat.com?part=3D3
