Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784728;
	b=ovrqafaHxNnMw4ex8RN8c6gYt8y+ZCRC+gmDWrKm4V16pIzK6UIuZoByg+6WKUF9SiLH
	 A9HkpCmfcHFEZUKd2nI40vzynFu1xDC9WcgJegFMZZRqb7mKXbeg7inkLV4AjQm1MpTik
	 l1qHX5ylq/SOwmwvbEE3W2YwtpEopNeP6S7EnabyO2+QJdRvmcpgJtL4JHMoHz+ZiHf+i
	 2je8Kw/EFBL2i1HavOrYUUqCNJqHq0APvKO2w1ADrqHlz57DRU8ZrfAI3lXbcQoZPffDG
	 ceOlUHRVuKQASYsvMVVpdHeRDKPdZPTR+qKoM091pdeVEsVsfFGmW+0r3v8/8+Lgurw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/UioXWRzsgkuruwRSSGDgYJT4jzHnBiyvPqftDiM69s=;
	b=Obx1Fj4/Kt9igdEu18/R96jG84+tiOuFaCFsICUOgu6bpRRoGoibppOB2Ag8LUeEBA8d
	 1+qp3JbKDq8HZgfNZA5QggPlS1Exz5lj+R2NISAQuaFcyC12tDigEs1YxzjgittxL4zi9
	 DqnR/Vfm5O8pqdfGitDr0L/YB2AjAZyN1Y5pGpSJ1jwzdtwsOoWQPGQqYrxsiOWA1IBNI
	 kSeoVvRoq/I8Ed4ZlSkAg1iObgR8fYvhf+j7SWJjq6qRnYfS98I0OQbaneDMO+qPTrlKr
	 USrQzQko3Ropz9KOmZAGvy9m6q+OODJqY22A/nw2OARAcHlGOFbvRe/jsjOvNKVax9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6aKEWfB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51EE606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 02:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6aKEWfB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02C541F00936;
	Wed,  9 Dec 2026 02:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784728;
	bh=/UioXWRzsgkuruwRSSGDgYJT4jzHnBiyvPqftDiM69s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C6aKEWfBnDHIDBfSSzst/+GSKqLlditCS34R1cR0A4AZr9FUK0G6bPbARuTsR+wWZ
	 83VIQKyABsNMCaaxrIQXDFRFeznuIMLe/g/jtnqe7UPNaDPUTK8ioHoO7y81CyAIi3
	 3EHXuylXFr095yIieU2RmKxVsajhk9+P20wsMclhsK5YJ9NBh+97ZG3DAWkCai8I+l
	 6FdUhvJslFaF43ud6vATeqw71owgx0H5idHTWqYe7gce7LRMqysy5zKsrETcm9BnXA
	 ZMXOZtwWzyAfuM6Z4tXQw/QACia8nn45mq+2wwx+RA8X4A74y/dIewmCkwVKlrY8TD
	 JHH29XnBh8BWg==
Message-ID: <sashiko-outbox-257915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/8] crash_core: fold duplicated memblock arch hooks
 into the weak default
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-3-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-3-chenwandun1@gmail.com>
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
Date: Wed, 09 Dec 2026 02:52:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crash_core: commit message claims no functional change despite
  riscv fix
--

commit df021fd0f2545bcaad7ffe4065f8fe16ffa772d1
Author: Wandun Chen <chenwandun@lixiang.com>

crash_core: fold duplicated memblock arch hooks into the weak default

This commit moves the duplicated memblock-based arch_get_system_nr_ranges()
and arch_crash_populate_cmem() hooks from arm64, loongarch, and riscv into
the weak defaults in kernel/crash_core.c under CONFIG_ARCH_KEEP_MEMBLOCK.

> No functional change.

[Severity: Low]
Is "No functional change." accurate for riscv builds with
CONFIG_CRASH_HOTPLUG=3Dy and CONFIG_KEXEC_FILE=3Dn?

Previously, riscv only compiled arch_get_system_nr_ranges() under
CONFIG_KEXEC_FILE, while arch_crash_handle_hotplug_event() in crash.c calls
crash_prepare_headers() under CONFIG_CRASH_HOTPLUG.  Without
CONFIG_KEXEC_FILE, it fell back to the weak stubs and returned -ENOMEM.

Because arch/riscv/Kconfig selects ARCH_KEEP_MEMBLOCK for CRASH_DUMP,
moving the memblock hooks into kernel/crash_core.c fixes riscv crash
hotplug elfcorehdr regeneration when CONFIG_KEXEC_FILE=3Dn.  Dropping
"No functional change." and noting this fix would keep the message accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D2
