Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897813;
	b=iMh8Ir/rvrdkDxX6D73s5grlMH2T4WjwdG7bRSGtzNUz2QTVkyZWYXHcTxAdmW7eUwjD
	 UEZfaCw8in+B72Fkfg5OtcpUf1WVS24jPsXk2Gpz4RzKkR9uCWompILS0nd30Ym2XrHXX
	 4WcHBbYgwjrL0qhzfJkMzNggPgyqa9dKHTP67JrRtsh6ODqcIcrZPHVoB5XF44W+gEiOv
	 jWdhDWnws3SQYQbqNvIiBQdl++ph0RHxDzUPBet6iuyfYRd0UudgLkFTB0H8uMSqhJn3v
	 AA+eTwrvc9fY9EnHlDX2prc3jAvOyoIRa8/otTHIqjmp2258dCpGC5UhDWaeIQJigeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kJ4ADXcq+mB7uCixXGMYYp0RhHdRx6X0HMqZlNF/lx0=;
	b=ojtNtL8K9gdhORW7i2kVrXBX0ufHoTiahIToAjbi9C1B9geFSl5uK6uYrrljl5WYkeh5
	 uvECY0tQAg49IMDGqZnGtbGYAIUiTx8c+hELUjqgZ8XwPzjEf0QPsxbNV/a1nnkilK4KQ
	 CxV96/Tqn/HSQklBVPQAx8BAwHdQkOt4DfK4KiVcimQ1UkCpwWP6lG5GaWlhAE2rHQ7UR
	 ZsEk+EuyMvfNFdPy66WRYWepOfiIPivVGxz6uYO6wjN4n56hRVrVSvXoGjFBKTDhW95sy
	 jNygT4rJMJfRcPLJ9z2CDUudvmCKPZvE0A433jzTkCCQ0j6UcJHxlwN75OwxFXqBFcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmJkBX0f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36165606A698
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmJkBX0f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA8361F00A10;
	Thu, 10 Dec 2026 10:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897813;
	bh=kJ4ADXcq+mB7uCixXGMYYp0RhHdRx6X0HMqZlNF/lx0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bmJkBX0fozhjnhvfGT44H1tG+vDdCfCepK1+x4JHOf/E2ogWqt2+2mhEVaYtPDN0c
	 StJXzRRom1Gr4DNfbAp8xROHGmAyNWbMgK+KAzmog/gYs8Lo6yLq0npJHMTtcoMyD8
	 sEmO9tWBo76fg5wUWOyb4A8JSlVvGDUlVzZFtuT7V0SUyitdXN7+lRDXHeApQ6IQJ/
	 7cWZPBv0nU3r7IYUX9yT9CPWevP0h/ilEql8s8Vfnb/qel8PHzRw2JP21UaSSFXFhx
	 vasWgSpliB8d0iWPbYooIxD0IITPTwGCM6QKRgAljW9Kb1Mt7OPYHSb8mn8cZg6aAh
	 8dns0Frjaz60w==
Message-ID: <sashiko-outbox-260769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/16] cache: andes_llcache: use the hart ID to index
 the CCTL registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Randolph Lin" <randolph@andestech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261210100008.3628967-12-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
 <20261210100008.3628967-12-randolph@andestech.com>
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
Date: Thu, 10 Dec 2026 10:16:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cache: andes_llcache: missing Fixes trailer for commit
  d34599bcd2e4
--

commit 61f193b29fd6192c1bde1de0b56f9b8e9407ce14
Author: Mina Hui-Min Chou <minachou@andestech.com>

> cache: andes_llcache: use the hart ID to index the CCTL registers
>
> The LLC has one set of CCTL registers for each core, and software
> indexes the sets by hart ID: U-Boot, for example, issues its LLC
> operations through the set of the boot hart. The driver selects the
> set with smp_processor_id(), which returns the logical CPU number, not
> the hart ID.
>
> The two numbers differ when some harts are not used by Linux, or when
> Linux boots on a hart other than 0, as the boot hart is always CPU 0.
> A CPU then issues its LLC operations through the registers of another
> hart, which may be in use by that hart at the same time.
>
> RZ/Five has a single core with hart ID 0, so the two numbers always
> match there and the problem never showed up.
>
> Convert the logical CPU number to the hart ID with
> cpuid_to_hartid_map(). The LLC has CCTL registers for four cores only,
> and the command register of a fifth core would be the CCTL status
> register, so do not register the cache ops when a hart ID is 4 or
> above.
>
> Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
> [randolph@andestech.com: add a hart ID upper bound check]
> Co-developed-by: Randolph Lin <randolph@andestech.com>
> Signed-off-by: Randolph Lin <randolph@andestech.com>

[Severity: Low]
This fixes the logical CPU vs. hart ID CCTL register indexing introduced
with the driver.  Should this include:

  Fixes: d34599bcd2e4 ("cache: Add L2 cache management for Andes AX45MP RIS=
C-V core")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100008.3628=
967-1-randolph@andestech.com?part=3D11
