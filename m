Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632258;
	b=fjyILTqABUApbOhEwyeJeeU7sL6CT8O0x11NZJW8Y5guiaCVCqZNYD0Ain0NIFtVhbZm
	 Z3qiNlNjwuMdqdQWpbwOlH1a63miYWZlVgWekrbMi4UAHDWYTJ8RcwrCx1eRE5kHaDUCu
	 zGM8P7MQ035+hwM+lPbwW1oSRf8iF3Gn1BS64/rbOWAq2EfrLiC5YESRSnQz40CSbRxoi
	 0mfyqyBOuitFiyuEY0kpxvelqlWyl+oeGVBy+c39B5T4RIcYSkihB1bFFDNS9ZKeI49CQ
	 B/3pa0F8QyJDQuEDOHeKA/fs+jOhzmT6hch4he3MkT9MIbeDGYebZ/HYP+NBvS9X/9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=PXMsjuAzf5CrV5QcjhpdXs+r7iohQj77F9SbKPlE1ts=;
	b=OcbwfWpUsmIS+TVyAxAzVUCZvhRhLGMVv+2pgrBtCFSUOvzzNKoz2G8wnEb9lL0Ep14v
	 hxs60yWhzrOo61oSxmYkTeNNuMsjQzYKdOR6F7gYI+0FyzeXVChkgfq860Pam69AHxABN
	 eyqRVrZjFst4HF6vOMYFEaAS9xV88duwzghwP+oi8RRMcYPbVVPrr1Eakk/eULjy//7Ca
	 WgTU0+9LOtk3JRe92fVDHNydcOsGjc8/5qZRtLsdFlXxRJkt1Jr4ZaGqzVD0T2Elc4kHq
	 x7CKgjAkAwWO5aK5mn2NeTPOEvTqgkb+pXPPjAjStLZB3+aqHqxCWslmVgLAWw2iSnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ppai34k+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4CF606A334
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ppai34k+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89F431F00936;
	Mon,  7 Dec 2026 08:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632258;
	bh=PXMsjuAzf5CrV5QcjhpdXs+r7iohQj77F9SbKPlE1ts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ppai34k+IqjR4Ukt3fsWlsW0uunGg9GPGNURvfqWT0ZA181MHLiHASyjVL8nuhMzj
	 Wu6Xe/K2YlsX2aVVcAx0eWOCgy+4GmeQiBvif/LQRc8ovU5k/xjRgWKeb2PiBQf638
	 fjDIdlz7U849RKgqkSCZTdAUkfZBlXI3X14WqrEFh56X2GaXvh3eTpuG01EsvKG/EQ
	 JxGCITZo/sBEEP0QTPNhtz0Tzzrom80x9zsgBLAcM4RTnenct3RBeLNS2AXrdxC0HP
	 NEBNPyHKijb7AfZ3zCP13SQnXiTUcoBqJBVk2X9gui0Sx0mWNw37giRsv7rWgA9Bw2
	 Fy6JJkky39enQ==
Message-ID: <sashiko-outbox-253571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 5/7] thermal/drivers/loongson2: Move per-SoC ops and
 init into chip data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Binbin Zhou" <zhoubinbin@loongson.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <3b0230669aeea99d72657b8fa9ba87bcf03942ef.1796630519.git.zhoubinbin@loongson.cn>
References: <cover.1796630519.git.zhoubinbin@loongson.cn>
 <3b0230669aeea99d72657b8fa9ba87bcf03942ef.1796630519.git.zhoubinbin@loongson.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:30:58 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] thermal/loongson2: commit message falsely claims new set_trips
  callback
- [Low] thermal/loongson2: changelog calls hw_init() optional but probe
  requires it
--

commit 1811e7faad1c918b19fd5126458803b30a217307
Author: Binbin Zhou <zhoubinbin@loongson.cn>

thermal/drivers/loongson2: Move per-SoC ops and init into chip data

This commit moves the per-SoC thermal_zone_device_ops pointer and a new
hw_init() callback into struct loongson2_thermal_chip_data, renames
temp_reg to extend_reg, and standardizes per-SoC function prefixes.

> Instead of using a flags field to select the thermal_zone_device_ops in
> probe and handling the Loongson-2K2000 extended register mapping inline,
> store the ops pointer and an optional hw_init() callback in struct
> loongson2_thermal_chip_data. Each SoC now provides its own hw_init()
> that performs the common initialization and, for Loongson-2K2000, maps
> the extended temperature register.

[Severity: Low]
Is hw_init() actually optional?

loongson2_thermal_probe() calls data->chip_data->hw_init(pdev, data)
unconditionally without a NULL check, and both chip_data entries set it.
Either drop "optional" from the commit message or guard the call in
loongson2_thermal_probe().

> Rename the second mapped resource from temp_reg to extend_reg to better
> reflect its purpose. Also rename the per-SoC functions with consistent
> ls2k1000/ls2k2000 prefixes and introduce a common set_trips callback.

[Severity: Low]
Doesn't loongson2_thermal_set_trips() already exist before this patch?

Prior to this commit, both SoC ops structures already shared
loongson2_thermal_set_trips() as their .set_trips callback.  This patch
only moves the function earlier in the file and updates it to call the
renamed loongson2_thermal_set_trip_temp() helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796630519.gi=
t.zhoubinbin@loongson.cn?part=3D5
