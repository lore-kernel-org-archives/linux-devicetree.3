Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099120;
	b=ypVuw69rBs3pzrn8ZnAyNjJrnH0bwSfPTZMdnwbBEuLg6ieDee76eQgUNWvxVgxd/PeK
	 fsd9yDw87D/VZhkJ6fxjc8zlkOxszGyUpj9i2UJmlECbxWTv8rfp+tgHjNAn3no+mNjgG
	 DEBpmGBJ6pKNBFCkMJ5v9UAWkK7k6dBmuLH3TGvcj9GcWoHA20cJeHVHgsTjLIvKQ6kHT
	 D2+/ueBA2Zn+XUgcqy+LJg0H6Gqh9bapVgticVLBTQNq2DBDXHzgcw/R1O57DgqpcT4bT
	 d7Xj4nPGYWE/dQVin/lj8P+pIQj+SnLmywZ1WWI5XTMUhzafyTKQOkzHqI9Vfv6sVbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099120;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=30CCbknmaMeLr9v9TcbVZSN8td1y5BgRiHpNttgaatM=;
	b=jYM048VMdM6SlaOnpfNw1a67ykf+5jeq/rkSEmjUNY5ivnJ/PCC53GsO1H3V9D4Y0G+/
	 8UpJjE/IkR4fwmXr64m7HqX+3QDB39RA+R/QS4QzRdNQbERm5f5rNzKcl1pslVy94DRKl
	 vN6TB3DwHlJEZxjGlK5FvK2rOY/fN4m9QAZcI0U4pm9K1CNlLr6wkHHX6H7WCYoYjGlz+
	 giBAkjFx/tKBYQPsvJyIN4FIr9OvQFZT6K+Fz4DVmj2ZGfuXNZkE7aqWVBUveGw2/pF0L
	 zCejgOR5ZvY/jj+ZaAqaUW4dzo1kMBnJuRJQYeLINmN4Lhf1pv4mnjtiNsStDkRfRow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iL7jbniu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E23606A31A;
	Thu, 24 Dec 2026 07:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iL7jbniu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9D21F000D9;
	Thu, 24 Dec 2026 07:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798099119;
	bh=30CCbknmaMeLr9v9TcbVZSN8td1y5BgRiHpNttgaatM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iL7jbniuZgclHyh+NlS5ut0Sx6IWMqJziW2zsfLYwjcMpx42VZJ3MnJ/zGRq20IcJ
	 3Xo+z5e6v4qifzCTsFaiFNWvX8bg7JfixAZT1rWGxz+cFSUO7kbcuBB6ysdH9l/KEn
	 56VYU/aeIEM2qfA+2soDNtGf2UwJRFLfswuS3UNK+xATTgAuP1LFxySiKm3mY5VMgp
	 sfV8aj899cfXDfgxZIDr7i9TXENyY7xdLd1dP9k6JcjRohhg8PJpnlhnzP074RNEdz
	 XpYTVnoCdqDJZdIMf+JC2rrnf+cwvZUR137oDzTvCE7Yi7Css9UZIoRrve9ptyGxIT
	 tLVU4CiXHPBuw==
Message-ID: <sashiko-outbox-287039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] arm64: dts: qcom: msm8937: switch Venus IOMMU
 context bank to secure mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261224-b4-msm8937-venus-v3-5-9e01cb0176b4@proton.me>
References: <20261224-b4-msm8937-venus-v3-0-9e01cb0176b4@proton.me>
 <20261224-b4-msm8937-venus-v3-5-9e01cb0176b4@proton.me>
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
Date: Thu, 24 Dec 2026 07:58:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: missing Fixes trailer for msm8937 Venus IOMMU
  fix
--

commit b2d66d2c3c10daf74d672c1cdced49b65582b58f
Author: Devon Openheim <devopenm@proton.me>

> arm64: dts: qcom: msm8937: switch Venus IOMMU context bank to secure mode
>
> On MSM8937, the Venus firmware runs in secure mode and is authenticated
> via SCM PAS. Switch iommu-ctx@16000 (VENUS_NS) from
> qcom,msm-iommu-v1-ns to qcom,msm-iommu-v1-sec so the IOMMU driver
> initializes the secure page table via qcom_iommu_sec_ptbl_init();
> without this, qcom_scm_pas_auth_and_reset() fails with -EINVAL.
>
> With qcom,msm-iommu-v1-sec, the secure page table initializes cleanly
> (pgtable size 135168) before the Venus node is enabled.
>
> Signed-off-by: Devon Openheim <devopenm@proton.me>

[Severity: Low]
This fixes the compatible string for iommu-ctx@16000.  Should this
include:

  Fixes: a829f6f2e8a7 ("arm64: dts: qcom: Add initial support for MSM8937")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-msm8937=
-venus-v3-0-9e01cb0176b4@proton.me?part=3D5
