Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078176;
	b=3K16MERMg/pyYRNR0v2T1Wr9oMAvGWSR1Nzvb66Wtrddb+uHG+43a0Jza5QPmNiMLvOM
	 ueZZnk7XGMA+p2y8AznU3DXEp78WVhRJ0znbuoPM8qIKcH7i9LQUHVAk2NSWz0iUHNM0J
	 mYBlfTO0GwFzbCHvVRu13Q9f58LG97pk7n5dsYJ2iTvlkLdAF+W3YnlpcDmGjZk/u5blS
	 eumG1klkpx0mPwQCkoVyb2Qch2yZQUK8IWZCIBi1trTVZCpYWP1pvCAtOb0v20ubUFgRt
	 I/D4y6ttrL+Q28bn4d3ooLw3UaxHQUXhGVLxF59+3r81k0kIM4sLOlB1i+Nfdv3xsTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
	b=1cPpLdGs8FEazyD6+m6Cald8jdUzlh1zCYmjfzsYQzEPOiU2TDJyrVmVYJT6Yoxfos6X
	 zVDqtAR2aZd5dE4/5OARc/oySG919GzZOe5ZStuPc3VmQUcXRsKiR0bgon4CgJjH4nJQv
	 kllHSw0/wiJOmdq0fK44KeZueEneBhypyEmOw1gEC5XWCPSLogcbtsxWnNeGNcwMsauB0
	 pSS7R8y/CLs78kPKVGbu80dI5gqlxKAev59h7r5W0q3dsN3NlIpx/kMZ985SIdhetrJdY
	 dYvkUDrMI/arwFgXRhT4JWTCp8dNl4z27KbMtzhLOO+PzqCMl/IjDI6aIYnknosWgvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULJ7QSi5;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A19D606A327
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 12:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A19D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULJ7QSi5
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1006566a91.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 04:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078175; x=1797682975; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
        b=ULJ7QSi5NfGdJbFJitdVStPI3tEX8VGeSdeEEEffSo5NKr+jNlS3bExYh+tmPdon/E
         fEfMPm+8VEqUjT/zvy9nndKyYw34sLoXsgogHvjeQO6jzMvvOLJudmPPzzCkznizpIJ+
         Kug0GVfs1m1Z+x9Bn40rPHCVaK/nLk66sYR3GH9hwwQSNfTgTdzv2LxrLVqFRrF4rxrl
         XjH2hPEcY0lSZVhQxD49Z8xN0JCwExZVBcaHfdAua3VB7gJ+ToBgwCgjwc/WGIsaGNVh
         5hQWk6g032qk48V7HLUDCwfVL9WrZ2ozzSLoKuTkDcUYGEHfgnjRAxbGmlFDIVWFikQU
         iL+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078175; x=1797682975;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
        b=ddrc8WIWij7T1EmA44jCpWWGn81CaBUz+PpPghauYCL5i3hLTPcg/GNET87DdTQY1f
         SdsFjNh0drTM/5KeFjWlaYrKAstQO/cdi4lZ2MzCAGmh6/A3D7O3hLbxXjN4vy2w+APz
         O1UzAJdjiqzXTTHZ88dnANXZ3OXU7vaXgKgJM8t8bUGIsSoAEBxJ4IrcClSyrKAJlzT0
         BRdA5a3KMXtPPvJm9GlJRT5CAytWujCkTF0ad9tszXYsIgKPeTwdWxOC6rZwUI1atpIy
         Ar7B07kmigd1MWEL9egR51JXtaTUZbZypx+m/v5sbXq91jZ3D1M/wHSAma8BaZf0Ew5W
         Dhmg==
X-Forwarded-Encrypted: i=1; AL+hErEXvafDqBj+j/ZSIZKYNvlsAoYaUvMn88KuE8XPS9KDWYDRBMIJ1CSX7JQOLgp3/b08qP4ucUs4Akm2@vger.kernel.org
X-Gm-Message-State: AB4q+uHw7H0gcUNbz+wwhk9osRjTm/W+XV+PW6ynGzj4bBgL0/u/yUOd
	lHckhzl8dT85a9CTr1lLj0q5TjG31R0itHd/zOdloX+Ql2ygDm1IdroN
X-Gm-Gg: AZFdTZd14q3VWf1HEePSR9ZtPU0fT/rxu5BwyhhD4BTVNekhohcnpns/F+CDpMxBmSL
	FJos8l/ZrosfEYFSifNjg5Z5EZEoLpVuQWsjaNzvbeUCwaIFzhpjUkgPOwzYP/XJwY1ET997HNC
	6F2RBzN5/kPEp8qktTNutapEUnR7T6D0AgDZF8piYRmTOLHmbQC2kcdZpmNP3pA53XsrxOASxnW
	S56zx6LcKMuLj4CG5U0VAlWB1/5taf+8tajGD4HpC634nM90gxrgpUnz5388VAElOhXpNme3HJl
	rlbM9Qou8DtRsvEQECdguT/Vi0seqc75dKRuzcqexK2B6tC6J4uPj3PdqYk8Hpw+31XucnOAZ8y
	ZCVSy+2hK2qwFB3tvCBzAxUUEwaANE7hXO3YgmMWLnhIRcpCmLp+BB8P4tgEXCd4UGDqwvoqy9p
	uFSybWqw3kEJ7VG9sCgTap68kdyE+D9Gy3kIXLrZBmENVS5P/ta0RKotJ+mZVkvhXrX4D/w4sGW
	pAGXcmo8PTDGvlE8TRYqSIR9+TjXeMBxQQVPy7m3cnCzd6+WGu5C94ht1Unx3gH4LjfClSG3eck
	XeEw4O7rU+DjVId2OaX+nYWkj9aCbmZ0RSXY5vSdgisb0yNJ
X-Received: by 2002:a17:90b:4483:b0:3ab:2737:3392 with SMTP id 98e67ed59e1d1-3b8e071d6fdmr1322075a91.53.1797078175319;
        Sat, 12 Dec 2026 04:22:55 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm8414395a91.6.2026.12.12.04.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:22:54 -0800 (PST)
Date: Sat, 12 Dec 2026 20:22:38 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
	Inochi Amaoto <inochiama@gmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Frank Li <Frank.Li@nxp.com>, Sherry Sun <sherry.sun@nxp.com>, 
	Niklas Cassel <cassel@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Marek Vasut <marek.vasut+renesas@mailbox.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Xincheng Zhang <zhangxincheng@ultrarisc.com>, Randolph Lin <randolph@andestech.com>, 
	Senchuan Zhang <zhangsenchuan@eswincomputing.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
	Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Gustavo Pimentel <gustavo.pimentel@synopsys.com>, 
	Alex Elder <elder@riscstar.com>, linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	Yixun Lan <dlan@gentoo.org>, Longbin Li <looong.bin@gmail.com>
Subject: Re: [PATCH v8 0/6] riscv: spacemit: Add PCIe RC controller support
 for K3
Message-ID: <ax08bI874Ay4LxMT@inochi.infowork>
References: <20261125041523.242588-1-inochiama@gmail.com>
 <179683476550.82809.2664220943021474413.b4-reply@b4>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179683476550.82809.2664220943021474413.b4-reply@b4>

On Wed, Dec 09, 2026 at 10:16:05PM +0530, Manivannan Sadhasivam wrote:
> On 2026-11-25 12:15 +0800, Inochi Amaoto wrote:
> > The PCIe controller on Spacemit K3 is almost a standard Synopsys
> > Designware PCIe IP with extra control and external MSI controller
> > (IMSIC).
> > 
> > Add binding and driver support for PCIe RC controller support on K3.
> > 
> > Since v5, multiple vendor fix are included in this series, you can find
> > in [1]. And this version required [2] for phy bulk data support.
> > 
> > [1] https://github.com/spacemit-com/linux-6.18/commits/k3-br-v1.0.y/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> > [2] https://lore.kernel.org/linux-phy/20260923023304.78428-1-inochiama@gmail.com/
> > 
> 
> Series LGTM. But I'm waiting for PHY patches to get merged first to mainline.
> Since Bjorn doesn't do immutable branch often, it would be better to get PHY
> changes merged first and then we can apply PCI series for the next release.
> 
> - Mani
> 
> 

Thanks for confirm, Let's wait for the PHY patches.

Regards,
Inochi
