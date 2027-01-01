Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769515;
	b=rtuOnrsYCcZ7bJIiC+D9ODQqXjf79nWFi82KseV2yCCTn9Zoe/4794lQyRGdmDjLHWUT
	 xP7wuiynXqPE+kWv7CtGbVm6wJNhx0tb9pNXAPdto93UQjpj7bl/tH+VlN2xk8NwPjxpT
	 HiYvTbS1F/3d4QE9jiNjOVmzcSXkQYnuHN6U5g+e9TWKsEHYx+1jJKuC2dXjdMhsyHZlJ
	 GSYPrKkkTgEag0DRsMmCSDJW4AkdD33CcHoDL6OfXB/o++5xck9//AowgehtgJRzxlGip
	 O9MHLJkTgvG3m1nBeZNQwQIQWLpJoDw8LwBLuENuraLtzo1gqmiZqyW0wZWlVDtdnpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RjkMVeqwvfXJqvUtGH3xftAfhXKkUiQ8D9BVgWcV33o=;
	b=faZt7fTQZxU6vD8u/QxY8AusWZoocw6Kp0CjjJ8Cb4cgAGZFaykYKbY0Dzf1cErSF0Bz
	 iifRcpgXBnqbW0y/0dowL4CIAznV7dnE0cHfG1feGfsSP3SGRGhQMHpWGPE3abKJxqjTf
	 CeDobGOaMWRGMLYEJwnM4dUuamWvLVatyGtEzUuaFaKjh2JRE0D7o1QCXBhIsC9NPpuER
	 990RWFIDeboPhah8dzTCOM6/8njm710JSCRSqTkSoMA2hyznTQ+f7MY4DP6+8voobv/CP
	 Wcp4P7tEtnOFiYsAFddJzvSoKPE2KGe/QFS6CtwUUEuEjPtu8crKGmWRcZfvCvRd+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADnSpkBq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFAE606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 02:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADnSpkBq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B801F000C4;
	Fri,  1 Jan 2027 02:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798769515;
	bh=RjkMVeqwvfXJqvUtGH3xftAfhXKkUiQ8D9BVgWcV33o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ADnSpkBq4dkabzOsjL56fpstjbb+mOVLZq4d7xLEDK3tm7nEIQVtK2E0g6mgi+vIk
	 TEvlxhmyTsEpBI68smVxaucaYVdv+hdXX11WarRhp2zFKpcYKEFw7ApGZFzpPrBJwh
	 u8xnhAzCjdT0mxvxbXJzpj9J1KZW8qBLemqLt7TYr4vYQoLbU75QrsmIaerynTqK5s
	 WrFr9bPUGgOtSJVJcz/ztsjhym4Ie4Qfq86vfnX6xTCJAdyqeYtLCzyK7d5BjT/H31
	 TcNUXqA/J9e4yHZSrmiHWdTQhJzaX2S726w5cNvPDjCmnoYhwbx4bX9TExucDpblYU
	 0vuNEdEgxvAOA==
Message-ID: <sashiko-outbox-294454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC v22 net-next 1/5] net: dsa: motorcomm: initialize
 dsa_switch based on chipid
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231021128.399744-2-kyle.switch@motor-comm.com>
References: <20261231021128.399744-1-kyle.switch@motor-comm.com>
 <20261231021128.399744-2-kyle.switch@motor-comm.com>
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
Date: Fri, 01 Jan 2027 02:11:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: dsa: motorcomm: commit message misstates
  yt92xx_series_table placement
--

commit 7063d3ccfa0d6b2c78e2074684f142303f57e446
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: dsa: motorcomm: initialize dsa_switch based on chipid

This commit introduces struct yt92xx_series to hold per-family switch
capabilities and moves SMI realignment and chip detection into
yt92xx_register_switch() so struct dsa_switch can be populated from
priv->series before dsa_register_switch().

> Add a series_mode enum to struct yt921x_info so each chip entry in
> yt921x_infos[] identifies its series table slot. Forward-declare the
> series table before yt921x_infos[] and place its definition before
> yt921x_chip_detect(), so the function can index it when resolving
> priv->series from the matched chip info.

[Severity: Low]
Does this description match the diff?  In drivers/net/dsa/motorcomm/chip.c,
yt92xx_series_table[] is forward-declared before yt921x_infos[], while its
definition is placed after yt921x_chip_detect() and yt921x_dsa_switch_ops
(which it references via .switch_ops and .mac_ops).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231021128.3997=
44-1-kyle.switch@motor-comm.com?part=3D1
