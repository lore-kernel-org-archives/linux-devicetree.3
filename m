Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420561;
	b=2F+MqfIeH+bVlyPkJQuwAJkdv2COhaMeJIhr6zzSdYf4TMFdj1SnWkMBrQBxC91SbrBz
	 ACaZM4mcXrO1VxJnpJ2AdOBV0e6sz4GcdfDjtpDDRrFwGvpLfB1gBZrGiBJ7L5IzeMkMz
	 +Iaj9AmdmxwU8muPS5lmBXBTVu5j1ZE6+NrfW++/ZtsqcEPqSy8eLAr+z4EJZFC1b9Aed
	 tFtPuFyyE6iiANAFUW+sF5y1pqVgrENYZKfLyvFt+tIJYL7hn/fS7amOElCSRRJvClIpL
	 WSUDziPxfO5KfSTkwjIOEUuNS2Tat/FM5eMR4pI6pUOsr1PlaKQd8/juwhJfWqYcaqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d72S+n3rtacDY03/1n60fTj/w9K76JC7a6mAVB5Sbe8=;
	b=EKsU+VpxgJZkwBQY2of8hQhdAwS1in9HcSWKh3XfEHglpvvTgAjGkPEKK6TMVexJwIvg
	 SJLlkRBXNEMY9b+EnnldVLhYM9vioSKX69s2Grv7aA5Y/yj1TGavt1j2UuIzHKaDL1Rj6
	 cri4eCL44S2MXG2wTLM+yk9BVDFPQUmxBQXG5kVQH6pS7hWXqVl1MmCQHMoESDJt74rMt
	 64Jiz5FrQxjxy40ZpBDUoScRCscOtck+rU85KgXA1U1dDNIXLH+YsDC4XBAnPh0d8Ova/
	 C4g/D/qaKoP84Ry3zvqZhxl/PSujkKLAyPAL8/Kg0SSJtsQ4PCU3zcR7yEa7KxfB4AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GcougqZK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273A2606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GcougqZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D09DF1F01562;
	Wed, 16 Dec 2026 11:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420561;
	bh=d72S+n3rtacDY03/1n60fTj/w9K76JC7a6mAVB5Sbe8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GcougqZKkyB/ZMRXGTdbGQDDXSRbLOZLbUSUvnA/Es0tfpKEoQnAbDhUYIrWTXTXs
	 9r8XDhELKQ/mEmxoaxeSaRSZl5oFGTnlQ/Gmfu11AD4dTmvdVCY0URbQWZiy9Ok8AT
	 +A+gbLq4UDbgbBGlplayMgCmlz2wdeUAECbdyVq6Kk5n6g+f5xgQQPo9jsF7ig01/g
	 i0fSUaEzYqW8LjF0m1Mt/tgp5Z+GQW/6YjQvCtbBYj0LpV/BPJuJ/LHqKA2ROuGj/K
	 bMfHrYceDMBg2Mp3YA7XzEvL0pBm0NCsR8INk5oJrttVIsaXsyOfw7P6pdASFWMDCi
	 CealH6/vMs1Zg==
Message-ID: <sashiko-outbox-272894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/7] arm64: dts: qcom: ideacentre-mini: Use one 3V3
 rail for both M.2 slots
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Glathe" <jens.glathe@oldschoolsolutions.biz>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-5-83980f537640@oldschoolsolutions.biz>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-5-83980f537640@oldschoolsolutions.biz>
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
Date: Wed, 16 Dec 2026 11:29:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: missing Fixes trailer for duplicate NVMe 3V3
  regulators
--

commit 5cd3c8ab42e18d61a43c20916dd2921ecb364f50
Author: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

> arm64: dts: qcom: ideacentre-mini: Use one 3V3 rail for both M.2 slots
>
> TLMM 18 switches the 3.3 V rail for both M.2 slots. Driving it low on
> the sibling IdeaPad Slim 3 15Q8X10 (same q8x10 board) makes both NVMe
> drives, in pcie6a and pcie3, stop responding within a second, with
> completion timeouts on both root ports [1].
>
> Drop vreg_nvme2_3p3, rename vreg_nvme1_3p3 to vreg_nvme_3p3 and use it
> as vddpe-3v3-supply for both pcie6a and pcie3.
>
> Tested on the Purwa IdeaCentre Mini 01Q8X10 with both M.2 slots
> populated; both links come up Gen4 x4.
>
> [1]: https://github.com/jglathe/linux_ms_dev_kit/issues/112
>
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

[Severity: Low]
This fixes a pre-existing bug where vreg_nvme1_3p3 and vreg_nvme2_3p3 both
claimed TLMM GPIO 18 and the nvme_reg_en pinctrl state.  Should this
include:

  Fixes: af241225893a ("arm64: dts: qcom: Add the Lenovo IdeaCentre Mini X")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-x1-ideacen=
tre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz?part=3D5
