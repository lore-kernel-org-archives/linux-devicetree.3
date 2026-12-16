Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411268;
	b=3XDNbQE1XeCQfSep6BYwmi7ER+KtR5yLrI5w5VOUwsCTDPFVyCUlpxdvsPM4lw6pSkHZ
	 qfDKGpOGTgXsMTVkMDDBunCyuoQGmR4gLbx77Z/D6Ixe046LugGBRNZgIX0sXaH8fVgZ8
	 6GMapd5uKGzHlDnh0GKYk7TL/aWJU97GhDv40wpyKxbPFh8evTYJJ4LXizaQe9fzSg8fv
	 C2VHgk6PbrHWbkrfNJBAJSDrE98Ap8JiHvb/PTr/ch1ssulPnuVAO6ho9d2ZJ9iaXwUgf
	 r0KozM/qyX6IfGYI43MCu/9CQVkeTql9Okkrj+tIUvsbh2LSNhD7jxZLMWBEhpUdxyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jJ9jcJgorglsBAHwIH684iGo9RJCP8TbOEOdzplDafo=;
	b=YUYB5TeqlvRvkdFVg+R3hVZSx3IQ3TFYjteZcIvaz8j1nconweEDup3KcLM6ZdIuyO06
	 1F/E9leldfM0F867lW7Vsj+AC0n7W0A54RJ825Ue2ITXsFm11wQ1vb7SNcYIEzgPAQkht
	 HzROJWHivx4oPHjrOzQUPVIhIjC+jhEVl/xmm8TcAJlRyxX4WUMWU5KeaTfYCQtqkIJXa
	 rUJYzAuyUri22p9ZpFN28F2bxdwZaZEjcHOrRyeLdIHklRcbVvlZ50RQWBdrlVVsnh8EM
	 0r+Z+WILsG0DxI8QBSbcx7dJw/Ev67+C3lpp1KmQ+Tryv6HukTxTMHTFYTxF5HBhotw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FtspNb02;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0457606A32E
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FtspNb02
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4781F01566;
	Wed, 16 Dec 2026 08:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411268;
	bh=jJ9jcJgorglsBAHwIH684iGo9RJCP8TbOEOdzplDafo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FtspNb02ratLzKsv0vfBswmqJE5jUH4H189vpKlglcYal9nI1rG/ePOp+xjc7Ocji
	 1D3s/Aqq3I+wmZOWhXmhurp+SlcvJYmcwOfa9seFEY5ZWgLskIOZvwu3kGWNebswJS
	 5qmaC49tMrIN6R2Hd7gPFPQrw9ASchCmf6uHtefRBkxpY4Y28GmSqerQkmZ1ptPMuK
	 qSl5Z6oxDZsqzwY8mAOWDmVxfIpN81T3SkH4n7Ug5HXEVjQVf/fruxMjo84pgSgMuU
	 r6+w4Xa5juQsOOaPdjSe2lAzuoAcFywB4h+JyBoqGkc2ZqSyZFPOEKr+zCyNNtAFDz
	 1vkhdu84BK1Fg==
Message-ID: <sashiko-outbox-272577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] rust: drm: add KUnit tests for bridge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Albert Esteve" <aesteve@redhat.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261216-drm_bridge_bindings-v1-7-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-7-6d6239c260c0@redhat.com>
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
Date: Wed, 16 Dec 2026 08:54:27 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] rust: drm: missing refcount increment before ARef::from_raw()
  in Bridge::new()
- [High] rust: drm: driver data T dropped on unbind instead of
  drm_bridge_funcs.destroy
- [Medium] rust: drm: Bridge::new() accepts Device<Normal> instead of
  Device<Bound>
- [Medium] rust: drm: missing 'static, Send, and Sync bounds on
  Bridge::new() driver data
- [Low] rust: drm: missing DRM=3Dy dependency for
  RUST_DRM_BRIDGE_KUNIT_TEST
- [Low] rust: drm: non-vertical and redundant core::mem import in bridge
  tests
--

commit faafcc5065df577919fc8c7c5a602590d23a551e
Author: Albert Esteve <aesteve@redhat.com>

rust: drm: add KUnit tests for bridge

This commit adds a KUnit test module for the Rust DRM bridge API covering
type conversions, BridgeContainer layout invariants, and bridge ops flag
derivation, gated on CONFIG_RUST_DRM_BRIDGE_KUNIT_TEST.

> diff --git a/rust/kernel/Kconfig.test b/rust/kernel/Kconfig.test
> index 3bf4194f28c7c..70a26ec44e564 100644
> --- a/rust/kernel/Kconfig.test
> +++ b/rust/kernel/Kconfig.test
> @@ -104,4 +104,14 @@ config RUST_TIME_KUNIT_TEST
> =20
>  	  If unsure, say N.
> =20
> +config RUST_DRM_BRIDGE_KUNIT_TEST
> +	bool "KUnit tests for Rust bridge API" if !KUNIT_ALL_TESTS
> +	default KUNIT_ALL_TESTS

[Severity: Low]
Should RUST_DRM_BRIDGE_KUNIT_TEST depend on DRM=3Dy?

rust/kernel/lib.rs gates the drm module on CONFIG_DRM =3D "y" and DRM is
tristate, so enabling this option (including via KUNIT_ALL_TESTS=3Dy) when
CONFIG_DRM is n or m silently omits the rust_kernel_drm_bridge test suite.

> diff --git a/rust/kernel/drm/bridge.rs b/rust/kernel/drm/bridge.rs
> index 00b7e54b55bd4..864c9319ba723 100644
> --- a/rust/kernel/drm/bridge.rs
> +++ b/rust/kernel/drm/bridge.rs
> @@ -1118,3 +1118,147 @@ fn drop(&mut self) {
>          unsafe { bindings::drm_bridge_remove(self.0.as_raw()) };
>      }
>  }
> +
> +#[cfg(CONFIG_RUST_DRM_BRIDGE_KUNIT_TEST)]
> +#[macros::kunit_tests(rust_kernel_drm_bridge)]
> +mod tests {
> +    use super::*;
> +    use core::mem::{align_of, offset_of, size_of, ManuallyDrop, MaybeUni=
nit};

[Severity: Low]
Should this follow the kernel Rust vertical import style (one item per
line with a trailing empty comment)?  offset_of, ManuallyDrop, and
MaybeUninit are also already imported in the parent module and brought in
by use super::*, so only align_of and size_of are needed here.

[ ... ]

> +    #[test]
> +    fn bridge_container_layout() {
> +        assert_eq!(offset_of!(BridgeContainer<TestData>, data), 0);

[Severity: High]
In Bridge::new() from commit "rust: drm: add bridge producer abstractions",
does ARef::from_raw() claim the same single reference already owned by
devres?

__devm_drm_bridge_alloc() initializes bridge->refcount to 1 and registers
drm_bridge_put_void as a devres action on dev, and Bridge::new() wraps the
pointer with ARef::from_raw() without calling drm_bridge_get().

If a caller drops the returned ARef<Bridge> while dev is still bound (such
as on a probe error path), drm_bridge_put() frees bridge->container early.
Devres teardown then runs drop_bridge_data() and drm_bridge_put_void() on
freed memory, causing a use-after-free and refcount underflow.

Bridge::new() should acquire an additional bridge reference before
returning ARef<Bridge>.

[Severity: High]
In Bridge::new() from commit "rust: drm: add bridge producer abstractions",
can drop_bridge_data() destroy driver data T while DRM bridge callbacks
still access it?

Bridge::new() ties drop_bridge_data::<T> to device unbind via
devm_add_action_or_reset() and leaves drm_bridge_funcs.destroy unset.  If
an encoder or consumer still holds a reference when dev unbinds, devres
drops T in place while struct drm_bridge remains live.

Any later DRM callback (such as detach or atomic_disable) then calls
BridgeFuncsVTable::data_from_bridge() on the destroyed T, causing a
use-after-free.  Dropping T in drm_bridge_funcs.destroy ties its lifetime
to the final bridge reference in __drm_bridge_free().

[Severity: Medium]
In Bridge::new() from commit "rust: drm: add bridge producer abstractions",
should the dev parameter be &Device<Bound> instead of &Device?

Unparameterized Device defaults to Device<Normal>, which does not
guarantee a bound device.  Because Bridge::new() attaches devres actions
via __devm_drm_bridge_alloc() and devm_add_action_or_reset(), safe callers
can register devres resources on an unbound device, risking leaks or races.

[Severity: Medium]
In Bridge::new() and BridgeFuncs from commit "rust: drm: add bridge
producer abstractions", is driver data T missing 'static, Send, and Sync
bounds?

Bridge::new() moves T into a heap-allocated BridgeContainer<T> whose &T is
recovered concurrently across threads in C vtable callbacks via
BridgeFuncsVTable::data_from_bridge(), and whose destructor runs on an
arbitrary teardown thread.

Without T: 'static + Send + Sync, safe Rust code can pass a T borrowing
stack data (causing a stack use-after-free after Bridge::new() returns), a
!Sync type such as Cell or RefCell (causing data races across callbacks),
or a !Send type dropped on another thread.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm_bridge=
_bindings-v1-0-6d6239c260c0@redhat.com?part=3D7
