Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784730;
	b=UZN9f79taOKUMu/7SUDpTQPL6SSDGGMTHfvrwp4v2DmfoTiXM/JX3YYVJeg+ll0C3lbx
	 J4vW/Sg0jBc8qqecp41pMYPE/tHsRd2X4z7ndx9tnLESj71anG4Z80iHw4YQ7w6MJepW2
	 HdrlhneDQOe4QSdxS1N00JD2iXZoh2YhKJeio9Q5LCtGUKew0fBZIvKJ+2jt6kMleyci5
	 ZDwuaeWAb+smBls+XrmX4XynHd+OpntwDCMjE2TqVWqtjikWcDjZe7zFOUDQkdeLDT6IX
	 Cj6QjAbcKRr4aosErxE8/3Jh3D6ExR3qOFNbz0Km0rhX7qoBttisAjhYtvqWEHfQt9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784730;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O06eKJgDZjTVcJzW4bkbapCBsf9wFvD5um78HNOQ0lQ=;
	b=Y0z0J0mI8WTpKySdBgJt3eSJbSHSPk7CUG8SCm6ZHUp8gTMZxA0YhvDDyfujlk2qfLbh
	 Dmr3N1zM1ZyEcSrZawNVQ7yNT9eZM6aIORsu+nC0wIHBJvCKxp2GX6g9AvX7r+JzSz0uX
	 gakZ0V5NDv2X2U7wZ14gZtBYJuc3eTc4C7ZKTzQ/itZceWdq5vHMqlVUlVYcjN38HfvBm
	 iD30E+AVLewV/O9NbDKeboZ7DHeXU4N57WrCsAK1cstdXsC9o6kZs7poUmPpFmPUsZkzS
	 YVj+HUSsxyMnlA6fFjERNrehKqLNQQGfy6E9zj4FOToiuOYb/NWj1VfM2IvG34OYzCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUH9PAMt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F760606A320
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 02:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUH9PAMt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD5311F0092B;
	Wed,  9 Dec 2026 02:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784730;
	bh=O06eKJgDZjTVcJzW4bkbapCBsf9wFvD5um78HNOQ0lQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IUH9PAMtvjcLVwI5WfCffxtICDFrh3NuIRv5Gok47bb65N+Ekp5bYuI6Xi0X7zpmu
	 xOZ6PIgSzXcfKlrKDZuywLmuafKWyEkbO+4VsVi5d8DcaNindqYHIi1yUgplQv7tCC
	 m9JK2+kWCYb1Ks9655LE3//VXRyWIiXOrNnOwr1t/RKl1xdfCpoi9LoqPW8uWjCWiO
	 R46QqGoFdxkimNjALYz4QRj+8+Eozwk2g/9lnk1fySsRZcZHYnVmxzb8cf0HlOPC6f
	 2+V6X55IqT2TyiasM2rYHrwjW97dkXSpVjBVAms4YeZxuWFNYZ8pBU0eI79etjLQBW
	 icEY4QJ0XRsdQ==
Message-ID: <sashiko-outbox-257916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 3/8] crash_core: serialize crash header preparation
 against hotplug
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-4-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-4-chenwandun1@gmail.com>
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
Date: Wed, 09 Dec 2026 02:52:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crash_core: __crash_prepare_headers() called without
  device_hotplug_lock
- [Low] crash_core: __crash_prepare_headers() lacks locking and free
  documentation
--

commit ed0eac22aec96c9a6eef872304b9b2f3ae097ec2
Author: Wandun Chen <chenwandun@lixiang.com>

crash_core: serialize crash header preparation against hotplug

This commit splits crash_prepare_headers() into a locked wrapper taking
device_hotplug_lock and an unlocked __crash_prepare_headers() helper, and
updates the x86 and RISC-V hotplug handlers to call __crash_prepare_headers=
().

Link: https://sashiko.dev/#/message/20260806101002.1F84E1F000E9@smtp.kernel=
.org

[ ... ]

> diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
> index e6f23933a6df2..bef008a0cb226 100644
> --- a/arch/x86/kernel/crash.c
> +++ b/arch/x86/kernel/crash.c
> @@ -465,7 +465,7 @@ void arch_crash_handle_hotplug_event(struct kimage *i=
mage, void *arg)
>  	 * Create the new elfcorehdr reflecting the changes to CPU and/or
>  	 * memory resources.
>  	 */
> -	if (crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, N=
ULL)) {
> +	if (__crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz,=
 NULL)) {
>  		pr_err("unable to create new elfcorehdr");
>  		goto out;
>  	}

[Severity: Medium]
Can arch_crash_handle_hotplug_event() reach __crash_prepare_headers() witho=
ut
holding device_hotplug_lock?

On the first CPU hotplug event after a legacy kexec_load() crash kernel load
(image->file_mode =3D=3D 0 and image->elfcorehdr_updated =3D=3D false),
crash_cpuhp_online() and crash_cpuhp_offline() call
arch_crash_handle_hotplug_event().

Not all CPU hotplug callers hold device_hotplug_lock.  For example, loading
processor.ko runs acpi_processor_driver_init() ->
acpi_idle_rescan_dead_smt_siblings() -> arch_cpu_rescan_dead_smt_siblings()=
 ->
cpuhp_smt_enable() without it:

CPU0                                CPU1
acpi_processor_driver_init()        add_memory()
  ...                                 lock_device_hotplug()
  _cpu_up()                           __add_memory()
    crash_cpuhp_online()                register_memory_resource()
      arch_crash_handle_hotplug_event()
        __crash_prepare_headers()  <-- no device_hotplug_lock
          walk_system_ram_res()
                                        add_memory_resource()  (fails)
                                        release_memory_resource()

cpus_write_lock() in _cpu_up() does not prevent this race because
__add_memory() calls register_memory_resource() before mem_hotplug_begin()
(cpus_read_lock()) and release_memory_resource() after mem_hotplug_done(),
relying only on device_hotplug_lock.

As a result, a half-added or rolled-back System RAM resource can be baked i=
nto
the crash kernel elfcorehdr with no later MEM_OFFLINE event to remove it,
causing the kdump kernel to read unbacked physical memory from /proc/vmcore.

[ ... ]

> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index faa0f22dbb41d..43c0bb0ddc8f9 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c

[ ... ]

> @@ -344,8 +345,8 @@ int crash_exclude_core_ranges(struct crash_mem **cmem)
>  	return 0;
>  }
> =20
> -int crash_prepare_headers(int need_kernel_map, void **addr, unsigned lon=
g *sz,
> -			  unsigned long *nr_mem_ranges)
> +int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned l=
ong *sz,
> +			    unsigned long *nr_mem_ranges)
>  {
>  	unsigned int max_nr_ranges;
>  	struct crash_mem *cmem;

[Severity: Low]
Should __crash_prepare_headers() document its locking and ownership contrac=
t?

Now that __crash_prepare_headers() is exposed in include/linux/crash_core.h,
nothing documents that callers must hold device_hotplug_lock and free *addr
with vfree().  Because device_hotplug_lock is static to drivers/base/core.c,
__crash_prepare_headers() cannot enforce the lock with lockdep_assert_held(=
).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D3
