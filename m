Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411214;
	b=f8og7wJ6avjQ4+oPtWMIyDoKedguffUmuxTNifrDWpsUtWvLfZuIz5yjV+NxLFgmquSE
	 shfxl+So7fVJDr+fdaP4VAyjqMXxBK+/5EUMz+03Axg2QMg+ogf2YhDXTzbz+BIPcXi7D
	 Jg+yVhIbGG4v41sEkdZKQzWSyvi1ZAy99SvG+ak7s3DffLpvYP3XEsRWNaDWpkNjb5zyu
	 gZIOsxKq3nhJ6dW65V8dAAadvRXm4U2IIanuWvbPU727H+1vcL0CEp+ZCl0V9NUAeRrsK
	 +2jF/ZoYnkFGIwrYrScj0U9BeU+hEhzse17oT0TlNebeTYwv8MIBBYEWbVhB1QSakxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411214;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7C5i73xf8OGHng+qeWAQ5JXu4+LgvAuzVTi8pEYpwac=;
	b=wgpovuME6tB7Fq0I9oURnkahLnGy0byUBx3WGGX/FCm2ClxBlTWPuHb4a0tOy44CBI33
	 fcfFbHSL5pes3kW+X1psoPw7mSvLH5Emb2DK38L5CY9TfgBVLqc5aOJVA3zUSoNSYwhCT
	 nSqcAT11lPkKrwyS0Az+VDcSQ2J9IyyiAJ7V9uDwxtzwrcEsJAy5s1yGqq0vjF32AjDJp
	 VITK3MJDHBPfh1KzJ26dU6Uero/8m2BfobD+1uNRHxm/h9RYVFjOAIf5ZQAZ9iej/3QEk
	 ZF6WZzjHmc+AV04VJPec4uC/CRLMXnH5d1Og2Gzokizy9Yy52hG1J8H0tLaoycEihug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nk/aMWpG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755E7606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nk/aMWpG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0D651F00936;
	Wed, 16 Dec 2026 08:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411214;
	bh=7C5i73xf8OGHng+qeWAQ5JXu4+LgvAuzVTi8pEYpwac=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nk/aMWpGs4oI92zxIf4j2WUdeYBQczTaylpXaLxxXw11FeQr6nUMwKWkV6wZPD6Cq
	 OrOBsvcg7sCjuYlC2ZqcUKACrZsafGN0t4daWLaY0MEI1hSpL4bFK4+PKiVc2aRZhq
	 4vhBwIqwWvXqfwP5mvk3UyG4JhaRhK+Sb0oWSg7paVwaIrx+lDJmOqTwPd+s33ANy2
	 27azO37ykbAz38+yCHUCWHEwbVenajLXy+4mjVQ0rqLvHNeXipbZReZ/eDpBQMt99N
	 dSvApHlTO7k8Y/OQEoTOWBSQtJGd8iITGxcFftdMzxjZCfmBc12RBnfETr/9YRfkVB
	 2CVT6Zl+0cVTA==
Message-ID: <sashiko-outbox-272571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] rust: drm: add EDID abstraction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Albert Esteve" <aesteve@redhat.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261216-drm_bridge_bindings-v1-4-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-4-6d6239c260c0@redhat.com>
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
Date: Wed, 16 Dec 2026 08:53:33 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] rust: drm: UB from uninitialized C buffer slice in
  read_block_trampoline()
- [Medium] rust: drm: Edid::from_raw_owned() is safe fn without unsafe
  or INVARIANT
- [Low] rust: drm: missing inline attribute on small and C-forwarding
  Edid methods
- [Low] rust: drm: horizontal ffi import in edid.rs violates vertical
  import style
--

commit 916c478f05bade571c32501cb7f5f26810991d8d
Author: Albert Esteve <aesteve@redhat.com>

rust: drm: add EDID abstraction

This commit adds a Rust Edid abstraction wrapping struct drm_edid with
support for reading EDID blocks via I2C DDC or a custom block reader,
and widens I2cAdapter::as_raw() visibility to pub(crate).

> diff --git a/rust/kernel/drm/edid.rs b/rust/kernel/drm/edid.rs
> new file mode 100644
> index 0000000000000..d536f9d6a504d
> --- /dev/null
> +++ b/rust/kernel/drm/edid.rs
> @@ -0,0 +1,96 @@

[ ... ]

> +use crate::{
> +    bindings,
> +    drm::connector::Connector,
> +    error::Result,
> +    ffi::{c_int, c_uint, c_void},
> +    i2c,
> +};

[Severity: Low]
The ffi import groups c_int, c_uint, and c_void on a single line rather
than using the vertical import layout with one item per line and a
trailing empty comment (//) as specified in
Documentation/rust/coding-guidelines.rst.

[ ... ]

> +impl Edid {
> +    /// Creates an owned instance from a raw pointer returned by the C E=
DID
> +    /// API, taking over its ownership. Returns `None` if `ptr` is NULL.
> +    pub(crate) fn from_raw_owned(ptr: *const bindings::drm_edid) -> Opti=
on<Self> {
> +        NonNull::new(ptr.cast_mut()).map(Self)
> +    }

[Severity: Medium]
Should Edid::from_raw_owned() be marked unsafe?

It accepts an arbitrary raw pointer and wraps it in Edid, whose Drop
implementation frees it via bindings::drm_edid_free().  Because it is a
safe pub(crate) function, safe code in the kernel crate can pass a
borrowed or duplicate pointer and trigger an invalid or double free.

Marking it pub(crate) unsafe fn with a Safety section and adding an
INVARIANT comment when constructing Self would uphold Edid's documented
invariants.

[ ... ]

> +impl Drop for Edid {
> +    fn drop(&mut self) {
> +        // SAFETY: per the invariants, we own `self.0`.
> +        unsafe { bindings::drm_edid_free(self.0.as_ptr()) };
> +    }
> +}

[Severity: Low]
Small and C-forwarding methods in kernel crate abstractions should carry
#[inline] so they can be inlined across crate boundaries without LTO.
Edid::from_raw_owned(), Edid::read_ddc(), Edid::read_custom(),
Drop::drop(), and I2cAdapter::as_raw() in rust/kernel/i2c.rs omit it.

> +
> +unsafe extern "C" fn read_block_trampoline<R: EdidReadBlocks>(
> +    ctx: *mut c_void,
> +    buf: *mut u8,
> +    block: c_uint,
> +    len: usize,
> +) -> c_int {
> +    // SAFETY: `ctx` is the `&mut R` we passed in, valid for this synchr=
onous
> +    // call; `buf` is writable for `len` bytes per the C contract.
> +    let reader =3D unsafe { &mut *(ctx as *mut R) };
> +    let slice =3D unsafe { core::slice::from_raw_parts_mut(buf, len) };
> +    match reader.read_block(slice, block) {
> +        Ok(()) =3D> 0,
> +        Err(e) =3D> e.to_errno(),
> +    }
> +}

[Severity: High]
Does core::slice::from_raw_parts_mut(buf, len) cause undefined behavior
by creating a &mut [u8] over uninitialized kernel heap memory?

In drivers/gpu/drm/drm_edid.c, _drm_do_get_edid() allocates and grows
the EDID buffer with kmalloc() and krealloc() using GFP_KERNEL without
__GFP_ZERO, then passes pointers into it to the read_block callback.

Constructing &mut [u8] from uninitialized memory triggers immediate Rust
undefined behavior on every hardware EDID read via Edid::read_custom(),
and lets safe EdidReadBlocks::read_block() implementations read or leave
behind uninitialized slab bytes.

Zero-initializing buf with core::ptr::write_bytes(buf, 0, len) before
building the slice, or taking &mut [MaybeUninit<u8>] in read_block() and
ensuring full initialization before returning 0, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm_bridge=
_bindings-v1-0-6d6239c260c0@redhat.com?part=3D4
